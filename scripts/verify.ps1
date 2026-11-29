$ErrorActionPreference = 'Continue'
$root = 'C:\Users\Design9.AFAQ\Documents\Codex\arco'
$fail = 0
function Check($n,$ok,$d){ $m=if($ok){'OK  '}else{'FAIL'}; if(-not $ok){$script:fail++}; Write-Output "[$m] $n - $d" }

Check 'source APK only' (Test-Path "$root\base.apk") 'base.apk present'
Check 'no quranify leftovers' (-not (Get-ChildItem "$root" -Recurse -Directory -Force -ErrorAction SilentlyContinue | Where-Object { $_.Name -match 'quranify|GET-New' } | Select-Object -First 1)) 'none'
$m = "$root\source\AndroidManifest.xml"
Check 'manifest google refs' ((Select-String $m -Pattern 'google|firebase|vending|datatransport|gms|pairip|c2dm|cast' | Measure-Object).Count -eq 0) '0'
Check 'gradle manifest google refs' ((Select-String "$root\gradle_export\app\src\main\AndroidManifest.xml" -Pattern 'google|firebase|gms|pairip|vending' -ErrorAction SilentlyContinue | Measure-Object).Count -eq 0) '0'

$java=@(Get-ChildItem "$root\source\java" -Recurse -File -Filter *.java -ErrorAction SilentlyContinue)
Check 'merged java' ($java.Count -gt 10000) "$($java.Count) files"
Check 'assets hashes' ((Select-String "$root\source\CHECKSUMS_ASSETS.md" -Pattern 'MISMATCH' | Measure-Object).Count -eq 0) '0 mismatches'
Check 'assets count' ((Get-ChildItem "$root\source\assets" -Recurse -File | Measure-Object).Count -gt 4000) 'present'

$cs="$root\clean_source\app\src\main\java\com\app\orsozoxi"
foreach($f in @('MainActivity.kt','data\Repository.kt','audio\SoundPlayer.kt','ui\theme\Theme.kt','ui\components\ScreenShell.kt','ui\components\ReadingList.kt','ui\navigation\AppNavHost.kt')){ Check "file $f" (Test-Path "$cs\$f") $f }
foreach($s in @('HomeScreen','BibleScreen','AgpyaScreen','PsalmodyScreen','KatamarsScreen','SagdaScreen','SanksarScreen','SaintsScreen','MediaScreen','AboutScreen','PlayerScreen')){ Check "screen $s" (Test-Path "$cs\ui\screens\$s.kt") $s }
$nav=[System.IO.File]::ReadAllText("$cs\ui\navigation\AppNavHost.kt",[System.Text.Encoding]::UTF8)
foreach($t in @('الرئيسية','الكتاب المقدس','الأجبية','القطمارس','المزيد')){ Check "tab $t" ($nav -like "*$t*") $t }
Check 'audio assets' ((Get-ChildItem "$root\clean_source\app\src\main\assets\audio" -File | Measure-Object).Count -eq 4) '4 files'

$ext=@('.kt','.kts','.xml','.md','.gradle','.properties','.ps1','.json','.txt','.java')
$hits=@(Get-ChildItem $root -Recurse -File -Force -ErrorAction SilentlyContinue | Where-Object { $ext -contains $_.Extension -and $_.FullName -notlike '*\out\*' -and $_.Name -ne 'verify.ps1' } | Select-String -Pattern 'ghp_|github_pat_|AIza[0-9A-Za-z_-]{20,}|sk-[A-Za-z0-9]{20,}|BEGIN (RSA|OPENSSH|EC) PRIVATE KEY' -ErrorAction SilentlyContinue)
Check 'no tokens' ($hits.Count -eq 0) "$($hits.Count) hits"
Check 'gradle_export' (Test-Path "$root\gradle_export\settings.gradle.kts") 'settings.gradle.kts'
Write-Output "FAILURES=$fail"
