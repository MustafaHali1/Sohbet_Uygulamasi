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

// Eski eklentilerin (ör. file_picker) Android SDK 36 gereksinimini karşılaması için
subprojects {
    if (project.name != "app" && !project.state.executed) {
        afterEvaluate {
            val androidExt = extensions.findByName("android")
            if (androidExt != null) {
                try {
                    val method =
                        androidExt.javaClass.getMethod("setCompileSdk", Int::class.javaObjectType)
                    method.invoke(androidExt, 36)
                } catch (_: Exception) {
                    try {
                        val method =
                            androidExt.javaClass.getMethod(
                                "compileSdkVersion",
                                Int::class.javaPrimitiveType,
                            )
                        method.invoke(androidExt, 36)
                    } catch (_: Exception) {
                        // Farklı AGP uzantısı ise yoksay
                    }
                }
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
