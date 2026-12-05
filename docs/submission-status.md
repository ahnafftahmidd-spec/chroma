# Submission status — 5 December 2026

## Included in the GitHub repository
- Refined parametric OpenSCAD enclosure source
- ESP32-C3 starter firmware and embedded browser editor
- Provisional wiring architecture and SVG wiring diagram
- BOM with BDT and USD prices for priced items
- Beginner build tutorial
- Submission checklist and design-journal template

## CAD deliverables
- [x] Editable OpenSCAD source
- [ ] Individual STL exports for the enclosure parts
- [ ] STEP exports for every modeled mechanical part
- [ ] Native feature-based assembly project
- [ ] CAD assembly and exploded-view screenshots — **the project owner will add these**

The STEP folder currently contains documentation only. No STEP part files are published yet. See [STEP export status](../cad/STEP_EXPORT_STATUS.md).

## Physical build and demo plan
Physical assembly, electrical validation, product photos and the demo video are **deferred until funding is received and the required parts are available**. The project owner will update this section and add genuine evidence after those stages are completed. These are planned future milestones, not completed tests.

## Other outstanding items
- Verify all hardware dimensions and connector pinouts against the actual purchased parts
- Finalize and review the battery charging and 5 V power architecture
- Verify the 3.3 V-to-5 V data interface for WS2812B
- Compile and test firmware on the physical board and matrix
- Confirm whether a native assembly project is needed
- Custom PCB: none designed, so PCB source and Gerbers are not applicable
- Maker-written motivation and dated design journal

## Firmware status
The repository contains starter firmware and the embedded browser editor. It has not been compiled against the user's exact ESP32-C3 board or tested with the physical matrix. GPIO4 is provisional.

## BOM conversion
USD values use 1 USD = 125.08 BDT, reference rate dated 2026-12-05. The known priced subtotal is **BDT 2,394 = USD 19.14**. This includes the listed cart items and the user-confirmed matrix price. Optional diffuser and optional logic-level buffer are excluded because they are unpriced. This is a listed-parts subtotal, not confirmation of final project cost or purchase status.

## Before physical testing
Confirm exact module dimensions, pinouts, connector polarity, battery protection and charger compatibility, and the continuous current capability of the 5 V supply. Do not assume the listed MT3608/TP4056 modules are suitable as a complete power system for the matrix. Have the complete power design reviewed by an experienced electronics mentor before battery connection or charging. Keep the project marked as a design-stage package until the power path is reviewed and the prototype is safely tested.
