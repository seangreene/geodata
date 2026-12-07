"""Build map-ready river layers from USGS NHDPlus High Resolution.

    python rivers.py california                  # streams of order 3 and up
    python rivers.py upper-colorado --min-order 1  # every stream
    python rivers.py --list                      # show regions in regions.toml
    python rivers.py --hucs 1801 1802 --name sacramento

Writes data/<region>_order<N>plus.gpkg with three layers:
  flowlines    streams and rivers, with Strahler stream order (streamorde)
  waterbodies  lakes, reservoirs, ponds, marshes, playas
  areas        river polygons for wide channels, plus other NHDArea features

For each HU4 the script uses, in order: a local copy passed with --source,
a cached download in data/downloads/, or a fresh download from USGS.
Downloads are deleted after a successful build unless --keep-downloads.
"""
import argparse
import json
import re
import sys
import tempfile
import zipfile
import urllib.request
import xml.etree.ElementTree as ET
from datetime import date
from pathlib import Path

import pandas as pd
import pyogrio
import shapely

try:
    import tomllib
except ModuleNotFoundError:  # Python < 3.11
    import tomli as tomllib

HERE = Path(__file__).resolve().parent
DATA = HERE / "data"
DOWNLOADS = DATA / "downloads"
S3 = "https://prd-tnm.s3.amazonaws.com"
PREFIX = "StagedProducts/Hydrography/NHDPlusHR/VPU/Current/GPKG/"
CHUNK = 100_000

# NHD feature types, so layers are readable without a lookup table.
FTYPES = {
    334: "Connector", 336: "Canal/Ditch", 343: "Dam/Weir", 361: "Playa", 362: "Flume",
    364: "Foreshore", 378: "Ice Mass", 390: "Lake/Pond", 398: "Lock Chamber",
    403: "Inundation Area", 420: "Underground Conduit", 428: "Pipeline", 431: "Rapids",
    436: "Reservoir", 445: "Sea/Ocean", 455: "Spillway", 460: "Stream/River",
    461: "Submerged Stream", 466: "Swamp/Marsh", 484: "Wash", 485: "Water Intake Outflow",
    487: "Waterfall", 493: "Estuary", 537: "Area to be Submerged", 558: "Artificial Path",
    566: "Coastline", 568: "Levee",
}
KEEP = {
    "flowlines": ["NHDPlusID", "GNIS_ID", "GNIS_Name", "LengthKM", "FType", "FCode"],
    "waterbodies": ["NHDPlusID", "GNIS_ID", "GNIS_Name", "AreaSqKm", "FType", "FCode"],
    "areas": ["NHDPlusID", "GNIS_ID", "GNIS_Name", "AreaSqKm", "FType", "FCode"],
}
SOURCE_LAYERS = {"flowlines": "NHDFlowline", "waterbodies": "NHDWaterbody", "areas": "NHDArea"}
VAA = ["NHDPlusID", "StreamOrde", "StreamCalc", "StreamLeve"]


def load_regions():
    with open(HERE / "regions.toml", "rb") as f:
        return tomllib.load(f)


# ── finding the source data ─────────────────────────────────────────────────
def find_local(huc, folders):
    """A .gdb folder, .gpkg or GPKG .zip for this HU4 in any of the folders."""
    for folder in folders:
        for p in sorted(Path(folder).rglob(f"NHDPLUS_H_{huc}_HU4*")):
            if p.suffix in (".gdb", ".gpkg") or p.name.endswith("_GPKG.zip"):
                return p
    return None


def download(huc):
    url = f"{S3}/?list-type=2&prefix={PREFIX}NHDPLUS_H_{huc}_HU4_"
    with urllib.request.urlopen(url, timeout=60) as r:
        keys = [k.text for k in ET.fromstring(r.read()).iter() if k.tag.endswith("Key")]
    zips = [k for k in keys if k.endswith("_GPKG.zip")]
    if not zips:
        sys.exit(f"No NHDPlus HR GeoPackage found on USGS for HU4 {huc}")
    key = sorted(zips)[-1]
    DOWNLOADS.mkdir(parents=True, exist_ok=True)
    dest = DOWNLOADS / Path(key).name
    print(f"  downloading {dest.name} ...", flush=True)
    tmp = dest.with_suffix(".part")
    urllib.request.urlretrieve(f"{S3}/{key}", tmp)
    tmp.rename(dest)
    return dest


def open_path(src, tmpdir):
    """Reading a GeoPackage inside a zip is very slow, so unzip it to a temp folder first."""
    if src.suffix == ".zip":
        inner = f"{src.name[:-4]}.gpkg"
        with zipfile.ZipFile(src) as z:
            z.extract(inner, tmpdir)
        return str(Path(tmpdir) / inner)
    return str(src)


def field_map(path, layer):
    """Map lowercase field names to the source's actual capitalization (GDB vs GPKG differ)."""
    return {f.lower(): f for f in pyogrio.read_info(path, layer=layer)["fields"]}


def pick(path, layer, wanted):
    fm = field_map(path, layer)
    return [fm[c.lower()] for c in wanted if c.lower() in fm]


