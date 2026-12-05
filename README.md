# CHROMA

**Wireless 8×8 RGB pixel keychain | ESP32-C3 + WS2812B**

> Design-stage project. The firmware and wiring have not been verified on physical hardware. Measure the exact modules and validate the power system before assembly or printing.

## Project overview

CHROMA is a compact RGB LED matrix keychain built around an ESP32-C3 development board and a 64-pixel WS2812B 8×8 matrix. A phone connects directly to the device over Wi-Fi and opens a browser-based editor with 64 editable cells and colour selection. The intended firmware stores the last uploaded design in ESP32 flash.

## Current status

- [x] Parametric refined OpenSCAD enclosure source
- [x] Starter ESP32 firmware and embedded browser editor
- [x] BOM with user-confirmed prices and optional components identified
- [x] Provisional wiring notes and wiring diagram
- [x] Beginner build tutorial and submission checklist
- [ ] Verify all hardware dimensions and connector pinouts
- [ ] Finalize and review safe battery charging and 5V power architecture
- [ ] Verify 3.3V-to-5V data interface for WS2812B
- [ ] Compile and test firmware on the physical board and matrix
- [ ] Export and upload individual STL files
- [ ] Export native/acceptable STEP files for every modeled part
- [ ] Add CAD assembly and exploded-view images
- [ ] Capture real assembly/product photos and a demo video
- [ ] Complete the maker's own project journal and design rationale

## Build tutorial

Start with [docs/BUILD_TUTORIAL.md](docs/BUILD_TUTORIAL.md). It covers the parts, CAD review/export, firmware preparation, safe prototype validation and intended phone workflow.

## Intended operation

1. Power CHROMA using a reviewed and verified power circuit.
2. Connect a phone to the `CHROMA-SETUP` Wi-Fi access point.
3. Open `http://192.168.4.1` in a browser.
4. Draw on the 8×8 grid and choose colours.
5. Send the design to the device; the firmware is intended to save it in flash.

The firmware uses provisional pin assignments and conservative software brightness. It is starter code, not a tested electrical design.

## Repository contents

- `cad/chroma_enclosure_refined.scad`: editable parametric enclosure source
- `firmware/CHROMA.ino`: ESP32-C3 starter firmware
- `firmware/web_ui.h`: embedded browser-based 8×8 editor
- `hardware/wiring-notes.md`: provisional wiring and power notes
- `media/wiring-diagram.svg`: conceptual wiring diagram
- `BOM.csv`: parts list with BDT/USD prices and status
- `docs/BUILD_TUTORIAL.md`: beginner-friendly build guide
- `docs/submission-checklist.md` and `docs/submission-status.md`: submission tracking
- `docs/design-journal-template.md`: template for the maker's own dated notes

**Not currently included:** individual STL exports, STEP part files, native assembly project, CAD screenshots, PCB design files, real build photos or a demo video. There is no custom PCB; PCB source and Gerbers are not applicable unless a PCB is designed later.

## CAD limitations

The OpenSCAD source includes estimated and measured-to-be-confirmed dimensions. Parameters marked `[MEASURE]` must be checked against the actual purchased modules before printing. The repository does not currently contain individual STL or STEP exports. OpenSCAD is the editable parametric source; follow the build tutorial to inspect and export parts after verifying dimensions.

## Electronics and power safety

A 64-pixel WS2812B matrix can draw substantial current at high brightness. Do not power the matrix through a small breadboard power rail or assume the listed MT3608 module can supply the required load. The proposed battery, charger/protection and boost-converter combination has not been validated as a complete power system. Verify battery dimensions, connector polarity, protection, discharge capability, charger compatibility, power-path behaviour and regulator continuous rating with an experienced electronics mentor before connecting or charging a battery. Use an appropriately rated supply path, common ground and a suitable logic-level interface. Keep brightness limited during supervised testing and disconnect power before changing wiring.

## Maker-written sections required

**Why I made it:** The maker must write their own motivation and project rationale.

**Design decisions and iterations:** Add dated notes explaining actual decisions, changes, failed attempts and lessons learned. Do not submit invented experiences or generic AI-written personal statements.

## AI assistance disclosure

AI tools were used as helpers for planning, documentation scaffolding, starter firmware/web-editor code and CAD/code review. The maker must review, understand, modify, test and disclose AI use according to the program's rules.

## Submission status

This is a **design-stage submission package**, not a verified physical build. Physical assembly, electrical validation, firmware testing, CAD exports, product photography and a demo video remain outstanding. The known priced BOM subtotal is **BDT 2,394 (USD 19.14)**, using 1 USD = 125.08 BDT as a dated reference rate. It includes the listed priced items and user-confirmed matrix price; optional/unpriced items are excluded.
