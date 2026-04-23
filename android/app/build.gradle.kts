import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

android {
    // Aligné avec Firebase : com.promptlab.generator.prompt_expert
    namespace = "com.promptlab.generator.prompt_expert"
    compileSdk = 36
    ndkVersion = "28.2.13676358"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    defaultConfig {
        // CORRECTION ICI : Ajout de l'underscore pour correspondre au JSON Firebase
        applicationId = "com.promptlab.generator.prompt_expert"

        minSdk = flutter.minSdkVersion
        targetSdk = 36
        versionCode = 1
        versionName = "1.0.0"

        multiDexEnabled = true

        // Injection Facebook Sécurisée (Syntaxe Kotlin KTS corrigée)
        val localProperties = Properties()
        val localPropertiesFile = rootProject.file("local.properties")
        if (localPropertiesFile.exists()) {
            localPropertiesFile.inputStream().use { localProperties.load(it) }
        }
        
        val fbAppId = localProperties.getProperty("facebook.app_id") ?: ""
        val fbClientToken = localProperties.getProperty("facebook.client_token") ?: ""
        
        resValue("string", "facebook_app_id", fbAppId)
        resValue("string", "facebook_client_token", fbClientToken)
        resValue("string", "fb_login_protocol_scheme", "fb$fbAppId")
    }

    buildTypes {
        release {
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
            signingConfig = signingConfigs.getByName("debug")
        }

        debug {
            isMinifyEnabled = false
            isDebuggable = true
        }
    }

    packaging {
        jniLibs {
            useLegacyPackaging = true
        }
    }

    lint {
        disable += "MissingTranslation"
        checkReleaseBuilds = false
    }
}

flutter {
    source = "../.."
}

// Pas de bloc "dependencies" manuel avec Firebase Bom ici,
// Flutter gère cela automatiquement via les plugins du pubspec.yaml.
dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
