# geodata

Reference geodata I use across projects, kept in one place so each project doesn't carry its own copy.

The repo holds the documentation and scripts. The data files themselves sit in each dataset's `data/` folder, which git ignores. Each dataset's README says where the files came from, so anything here can be downloaded again.

## Contents

| Folder | Dataset | Size |
|---|---|---|
| `nlcd/annual-land-cover/` | Annual NLCD land cover, Collection 1.1, clipped to California (2013, 2022, 2023, 2024) | ~220 MB |
| `calfire/fveg/` | CAL FIRE FRAP vegetation map, FVEG (CDFW BIOS ds1327) | ~1 GB |
| `calfire/fire-perimeters/` | CAL FIRE FRAP historical fire perimeters, fire23_1 | ~55 MB |
| `vtm/wieslander/` | Wieslander Vegetation Type Map, digitized statewide edition | ~210 MB |
| `usfs/frid/` | USFS Region 5 Fire Return Interval Departure, South Coast, 2022 | ~76 MB |
| `epa/ecoregions-l4/` | EPA Level IV ecoregions | ~67 MB |
| `rivers/` | **NHDPlus HR rivers, lakes and river areas with stream order**, built by `rivers/rivers.py` for California and the Upper Colorado (see `rivers/README.md`) | ~910 MB |
| `faults/` | USGS Quaternary faults (2020), SCEC Community Fault Model 7.0, USGS 2023 hazard-model fault sources | ~147 MB |
| `boundaries/california/` | Statewide California outline used for clipping (committed) | <1 MB |
| `mapping-la/` | L.A. Times Mapping L.A. neighborhoods (v6) and the 19 regions made from them | ~2 MB |
| `boundaries/cities/` | Two California city layers of unrecorded origin | ~28 MB |
| `calfire/county-boundaries/` | CAL FIRE county boundaries with islands, cnty19_1 | ~9 MB |
| `calands/cpad/` | California Protected Areas Database, 2026a | ~180 MB |
| `usfs/recreation-sites/` | USFS Region 5 recreation sites | ~11 MB |
| `census/tiger/` | TIGER/Line counties, states, coastline, CA places, county subdivisions and roads | ~140 MB |
| `naturalearth/` | Natural Earth 1:10m coastline, land and ocean | ~9 MB |
| `usgs/tran/` | USGS National Transportation Dataset, California | ~880 MB |
| `cartography/` | **Hand-cleaned linework for maps** (borders without coastlines, single freeways). Committed, since it can't be re-downloaded | ~42 MB |

## Conventions

- **Downloads stay as they came.** Each dataset is stored in the format it was downloaded in.
- **Anything derived is labeled.** The NLCD California clips can be rebuilt with `scripts/`. Hand-made linework lives in `cartography/` and is committed to git.
- **Every dataset has a README** with the source, version, download date and anything odd about it.
- **Project-specific derivatives stay in their projects.** That covers study-area clips, reprojections and joins. Store them compressed, e.g. `gdal_translate -co COMPRESS=DEFLATE -co TILED=YES`. Uncompressed land-cover rasters run 30 to 100 times bigger than they need to be.

## Using it from a project

Every project lives next to this one in `projects/`, so use a relative path:

```python
from pathlib import Path
GEODATA = Path("../geodata")  # adjust for notebooks in subfolders
nlcd_2023 = GEODATA / "nlcd/annual-land-cover/data/california/nlcd_lndcov_2023_c1v1_california.tif"
```

Rasterio, GeoPandas and GDAL can read zipped downloads directly, e.g. `zip://path/to/file.zip!layer.gdb`, so there's no need to unzip them.

## Setup

```sh
pipenv install
```
