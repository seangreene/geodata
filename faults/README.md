# faults

California fault data, kept as downloaded. All of it reads straight from the zips; no need to unzip.

## USGS Quaternary Fault and Fold Database (`data/Qfaults_GIS.zip`, 31 MB)

Faults active in roughly the last 1.6 million years, nationwide, with California offshore faults as a separate layer. This is the source for the named fault lines in `earthquake-faults/named-faults/usgs-qfaults/`.

- **Version:** 2020 database (`Qfaults_2020_WGS84.gdb`). Downloaded June 2024.
- **Source:** USGS Earthquake Hazards Program, "Faults": https://www.usgs.gov/programs/earthquake-hazards/faults

```python
faults   = gpd.read_file("zip://../geodata/faults/data/Qfaults_GIS.zip!SHP/Qfaults_US_Database.shp")  # 112,809 lines
offshore = gpd.read_file("zip://../geodata/faults/data/Qfaults_GIS.zip!SHP/ca_offshore.shp")          # 1,093 lines
# Same data as a geodatabase, plus fault_areas and citations tables:
# zip://../geodata/faults/data/Qfaults_GIS.zip!GDB/Qfaults_2020_WGS84.gdb  (layers Qfaults_2020, California_Offshore, fault_areas)
```

Useful fields: `fault_name`, `section_na`, `age`, `slip_rate`, `slip_sense`, `linetype`. The offshore layer's field names are uppercase; lowercase them with `.columns.str.lower()`.

## SCEC Community Fault Model 7.0 (`data/CFM7.0_release_2024.zip`, 115 MB)

A three-dimensional model of active faults in California, from the Statewide California Earthquake Center. Most of the zip is 3D fault surfaces (`.ts` meshes). For maps, use the traces:

```python
traces = gpd.read_file("zip://../geodata/faults/data/CFM7.0_release_2024.zip!obj/preferred/traces/shp/CFM7.0_traces.shp")  # 461 surface traces
blind  = gpd.read_file("zip://../geodata/faults/data/CFM7.0_release_2024.zip!obj/preferred/traces/shp/CFM7.0_blind.shp")   # 193 blind faults (upper edge)
```

There are also `ruptures/` (faults involved in 13 significant historic ruptures) and `alternatives/` models, plus KML and GMT versions of the traces.

- **Released:** Aug. 16, 2024. Downloaded June 2026. The release notes are in `data/CFM7.0_README.txt`.
- **Caveat:** the central and northern California faults are new in 7.0 and preliminary.
- **Source:** https://www.scec.org/research/cfm

## USGS 2023 National Seismic Hazard Model fault sources (`data/NSHM 2023 Fault Sources.geojson`, 0.8 MB)

1,020 fault sections used in the 2023 hazard model, with dip, rake and depth (`FaultName`, `DipDeg`, `Rake`, `LowDepth`). Exported from an Esri web service in June 2024, in EPSG:3857.
