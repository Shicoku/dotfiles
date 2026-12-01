
$ErrorActionPreference = "Stop"

$Dotfiles = Split-Path -Parent $PSScriptRoot

Write-Host "Installing dotfiles for Windows..." -ForegroundColor Cyan

# ----------------------------------------
# Git configuration
# ----------------------------------------

$GitConfig = (Resolve-Path (Join-Path $Dotfiles "shared/git/.gitconfig")).Path
$GitConfig = $GitConfig.Replace("\", "/")

$ExistingIncludes = @(git config --global --get-all include.path 2>$null)

if ($LASTEXITCODE -ne 0)
{
  $ExistingIncludes = @()
}

if ($ExistingIncludes -notcontains $GitConfig)
{
  git config --global --add include.path $GitConfig
}

Write-Host "Git configuration installed." -ForegroundColor Green

# ----------------------------------------
# PowerShell profile
# ----------------------------------------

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
$ProfileContent = Get-Content $ProfilePath -Raw -ErrorAction SilentlyContinue

if ($null -eq $ProfileContent)
{
  $ProfileContent = ""
}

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

# ----------------------------------------
# Zed configuration
# ----------------------------------------

$ZedDir = Join-Path $env:APPDATA "Zed"
$ZedSource = Join-Path $Dotfiles "editors/zed"
$ZedBackup = Join-Path $HOME ".dotfiles-backup/zed"

New-Item -ItemType Directory -Path $ZedDir -Force | Out-Null

function Install-ZedConfig
{
  param(
    [Parameter(Mandatory)]
    [string]$Name
  )

  $Source = Join-Path $ZedSource $Name
  $Target = Join-Path $ZedDir $Name

  if (!(Test-Path $Source))
  {
    Write-Host "Skipped: $Name (source not found)" -ForegroundColor DarkGray
    return
  }

  $Source = (Resolve-Path $Source).Path

  if (Test-Path $Target)
  {
    $Item = Get-Item $Target -Force

    if ($Item.LinkType -eq "SymbolicLink")
    {
      $CurrentTarget = [System.IO.Path]::GetFullPath($Item.Target)
      $ExpectedTarget = [System.IO.Path]::GetFullPath($Source)

      if ($CurrentTarget -eq $ExpectedTarget)
      {
        Write-Host "$Name already linked." -ForegroundColor DarkGray
        return
      }
    }

    New-Item -ItemType Directory -Path $ZedBackup -Force | Out-Null

    $Timestamp = Get-Date -Format "yyyyMMddHHmmssffff"
    $Backup = Join-Path $ZedBackup "$Name.$Timestamp"

    Move-Item -LiteralPath $Target -Destination $Backup

    Write-Host "Backup created: $Backup" -ForegroundColor Yellow
  }

  New-Item -ItemType SymbolicLink -Path $Target -Target $Source | Out-Null

  Write-Host "$Name linked." -ForegroundColor Green
}

Install-ZedConfig "settings.json"
Install-ZedConfig "keymap.json"

# ----------------------------------------
# Complete
# ----------------------------------------

Write-Host "Installation completed!" -ForegroundColor Cyan
