# STEP export status

The native mechanical source should be maintained in OpenSCAD. STL files are mesh exports for printing and do not satisfy a STEP-file requirement.

STEP exports are pending. Export each modeled solid separately through a CAD-kernel workflow, then inspect the resulting STEP files for valid solids and correct dimensions. Do not rename STL files to .step.

Before final export, verify all estimated dimensions against the actual hardware and update the source.
