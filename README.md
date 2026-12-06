# CHROMA

**Wireless 8×8 RGB pixel keychain | ESP32-C3 + WS2812B**

## Overview

CHROMA is a compact RGB LED matrix keychain built around an ESP32-C3 development board and a 64-pixel WS2812B 8×8 matrix. The device is designed to create its own Wi-Fi access point so a phone can open a browser-based editor, draw pixel designs and send them to the display. The firmware is intended to store the last uploaded design in ESP32 flash.

## Design and software

- Parametric enclosure source in OpenSCAD
- ESP32-C3 starter firmware
- Embedded browser-based 8×8 pixel editor
- Provisional wiring architecture and SVG diagram
- Parts list with listed BDT and USD prices
- Beginner-friendly build tutorial

## Intended operation

1. Power CHROMA using a suitable, reviewed power circuit.
2. Connect a phone to the `CHROMA-SETUP` Wi-Fi access point.
3. Open `http://192.168.4.1` in a browser.
4. Draw on the 8×8 grid and choose colours.
5. Send the design to the device. The firmware is intended to save it in ESP32 flash.

The firmware uses provisional pin assignments and has not yet been verified on the physical board and matrix.

## Repository contents

- `cad/chroma_enclosure_refined.scad`: editable parametric enclosure source
- `firmware/CHROMA.ino`: ESP32-C3 starter firmware
- `firmware/web_ui.h`: embedded browser-based 8×8 editor
- `hardware/wiring-notes.md`: provisional wiring and power notes
- `media/wiring-diagram.svg`: conceptual wiring diagram
- `BOM.csv`: parts list with BDT/USD prices and item status
- `docs/BUILD_TUTORIAL.md`: build and software setup guide

## CAD and prototype status

The editable OpenSCAD source is included. Individual STL and STEP exports, a native feature-based assembly project and CAD screenshots are not currently included. The enclosure dimensions marked `[MEASURE]` are estimates and must be checked against the actual modules before manufacturing.

Physical assembly, electrical validation, product photos and a demo video are planned after funding is received and the required parts are available. The repository will be updated with actual measurements, test results and media after those stages are completed. No physical testing or working-device demonstration is claimed at this stage.


## Exporting individual CAD parts

The six enclosure components have separate export modes. With OpenSCAD installed and available on PATH, run this from the repository root:

```bash
python cad/export_parts.py
```

This creates six mesh exports in `cad/stl/`: body, cover, tray, diffuser, retainer and button. The individual parts were exported at `$fn=24` for a fast, printable result. Curved surfaces are therefore coarser than the OpenSCAD source would produce at higher settings. Re-export with `$fn=96` for smoother geometry.

To make STEP files from those meshes, open `cad/convert_stl_to_step.FCMacro` in FreeCAD and execute the macro. It attempts to create one faceted STEP solid per STL in `cad/step/`. STL-derived STEP geometry is faceted and is not a native editable parametric model. Inspect the exports in FreeCAD before treating them as manufacturing-ready. The source includes placeholder dimensions tagged `[MEASURE]`, so confirm actual component measurements before printing.

## Electronics and power safety

A 64-pixel WS2812B matrix can draw substantial current at high brightness. Do not power the matrix through a small breadboard power rail or assume the listed MT3608 module can supply the required load. The proposed battery, charger/protection and boost-converter combination has not been validated as a complete power system. Battery protection, connector polarity, discharge capability, charger compatibility, power-path behaviour and regulator continuous rating must be verified before battery connection or charging. Use an appropriately rated supply path, common ground and a suitable logic-level interface. Have the complete power design reviewed by an experienced electronics mentor before powering the prototype.

## AI assistance disclosure

AI tools assisted with planning, documentation scaffolding, starter firmware/browser-editor code and CAD/code review. The design, code and documentation should be reviewed and validated before physical manufacture or use.
