import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

// Signing values may come from android/key.properties or from environment
// variables, so CI can inject them without writing secrets to disk.
fun signingValue(propertyKey: String, envKey: String): String? =
    (keystoreProperties[propertyKey] as String?)?.takeIf { it.isNotBlank() }
        ?: System.getenv(envKey)?.takeIf { it.isNotBlank() }

val storeFilePath = signingValue("storeFile", "ANDROID_KEYSTORE_PATH")
val storePasswordValue =
    signingValue("storePassword", "ANDROID_KEYSTORE_PASSWORD")
val keyAliasValue = signingValue("keyAlias", "ANDROID_KEY_ALIAS")
val keyPasswordValue = signingValue("keyPassword", "ANDROID_KEY_PASSWORD")

val missingSigningValues =
    listOf(
            "ANDROID_KEYSTORE_PATH" to storeFilePath,
            "ANDROID_KEYSTORE_PASSWORD" to storePasswordValue,
            "ANDROID_KEY_ALIAS" to keyAliasValue,
            "ANDROID_KEY_PASSWORD" to keyPasswordValue,
        )
        .filter { it.second == null }
        .map { it.first }

// Only demand release signing when a release task is actually requested, so
// debug/profile builds (flutter run) work without a keystore on disk.
val isReleaseBuild =
    gradle.startParameter.taskNames.any {
        it.contains("release", ignoreCase = true)
    }

android {
    namespace = "com.arafatamim.multistreamer"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.arafatamim.multistreamer"
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        ndk {
            abiFilters += listOf("x86", "x86_64", "armeabi-v7a", "arm64-v8a")
        }
    }

    signingConfigs {
        if (missingSigningValues.isEmpty()) {
            create("release") {
                storeFile = file(storeFilePath!!)
                storePassword = storePasswordValue
                keyAlias = keyAliasValue
                keyPassword = keyPasswordValue
            }
        } else if (isReleaseBuild) {
            throw GradleException(
                "Release signing is not configured, missing: ${missingSigningValues.joinToString()}\n" +
                    "Set them in ${keystorePropertiesFile.absolutePath} (storeFile, storePassword,\n" +
                    "keyAlias, keyPassword) or export the environment variables\n" +
                    "ANDROID_KEYSTORE_PATH, ANDROID_KEYSTORE_PASSWORD, ANDROID_KEY_ALIAS,\n" +
                    "ANDROID_KEY_PASSWORD.",
            )
        }
    }

    buildTypes {
        release {
            if (missingSigningValues.isEmpty()) {
                signingConfig = signingConfigs.getByName("release")
            }
        }
    }

    packaging {
        jniLibs {
            useLegacyPackaging = true
            // libpython.zip.so is a zip archive bundled by youtubedl-android, not an ELF
            // object; stop AGP's strip task from choking on it.
            keepDebugSymbols += "**/libpython.zip.so"
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation("io.github.junkfood02.youtubedl-android:library:0.18.1")
    implementation("io.reactivex.rxjava3:rxjava:3.1.10")
    implementation("io.reactivex.rxjava3:rxandroid:3.0.2")
}
