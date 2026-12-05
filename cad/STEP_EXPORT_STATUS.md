# STEP export status

The uploaded `chroma_enclosure_refined.stl` was inspected as a watertight triangle mesh containing 8 disconnected components. Individual STEP files were generated for each disconnected component in this folder (`component_01.step` through `component_08.step`).

These are **faceted STEP conversions** of the STL mesh, not native parametric solids. Their surfaces are planar triangles, so they are less suitable for feature editing than STEP exported directly from the original solid CAD model. The component names are numbered because the supplied combined STL does not provide reliable semantic names for its disconnected pieces.

The original and refined OpenSCAD sources remain the editable parametric sources. Verify scale, orientation, units and geometry in your target CAD application before manufacturing.