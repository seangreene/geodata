# rivers

Rivers, lakes and river polygons from USGS **NHDPlus High Resolution**, with Strahler stream order attached, ready to map.

## Quick start

```sh
cd geodata/rivers
python rivers.py --list                   # regions I map often (regions.toml)
python rivers.py california               # streams of order 3 and up (default)
python rivers.py california --min-order 1 # every stream (several GB)
python rivers.py --hucs 1801 1802 --name sacramento   # any set of HU4s
```

Each build makes `data/<region>_order<N>plus.gpkg` plus a `.json` manifest. The manifest records the HU4s, source files, build date and any HU4 that couldn't be downloaded.

The script downloads each HU4 from USGS (about 250–750 MB zipped per HU4), builds the layers, and deletes the downloads unless you pass `--keep-downloads`. If you already have NHDPlus HR files (`.gdb` folders or `_GPKG.zip`), point it at them with `--source <folder>` and skip the download.

## What's built

| File | HU4s | Streams (order 3+) | Water bodies | River areas | Size |
|---|---|---|---|---|---|
| `california_order3plus.gpkg` | 14 | 855,484 | 149,385 | 16,507 | 739 MB |
| `upper-colorado_order3plus.gpkg` | 7 of 8 (**1408, the San Juan, missing**) | 157,834 | 78,203 | 1,947 | 172 MB |

- **California:** built Dec. 7, 2026, from the geodatabases downloaded for the NHDPlusHR map project (some HU4s date-stamped 2022).
- **Upper Colorado:** built from the 2022-04-14 GeoPackage releases. To complete it, run `python rivers.py upper-colorado` on a machine that can reach USGS.
- **Checked:** the California stream count matches the earlier per-HU4 extracts exactly.

## Layers

- **`flowlines`:** streams, rivers, canals and the paths through lakes (`ftype_name` = "Artificial Path"). Key fields:
  - `streamorde`: Strahler stream order
  - `streamcalc`: stream order along the main path only; diverted flow (canals, side channels) gets 0. **Best for maps.**
  - `streamleve`: stream level; 1 is the main stem to the ocean
  - `gnis_name`, `lengthkm`, `ftype` / `ftype_name`, `huc4`, `nhdplusid`
- **`waterbodies`:** lakes and ponds, reservoirs, swamps and marshes, playas, ice masses, estuaries.
- **`areas`:** polygons for wide river channels (`ftype` 460, Stream/River) and other NHDArea features, such as washes and dams.

All layers are in **EPSG:4269 (NAD83)**, as USGS distributes them, with Z and M values dropped.

Only flowlines are filtered, using `streamorde` so nothing a map might want is lost; filter on `streamcalc` afterward. Flowlines missing from the stream-order table (for example, coastline) are dropped.

## Regions

HU4s cover drainage basins, not states, so `california` spills into Nevada, Oregon, Arizona and Mexico. HU4 1710 (Oregon–Washington coast) touches California only at the Smith River, but it's the largest region at 29% of the streams. Clip to `../boundaries/california/california.geojson` when a map needs the state line. Add regions in `regions.toml`.

## Common recipes

The stream-order breaks used in the California and Colorado river maps:

```python
import geopandas as gpd
rivers = gpd.read_file("../geodata/rivers/data/california_order3plus.gpkg", layer="flowlines",
                       where="streamcalc >= 6")             # filtering on read is fast; see note on canals
big    = rivers[rivers.streamcalc >= 9]                    # Sacramento, San Joaquin, Feather, Klamath, Colorado...
medium = rivers[rivers.streamcalc == 8]                    # Eel, Pit, Merced, Kings, Mokelumne...
small  = rivers[rivers.streamcalc.between(6, 7)]
named  = rivers[rivers.gnis_name.notna()].dissolve(by=["gnis_name", "streamcalc"]).reset_index()
lakes  = gpd.read_file("../geodata/rivers/data/california_order3plus.gpkg", layer="waterbodies",
                       where="ftype IN (390, 436) AND gnis_name IS NOT NULL")
```

**Use `streamcalc` rather than `streamorde` for maps.** Canals and diversion channels inherit the full stream order of the river they draw from, so filtering on `streamorde >= 9` brings in the All American Canal, the Colorado River Aqueduct, the Central Arizona Project and Delta sloughs. Filtering on feature type doesn't fix it, because parts of canals are coded as river or artificial path. `streamcalc` is computed only along the main path, so diverted water gets 0 and `streamcalc >= 9` returns only the big natural rivers. (Checked on the California build: 11 river names at 9+ versus 40 with `streamorde`.) The California and Colorado map projects used `streamorde`.

In QGIS, drag the `.gpkg` in and pick a layer. Filter with, for example, `"streamcalc" >= 6`.

## Source

U.S. Geological Survey, NHDPlus High Resolution, by HU4 ("VPU"):
https://prd-tnm.s3.amazonaws.com/index.html?prefix=StagedProducts/Hydrography/NHDPlusHR/VPU/Current/GPKG/
User guide: https://www.usgs.gov/national-hydrography/nhdplus-high-resolution

Replaces the R scripts in `NHDPlusHR map` (nhdplusTools) and the Python scripts in `colorado-rivers`.

Based on [Josh Banta's R tutorial on YouTube](https://www.youtube.com/watch?v=9kw9HHLP3Xc&ab_channel=JoshBanta). See the example [code](rivers/retreive and join NHDPlus Flowline and Waterbody data example code toy 6-16-22.R).