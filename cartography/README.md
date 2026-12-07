# Cartography

Linework I've cut, trimmed or cleaned by hand for maps: borders without coastlines, single freeways, simplified states. Unlike the rest of this repo, **these files are committed to git** because they can't be downloaded again.

Most were copied from `graphics/` on Dec. 7, 2026, and the edits themselves weren't recorded. The source column is my best reading of each file's fields.

## california/

| File | What it is | Based on | CRS |
|---|---|---|---|
| `california-no-coast.geojson` | State outline with the coastline removed (4 lines) | Esri export | WGS84 |
| `california-county-borders.geojson` | Interior county borders as lines, 58 features | Census counties | WGS84 |
| `bay-area-county-borders.geojson` | Bay Area county borders as lines | Census counties | WGS84 |
| `socal-county-borders.geojson` | Southern California county borders as lines | Census counties | WGS84 |
| `socal-counties.geojson` | 10 Southern California counties as polygons, islands separate | CAL FIRE `cnty19_1` | EPSG:3857 |
| `california-counties-3857.geojson` | All 58 counties as polygons | Census cartographic boundary | EPSG:3857 |
| `california-counties.topojson` | All 58 counties, object `counties` | Census cartographic boundary | WGS84 |
| `calif-mexico-border.geojson` | The California-Mexico border | TIGER international boundary | WGS84 |

## us/

| File | What it is | Based on | CRS |
|---|---|---|---|
| `us-states-clean.geojson` | 56 states and territories | TIGER states | EPSG:4269 |

`graphics/us-states-no-coast.json` was left out: its geometry is identical to `california/california-no-coast.geojson`.

## los-angeles/

| File | What it is | Based on | CRS |
|---|---|---|---|
| `la-cities-clipped.geojson` | 97 L.A. County cities, clipped (field `CITY`) | Unknown | WGS84 |
| `la-county-i-5.geojson` | I-5 in L.A. County | TIGER roads | WGS84 |
| `la-county-us-101.geojson` | U.S. 101 in L.A. County | TIGER roads | EPSG:4269 |
| `la-county-110.geojson` | 110 Freeway in L.A. County | TIGER roads | EPSG:4269 |
| `la-county-210.geojson` | 210 Freeway in L.A. County | TIGER roads | WGS84 |
| `la-county-st-rte-2.geojson` | State Route 2 in L.A. County | TIGER roads | EPSG:4269 |
| `la-primary-roads.geojson` | Primary roads, no attributes | TIGER roads | WGS84 |
| `la-secondary-roads.geojson` | Secondary roads, no attributes | TIGER roads | WGS84 |

## world/

| File | What it is | Based on |
|---|---|---|
| `ne_10m_coastline.json` | A trimmed piece of the coastline (16 lines) | Natural Earth 1:10m |
| `ne_10m_geographic_lines.geojson` | Equator, tropics, polar circles | Natural Earth 1:10m |

## Adding to this folder

Name files for the place and what's in them, and add a row to the table with what you started from.
