
$ErrorActionPreference = "Stop"

$Dotfiles = Split-Path -Parent $PSScriptRoot

Write-Host "Installing dotfiles for Windows..." -ForegroundColor Cyan

# Git configuration
$GitConfig = (Resolve-Path (Join-Path $Dotfiles "shared/git/.gitconfig")).Path
$GitConfig = $GitConfig.Replace("\", "/")

$ExistingIncludes = @(git config --global --get-all include.path 2>$null)

if ($ExistingIncludes -notcontains $GitConfig)
{
  git config --global --add include.path $GitConfig
}

Write-Host "Git configuration installed." -ForegroundColor Green

# PowerShell profile
$ProfileScript = (Resolve-Path (Join-Path $Dotfiles "windows/powershell/Microsoft.PowerShell_profile.ps1")).Path
$ProfilePath = $PROFILE

$ProfileDir = Split-Path -Parent $ProfilePath

if (!(Test-Path $ProfileDir))
{
  New-Item -ItemType Directory -Path $ProfileDir -Force | Out-Null
}

if (!(Test-Path $ProfilePath))
{
  New-Item -ItemType File -Path $ProfilePath -Force | Out-Null
}

$Marker = "# >>> DOTFILES >>>"
$ProfileContent = Get-Content $ProfilePath -Raw

if (!$ProfileContent.Contains($Marker))
{
  $EscapedPath = $ProfileScript.Replace("'", "''")

  Add-Content -Path $ProfilePath -Encoding UTF8 -Value @"

$Marker
. '$EscapedPath'
# <<< DOTFILES <<<
"@
}

Write-Host "PowerShell profile installed." -ForegroundColor Green
Write-Host "Installation completed!" -ForegroundColor Cyan
