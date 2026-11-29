$ErrorActionPreference = 'Continue'
$root = 'C:\Users\Design9.AFAQ\Documents\Codex\arco'
$log  = Join-Path $root 'out\03.log'
$dec  = Join-Path $root 'out\decoded'
$s     = Join-Path $root 'source'
$java  = Join-Path $s 'java'
New-Item -ItemType Directory -Force -Path $java | Out-Null

# resources / smali / manifest / assets / libs from apktool
foreach ($d in @('res','smali','smali_classes2','smali_classes3','assets','lib')) {
  if (Test-Path "$dec\$d") { Copy-Item -Force -Recurse "$dec\$d" "$s\$d" }
}
foreach ($f in @('apktool.yml')) { if (Test-Path "$dec\$f") { Copy-Item -Force "$dec\$f" "$s\$f" } }

# manifest with Google elements removed (well-formed)
$pattern = 'google|firebase|vending|datatransport|gms|pairip|c2dm|cast'
$lines = [System.Collections.Generic.List[string]](Get-Content "$dec\AndroidManifest.xml")
$remove = [System.Collections.Generic.HashSet[int]]::new()
for ($i=0; $i -lt $lines.Count; $i++) {
  if ($remove.Contains($i) -or $lines[$i] -notmatch $pattern) { continue }
  if ($lines[$i] -match '/>') { [void]$remove.Add($i); continue }
  if ($lines[$i] -match '<([A-Za-z][\w.:-]*)') {
    $tag=$matches[1]; $depth=0
    for ($j=$i; $j -lt $lines.Count; $j++) {
      $depth += ([regex]::Matches($lines[$j],"<$tag(\s|>)")).Count - ([regex]::Matches($lines[$j],"</$tag>")).Count
      [void]$remove.Add($j)
      if ($depth -le 0 -and $j -gt $i) { break }
    }
  } else { [void]$remove.Add($i) }
}
$kept = for ($i=0;$i -lt $lines.Count;$i++){ if(-not $remove.Contains($i)){ $lines[$i] } }
Set-Content "$s\AndroidManifest.xml" $kept -Encoding UTF8
Add-Content $log "manifest removed=$($remove.Count) remaining=$((Select-String "$s\AndroidManifest.xml" -Pattern $pattern | Measure-Object).Count)"

# merge jadx outputs
$n=0
foreach ($d in (Get-ChildItem "$root\out" -Directory -Filter 'dex_*' | Sort-Object Name)) {
  $src=Join-Path $d.FullName 'sources'
  if (-not (Test-Path $src)) { continue }
  foreach ($f in (Get-ChildItem $src -Recurse -File -Filter *.java)) {
    $rel=$f.FullName.Substring($src.Length).TrimStart('\'); $t=Join-Path $java $rel
    New-Item -ItemType Directory -Force -Path (Split-Path $t -Parent) | Out-Null
    if(-not (Test-Path $t)){ Copy-Item -Force $f.FullName $t; $n++ }
  }
}
Add-Content $log "merged java=$n"

# remove Google service packages
$targets=@('com\google\android\gms','com\google\firebase','com\google\android\play','com\google\android\libraries\identity','com\pairip','androidx\credentials\playservices')
foreach ($base in @('source\java','source\smali','source\smali_classes2','source\smali_classes3')) {
  $rb=Join-Path $root $base
  if(-not (Test-Path $rb)){ continue }
  foreach($t in $targets){
    $hits=@(Get-ChildItem $rb -Recurse -Directory -Force -ErrorAction SilentlyContinue | Where-Object { $_.FullName.Substring($rb.Length).TrimStart('\') -like "*$t*" } | Sort-Object { $_.FullName.Length })
    $deleted=@()
    foreach($h in $hits){
      $skip=$false; foreach($d in $deleted){ if($h.FullName.StartsWith($d+'\')){$skip=$true;break} }
      if($skip){continue}
      if(Test-Path -LiteralPath $h.FullName){ Remove-Item -LiteralPath $h.FullName -Recurse -Force -ErrorAction SilentlyContinue; $deleted+=$h.FullName }
    }
  }
}

# remove API keys from strings
foreach($f in @("$s\res\values\strings.xml")){
  if(Test-Path $f){ $l=Get-Content $f; $k=$l | Where-Object { $_ -notmatch 'AIza[0-9A-Za-z_-]{20,}|google_api_key' }; Set-Content $f $k }
}

# verify asset hashes against base.apk
Add-Type -AssemblyName System.IO.Compression.FileSystem
$sha=[System.Security.Cryptography.SHA256]::Create()
$z=[System.IO.Compression.ZipFile]::OpenRead((Join-Path $root 'base.apk'))
$rows=@(); $bad=0
foreach($e in $z.Entries){
  if(-not ($e.FullName -like 'assets/*')){continue}
  $p=Join-Path $s ($e.FullName -replace '/','\')
  if(-not (Test-Path $p)){continue}
  $st=$e.Open(); $h1=[BitConverter]::ToString($sha.ComputeHash($st)).Replace('-','').ToLowerInvariant(); $st.Dispose()
  $h2=(Get-FileHash -Algorithm SHA256 -Path $p).Hash.ToLowerInvariant()
  $ok=($h1 -eq $h2); if(-not $ok){$bad++}
  $rows+="| $($e.FullName) | $h2 | $(if($ok){'OK'}else{'MISMATCH'}) |"
}
$z.Dispose()
Set-Content "$s\CHECKSUMS_ASSETS.md" (@('# SHA256 — assets from base.apk','','| file | sha256 | match |','|---|---|---|')+$rows)
Add-Content $log "assets=$($rows.Count) mismatch=$bad"
Set-Content (Join-Path $root 'out\03.done') 'done'
Write-Output "stage 03 done merged=$n mismatch=$bad"
