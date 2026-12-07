# California cities

Two city layers that came from `graphics/`. **Neither source was recorded,** so treat them as unverified until they can be traced or replaced.

| File (`data/`) | Contents |
|---|---|
| `City_Boundaries.geojson` | 482 incorporated city polygons, exported from an Esri (ArcGIS Online) layer |
| `California_Cities.geojson` | 444 city points with `AREANAME`, `CLASS` and `PLACEFIP` fields |

For a documented replacement, `census/tiger/data/tl_2023_06_place.zip` has every incorporated city and census-designated place, with FIPS codes.

The L.A. County cities I clipped for maps are in `cartography/los-angeles/la-cities-clipped.geojson`.
