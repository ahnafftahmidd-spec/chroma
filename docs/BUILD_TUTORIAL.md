# CHROMA — Build Tutorial

This guide describes the current CHROMA design and the steps involved in preparing a prototype. The firmware and wiring have not yet been verified on a physical build, so treat this as a prototype guide rather than a tested assembly recipe.

## 1. What the project does

CHROMA is an 8×8 (64-pixel) WS2812B RGB display controlled by an ESP32-C3. It creates its own Wi-Fi access point. A phone joins that network and opens a browser editor to draw pixel designs. The intended firmware stores the last design in ESP32 flash.

## 2. Parts

See [BOM.csv](../BOM.csv) for the parts list and listed prices. The main components are:

- ESP32-C3 DevKitM-1 development board
- WS2812B 8×8 64-LED matrix
- 3.7 V LiPo battery (proposed; power system not yet validated)
- MT3608 boost module and TP4056 charger module (proposed; suitability not yet verified)
- Breadboards and jumper wires for low-voltage prototyping
- Tactile button and keyring
- Optional diffuser sheet
- Optional 74AHCT125 logic-level buffer; direct 3.3 V data compatibility with a 5 V WS2812B matrix is not guaranteed.

The listed enclosure dimensions are provisional. Measure the exact board, matrix, battery and modules before manufacturing the enclosure.

## 3. Review the CAD

1. Install OpenSCAD from https://openscad.org/.
2. Open `cad/chroma_enclosure_refined.scad`.
3. Press **F5** to preview the model.
4. Change the `view_mode` value near the top to inspect `assembled`, `exploded`, `internal`, or an individual part mode such as `body`, `cover`, `tray`, `diffuser`, `retainer`, or `button`.
5. Measure the actual modules with calipers and update every CAD parameter marked `[MEASURE]`. The current values are estimates, not confirmed fits.
6. Select one part at a time using `view_mode`, press **F6** to render, then use **File → Export → Export as STL** for parts intended for printing.
7. Test-fit printed parts and adjust clearances for the printer and material.

The diffuser is optional. Individual STL exports, STEP exports and a native feature-based assembly are not currently included in the repository.

## 4. Prepare the firmware

1. Install Arduino IDE.
2. Add ESP32 board support using the official Espressif Arduino-ESP32 installation instructions: https://docs.espressif.com/projects/arduino-esp32/en/latest/installing.html
3. Select the ESP32-C3 board profile that matches the development board.
4. Install these libraries through Library Manager:
   - Adafruit NeoPixel
   - ArduinoJson version 6.x
5. Open `firmware/CHROMA.ino`. Keep `web_ui.h` in the same folder as the sketch; it contains the browser editor.
6. The data pin in the sketch is provisional (GPIO4). Confirm the exact board pinout before making connections.

The firmware is starter code and has not been compiled and tested on the physical board and matrix.

## 5. Prototype and electrical safety

Do not connect the proposed LiPo, TP4056 and MT3608 combination based only on this guide. The charging, protection, power-path and 5 V current requirements have not been validated. A 64-pixel matrix can draw significant current. Do not power it through a small breadboard rail or assume the MT3608 module can supply its full load.

Have an experienced adult or electronics mentor review the complete power design, battery protection, connector polarity, wire ratings and current capability before powering the matrix. For initial software checks, use a suitable current-limited bench supply and keep brightness low. Disconnect power before changing wiring. Never short, puncture, crush or leave a LiPo charging unattended.

At a high level, the intended signal arrangement is:
- A regulated 5 V supply feeds the matrix through a suitably rated power path.
- ESP32 ground and matrix ground share a common reference.
- One ESP32 GPIO provides the data signal to matrix DIN.
- A suitable logic-level buffer may be needed if direct 3.3 V data is unreliable.

The wiring diagram and notes are architecture references only, not a verified final wiring schematic.

## 6. Connect and use the editor

After the firmware has been reviewed, compiled and safely tested on the actual hardware:

1. Power on the ESP32.
2. Connect a phone to the `CHROMA-SETUP` Wi-Fi network.
3. The starter firmware currently sets the password to `chroma64`.
4. Open `http://192.168.4.1` in the phone browser.
5. Tap cells to paint them using the selected colour.
6. Use **Fill all** or **Clear** if needed.
7. Tap **Send to CHROMA** to update the display and save the design in ESP32 flash.
8. Use **Load saved** to retrieve the stored design.

These are the intended software behaviours and still require end-to-end testing on the real device.

## 7. Validation

Before considering a physical prototype complete, verify:
- Exact module dimensions and enclosure fit
- Power architecture and battery/charger compatibility
- Matrix supply current capability
- Data-signal compatibility
- Firmware compilation for the selected board
- Phone connection to the access point
- Correct updates across all 64 pixels
- Saved design persistence after a power cycle

Physical testing, product photos and a demo video are planned after funding and parts are available.

## Credits and AI disclosure

Keep links to external references, libraries and third-party designs used. AI tools assisted with planning, documentation scaffolding, starter firmware/browser-editor code and CAD/code review. Review and validate all design and code before physical manufacture or use.
