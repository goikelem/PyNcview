# PyNcview Pro

Interactive NetCDF / GRIB / Zarr quick-look viewer (PySide6 + Matplotlib + xarray).

## System-wide install

**Linux** (installs to `/opt/pyncview`, command `pyncview`, menu entry):

    sudo ./install.sh                 # NetCDF + Zarr
    sudo EXTRAS=all ./install.sh      # + GRIB and shapefile support
    sudo ./install.sh --uninstall

**Windows** (installs to `C:\Program Files\PyNcview`, Start Menu shortcut, added to PATH).
Run in an *Administrator* PowerShell:

    powershell -ExecutionPolicy Bypass -File .\install.ps1
    powershell -ExecutionPolicy Bypass -File .\install.ps1 -Extras all
    powershell -ExecutionPolicy Bypass -File .\install.ps1 -Uninstall

## Usage

    pyncview [--lazy] [--max-mb N] [file.nc ...]
