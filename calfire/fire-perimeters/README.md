# CAL FIRE FRAP historical fire perimeters

Statewide wildfire perimeter database maintained by CAL FIRE FRAP. It includes the `firep` (wildfire) and `rxburn` (prescribed fire) layers.

- **Version:** fire23_1, which covers fires through the 2023 season.
- **Downloaded:** September 2024.
- **Source:** https://www.fire.ca.gov/what-we-do/fire-resource-assessment-program/fire-perimeters
- **Updates:** FRAP releases a new version each spring, and later releases include 2024 and the January 2025 fires. Download the current one for new work.
- **Caveat:** FRAP notes that the record is incomplete, especially for older and smaller fires. Be careful with trend statistics.

## Files (`data/`)

- `fire23-1gdb.zip`: the file geodatabase as downloaded. Read it in place with `zip://fire23-1gdb.zip!fire23_1.gdb`.
- `Historic Fire Perimeters Data Dictionary.pdf`

The compiled Southern California fire lists (1986–2025, with 2024–25 incident perimeters added) are analysis outputs and stay in nlcd-wildfire-analysis.
