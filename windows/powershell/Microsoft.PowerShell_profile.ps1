# ni compatibility
Remove-Item Alias:ni -Force -ErrorAction Ignore

# Navigation
function ..
{ Set-Location ..
}
function ...
{ Set-Location ../..
}

# Listing
function ll
{ Get-ChildItem
}
function la
{ Get-ChildItem -Force
}

# Git shortcuts
function gs
{ git status -sb
}
function gl
{ git log --oneline --graph --decorate -15
}
function gp
{ git push
}
function gpl
{ git pull
}

# Utilities
function croot
{
  $root = git rev-parse --show-toplevel
  if ($LASTEXITCODE -eq 0)
  {
    Set-Location $root
  }
}

# Oh My Posh
$ompConfig = Join-Path (Split-Path -Parent (Split-Path -Parent $PSScriptRoot)) "custom.omp.json"
oh-my-posh init pwsh --config $ompConfig | Invoke-Expression
