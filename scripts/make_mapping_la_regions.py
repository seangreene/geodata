"""Build regions by merging the Mapping L.A. v6 neighborhoods.

Each neighborhood in la-county-neighborhoods-v6.geojson lists its region and
county in its `metadata` field. This merges the neighborhoods into their 19
regions: 16 in Los Angeles County and 3 in Orange County.

Run from the repo root:
    python scripts/make_mapping_la_regions.py
"""

import json
from pathlib import Path

import geopandas as gpd
import pandas as pd
from shapely.geometry import MultiPolygon, Polygon
from shapely.validation import make_valid

HERE = Path(__file__).resolve().parent.parent / "mapping-la" / "data"
SRC = HERE / "la-county-neighborhoods-v6.geojson"
OUT = HERE / "la-county-regions-v6.geojson"

# Times style for region names
REGION_NAMES = {
    "angeles-forest": "Angeles Forest",
    "antelope-valley": "Antelope Valley",
    "beach-cities": "Beach Cities",
    "central-la": "Central L.A.",
    "eastside": "Eastside",
    "harbor": "Harbor",
    "north-county": "North County",
    "northeast-la": "Northeast L.A.",
    "northwest-county": "Northwest County",
    "pomona-valley": "Pomona Valley",
    "san-fernando-valley": "San Fernando Valley",
    "san-gabriel-valley": "San Gabriel Valley",
    "santa-monica-mountains": "Santa Monica Mountains",
    "south-bay": "South Bay",
    "south-county": "South County",
    "south-la": "South L.A.",
    "southeast": "Southeast",
    "verdugos": "Verdugos",
    "westside": "Westside",
}


# The neighborhood outlines leave hundreds of hairline gaps between neighbors.
# Merging turns those into tiny holes in the regions; fill holes under 1 ha.
MIN_HOLE_M2 = 10_000


def fill_slivers(geom):
    polys = geom.geoms if geom.geom_type == "MultiPolygon" else [geom]
    kept = [
        Polygon(p.exterior, [h for h in p.interiors if Polygon(h).area >= MIN_HOLE_M2])
        for p in polys
    ]
    return MultiPolygon(kept) if len(kept) > 1 else kept[0]


def main():
    hoods = gpd.read_file(SRC)
    # the metadata field may come back as a dict or as a JSON string
    meta = pd.json_normalize(
        [m if isinstance(m, dict) else json.loads(m) for m in hoods["metadata"]]
    )
    hoods["region"] = meta["region"].values
    hoods["county"] = meta["county"].values
    counties = hoods.groupby("region")["county"].nunique()
    assert (counties == 1).all(), f"regions spanning counties: {counties[counties > 1]}"
    missing = set(hoods["region"]) - set(REGION_NAMES)
    assert not missing, f"regions without a display name: {missing}"

    # merge in an equal-area projection, then return to WGS84
    hoods["geometry"] = hoods.geometry.to_crs(3310).make_valid()
    regions = hoods.dissolve(by="region", as_index=False, aggfunc={"name": "count", "county": "first"})
    regions["geometry"] = regions.geometry.apply(fill_slivers).apply(make_valid)
    regions = regions.rename(columns={"name": "neighborhoods"})
    regions.insert(0, "name", regions["region"].map(REGION_NAMES))
    regions = regions.rename(columns={"region": "slug"})
    regions["county"] = regions["county"].map(
        {"los-angeles": "Los Angeles", "orange": "Orange"}
    )
    regions = regions[["name", "slug", "county", "neighborhoods", "geometry"]]
    regions = regions.sort_values(["county", "name"]).to_crs(4326)
    regions["geometry"] = regions.geometry.make_valid()

    OUT.unlink(missing_ok=True)
    regions.to_file(OUT, driver="GeoJSON")
    print(f"wrote {len(regions)} regions to {OUT}")


if __name__ == "__main__":
    main()
