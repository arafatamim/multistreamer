package com.arafatamim.multistreamer

import android.os.Bundle
import androidx.annotation.NonNull
import com.yausername.youtubedl_android.YoutubeDL
import com.yausername.youtubedl_android.YoutubeDLRequest
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers
import io.reactivex.rxjava3.core.Observable
import io.reactivex.rxjava3.core.Single
import io.reactivex.rxjava3.disposables.CompositeDisposable
import io.reactivex.rxjava3.schedulers.Schedulers
import java.io.IOException
import java.util.concurrent.TimeUnit
import java.util.concurrent.locks.ReentrantReadWriteLock

private const val READ_LOCK_TIMEOUT_SECONDS = 15L

/**
 * Process-wide, not per-Activity: the Activity can be recreated, and a lock held on
 * the old instance would silently stop guarding the binary for the new one.
 * Fair ordering keeps an update from being starved by continuous fetches.
 */
private val binaryLock = ReentrantReadWriteLock(true)

fun parseArgs(args: String): List<Pair<String, String>> {
  // parse args like --proxy 0.0.0.0 --force-ipv6 to List<Pair<String, String>> with boolean keys as empty values
  val argsList = args.split(" ").toMutableList()
  val argsMap = mutableListOf<Pair<String, String>>()
  var key: String? = null
  for (arg in argsList) {
    if (arg.startsWith("--")) {
      key = arg.substring(2)
      argsMap.add(Pair(key, ""))
    } else {
      if (key != null) {
        argsMap[argsMap.size - 1] = Pair(key, arg)
        key = null
      }
    }
  }
  return argsMap
}

class MainActivity : FlutterActivity() {
  private val compositeDisposable = CompositeDisposable()

  // Cancelling an in-flight Single never invokes its callbacks, which leaves the
  // Dart future pending forever. Track outstanding results and fail them on destroy.
  private val pendingResults = mutableSetOf<MethodChannel.Result>()

  override fun onCreate(savedInstanceState: Bundle?) {
    super.onCreate(savedInstanceState)
    YoutubeDL.init(this)
  }

  override fun onDestroy() {
    val outstanding: List<MethodChannel.Result>
    synchronized(pendingResults) {
      outstanding = pendingResults.toList()
      pendingResults.clear()
    }
    outstanding.forEach { it.error("ActivityDestroyed", "The activity was destroyed", null) }
    compositeDisposable.dispose()
    super.onDestroy()
  }

  private fun MethodChannel.Result.tracked() {
    synchronized(pendingResults) { pendingResults.add(this) }
  }

  private fun MethodChannel.Result.done() {
    synchronized(pendingResults) { pendingResults.remove(this) }
  }

  private object UpdateResult {
    const val UPDATED = "updated"
    const val UP_TO_DATE = "up_to_date"
  }

  /**
   * The library only exposes versionName(), which is backed by SharedPreferences and
   * therefore null until the first update has run. Ask the binary itself instead so the
   * version is accurate for both the bundled and any downloaded yt-dlp.
   */
  private fun queryVersion(): String {
    val request = YoutubeDLRequest("")
    request.addOption("--version")
    return YoutubeDL.execute(request).out.trim()
  }

  /**
   * Fetches only need the binary to stay put while the process is spawned and read.
   * Wait a bounded time so a long update delays a fetch instead of hanging it for
   * minutes; give up with a clear error rather than blocking indefinitely.
   */
  private inline fun <T> withReadLock(block: () -> T): T {
    val lock = binaryLock.readLock()
    val acquired =
        try {
          lock.tryLock(READ_LOCK_TIMEOUT_SECONDS, TimeUnit.SECONDS)
        } catch (e: InterruptedException) {
          Thread.currentThread().interrupt()
          throw IOException("Interrupted while waiting for yt-dlp", e)
        }
    if (!acquired) {
      throw IOException("yt-dlp is being updated, please retry shortly")
    }
    try {
      return block()
    } finally {
      lock.unlock()
    }
  }

  private inline fun <T> withWriteLock(block: () -> T): T {
    val lock = binaryLock.writeLock()
    lock.lock()
    try {
      return block()
    } finally {
      lock.unlock()
    }
  }

  private val CHANNEL = "com.arafatamim.multistreamer/youtubedl"
  override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)
    MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
        call,
        result ->
      when (call.method) {
        "dumpJson" -> {
          result.tracked()
          val url = call.argument<String>("url")
          val legacyServerConnect = call.argument<Boolean>("legacyServerConnect")
          val noCheckCertificates = call.argument<Boolean>("noCheckCertificates")
          val extraArgs = call.argument<String>("extraArgs")

          val disposable =
              Observable.fromCallable {
                    withReadLock {
                      val request = YoutubeDLRequest(url!!)
                      request.addOption("--skip-download")
                      request.addOption("--dump-json")

                      if (legacyServerConnect != null && legacyServerConnect) {
                        request.addOption("--legacy-server-connect")
                      }

                      if (noCheckCertificates != null && noCheckCertificates) {
                        request.addOption("--no-check-certificates")
                      }

                      if (extraArgs != null) {
                        val args = parseArgs(extraArgs)
                        for (arg in args) {
                          if (arg.second.isEmpty()) {
                            request.addOption("--${arg.first}")
                          } else {
                            request.addOption("--${arg.first}", arg.second)
                          }
                        }
                      }

                      YoutubeDL.execute(request).out
                    }
                  }
                  .subscribeOn(Schedulers.newThread())
                  .observeOn(AndroidSchedulers.mainThread())
                  .subscribe(
                      { out -> result.done(); result.success(out) },
                      { e -> result.done(); result.error("YoutubeDLException", e.message, null) }
                  )
          compositeDisposable.add(disposable)
        }
        "getVersion" -> {
          result.tracked()
          val disposable =
              Single.fromCallable { withReadLock { queryVersion() } }
                  .subscribeOn(Schedulers.io())
                  .observeOn(AndroidSchedulers.mainThread())
                  .subscribe(
                      { version -> result.done(); result.success(version.ifEmpty { null }) },
                      { e -> result.done(); result.error("YoutubeDLException", e.message, null) }
                  )
          compositeDisposable.add(disposable)
        }
        "updateYtDlp" -> {
          result.tracked()
          val disposable =
              Single.fromCallable {
                    withWriteLock {
                      val status =
                          YoutubeDL.updateYoutubeDL(this, YoutubeDL.UpdateChannel.STABLE)
                      if (status == YoutubeDL.UpdateStatus.DONE) {
                        UpdateResult.UPDATED
                      } else {
                        UpdateResult.UP_TO_DATE
                      }
                    }
                  }
                  .subscribeOn(Schedulers.io())
                  .observeOn(AndroidSchedulers.mainThread())
                  .subscribe(
                      { status -> result.done(); result.success(status) },
                      { e -> result.done(); result.error("YoutubeDLException", e.message, null) }
                  )
          compositeDisposable.add(disposable)
        }
        else -> result.notImplemented()
      }
    }
  }
}
