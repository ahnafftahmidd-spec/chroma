# STEP exports

This folder does **not** contain exported STEP part files yet. The previous note claiming that eight component STEP files were included was inaccurate and has been corrected.

The source model is `../chroma_enclosure_refined.scad`. OpenSCAD does not directly export STEP. Export each separate modeled part through a CAD workflow that preserves or appropriately converts the geometry, then inspect the resulting files before adding them here.

Expected mechanical parts from the current source:

- `body.step` — main enclosure body
- `cover.step` — rear cover
- `tray.step` — removable electronics tray
- `diffuser.step` — optional diffuser
- `retainer.step` — matrix retainer
- `button.step` — button cap

Only add a file after it has been genuinely exported and checked. A mesh-derived STEP can be faceted and is not equivalent to a native parametric solid. Verify units, scale, orientation, watertightness/solid validity and that each file contains the intended part.

CAD screenshots will be added by the project owner. Physical testing and the demo are planned after funding and parts are available.