# ── processing ──────────────────────────────────────────────────────────────
def tidy(df, huc):
    df.columns = [c.lower() for c in df.columns]
    df = df.rename_geometry("geometry") if df.geometry.name != "geometry" else df
    df["geometry"] = shapely.force_2d(df.geometry.values)
    df["ftype_name"] = df["ftype"].map(FTYPES)
    df["huc4"] = huc
    return df


def write(df, out, layer, first):
    pyogrio.write_dataframe(df, out, layer=layer, driver="GPKG", append=not first)


def process(huc, src, out, min_order, first):
    with tempfile.TemporaryDirectory() as tmpdir:
        return _process(huc, open_path(src, tmpdir), out, min_order, first)


def _process(huc, path, out, min_order, first):
    counts = {}
    # flowlines: join stream order from the value-added attribute table, in chunks
    vaa = pyogrio.read_dataframe(path, layer="NHDPlusFlowlineVAA",
                                 columns=pick(path, "NHDPlusFlowlineVAA", VAA), read_geometry=False)
    vaa.columns = [c.lower() for c in vaa.columns]
    vaa = vaa[vaa["streamorde"] >= min_order]
    n = pyogrio.read_info(path, layer="NHDFlowline")["features"]
    cols = pick(path, "NHDFlowline", KEEP["flowlines"])
    counts["flowlines"] = 0
    for start in range(0, n, CHUNK):
        fl = pyogrio.read_dataframe(path, layer="NHDFlowline", columns=cols,
                                    skip_features=start, max_features=CHUNK)
        fl = tidy(fl, huc).merge(vaa, on="nhdplusid", how="inner")
        if len(fl):
            write(fl, out, "flowlines", first and counts["flowlines"] == 0)
            counts["flowlines"] += len(fl)
    for name in ("waterbodies", "areas"):
        layer = SOURCE_LAYERS[name]
        df = pyogrio.read_dataframe(path, layer=layer, columns=pick(path, layer, KEEP[name]))
        df = tidy(df, huc)
        write(df, out, name, first)
        counts[name] = len(df)
    return counts


def main():
    regions = load_regions()
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("region", nargs="?", help="a region in regions.toml")
    ap.add_argument("--hucs", nargs="+", help="build from these HU4 codes instead of a named region")
    ap.add_argument("--name", help="output name when using --hucs")
    ap.add_argument("--min-order", type=int, default=3, help="smallest stream order to keep (default 3; 1 = every stream)")
    ap.add_argument("--source", nargs="+", default=[], help="folders holding already-downloaded NHDPlus HR data")
    ap.add_argument("--keep-downloads", action="store_true", help="keep downloaded zips in data/downloads/")
    ap.add_argument("--list", action="store_true", help="list regions and exit")
    a = ap.parse_args()

    if a.list or not (a.region or a.hucs):
        for k, v in regions.items():
            print(f"{k:16s} {' '.join(v['hucs'])}\n{'':16s} {v['description']}")
        return
    hucs = a.hucs or regions[a.region]["hucs"]
    name = a.name or a.region or "custom"
    DATA.mkdir(exist_ok=True)
    out = DATA / f"{name}_order{a.min_order}plus.gpkg"
    tmp = out.with_suffix(".building.gpkg")
    if tmp.exists():
        tmp.unlink()

    sources, downloaded, totals, missing = {}, [], {}, []
    for i, huc in enumerate(hucs):
        print(f"HU4 {huc} ({i + 1}/{len(hucs)})", flush=True)
        src = find_local(huc, a.source + [DOWNLOADS])
        if src is None:
            try:
                src = download(huc)
            except Exception as e:  # network trouble, renamed file, etc.
                print(f"  SKIPPED: couldn't download HU4 {huc} ({e})", flush=True)
                missing.append(huc)
                continue
            downloaded.append(src)
        print(f"  reading {src.name}", flush=True)
        c = process(huc, src, tmp, a.min_order, first=not sources)
        print("  " + ", ".join(f"{v:,} {k}" for k, v in c.items()), flush=True)
        sources[huc] = src.name
        for k, v in c.items():
            totals[k] = totals.get(k, 0) + v

    tmp.replace(out)
    manifest = {"region": name, "hucs": hucs, "min_stream_order": a.min_order, "built": date.today().isoformat(),
                "crs": "EPSG:4269 (NAD83), as distributed", "features": totals, "sources": sources, "missing_hucs": missing}
    out.with_suffix(".json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(f"\nwrote {out.relative_to(HERE)} ({out.stat().st_size / 1e6:,.0f} MB): "
          + ", ".join(f"{v:,} {k}" for k, v in totals.items()))
    if missing:
        print(f"WARNING: incomplete. HU4 {', '.join(missing)} missing; rerun once they can be downloaded.")
    if downloaded and not a.keep_downloads:
        for p in downloaded:
            p.unlink()
        print(f"deleted {len(downloaded)} downloaded zip(s); rerun with --keep-downloads to keep them")


if __name__ == "__main__":
    main()
