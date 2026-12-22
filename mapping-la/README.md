# Mapping L.A. neighborhoods and regions

The Los Angeles Times' standard neighborhood and region boundaries (version 6) for Los Angeles County, plus the Orange County neighborhoods in the same set. These are the definitions behind "nsa" (neighborhood) and "rsa" (region) in Times analyses.

- **Source:** Los Angeles Times Mapping L.A., boundary set `la-county-neighborhoods-v6` from the Times boundaries API (`/1.0/boundary-set/la-county-neighborhoods-v6/`)
- **Copied from:** `lizard-data/geo/` on Dec. 9, 2026, where it had been saved in April 2024
- **CRS:** WGS84

| File (`data/`) | Contents |
|---|---|
| `la-county-neighborhoods-v6.geojson` | 318 neighborhoods, as downloaded: 270 in Los Angeles County and 48 in Orange County. Each one's `metadata` field holds its `region`, `county`, `type` (standalone city, segment of a city or unincorporated area) and parent `city` |
| `la-county-regions-v6.geojson` | **Derived.** The 19 regions, made by merging the neighborhoods with `scripts/make_mapping_la_regions.py`. Fields: `name`, `slug`, `county`, `neighborhoods` (count) |

## Regions

**Los Angeles County (16):** Angeles Forest, Antelope Valley, Central L.A., Eastside, Harbor, Northeast L.A., Northwest County, Pomona Valley, San Fernando Valley, San Gabriel Valley, Santa Monica Mountains, South Bay, South L.A., Southeast, Verdugos, Westside

**Orange County (3):** Beach Cities, North County, South County

Filter on `county` when you only want L.A. County.

## Quirks

- **Hairline gaps between neighborhoods.** Merging them left about 950 tiny holes in the regions. The script fills holes smaller than 1 hectare. Five larger holes remain.
- **Some overlaps.** A few neighborhoods overlap their neighbors, about 1.3 square km in all. The largest is Ronald W. Caspers Wilderness Park and Rancho Santa Margarita in Orange County. As a result, some regions overlap slightly too.

To match points to neighborhoods or regions:

```python
import geopandas as gpd
hoods = gpd.read_file("../geodata/mapping-la/data/la-county-neighborhoods-v6.geojson")
regions = gpd.read_file("../geodata/mapping-la/data/la-county-regions-v6.geojson")
```
