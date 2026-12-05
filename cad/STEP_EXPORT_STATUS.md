# STEP export status

**No STEP files are currently present in this repository.** The earlier statement that eight component STEP files had been generated was incorrect: the files are not in the GitHub tree, so they must not be treated as deliverables.

The editable source currently available is `cad/chroma_enclosure_refined.scad`. OpenSCAD exports mesh formats such as STL; it does not directly export STEP. A proper STEP export should be made from the actual part geometry using a CAD kernel such as FreeCAD, then checked for scale, orientation, valid solids and completeness. FreeCAD can import/export STEP, but a mesh-to-STEP conversion may produce faceted surfaces rather than clean, editable parametric solids.

The enclosure source has separate view modes for `body`, `cover`, `diffuser`, `tray`, `retainer` and `button`. Export and verify each modeled part separately after checking all dimensions marked `[MEASURE]` against the purchased components.

## Current status

- [x] Editable OpenSCAD source is in the repository.
- [ ] Export one STEP file for each modeled mechanical part.
- [ ] Re-open every exported STEP file and verify geometry, units and orientation.
- [ ] Add the verified STEP files to this folder.

Do not submit placeholder or empty files as STEP exports. The CAD screenshots will be added by the project owner. Physical assembly, testing and demo evidence are planned for after funding and parts are available; this status will be updated when those stages happen.
