plugins { id("com.android.application"); id("org.jetbrains.kotlin.android") }
android {
  namespace = "com.app.orsozoxi"
  compileSdk = 35
  defaultConfig { applicationId = "com.app.orsozoxi"; minSdk = 23; targetSdk = 35; versionCode = 123; versionName = "13.10.0" }
  sourceSets { getByName("main") {
    java.srcDirs("src/main/java","src/main/kotlin"); assets.srcDirs("src/main/assets"); res.srcDirs("src/main/res")
    manifest.srcFile("src/main/AndroidManifest.xml"); jniLibs.srcDirs("src/main/lib")
  } }
  compileOptions { sourceCompatibility = JavaVersion.VERSION_17; targetCompatibility = JavaVersion.VERSION_17 }
  kotlinOptions { jvmTarget = "17" }
}
dependencies { implementation("androidx.core:core-ktx:1.13.1") }
