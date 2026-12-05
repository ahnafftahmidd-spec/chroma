# Submission status — 5 December 2026

## Included
- Original and refined parametric OpenSCAD source
- Separate STL mesh exports for body, cover, tray, diffuser, retainer and button
- ESP32-C3 starter firmware, embedded web UI and standalone editor preview
- Provisional wiring architecture and hardware notes
- BOM with BDT and USD prices for priced cart items
- CAD assembly and exploded-view screenshots
- Submission checklist and design-journal template

## Still incomplete
- STEP exports: STL meshes are not STEP files; no STEP files are claimed
- Physical assembly, electrical validation and functional demo
- Final verified power architecture for the 64-pixel matrix
- Measured fit of the controller, matrix, battery and power modules
- Custom PCB: none designed, so PCB source and Gerbers are not applicable
- Physical product photographs and demo video
- Maker-written motivation and dated design journal

## BOM conversion
USD values use 1 USD = 125.08 BDT, reference rate dated 2026-12-05. The known priced cart subtotal is BDT 1,501 = USD 12.00. Unpriced required items are excluded; this is not the final total project cost.

## Before physical testing
Confirm the exact module dimensions, pinouts, connector polarity, battery protection and charger compatibility, and the continuous current capability of the 5 V supply. Do not assume the listed MT3608/TP4056 modules are suitable for the full matrix load. Keep the project marked as a design-stage package until the power path is reviewed and the prototype is safely tested.
