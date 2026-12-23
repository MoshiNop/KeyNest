val ndkProp = (if (rootProject.hasProperty("com.moshinop.keynest.ndkVersion")) {
    rootProject.property("com.moshinop.keynest.ndkVersion").toString()
} else {
    System.getProperty("com.moshinop.keynest.ndkVersion") ?: "28.2.13676358"
})
System.setProperty("com.moshinop.keynest.ndkVersion", ndkProp)
// The argon2_ffi plugin still reads the upstream property name. Without this
// it builds libargon2_ffi.so with its own default NDK (r27), which does not
// align to 16 KB pages: Play rejects such uploads and Argon2 fails to load on
// 16 KB devices.
System.setProperty("design.codeux.ndkVersion", ndkProp)
println("ndkVersion: $ndkProp")

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.layout.buildDirectory.set(File("../build"))
subprojects {
    project.layout.buildDirectory.set(rootProject.layout.buildDirectory.get().dir(project.name))
}
subprojects {
    project.evaluationDependsOn(":app")
    if (project.path == ":file_picker_writable" || project.path == ":flutter_email_sender") {
        apply(plugin = "com.android.library")
        apply(plugin = "kotlin-android")
        project.configure<org.jetbrains.kotlin.gradle.dsl.KotlinAndroidProjectExtension> {
            jvmToolchain(17)
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory.get())
}
