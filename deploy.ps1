$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Path $MyInvocation.MyCommand.Path -Parent
Set-Location $repoRoot

$hugoExe = Join-Path $repoRoot 'hugo-bin/hugo.exe'
if (-not (Test-Path $hugoExe)) {
  $hugoExe = 'hugo'
}

$publicPath = Join-Path $repoRoot 'public'
$deployBranch = 'gh-pages'

# Hazırlık: mevcut public klasörünü temizle ve worktree ekle
git worktree prune | Out-Null
if (Test-Path $publicPath) {
  Remove-Item $publicPath -Recurse -Force
}
git worktree add --force -B $deployBranch $publicPath HEAD

# Siteyi üret ve gh-pages worktree'sine yaz
& $hugoExe -d $publicPath

Set-Location $publicPath
git add --all
if (-not (git diff --cached --quiet)) {
  $timestamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
  git commit -m \"Deploy $timestamp\"
  git push origin $deployBranch
} else {
  Write-Host 'No changes to deploy.'
}

# Ana çalışma dizinine dön
Set-Location $repoRoot

