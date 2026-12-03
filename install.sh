#!/usr/bin/env bash
# System-wide installer for PyNcview Pro (Linux).
#   sudo ./install.sh                 install (NetCDF + Zarr)
#   sudo EXTRAS=all ./install.sh      also GRIB + shapefile support (grib, gis, all)
#   sudo ./install.sh --uninstall     remove
# Overridable: PREFIX (default /opt/pyncview), PYTHON (default python3), BINDIR (default /usr/local/bin)
set -euo pipefail

PREFIX="${PREFIX:-/opt/pyncview}"
BINDIR="${BINDIR:-/usr/local/bin}"
PYTHON="${PYTHON:-python3}"
EXTRAS="${EXTRAS:-}"
APPS_DIR="${APPS_DIR:-/usr/share/applications}"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ "$(id -u)" -ne 0 ]; then
    echo "Re-running with sudo..."
    exec sudo -E bash "$0" "$@"
fi

if [ "${1:-}" = "--uninstall" ]; then
    rm -f "$BINDIR/pyncview" "$BINDIR/pyncview-console" "$APPS_DIR/pyncview.desktop"
    rm -rf "$PREFIX"
    command -v update-desktop-database >/dev/null && update-desktop-database "$APPS_DIR" || true
    echo "PyNcview removed."
    exit 0
fi

command -v "$PYTHON" >/dev/null || { echo "ERROR: $PYTHON not found. Install Python >= 3.10."; exit 1; }
"$PYTHON" -c 'import sys; sys.exit(0 if sys.version_info >= (3,10) else 1)' \
    || { echo "ERROR: Python >= 3.10 required."; exit 1; }
"$PYTHON" -c 'import venv, ensurepip' 2>/dev/null \
    || { echo "ERROR: venv module missing. On Debian/Ubuntu: apt install python3-venv"; exit 1; }

echo "Creating virtual environment in $PREFIX ..."
"$PYTHON" -m venv "$PREFIX"
"$PREFIX/bin/python" -m pip install --upgrade pip wheel

target="$SRC"
[ -n "$EXTRAS" ] && target="$SRC[$EXTRAS]"
echo "Installing PyNcview ${EXTRAS:+(extras: $EXTRAS)} ..."
"$PREFIX/bin/python" -m pip install "$target"

ln -sf "$PREFIX/bin/pyncview" "$BINDIR/pyncview"
ln -sf "$PREFIX/bin/pyncview-console" "$BINDIR/pyncview-console"

install -Dm644 "$SRC/pyncview.desktop" "$APPS_DIR/pyncview.desktop"
command -v update-desktop-database >/dev/null && update-desktop-database "$APPS_DIR" || true

cat <<MSG

Installed. Run:  pyncview [file.nc]
If Qt fails with "could not load the Qt platform plugin xcb", install:
  Debian/Ubuntu: sudo apt install libxcb-cursor0 libxkbcommon-x11-0 libegl1 libgl1
  Fedora:        sudo dnf install xcb-util-cursor libxkbcommon-x11 mesa-libEGL
MSG
