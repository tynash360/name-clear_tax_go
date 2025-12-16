import com.android.build.gradle.LibraryExtension
import org.jetbrains.kotlin.gradle.tasks.KotlinCompile
import org.gradle.api.tasks.compile.JavaCompile
import org.jetbrains.kotlin.gradle.dsl.JvmTarget

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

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

// Workaround: some older/third-party Android library modules on pub.dev may not
// declare an `android.namespace` value which newer AGP versions require. Set a
// safe namespace for library modules that are missing it to avoid the
// "Namespace not specified" configuration error (affects packages like
// `sign_in_with_apple` on some environments).
subprojects {
    // When the Android library plugin is applied to a subproject, ensure a
    // namespace is present. Using `plugins.withId` avoids calling
    // `afterEvaluate` after the project has already been evaluated.
    plugins.withId("com.android.library") {
        extensions.findByType(LibraryExtension::class.java)?.apply {
            try {
                if (namespace.isNullOrBlank()) {
                    // Use a deterministic namespace that includes the project name
                    namespace = "com.cleartaxandgo.${project.name.replace('-', '_')}"
                }
            } catch (e: Exception) {
                // Ignore: this is a non-fatal best-effort fix for misconfigured libs.
            }
        }
    }

    // Ensure Kotlin and Java compilation target a consistent JVM version to
    // avoid "Inconsistent JVM Target Compatibility" errors between modules.
    tasks.withType(KotlinCompile::class.java).configureEach {
        compilerOptions {
            jvmTarget.set(JvmTarget.JVM_17)
        }
    }
    tasks.withType(JavaCompile::class.java).configureEach {
        sourceCompatibility = "17"
        targetCompatibility = "17"
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}