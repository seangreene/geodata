# Annual NLCD land cover, California

USGS Annual National Land Cover Database, Land Cover product (`LndCov`), Collection 1 version 1 (C1V1, released June 2025). The files here are clipped to California.

- **Source:** MRLC direct download, https://www.mrlc.gov/data, which offers the national (CONUS) files. Data release: https://doi.org/10.5066/P94UXNTS
- **Years here:** 2013, 2022, 2023, 2024.
- **Downloaded:** Jan.–March 2026 for the mountain-lions-2026 project.
- **Note:** USGS published Collection 1.2 documentation in June 2026. Check MRLC for a newer collection before starting a new analysis, and don't mix collections across years in one analysis.

## Files

`data/california/nlcd_lndcov_<year>_c1v1_california.tif`

Each clip:

- **Grid and projection:** the same 30 m grid, values and Albers projection as the national file, aligned pixel for pixel.
- **Extent:** California plus a 1 km buffer. Pixels outside the buffer are set to 250 (NLCD no-data).
- **Format:** DEFLATE-compressed and tiled, with the NLCD color table and internal overviews (mode resampling). That's about 55 MB per year, versus 1.4 GB for the national file.
- **Checked:** the 2023 clip matched the national file exactly inside the state (456 million pixels, zero differences).

Rebuild or add a year:

```sh
python scripts/make_california_boundary.py <counties.geojson>   # only if the boundary changes
python scripts/clip_nlcd_california.py Annual_NLCD_LndCov_<year>_CU_C1V1.zip
```

`data/metadata/` holds the USGS XML metadata (2023) and an NLCD class reference PDF. `nlcd-legend.csv` (committed) maps class codes to names and colors.

## Classes

11 open water · 12 perennial ice/snow · 21–24 developed (open space, low, medium, high) · 31 barren · 41 deciduous, 42 evergreen, 43 mixed forest · 52 shrub/scrub · 71 grassland/herbaceous · 81 pasture/hay · 82 cultivated crops · 90 woody wetlands · 95 emergent herbaceous wetlands · 250 no data
