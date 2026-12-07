# Census TIGER/Line shapefiles

Unmodified TIGER/Line downloads.

- **Source:** https://www.census.gov/geographies/mapping-files/time-series/geo/tiger-line-file.html (direct downloads under https://www2.census.gov/geo/tiger/)
- **Downloaded:** copied from `graphics/tiger/` on Dec. 7, 2026; original download dates not recorded

| File (`data/`) | Contents |
|---|---|
| `tl_2024_us_county.zip` | U.S. counties, 2024 |
| `tl_2023_us_state.zip` | U.S. states, 2023 |
| `tl_2023_us_coastline.zip` | U.S. coastline, 2023 |
| `tl_2023_06_cousub.zip` | California county subdivisions, 2023 |
| `tl_2023_06_place.zip` | California places (cities and CDPs), 2023 |
| `tl_2023_06_prisecroads.zip` | California primary and secondary roads, 2023 |

TIGER/Line files are full-resolution and follow the shoreline into the water. For lighter, map-ready county shapes, use the Census cartographic boundary files (`cb_` prefix) instead.

Linework I cut from these files (L.A. freeways, the California-Mexico border, `us-states-clean`) is in `cartography/`.
