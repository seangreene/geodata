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

## Conventions

- **Downloads stay as they came.** Each dataset is stored in the format it was downloaded in.
- **Anything derived is labeled and reproducible.** The one exception so far is the NLCD California clips, which `scripts/` can rebuild from the national files.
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
