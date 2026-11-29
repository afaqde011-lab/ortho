$ErrorActionPreference = 'Continue'
$root='C:\Users\Design9.AFAQ\Documents\Codex\arco'
$env:JAVA_OPTS='-Xmx12G -Xms2G'
$out=Join-Path $root 'gradle_export'
$log=Join-Path $root 'out\04.log'
& (Join-Path $root 'tools\jadx\bin\jadx.bat') -e --export-gradle-type android-app -d $out (Join-Path $root 'base.apk') 2>&1 | ForEach-Object { Add-Content $log $_ }
Add-Content $log "jadx exit=$LASTEXITCODE"

# manifest
$m=Join-Path $out 'app\src\main\AndroidManifest.xml'
if(Test-Path $m){ Copy-Item -Force (Join-Path $root 'source\AndroidManifest.xml') $m }

# remove Google packages
$targets=@('com\google\android\gms','com\google\firebase','com\google\android\play','com\pairip')
foreach($t in $targets){
  $hits=@(Get-ChildItem $out -Recurse -Directory -Force -ErrorAction SilentlyContinue | Where-Object { $_.FullName.Substring($out.Length).TrimStart('\') -like "*$t*" } | Sort-Object { $_.FullName.Length })
  $del=@(); foreach($h in $hits){ $skip=$false; foreach($d in $del){if($h.FullName.StartsWith($d+'\')){$skip=$true;break}}; if($skip){continue}; if(Test-Path -LiteralPath $h.FullName){Remove-Item -LiteralPath $h.FullName -Recurse -Force -ErrorAction SilentlyContinue; $del+=$h.FullName} }
}
# API keys
$st=Join-Path $out 'app\src\main\res\values\strings.xml'
if(Test-Path $st){ $l=Get-Content $st; $k=$l | Where-Object { $_ -notmatch 'AIza[0-9A-Za-z_-]{20,}|google_api_key' }; Set-Content $st $k }

# Gradle project files (jadx may stop before writing them)
if(-not (Test-Path "$out\settings.gradle.kts")){
Set-Content "$out\settings.gradle.kts" @'
pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
dependencyResolutionManagement { repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS); repositories { google(); mavenCentral() } }
rootProject.name = "OrsozoxiGradleExport"
include(":app")
'@
Set-Content "$out\build.gradle.kts" @'
plugins {
  id("com.android.application") version "8.10.1" apply false
  id("org.jetbrains.kotlin.android") version "2.1.20" apply false
}
'@
Set-Content "$out\gradle.properties" "org.gradle.jvmargs=-Xmx4096m`nandroid.useAndroidX=true"
Set-Content "$out\app\build.gradle.kts" @'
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
'@
}
Set-Content (Join-Path $root 'out\04.done') 'done'
Write-Output "stage 04 done"
