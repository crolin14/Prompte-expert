// Top-level build file where you can add configuration options common to all sub-projects/modules.

buildscript {
    // En Kotlin DSL (.kts), on définit les variables globales ainsi :
    val kotlinVersion by extra("1.9.24")

    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath("com.google.gms:google-services:4.4.2")
        // Version stable compatible avec Gradle 8+ et Android 16
        classpath("com.android.tools.build:gradle:8.1.0")
        // On appelle la variable avec le nom défini plus haut (doubles guillemets obligatoires)
        classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:$kotlinVersion")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Ta configuration de répertoire de build (syntaxe Kotlin respectée)
val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}