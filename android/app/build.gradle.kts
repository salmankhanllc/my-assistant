// app/build.gradle.kts — My Assistant ke Android module ki build script.
//
// Signing rule (key.properties wala block is liye hai): har release
// build ko HAMESHA ek hi key se sign hona chahiye, warna Android
// naye version ko purane ke upar install nahi karta. CI build ke
// waqt key.properties + keystore banata hai (kabhi commit nahi
// hote). Jab key.properties maujood na ho (local build), release
// build debug key par gir jata hai taake wo phir bhi chal sake.

import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing ki values — sirf tab load hoti hain jab CI (ya
// developer) ne key.properties android/ folder ke sath rakhi ho.
// File mein chaar values hoti hain: storeFile, storePassword,
// keyAlias, keyPassword.
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.salmankhanllc.my_assistant"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // My Assistant ka fixed application ID.
        applicationId = "com.salmankhanllc.my_assistant"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Version pubspec.yaml se aata hai (1.0.0+1).
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        // Ek hi fixed release key: har shipped build isi se sign
        // hota hai taake updates saaf install hon. Values
        // key.properties se aati hain; file na ho to ye config
        // istemal nahi hoti.
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String?
            keyPassword = keystoreProperties["keyPassword"] as String?
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String?
        }
    }

    buildTypes {
        release {
            // key.properties ho to fixed release key (CI builds);
            // na ho to debug key fallback (local builds).
            signingConfig = if (keystorePropertiesFile.exists()) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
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
