plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services") version "4.4.2"
    id("com.google.firebase.crashlytics") version "3.0.2"
}

android {
    namespace = "com.example.sfv"

    // Zostaw wersje z Fluttera
    compileSdk = flutter.compileSdkVersion

    // ⬅ DODANE: wymagane przez pluginy (FFmpeg/Firebase itp.)
    ndkVersion = "27.0.12077973"

    // (Rekomendacja) AGP 8+ → JDK 17
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.example.sfv"
        // ⬅ DODANE: FFmpeg wymaga minSdk 24. Gdyby Flutter miał wyższe — użyjemy wyższej.
        minSdk = maxOf(24, flutter.minSdkVersion)

        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}


flutter {
    source = "../.."
}
