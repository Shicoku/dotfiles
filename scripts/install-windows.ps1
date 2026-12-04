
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
# Shared configuration installer
# ----------------------------------------

$BackupRoot = Join-Path $HOME ".dotfiles-backup"

function Install-Config
{
  param(
    [Parameter(Mandatory)]
    [string]$Source,

    [Parameter(Mandatory)]
    [string]$Target,

    [Parameter(Mandatory)]
    [string]$Name
  )

  if (!(Test-Path $Source))
  {
    Write-Host "Skipped: $Name (source not found)" -ForegroundColor DarkGray
    return
  }

  $Source = (Resolve-Path $Source).Path
  $TargetDir = Split-Path -Parent $Target

  if (!(Test-Path $TargetDir))
  {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
  }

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

    $BackupDir = Join-Path $BackupRoot $Name
    New-Item -ItemType Directory -Path $BackupDir -Force | Out-Null

    $Timestamp = Get-Date -Format "yyyyMMddHHmmssffff"
    $Backup = Join-Path $BackupDir "$Timestamp"

    Move-Item -LiteralPath $Target -Destination $Backup

    Write-Host "Backup created: $Backup" -ForegroundColor Yellow
  }

  New-Item -ItemType SymbolicLink -Path $Target -Target $Source | Out-Null

  Write-Host "$Name linked." -ForegroundColor Green
}


# ----------------------------------------
# Nerd Font
# ----------------------------------------

$FontName = "JetBrainsMono"

# Oh My Posh の確認
$OhMyPosh = Get-Command oh-my-posh -ErrorAction SilentlyContinue

if (!$OhMyPosh)
{
  throw "Oh My Posh is not installed. Please install it first."
}

# フォントのインストール状況を確認
$FontRegistryPaths = @(
  "HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts",
  "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts"
)

$FontInstalled = $false

foreach ($RegistryPath in $FontRegistryPaths)
{
  if (Test-Path $RegistryPath)
  {
    $FontNames = (Get-ItemProperty $RegistryPath).PSObject.Properties.Name

    if ($FontNames -match "JetBrainsMono")
    {
      $FontInstalled = $true
      break
    }
  }
}

if ($FontInstalled)
{
  Write-Host "JetBrainsMono Nerd Font already installed." -ForegroundColor DarkGray
} else
{
  Write-Host "Installing JetBrainsMono Nerd Font..." -ForegroundColor Cyan

  & $OhMyPosh.Source font install $FontName

  if ($LASTEXITCODE -ne 0)
  {
    throw "Failed to install JetBrainsMono Nerd Font."
  }

  Write-Host "JetBrainsMono Nerd Font installed." -ForegroundColor Green
}


# ----------------------------------------
# Zed configuration
# ----------------------------------------

$ZedDir = Join-Path $env:APPDATA "Zed"
$ZedSource = Join-Path $Dotfiles "editors/zed"

Install-Config `
  -Source (Join-Path $ZedSource "settings.json") `
  -Target (Join-Path $ZedDir "settings.json") `
  -Name "zed/settings.json"

# ----------------------------------------
# Windows Terminal configuration
# ----------------------------------------

$WindowsTerminalSource = Join-Path $Dotfiles "windows/windows-terminal/settings.json"

$WindowsTerminalTarget = Join-Path $env:LOCALAPPDATA `
  "Packages/Microsoft.WindowsTerminal_8wekyb3d8bbwe/LocalState/settings.json"

Install-Config `
  -Source $WindowsTerminalSource `
  -Target $WindowsTerminalTarget `
  -Name "windows-terminal/settings.json"

# ----------------------------------------
# Complete
# ----------------------------------------

Write-Host "Installation completed!" -ForegroundColor Cyan
