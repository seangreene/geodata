"""Clip Annual NLCD land cover (CONUS) to California.

Reads the national .tif straight from the MRLC zip, keeps pixels inside the
California outline plus a 1 km buffer (so the coast and borders aren't
shaved), and writes a compressed, tiled GeoTIFF with the NLCD color table
and overviews. Values and grid are unchanged from the source; pixels
outside the buffer are set to 250 (NLCD's no-data value).

    python scripts/clip_nlcd_california.py path/to/Annual_NLCD_LndCov_2023_CU_C1V1.zip [...]
"""
import json
import re
import sys
from pathlib import Path

import rasterio
from rasterio.enums import Resampling
from rasterio.features import geometry_mask
from rasterio.windows import from_bounds
from shapely.geometry import mapping, shape
from shapely.ops import transform
from pyproj import Transformer

ROOT = Path(__file__).resolve().parents[1]
BOUNDARY = ROOT / "boundaries" / "california" / "california.geojson"
OUT_DIR = ROOT / "nlcd" / "annual-land-cover" / "data" / "california"
BUFFER_M = 1000
NODATA = 250


def clip(zip_path):
    zip_path = Path(zip_path)
    m = re.search(r"Annual_NLCD_(\w+?)_(\d{4})_CU_(C\dV\d)", zip_path.name)
    product, year, version = m.groups()
    tif = f"/vsizip/{zip_path}/{zip_path.stem}.tif"
    out = OUT_DIR / f"nlcd_{product.lower()}_{year}_{version.lower()}_california.tif"
    OUT_DIR.mkdir(parents=True, exist_ok=True)

    state = shape(json.loads(BOUNDARY.read_text())["features"][0]["geometry"])
    with rasterio.open(tif) as src:
        to_src = Transformer.from_crs(4326, src.crs, always_xy=True).transform
        area = transform(to_src, state).buffer(BUFFER_M)
        win = from_bounds(*area.bounds, transform=src.transform)
        win = win.round_offsets().round_lengths()
        data = src.read(1, window=win)
        wtransform = src.window_transform(win)
        outside = geometry_mask([mapping(area)], out_shape=data.shape,
                                transform=wtransform, invert=False)
        data[outside] = NODATA
        profile = src.profile.copy()
        profile.update(driver="GTiff", height=data.shape[0], width=data.shape[1],
                       transform=wtransform, nodata=NODATA, compress="deflate",
                       zlevel=9, tiled=True, blockxsize=512, blockysize=512,
                       BIGTIFF="IF_SAFER")
        try:
            cmap = src.colormap(1)
        except ValueError:
            cmap = None
        with rasterio.open(out, "w", **profile) as dst:
            dst.write(data, 1)
            if cmap:
                dst.write_colormap(1, cmap)
            dst.update_tags(source=zip_path.name, clipped_to="California + 1 km buffer")
        with rasterio.open(out, "r+") as dst:
            dst.build_overviews([2, 4, 8, 16, 32], Resampling.mode)
    print(f"wrote {out} ({out.stat().st_size / 1e6:.1f} MB)")


if __name__ == "__main__":
    for z in sys.argv[1:]:
        clip(z)
