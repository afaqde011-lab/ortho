$ErrorActionPreference = 'Continue'
$root = 'C:\Users\Design9.AFAQ\Documents\Codex\arco'
$log  = "$root\out\push.log"
Set-Content $log "PUSH $(Get-Date)"
Set-Location $root
git init -b main 2>&1 | Add-Content $log
git config credential.helper wincred
git config http.postBuffer 1048576000
git remote add origin https://github.com/afaqde011-lab/ortho.git 2>&1 | Add-Content $log
foreach($p in @('clean_source','source','gradle_export','scripts','README.md','GEMINI.md','PROJECT_INDEX.md')){
  git add -A -- $p 2>&1 | Add-Content $log
}
$staged=@(git diff --cached --name-only)
Add-Content $log "staged=$($staged.Count) apk=$(@($staged | Where-Object { $_ -match '\.apk$' }).Count)"
git commit -m "Orthodox app source - fresh from base.apk" 2>&1 | Add-Content $log
$env:GIT_TERMINAL_PROMPT='0'
git push --force origin main 2>&1 | Add-Content $log
Add-Content $log "PUSH EXIT=$LASTEXITCODE"
Write-Output "push done exit=$LASTEXITCODE staged=$($staged.Count)"
