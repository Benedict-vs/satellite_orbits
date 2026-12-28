# 3D Satellite Viewer (Streamlit)

Interactive 3D visualization of satellites and their orbits around Earth. The app downloads Two-Line Element (TLE) / OMM data from CelesTrak, propagates satellite positions with Skyfield, and renders an Earth + orbit scene using Plotly.

![ISS trajectory over 24 hours around a textured Earth, in the Earth-fixed frame](media/hero_iss_24h.png)

*24 hours of the ISS in the Earth-fixed frame: the Earth's rotation shifts each pass westward.*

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

![The app showing the ISS orbit, configuration sidebar and live info box](media/app_screenshot.png)

### Same orbit, two reference frames

![BeiDou-3 IGSO-1 over 24 hours: a figure-8 in ECEF, a closed inclined orbit in ECI](media/ecef_vs_eci.png)

An inclined geosynchronous satellite (BeiDou-3 IGSO-1) traces a figure-8 in the Earth-fixed frame, but a near-circular inclined orbit in the inertial frame.

*The first and last images are styled renders made with the app's own Earth mesh and propagation code.*

## Requirements

- Python **3.14+**
- Dependencies: NumPy, Plotly, Skyfield, Streamlit, Pillow (for Earth texture loading)

## Installation

From the repo root:

```bash
uv sync        # creates .venv with pinned deps from uv.lock
```

Without [uv](https://docs.astral.sh/uv/): create a venv and
`pip install numpy pillow plotly skyfield streamlit`.

## Run the app

```bash
uv run streamlit run src/app.py
```

Then open the Streamlit URL shown in your terminal.

## One-click launch on macOS

Double-click:

`Launch Satellite Viewer.command`

## Data source & caching

TLE/OMM data is fetched from CelesTrak’s GP endpoint (`gp.php`) and cached locally. By default, the file is refreshed when older than ~7 days.

Downloaded/cached files are stored under:

- `/data/sats`

## Project structure

- `src/app.py`  
  Streamlit UI: choose query type, satellite, time window, coordinate system, and display live info.

- `src/get_orbit.py`  
  Fetches and loads satellite orbital elements from CelesTrak and provides helpers to compute satellite position in ECEF (ITRS) and ECI (GCRS-like) frames.

- `src/visualization.py`  
  Plotly rendering utilities: Earth mesh (optionally textured), orbit trace, and current position marker.

- `data/`  
  Used to store satellite data and earth texture

- `media/`  
  Images used in this README

## Notes

- The Earth texture is loaded from `data/bluemarble-2048.png` by default. If you change the texture, keep licensing/attribution in mind.
- “Dev option: local_only” runs without downloading updated TLEs (uses local cached files only).

## Roadmap

- Show multiple satellites simultaneously (color-coded)
- Add a legend / satellite metadata panel
- Compute and visualize visibility footprint / ground track
- Add a 2D map view for a user-selected ground location
