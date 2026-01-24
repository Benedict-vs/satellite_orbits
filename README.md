# 3D Satellite Viewer (Streamlit)

Interactive 3D visualization of satellites and their orbits around Earth. The app downloads Two-Line Element (TLE) / OMM data from CelesTrak, propagates satellite positions with Skyfield, and renders an Earth + orbit scene using Plotly.

## Demo

Add a screenshot/GIF here (recommended):

- `docs/screenshot.png`

## Features

- Browse satellites from CelesTrak by:
  - **GROUP** (e.g., Starlink, OneWeb, GNSS, weather, stations, etc.)
  - **CATNR** (NORAD catalog number)
  - **INTDES** (international designator)
  - **NAME**
  - **SPECIAL**
- Plot the satellite trajectory over a configurable **future time window** (up to 48 hours).
- Switch between coordinate systems:
  - **ECEF / Earth-fixed (ITRS)**
  - **ECI / Earth-centered inertial (GCRS-like)**
- Live “info box” displaying subpoint (WGS84) and altitude, plus a live-updating marker for current position.

## Requirements

- Python **3.10+**
- Dependencies: NumPy, Plotly, Skyfield, Streamlit, Pillow (for Earth texture loading)

## Installation

From the repo root:

```bash
python3 -m venv .venv
# macOS/Linux:
source .venv/bin/activate
# Windows:
# .venv\Scripts\activate

pip install -r requirements.txt
```

## Run the app

```bash
streamlit run satellite_viewer/app.py
```

Then open the Streamlit URL shown in your terminal.

## Data source & caching

TLE/OMM data is fetched from CelesTrak’s GP endpoint (`gp.php`) and cached locally. By default, the file is refreshed when older than ~7 days.

Downloaded/cached files are stored under:

- `satellite_viewer/data/`

## Project structure

- `satellite_viewer/app.py`  
  Streamlit UI: choose query type, satellite, time window, coordinate system, and display live info.

- `satellite_viewer/get_orbit.py`  
  Fetches and loads satellite orbital elements from CelesTrak and provides helpers to compute satellite position in ECEF (ITRS) and ECI (GCRS-like) frames.

- `satellite_viewer/visualization.py`  
  Plotly rendering utilities: Earth mesh (optionally textured), orbit trace, and current position marker.

## Notes

- The Earth texture is loaded from `satellite_viewer/bluemarble-2048.png` by default. If you change the texture, keep licensing/attribution in mind.
- “Dev option: local_only” runs without downloading updated TLEs (uses local cached files only).

## Roadmap

- Show multiple satellites simultaneously (color-coded)
- Add a legend / satellite metadata panel
- Compute and visualize visibility footprint / ground track
- Add a 2D map view for a user-selected ground location
