# CAL FIRE FRAP vegetation (FVEG)

Statewide vegetation and land-cover map compiled by CAL FIRE's Fire and Resource Assessment Program from the best available sources, including USFS CalVeg. It's classified to California Wildlife Habitat Relationships (WHR) types.

- **Version:** the 2015 compilation, distributed by CDFW BIOS as dataset ds1327 ("Vegetation (fveg) - CALFIRE FRAP"). Metadata: https://filelib.wildlife.ca.gov/Public/BDB/GIS/BIOS/metadata/ds1327.html
- **Downloaded:** August 2024.
- **Newer version:** CAL FIRE has since released a 2022 edition ("Vegetation by Wildlife Habitat Relationships 2022", fveg22_1) at https://www.fire.ca.gov/Home/What-We-Do/Fire-Resource-Assessment-Program/GIS-Mapping-and-Data-Analytics. Consider it for anything new.

## Files (`data/ds1327/`)

- `ds1327.gdb`: the file geodatabase.
- `tiff/ds1327.tif`: the raster version, LZW-compressed, with `.ovr` overviews and a `.vat.dbf` attribute table.
- `fveg-rasterattributetable.json`: the attribute table exported to JSON.
- `fveg.txt`: WHR13 class colors.
- `ds1327.lyr` and `ds1327.lyrx`: ArcGIS symbology.

## Not kept

nlcd-wildfire-analysis had two 7.5 GB uncompressed derivatives: `fveg-5070.tif`, reprojected to EPSG:5070 to match NLCD, and `clipped.tif`. To recreate the reprojection compressed:

```sh
gdalwarp -t_srs EPSG:5070 -tr 30 30 -r near -co COMPRESS=DEFLATE -co TILED=YES data/ds1327/tiff/ds1327.tif fveg-5070.tif
```
