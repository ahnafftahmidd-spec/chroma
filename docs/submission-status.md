# Submission status — 5 December 2026

## Included in the GitHub repository
- Refined parametric OpenSCAD enclosure source
- ESP32-C3 starter firmware and embedded browser editor
- Provisional wiring architecture and SVG wiring diagram
- BOM with BDT and USD prices for priced items
- Beginner build tutorial
- Submission checklist and design-journal template

## Not yet included or completed
- Individual STL exports for the enclosure parts
- STEP exports for every modeled part
- Native feature-based assembly project
- CAD assembly and exploded-view screenshots
- Physical assembly, electrical validation and functional demo
- Final verified power architecture for the 64-pixel matrix
- Measured fit of the controller, matrix, battery and power modules
- Custom PCB: none designed, so PCB source and Gerbers are not applicable
- Physical product photographs and demo video
- Maker-written motivation and dated design journal

## Firmware status
The repository contains starter firmware and the embedded browser editor. It has not been compiled against the user's exact ESP32-C3 board or tested with the physical matrix. GPIO4 is provisional.

## BOM conversion
USD values use 1 USD = 125.08 BDT, reference rate dated 2026-12-05. The known priced subtotal is **BDT 2,394 = USD 19.14**. This includes the listed cart items and the user-confirmed matrix price. Optional diffuser and optional logic-level buffer are excluded because they are unpriced. This is a listed-parts subtotal, not confirmation of final project cost or purchase status.

## Before physical testing
Confirm exact module dimensions, pinouts, connector polarity, battery protection and charger compatibility, and the continuous current capability of the 5 V supply. Do not assume the listed MT3608/TP4056 modules are suitable for the full matrix load. Have the complete power design reviewed by an experienced electronics mentor before battery connection or charging. Keep the project marked as a design-stage package until the power path is reviewed and the prototype is safely tested.
