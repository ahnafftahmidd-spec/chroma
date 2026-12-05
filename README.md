# CHROMA

**Wireless 8×8 RGB pixel keychain | ESP32-C3 + WS2812B**

> Design-stage project. Firmware and wiring are prototypes and have not been verified on physical hardware. CAD dimensions must be checked against purchased modules before printing.

## Project overview

CHROMA is a compact RGB LED matrix keychain built around an ESP32-C3 development board and a 64-pixel WS2812B 8×8 matrix. A phone connects directly to the device over Wi-Fi and opens a browser-based editor with 64 editable cells, colour selection and preset pixel-art examples. The ESP32 is intended to store the last uploaded design in flash.

## Current status

- [x] Parametric OpenSCAD enclosure source (original and refined)
- [x] Individual STL mesh exports from the design package
- [x] Uploaded refined combined STL mesh
- [x] Eight faceted STEP exports generated from the uploaded STL's eight disconnected mesh components (see limitations below)
- [x] Starter Wi-Fi editor and firmware source included in the submission archive
- [x] BOM includes BDT and USD prices for priced cart items
- [x] CAD assembly and exploded-view screenshots
- [ ] Verify all hardware dimensions and connector pinouts
- [ ] Finalize safe battery charging and 5V power architecture
- [ ] Verify 3.3V-to-5V data interface for WS2812B
- [ ] Test firmware on the physical board and matrix
- [ ] Capture real assembly/product photos and a demo video
- [ ] Complete the maker's own project journal and design rationale

## Intended operation

1. Power CHROMA using a verified battery and power circuit.
2. Connect a phone to the `CHROMA-SETUP` Wi-Fi access point.
3. Open `http://192.168.4.1` in a browser.
4. Draw on the 8×8 grid, choose colours or load an example.
5. Send and save the design to device flash.

The firmware uses provisional pin assignments and conservative software brightness. It is starter code, not a tested electrical design.

## Repository contents

The full source-and-asset bundle is provided as [CHROMA submission archive](https://github.com/ahnafftahmidd-spec/chroma) when published; the local ZIP linked in the project handoff contains the full 26-file package, including binary CAD assets and STEP files.

Key files:
- `cad/chroma_enclosure.scad` and `cad/chroma_enclosure_refined.scad`: editable parametric CAD
- `cad/*.stl`: printable mesh exports
- `cad/step/component_01.step` through `component_08.step`: faceted STEP component exports
- `firmware/CHROMA.ino`, `firmware/web_ui.h`, `firmware/web_ui_preview.html`: starter firmware and browser editor
- `hardware/wiring-notes.md`: provisional wiring notes
- `BOM.csv`: cart BOM with BDT/USD conversions
- `media/`: CAD screenshots and wiring diagram

## CAD and STEP limitations

The uploaded refined STL was inspected as a watertight mesh with eight disconnected components. Each disconnected component was exported to a separate STEP file. These STEP files are **faceted conversions from STL**, not native feature-based CAD solids; their surfaces are made from planar triangles and are less suitable for feature editing. The component files are numbered because the STL does not identify the components semantically. Use the OpenSCAD source for parametric editing and inspect scale, orientation and geometry in CAD before manufacturing.

## Electronics and PCB status

CHROMA uses off-the-shelf modules and solderless breadboard prototyping. It does not currently have a custom PCB, so KiCad source and Gerbers are not applicable at this stage. Wiring notes are provisional and must be checked against the exact module pinouts and final power design.

## Power and safety notes

A 64-pixel WS2812B matrix can draw substantial current at high brightness. Do not power the matrix through a small breadboard power rail or assume the listed MT3608 module can supply the required load. Verify battery dimensions, connector polarity, protection, discharge capability, charger compatibility and boost-converter continuous rating. Use an appropriately rated 5V supply path, common ground and a suitable logic-level interface. Keep brightness limited during testing and disconnect power before changing wiring.

## Maker-written sections required

**Why I made it:** The maker must write their own motivation and project rationale.

**Design decisions and iterations:** Add dated notes explaining actual decisions, changes, failed attempts and lessons learned. Do not submit invented experiences or generic AI-written personal statements.

## AI assistance disclosure

AI tools were used as helpers for planning, documentation scaffolding, starter firmware/web-editor code and CAD/code review. The maker must review, understand, modify, test and disclose AI use according to the program's rules.

## Submission status

This is a **design-stage submission package**, not a verified physical build. Physical assembly, electrical validation, firmware testing, product photography and a demo video remain outstanding. No custom PCB exists. The USD conversion in the BOM uses 1 USD = 125.08 BDT as a dated reference rate; the known priced cart subtotal is BDT 1,501 (USD 12.00), excluding unpriced required items.
