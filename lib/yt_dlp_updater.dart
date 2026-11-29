import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:multistreamer/fetcher/youtube_dl.dart';

enum YtDlpUpdateStatus { idle, checking, updated, upToDate, failed }

@immutable
class YtDlpUpdateState {
  final YtDlpUpdateStatus status;
  final String? version;
  final Object? error;

  const YtDlpUpdateState({
    this.status = YtDlpUpdateStatus.idle,
    this.version,
    this.error,
  });

  YtDlpUpdateState copyWith({
    YtDlpUpdateStatus? status,
    String? version,
    Object? error,
    bool clearError = false,
  }) {
    return YtDlpUpdateState(
      status: status ?? this.status,
      // Version is optional information: keep the last known one unless a
      // caller explicitly supplies a replacement.
      version: version ?? this.version,
      error: clearError ? null : error ?? this.error,
    );
  }
}

/// Keeps the Android-bundled yt-dlp fresh.
///
/// On Linux, yt-dlp is provided by the operating system and updated by its
/// package manager, so this is a no-op there apart from reporting the version.
class YtDlpUpdater {
  static const _lastCheckedKey = "ytdlpLastChecked";
  static const _lastCheckFailedKey = "ytdlpLastCheckFailed";
  static const _autoUpdateKey = "ytdlpAutoUpdate";
  static const autoUpdateInterval = Duration(days: 7);

  // A failed check is retried soon, but not on every single launch.
  static const failureRetryInterval = Duration(hours: 6);

  final YouTubeDL _fetcher = YouTubeDL();
  final ValueNotifier<YtDlpUpdateState> state = ValueNotifier(
    const YtDlpUpdateState(),
  );

  Box get _settings => Hive.box("settings");

  bool get autoUpdateEnabled =>
      _settings.get(_autoUpdateKey, defaultValue: true) as bool;

  void setAutoUpdateEnabled(bool value) {
    _settings.put(_autoUpdateKey, value);
  }

  DateTime? get lastCheckedAt {
    final millis = _settings.get(_lastCheckedKey) as int?;
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  void _recordCheck({required bool succeeded}) {
    _settings.put(_lastCheckedKey, DateTime.now().millisecondsSinceEpoch);
    _settings.put(_lastCheckFailedKey, !succeeded);
  }

  /// True when enough time has passed since the last check. A failed check
  /// retries sooner than a successful one, and a timestamp in the future (clock
  /// changed backwards) counts as due rather than wedging the throttle shut.
  bool _isDue(DateTime now) {
    final last = lastCheckedAt;
    if (last == null) return true;
    final elapsed = now.difference(last);
    if (elapsed.isNegative) return true;
    final failed =
        _settings.get(_lastCheckFailedKey, defaultValue: false) as bool;
    final interval = failed ? failureRetryInterval : autoUpdateInterval;
    return elapsed >= interval;
  }

  /// Runs at most once per [autoUpdateInterval] after a successful check, or
  /// once per [failureRetryInterval] after a failed one. Never throws: a
  /// failure is stored in [state] and retried later instead of crashing startup.
  Future<void> maybeAutoUpdate() async {
    if (!Platform.isAndroid || !autoUpdateEnabled) return;
    if (!_isDue(DateTime.now())) return;
    await _update();
  }

  /// User-initiated update; retries immediately even if a check is not due.
  Future<void> updateNow() => _update();

  Future<void> refreshVersion() async {
    try {
      final version = await _fetcher.getVersion();
      if (version != null && version.isNotEmpty) {
        state.value = state.value.copyWith(version: version);
      }
    } catch (_) {
      // Version is informational; a failed read must not surface as an error.
    }
  }

  Future<void> _update() async {
    if (!Platform.isAndroid) return;
    if (state.value.status == YtDlpUpdateStatus.checking) return;

    state.value = state.value.copyWith(
      status: YtDlpUpdateStatus.checking,
      clearError: true,
    );

    try {
      final updated = await _fetcher.updateYtDlp();
      // Record the check before reading the version: the download has already
      // succeeded, so a failing version read must not re-trigger it next launch.
      _recordCheck(succeeded: true);

      final version = await _fetcher.getVersion().catchError((_) => null);

      state.value = YtDlpUpdateState(
        status: updated
            ? YtDlpUpdateStatus.updated
            : YtDlpUpdateStatus.upToDate,
        version: version ?? state.value.version,
      );
    } catch (e) {
      // A completed check is still a check; only the interval is shortened.
      _recordCheck(succeeded: false);
      state.value = YtDlpUpdateState(
        status: YtDlpUpdateStatus.failed,
        version: state.value.version,
        error: e,
      );
    }
  }
}

final ytDlpUpdater = YtDlpUpdater();
