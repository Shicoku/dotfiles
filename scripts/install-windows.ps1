
$ErrorActionPreference = "Stop"

$Dotfiles = Split-Path -Parent $PSScriptRoot
$BackupRoot = Join-Path $HOME ".dotfiles-backup"

Write-Host "Installing dotfiles for Windows..." -ForegroundColor Cyan


# ----------------------------------------
# PATH utility
# ----------------------------------------

function Update-SessionPath
{
  $MachinePath = [Environment]::GetEnvironmentVariable("Path", "Machine")
  $UserPath = [Environment]::GetEnvironmentVariable("Path", "User")

  $env:PATH = "$MachinePath;$UserPath"
}


# ----------------------------------------
# WinGet installation
# ----------------------------------------

$Winget = Get-Command winget -ErrorAction SilentlyContinue

if (!$Winget)
{
  throw "winget is not installed. Please install App Installer first."
}

function Install-WingetPackage
{
  param(
    [Parameter(Mandatory)]
    [string]$Id,

    [Parameter(Mandatory)]
    [string]$Command
  )

  if (Get-Command $Command -ErrorAction SilentlyContinue)
  {
    Write-Host "$Id already installed." -ForegroundColor DarkGray
    return
  }

  Write-Host "Installing $Id..." -ForegroundColor Cyan

  & winget install `
    --id $Id `
    --exact `
    --source winget `
    --accept-package-agreements `
    --accept-source-agreements `
    --silent

  if ($LASTEXITCODE -ne 0)
  {
    throw "Failed to install $Id."
  }

  Update-SessionPath

  if (!(Get-Command $Command -ErrorAction SilentlyContinue))
  {
    Write-Host "Warning: $Command was installed but is not available in this session." -ForegroundColor Yellow
  }

  Write-Host "$Id installed." -ForegroundColor Green
}

# PowerShell 7
Install-WingetPackage `
  -Id "Microsoft.PowerShell" `
  -Command "pwsh"

# Oh My Posh
Install-WingetPackage `
  -Id "JanDeDobbeleer.OhMyPosh" `
  -Command "oh-my-posh"


# ----------------------------------------
# Scoop installation
# ----------------------------------------

if (!(Get-Command scoop -ErrorAction SilentlyContinue))
{
  Write-Host "Installing Scoop..." -ForegroundColor Cyan

  Set-ExecutionPolicy `
    -ExecutionPolicy RemoteSigned `
    -Scope CurrentUser `
    -Force

  irm get.scoop.sh | iex

  Update-SessionPath

  if (!(Get-Command scoop -ErrorAction SilentlyContinue))
  {
    throw "Failed to install Scoop."
  }

  Write-Host "Scoop installed." -ForegroundColor Green
} else
{
  Write-Host "Scoop already installed." -ForegroundColor DarkGray
}

function Install-ScoopPackage
{
  param(
    [Parameter(Mandatory)]
    [string]$Name,

    [Parameter(Mandatory)]
    [string]$Command
  )

  if (Get-Command $Command -ErrorAction SilentlyContinue)
  {
    Write-Host "$Name already installed." -ForegroundColor DarkGray
    return
  }

  Write-Host "Installing $Name..." -ForegroundColor Cyan

  & scoop install $Name

  Update-SessionPath

  if (!(Get-Command $Command -ErrorAction SilentlyContinue))
  {
    throw "Failed to install $Name."
  }

  Write-Host "$Name installed." -ForegroundColor Green
}

# Silicon
Install-ScoopPackage `
  -Name "silicon" `
  -Command "silicon"


# ----------------------------------------
# Git configuration
# ----------------------------------------

if (!(Get-Command git -ErrorAction SilentlyContinue))
{
  throw "Git is not installed. Please install Git first."
}

$GitConfig = Join-Path $Dotfiles "shared/git/.gitconfig"

if (Test-Path $GitConfig)
{
  $GitConfig = (Resolve-Path $GitConfig).Path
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
} else
{
  Write-Host "Skipped: Git configuration not found." -ForegroundColor DarkGray
}


# ----------------------------------------
# PowerShell 7 profile
# ----------------------------------------

$ProfileScript = Join-Path $Dotfiles "windows/powershell/Microsoft.PowerShell_profile.ps1"

if (!(Test-Path $ProfileScript))
{
  throw "PowerShell profile not found: $ProfileScript"
}

$ProfileScript = (Resolve-Path $ProfileScript).Path

# PowerShell 7のプロファイルを指定
$Documents = [Environment]::GetFolderPath("MyDocuments")
$ProfilePath = Join-Path $Documents "PowerShell/Microsoft.PowerShell_profile.ps1"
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

Write-Host "PowerShell 7 profile installed." -ForegroundColor Green


# ----------------------------------------
# Nerd Font
# ----------------------------------------

$FontRegistryPaths = @(
  "HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts",
  "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts"
)

$FontInstalled = $false

foreach ($RegistryPath in $FontRegistryPaths)
{
  if (Test-Path $RegistryPath)
  {
    $FontProperties = (Get-ItemProperty $RegistryPath).PSObject.Properties

    foreach ($Property in $FontProperties)
    {
      if ($Property.Name -match "JetBrainsMono.*(Nerd Font|NFM)")
      {
        $FontInstalled = $true
        break
      }
    }
  }

  if ($FontInstalled)
  {
    break
  }
}

if ($FontInstalled)
{
  Write-Host "JetBrainsMono Nerd Font already installed." -ForegroundColor DarkGray
} else
{
  Write-Host "Installing JetBrainsMono Nerd Font..." -ForegroundColor Cyan

  & oh-my-posh font install JetBrainsMono

  if ($LASTEXITCODE -ne 0)
  {
    throw "Failed to install JetBrainsMono Nerd Font."
  }

  Write-Host "JetBrainsMono Nerd Font installed." -ForegroundColor Green
}


# ----------------------------------------
# Shared configuration installer
# ----------------------------------------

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

  # 壊れたシンボリックリンクも検出する
  $TargetItem = Get-Item -LiteralPath $Target -Force -ErrorAction SilentlyContinue

  if ($TargetItem)
  {
    if ($TargetItem.LinkType -eq "SymbolicLink")
    {
      $CurrentTarget = [System.IO.Path]::GetFullPath($TargetItem.Target)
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
    $Backup = Join-Path $BackupDir $Timestamp

    Move-Item -LiteralPath $Target -Destination $Backup

    Write-Host "Backup created: $Backup" -ForegroundColor Yellow
  }

  New-Item -ItemType SymbolicLink -Path $Target -Target $Source | Out-Null

  Write-Host "$Name linked." -ForegroundColor Green
}


# ----------------------------------------
# Silicon configuration
# ----------------------------------------

$SiliconSource = Join-Path $Dotfiles "shared/silicon/config"
$SiliconTarget = & silicon --config-file

if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($SiliconTarget))
{
  throw "Failed to locate Silicon configuration file."
}

$SiliconTarget = $SiliconTarget.Trim()

Install-Config `
  -Source $SiliconSource `
  -Target $SiliconTarget `
  -Name "silicon/config"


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

Write-Host ""
Write-Host "Installation completed!" -ForegroundColor Cyan
Write-Host "Restart Windows Terminal and launch PowerShell 7." -ForegroundColor Yellow
