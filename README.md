# CHROMA

**A wireless, programmable 8x8 RGB LED keychain display.**

A small display that can attach to keys or a bag. A user connects from a phone, draws a design on a 64-cell grid, chooses colours and sends it wirelessly. The device is intended to keep showing the last saved design until changed.

## Design overview
- Controller: ESP32-C3 DevKitM-1 dual USB-C variant.
- Display: 8x8 WS2812B addressable RGB LED matrix (64 pixels).
- Interface: mobile-friendly browser editor over Wi-Fi.
- Power concept: 3.7V LiPo with a verified regulated supply and compatible charging/protection arrangement.
- Enclosure: parametric OpenSCAD design, intended for 3D printing.

## Intended use
1. Power the device using the finalized, verified power system.
2. Connect a phone to its Wi-Fi access point.
3. Open the local editor in a browser.
4. Draw on the 8x8 grid, choose colours or load a preset.
5. Send the design; firmware is intended to store it in non-volatile memory.

## Status
This is a design submission in progress, not a completed or tested build. Verify hardware selection, dimensions, connectors, power design, firmware and CAD fit before building.

## Current decisions
- ESP32-C3 DevKitM-1 dual USB-C selected.
- 8x8 WS2812B matrix selected as the display concept.
- Solderless breadboard prototyping is a project constraint.
- A 3.7V 1200mAh LiPo is in the shopping cart; verify its dimensions, connector, polarity and protection.

## CAD source and visual references

- [Refined parametric OpenSCAD enclosure](cad/chroma_enclosure_refined.scad)
- [Provisional wiring architecture diagram](media/wiring-diagram.svg)
- The latest uploaded CAD screenshots show the assembled housing, front display window, USB/button openings and exploded component stack. The screenshot files themselves are not yet committed as repository assets.

The refined CAD source keeps hardware dimensions marked for measurement as parameters. The model is not a verified fit until the actual matrix, controller, battery and power modules are measured.

## Open engineering tasks
- Verify board, matrix and battery dimensions and connector pinouts.
- Finalize a safe charging and power-path arrangement.
- Select a 5V regulator with verified continuous-current rating.
- Select a fully assembled logic-level interface suitable for WS2812B data.
- Ensure the selected modules and connectors require no soldering.
- Test firmware on the actual controller and matrix.
- Fit-check and revise the enclosure.
- Export STEP files for every modeled mechanical part.
- Add real screenshots, measurements and the maker's own journal.

## Electronics / PCB status
The concept currently uses off-the-shelf modules and breadboard prototyping. No custom PCB has been designed yet, so there are no KiCad project files or Gerbers at this stage.

## Power and safety
A 64-pixel WS2812B matrix can draw significant current at high brightness. Do not power it through small breadboard rails or assume an MT3608 module can supply the required load. Verify battery protection, connector polarity, discharge rating, charger compatibility and regulator continuous-current rating. Use a suitable data-level interface and common ground. Keep brightness limited during initial tests and disconnect power before changing wiring.

## Maker-written sections
The maker must write their own motivation and design rationale, and record real dated decisions, iterations, failures and learning in docs/design-journal-template.md. Do not invent personal experiences.

## AI assistance
AI tools were used as helpers for planning, documentation scaffolding, starter-code assistance and CAD/code review. The maker must review, understand, modify and test deliverables and disclose AI assistance in the submission form.

**Submission type: Design submission in progress.** Do not claim the device has been physically built or tested until assembled and demonstrated.
