<#
.SYNOPSIS  System-wide installer for PyNcview Pro (Windows). Run from an Administrator PowerShell.
.EXAMPLE   powershell -ExecutionPolicy Bypass -File .\install.ps1
.EXAMPLE   powershell -ExecutionPolicy Bypass -File .\install.ps1 -Extras all
.EXAMPLE   powershell -ExecutionPolicy Bypass -File .\install.ps1 -Uninstall
#>
param(
    [string]$Prefix = (Join-Path $env:ProgramFiles "PyNcview"),
    [ValidateSet("", "grib", "gis", "all")][string]$Extras = "",
    [switch]$Uninstall
)
$ErrorActionPreference = "Stop"

$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
         ).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) { throw "Run this script from an elevated (Administrator) PowerShell." }

$scripts  = Join-Path $Prefix "Scripts"
$startDir = Join-Path $env:ProgramData "Microsoft\Windows\Start Menu\Programs"
$lnk      = Join-Path $startDir "PyNcview Pro.lnk"

function Remove-FromMachinePath($dir) {
    $p = [Environment]::GetEnvironmentVariable("Path", "Machine") -split ";" |
         Where-Object { $_ -and ($_.TrimEnd("\") -ne $dir.TrimEnd("\")) }
    [Environment]::SetEnvironmentVariable("Path", ($p -join ";"), "Machine")
}

if ($Uninstall) {
    Remove-FromMachinePath $scripts
    Remove-Item $lnk -Force -ErrorAction SilentlyContinue
    Remove-Item $Prefix -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "PyNcview removed."
    return
}

# Locate Python >= 3.10 (prefer the py launcher).
$py = $null
foreach ($c in @(@("py", "-3"), @("python"))) {
    if (Get-Command $c[0] -ErrorAction SilentlyContinue) {
        $exe = $c[0]; $pre = @($c | Select-Object -Skip 1)
        & $exe @pre -c "import sys; sys.exit(0 if sys.version_info >= (3,10) else 1)" 2>$null
        if ($LASTEXITCODE -eq 0) { $py = @{ Exe = $exe; Pre = $pre }; break }
    }
}
if (-not $py) { throw "Python >= 3.10 not found. Install it from https://www.python.org/downloads/ (64-bit)." }

Write-Host "Creating virtual environment in $Prefix ..."
& $py.Exe @($py.Pre) -m venv $Prefix
$vpy = Join-Path $Prefix "Scripts\python.exe"
& $vpy -m pip install --upgrade pip wheel

$target = $PSScriptRoot
if ($Extras) { $target = "$PSScriptRoot[$Extras]" }
Write-Host "Installing PyNcview $(if ($Extras) { "(extras: $Extras)" }) ..."
& $vpy -m pip install $target
if ($LASTEXITCODE -ne 0) { throw "pip install failed." }

# Machine-wide PATH so 'pyncview' / 'pyncview-console' work in any new terminal.
$mp = [Environment]::GetEnvironmentVariable("Path", "Machine") -split ";"
if ($mp -notcontains $scripts) {
    [Environment]::SetEnvironmentVariable("Path", (($mp + $scripts) -join ";"), "Machine")
}

# All-users Start Menu shortcut (GUI launcher, no console window).
$ws = New-Object -ComObject WScript.Shell
$sc = $ws.CreateShortcut($lnk)
$sc.TargetPath = Join-Path $scripts "pyncview.exe"
$sc.WorkingDirectory = $env:USERPROFILE
$sc.Description = "NetCDF / GRIB / Zarr viewer"
$sc.Save()

Write-Host "`nInstalled. Open a NEW terminal and run:  pyncview file.nc"
Write-Host "(or use the Start Menu entry 'PyNcview Pro'; 'pyncview-console' keeps a console for debugging)."
