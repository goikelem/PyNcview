<div align="center">

# 🌍 PyNcview

**A fast, interactive quick-look viewer for NetCDF, GRIB and Zarr data**
Built for WRF output and other weather & climate model files.

![Python](https://img.shields.io/badge/python-3.10%2B-blue)
![Platforms](https://img.shields.io/badge/platform-Linux%20%7C%20Windows-lightgrey)
![GUI](https://img.shields.io/badge/GUI-PySide6%20(Qt)-41cd52)
![Status](https://img.shields.io/badge/status-beta-orange)

</div>

<!--
Add a screenshot after your first run, then uncomment:
<p align="center"><img src="docs/screenshot.png" alt="PyNcview Pro" width="85%"></p>
-->

PyNcview Pro opens model and observation files in one click, lets you flip through time and levels, compare points, and export figures or data. There is no scripting needed to take a first look at a file.

---

## ✨ Features

- **Many formats**: NetCDF (`.nc`, `.nc4`, `.cdf`), GRIB/GRIB2 (`.grb`, `.grib`, `.grb2`, `.grib2`) and Zarr stores (`.zarr`)
- **Multiple files at once**: open several files and browse them together; drag & drop files onto the window
- **Slice any dimension**: pick the variable, choose the two dimensions to plot, and step through the others (time, level, ensemble member…)
- **Animation**: play/pause through time with a fixed colour range for steady animations
- **Smart colour scaling**: per-frame autoscale or one fixed range, plus robust 2–98 % clipping to ignore outliers
- **Ten colour palettes**: viridis, RdBu_r, BrBG, coolwarm, Spectral_r, rainbow, terrain, plasma, inferno, gray
- **Point time-series**: click the map to add locations and compare them in a multi-point time-series window
- **Shapefile overlay**: draw coastlines or administrative boundaries on top of the map (needs the `gis` extra)
- **Live cursor read-out**: hover to see x, y and the value under the pointer
- **Exports**: figure (PNG / PDF / SVG), selected data (CSV), selected variable (NetCDF), time-series of chosen points (CSV)
- **Dataset information tab**: dimensions, shapes, data types and attributes at a glance
- **Handles large files**: small files are preloaded and closed (no lingering file handles); big ones are read lazily on demand
- **Stable shutdown**: avoids the classic netCDF4 / HDF5 / Qt crash on exit

---

## 🚀 Quick start

```bash
git clone https://github.com/goikelem/PyNcview.git
cd PyNcview
sudo ./install.sh          # Linux (Windows: see below)
pyncview my_output.nc
```

Details for every platform and installation style follow.

---

## 📥 Getting the code

### Option A: clone with Git (recommended)

```bash
git clone https://github.com/goikelem/PyNcview.git
cd PyNcview
```

To get later updates:

```bash
git pull
```

> Don't have Git? Linux: `sudo apt install git` (Debian/Ubuntu) or `sudo dnf install git` (Fedora).
> Windows: install from <https://git-scm.com/download/win>.

### Option B: download a ZIP (no Git needed)

1. Open <https://github.com/goikelem/PyNcview>
2. Click the green **Code** button, then **Download ZIP**
3. Extract it, and open a terminal inside the extracted folder (named `PyNcview-main`)

Or from the command line:

**Linux**
```bash
wget https://github.com/goikelem/PyNcview/archive/refs/heads/main.zip -O PyNcview.zip
unzip PyNcview.zip
cd PyNcview-main
```

**Windows (PowerShell)**
```powershell
Invoke-WebRequest https://github.com/goikelem/PyNcview/archive/refs/heads/main.zip -OutFile PyNcview.zip
Expand-Archive PyNcview.zip -DestinationPath .
cd PyNcview-main
```

---

## 🧰 Requirements

| Requirement | Notes |
|---|---|
| **Python 3.10 or newer** (64-bit) | Linux: usually preinstalled. Windows: <https://www.python.org/downloads/> (tick *“Add python.exe to PATH”*) |
| Linux only: `python3-venv` | `sudo apt install python3-venv` on Debian/Ubuntu |
| Internet access during install | pip downloads the dependencies |
| A graphical desktop | The app is a Qt GUI |

Python packages are installed automatically: `numpy`, `xarray`, `matplotlib`, `PySide6`, `netCDF4`, `h5netcdf`, `scipy`, `zarr`, `dask`, `bottleneck`, `cftime`.

### Optional extras

| Extra | Adds | Install with |
|---|---|---|
| `grib` | GRIB/GRIB2 support (`cfgrib`, `eccodes`) | `[grib]` |
| `gis` | Shapefile overlay (`geopandas`, `shapely`, `pyproj`, `pyogrio`) | `[gis]` |
| `all` | Everything above | `[all]` |

---

## 🛠️ Installation

Choose **one** of the three methods.

### 1) System-wide, all users (recommended)

The installers create an isolated environment, so they never touch your system Python.

#### 🐧 Linux

```bash
cd PyNcview
sudo ./install.sh                 # NetCDF + Zarr
sudo EXTRAS=all ./install.sh      # + GRIB and shapefile support
```

What it does:

- creates a virtual environment in `/opt/pyncview`
- links `pyncview` and `pyncview-console` into `/usr/local/bin`
- adds **PyNcview Pro** to the application menu

Uninstall:

```bash
sudo ./install.sh --uninstall
```

Custom locations: `sudo PREFIX=/opt/tools/pyncview BINDIR=/usr/bin ./install.sh`

#### 🪟 Windows

Open **PowerShell as Administrator** (right-click → *Run as administrator*), then:

```powershell
cd PyNcview
powershell -ExecutionPolicy Bypass -File .\install.ps1
# with GRIB and shapefile support:
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Extras all
```

What it does:

- installs into `C:\Program Files\PyNcview`
- adds it to the machine-wide `PATH`
- creates an all-users **Start Menu** shortcut

Open a **new** terminal afterwards so the updated `PATH` is picked up.

Uninstall:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Uninstall
```

### 2) Just for me (no admin rights)

Works on both systems, inside the cloned folder:

```bash
python -m pip install --user .
# with extras:
python -m pip install --user ".[all]"
```

On Windows use `py -m pip install --user .` if `python` is not on your PATH.

Or install straight from GitHub without cloning:

```bash
python -m pip install --user "git+https://github.com/goikelem/PyNcview.git"
```

> On recent Linux distributions (Debian 12+, Ubuntu 23.04+, Fedora 38+) `pip install --user` into the system Python may be refused (PEP 668). Use method 1 or method 3 instead.

### 3) Virtual environment / conda (developers)

```bash
python -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install -e ".[all]"
pyncview
```

With conda:

```bash
conda create -n pyncview python=3.12
conda activate pyncview
pip install -e ".[all]"
```

`-e` (editable) means changes you make to `pyncview.py` take effect immediately.

---

## ▶️ Usage

```bash
pyncview                          # start empty, then use Open / drag & drop
pyncview wrfout_d01_2024-06-01.nc # open a file directly
pyncview a.nc b.nc c.grib2        # open several files
pyncview forecast.zarr            # open a Zarr store
python pyncview.py file.nc        # run without installing
```

### Command-line options

| Option | Description |
|---|---|
| `files...` | Data files to open |
| `--lazy` | Never preload data; keep files open and read on demand (best for very large files) |
| `--max-mb N` | Preload files whose decoded size is ≤ N MB (default `2048`) |
| `--no-fast-exit` | Skip the hard exit at shutdown (debugging only) |

On Windows, `pyncview` starts without a console window. Use **`pyncview-console`** if you want to see error messages in the terminal.

### Keyboard shortcuts

| Shortcut | Action |
|---|---|
| `Ctrl` + `→` | Next frame |
| `Ctrl` + `←` | Previous frame |
| `Ctrl` + `P` | Play / pause animation |

### Typical workflow

1. **Open** a file (button, drag & drop, or command line). **Add file** brings in more.
2. Choose the **Variable** and a **Palette** in the toolbar.
3. Use **Slice dimensions** to select the plot axes and move through time or level; press **▶ Play** to animate.
4. Untick **Autoscale frame** for a fixed colour range across all frames. This is best for animations.
5. **Click on the map** to add points, then compare their time-series in the pop-up window. **Clear points** resets them.
6. **Shapefile** overlays boundaries (requires the `gis` extra).
7. Export with **Export PNG**, **Export CSV**, or **Export NetCDF**.
8. The **Dataset information** tab shows the structure and metadata of the file.

---

## 🩺 Troubleshooting

<details>
<summary><b>Linux: <code>Could not load the Qt platform plugin "xcb"</code></b></summary>

Qt needs a few system libraries:

```bash
# Debian / Ubuntu
sudo apt install libxcb-cursor0 libxkbcommon-x11-0 libegl1 libgl1
# Fedora
sudo dnf install xcb-util-cursor libxkbcommon-x11 mesa-libEGL
```
</details>

<details>
<summary><b>Windows: <code>pyncview</code> is not recognised</b></summary>

Open a **new** terminal after installing so the updated `PATH` loads. If it still fails, use the Start Menu shortcut or run `"C:\Program Files\PyNcview\Scripts\pyncview.exe"`.
</details>

<details>
<summary><b>Windows: “running scripts is disabled on this system”</b></summary>

Always launch the installer with `-ExecutionPolicy Bypass` exactly as shown above. It only affects that single run.
</details>

<details>
<summary><b>The app does nothing when I double-click it on Windows</b></summary>

Run `pyncview-console` from a terminal to see the error message.
</details>

<details>
<summary><b>GRIB files won't open</b></summary>

GRIB needs the optional extra and the native ecCodes library:

```bash
pip install ".[grib]"
```

Inside conda, `conda install -c conda-forge eccodes cfgrib` is often the most reliable route.
</details>

<details>
<summary><b>“Shapefile unavailable: Install geopandas”</b></summary>

```bash
pip install ".[gis]"
```
</details>

<details>
<summary><b>Very large files are slow or use too much memory</b></summary>

Start with `pyncview --lazy file.nc`, or lower the preload limit, e.g. `--max-mb 512`.
</details>

<details>
<summary><b>Files on a network drive give HDF5 lock errors</b></summary>

PyNcview already sets `HDF5_USE_FILE_LOCKING=FALSE`. If you still see issues, copy the file locally.
</details>

<details>
<summary><b><code>externally-managed-environment</code> error from pip (Linux)</b></summary>

Your distribution protects the system Python. Use the system-wide installer (`sudo ./install.sh`) or a virtual environment.
</details>

---

## 📁 Project layout

```
PyNcview/
├── pyncview.py         # the application (single module)
├── pyproject.toml      # packaging, dependencies, entry points
├── install.sh          # Linux system-wide installer / uninstaller
├── install.ps1         # Windows system-wide installer / uninstaller
├── pyncview.desktop    # Linux application-menu entry
└── README.md
```

Entry points created by pip:

| Command | Behaviour |
|---|---|
| `pyncview` | Launches the GUI (no console window on Windows) |
| `pyncview-console` | Same program, keeps the console (useful for debugging) |

---

## 🤝 Contributing

Bug reports and pull requests are welcome.

1. Fork the repository and create a branch: `git checkout -b my-feature`
2. Install in editable mode: `pip install -e ".[all]"`
3. Make and test your changes
4. Open a pull request describing what you changed and why

Please include the file format, OS, and Python version when reporting a bug, and the output of `pyncview-console` if the app fails to start.

---

## 📄 License

No license file has been added yet. Until one is added, all rights are reserved by the author. To let others use and modify the code, add a `LICENSE` file (for example MIT or BSD-3-Clause) and update this section.

---

## 👤 Author

**Goitom Kelem**: <https://github.com/goikelem>

Built with [xarray](https://xarray.dev), [Matplotlib](https://matplotlib.org), [Qt for Python (PySide6)](https://doc.qt.io/qtforpython-6/), [netCDF4](https://unidata.github.io/netcdf4-python/), [cfgrib](https://github.com/ecmwf/cfgrib) and [Zarr](https://zarr.dev).
