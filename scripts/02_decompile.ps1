$ErrorActionPreference = 'Continue'
$root = 'C:\Users\Design9.AFAQ\Documents\Codex\arco'
$log  = Join-Path $root 'out\02.log'
$env:JAVA_OPTS = '-Xmx12G -Xms2G'
$jadx = Join-Path $root 'tools\jadx\bin\jadx.bat'
$names = @('classes.dex','classes2.dex','classes3.dex','classes4.dex','classes5.dex','classes6.dex')
$i = 0
foreach ($n in $names) {
  $i++
  $out = Join-Path $root "out\dex_$i"
  New-Item -ItemType Directory -Force -Path $out | Out-Null
  Add-Content $log "$(Get-Date -Format HH:mm:ss) START $n"
  & $jadx --no-res --no-debug-info --threads-count 4 -d $out (Join-Path $root "bin\dex\$n") 2>&1 | ForEach-Object { Add-Content $log "  $_" }
  Add-Content $log "$(Get-Date -Format HH:mm:ss) DONE $n exit=$LASTEXITCODE"
  Set-Content (Join-Path $root "out\dex_$i.done") "exit=$LASTEXITCODE"
}
Add-Content $log 'ALL DONE'
Set-Content (Join-Path $root 'out\02.done') 'done'
Write-Output 'stage 02 done'
