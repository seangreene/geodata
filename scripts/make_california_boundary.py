"""Dissolve California county polygons into one statewide outline.

The outline is simplified to about 20 m so it can live in git.

Writes boundaries/california/california.geojson (EPSG:4326). Used by
clip_nlcd_california.py and anything else that needs a statewide mask.

    python scripts/make_california_boundary.py path/to/california-counties.geojson
"""
import json
import sys
from pathlib import Path

from pyproj import CRS, Transformer
from shapely.geometry import mapping, shape
from shapely.ops import transform, unary_union

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "boundaries" / "california" / "california.geojson"


def main(src):
    fc = json.loads(Path(src).read_text())
    crs_name = (fc.get("crs") or {}).get("properties", {}).get("name", "EPSG:4326")
    src_crs = CRS.from_user_input(crs_name)
    geoms = [shape(f["geometry"]) for f in fc["features"] if f.get("geometry")]
    state = unary_union(geoms).buffer(0)
    if not src_crs.equals(CRS.from_epsg(4326)):
        to_wgs84 = Transformer.from_crs(src_crs, 4326, always_xy=True).transform
        state = transform(to_wgs84, state)
    # ~20 m tolerance: plenty for a statewide mask, small enough to commit
    state = state.simplify(0.0002, preserve_topology=True)
    OUT.parent.mkdir(parents=True, exist_ok=True)
    out = {
        "type": "FeatureCollection",
        "features": [{"type": "Feature", "properties": {"name": "California",
                      "source": Path(src).name}, "geometry": mapping(state)}],
    }
    OUT.write_text(json.dumps(out))
    print(f"wrote {OUT} ({len(geoms)} counties dissolved)")


if __name__ == "__main__":
    main(sys.argv[1])
