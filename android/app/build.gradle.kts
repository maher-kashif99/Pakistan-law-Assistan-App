plugins {
    id("com.android.application")
    id("kotlin-android")
    // Applied only when the real google-services.json is present, so the
    // app still builds/runs in local demo mode before Firebase setup.
    id("com.google.gms.google-services") apply false
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.pakistan.lawassistant"
    compileSdk = flutter.compileSdkVersion

    // Here is the NDK version added correctly for Kotlin!
    ndkVersion = "27.0.12077973"

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_1_8
        targetCompatibility = JavaVersion.VERSION_1_8
    }

    kotlinOptions {
        jvmTarget = "1.8"
    }

    sourceSets {
        getByName("main") {
            res.srcDirs("src/main/res", "src/main/res/")
        }
    }

    defaultConfig {
        applicationId = "com.pakistan.lawassistant"
        minSdk = 23 // Firebase Auth/Firestore require API 23+
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}
flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
}

// Complete Firebase setup by dropping google-services.json into android/app/
if (file("google-services.json").exists()) {
    apply(plugin = "com.google.gms.google-services")
}
