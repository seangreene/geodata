# California outline

`california.geojson` is one statewide multipolygon in EPSG:4326, including the islands. It's the mask the NLCD clipping script uses.

- **Built by:** `scripts/make_california_boundary.py`, which dissolves the 58 counties (69 polygons) from `nlcd-wildfire-analysis/data/california-counties.geojson`. That layer has detailed coastline and county attributes in CAL FIRE's style (`COUNTY_NAM`, `COUNTY_ABB`).
- **Simplified:** to about 20 m (0.0002°) so it can be committed.
- **Not for display maps.** Use a proper cartographic boundary for those.
