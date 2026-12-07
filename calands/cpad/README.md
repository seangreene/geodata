# California Protected Areas Database (CPAD)

Parks and open space owned in fee by more than 1,000 public agencies and nonprofits, maintained by GreenInfo Network. It's the standard statewide map of parks and open space.

- **Source:** https://www.calands.org (contact: cpad@calands.org)
- **Version:** CPAD 2026a, published June 2026. GreenInfo releases a new version twice a year (an "a" and a "b"), so check for a newer one before publishing.
- **Downloaded:** Dec. 7, 2026
- **License:** CC BY
- **Credit line:** CPAD 2026a, GreenInfo Network
- **Metadata:** `california-protected-areas-database-metadata.csv`, from the download page

| File (`data/`) | Contents |
|---|---|
| `cpad_2026a_release.zip` | Shapefiles for the three CPAD layers, in California Albers (EPSG:3310) |

The zip has three layers, which slice the same land differently:

- **Holdings** (`CPAD_2026a_Holdings`): individual parcels or groups of parcels with the same owner. The most detailed layer, and the biggest.
- **Units** (`CPAD_2026a_Units`): parcels grouped into named parks or preserves, split by managing agency. Usually the one to map.
- **SuperUnits** (`CPAD_2026a_SuperUnits`): units with the same name merged across agencies, e.g. one feature for a park managed by several agencies.

Read a layer straight from the zip:

```python
import geopandas as gpd
units = gpd.read_file("zip://../geodata/calands/cpad/data/cpad_2026a_release.zip!CPAD_2026a_Release/CPAD_2026a_Units.shp")
```

CPAD has a parallel dataset called the [California Conservation Easement Database](https://data.cnra.ca.gov/dataset/california-conservation-easement-database), which covers protected areas owned in fee.