$ErrorActionPreference = 'Continue'
$root = 'C:\Users\Design9.AFAQ\Documents\Codex\arco'
$ref  = 'C:\Users\Design9.AFAQ\Documents\Codex\Quranify\final app\tools'
$apk  = Join-Path $root 'base.apk'
$dirs = @('tools\jadx\bin','tools\jadx\lib','tools\apktool','scripts','bin\dex','out','source','clean_source','gradle_export')
foreach ($d in $dirs) { New-Item -ItemType Directory -Force -Path (Join-Path $root $d) | Out-Null }
Copy-Item -Force "$ref\jadx\bin\*" "$root\tools\jadx\bin\"
Copy-Item -Force "$ref\jadx\lib\*" "$root\tools\jadx\lib\"
Copy-Item -Force "$ref\jadx\LICENSE","$ref\jadx\NOTICE","$ref\jadx\README.md" "$root\tools\jadx\"
Copy-Item -Force "$ref\apktool\apktool.jar","$ref\apktool\patch.keystore" "$root\tools\apktool\"

$log = Join-Path $root 'out\01.log'
Set-Content $log -Value "START $(Get-Date)"

Add-Type -AssemblyName System.IO.Compression.FileSystem
$z = [System.IO.Compression.ZipFile]::OpenRead($apk)
foreach ($e in $z.Entries | Where-Object { $_.FullName -match '^classes\d*\.dex$' }) {
    [System.IO.Compression.ZipFileExtensions]::ExtractToFile($e, (Join-Path $root "bin\dex\$($e.FullName)"), $true)
    Add-Content $log "dex $($e.FullName) $($e.Length)"
}
$z.Dispose()

$env:JAVA_OPTS = '-Xmx12G -Xms2G'
& java -jar "$root\tools\apktool\apktool.jar" decode -f -o "$root\out\decoded" $apk 2>&1 | ForEach-Object { Add-Content $log $_ }
Add-Content $log "apktool exit=$LASTEXITCODE"
Set-Content "$root\out\01.done" "exit=$LASTEXITCODE"
Write-Output "stage 01 done"
