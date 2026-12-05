# CHROMA — Build Tutorial

This guide explains how to reproduce the current CHROMA design. **Important: this is a design-stage project. The firmware and wiring have not yet been verified on a physical build.** Treat this as a prototype guide, not a tested assembly recipe.

## 1. What you are building

CHROMA is an 8×8 (64-pixel) WS2812B RGB display controlled by an ESP32-C3. It creates its own Wi-Fi access point. A phone joins that network and opens a small browser editor to draw pixel designs. The intended firmware stores the last design in ESP32 flash.

## 2. Parts

Check [BOM.csv](../BOM.csv) for the current parts list and prices. The main items are:

- ESP32-C3 DevKitM-1 development board
- WS2812B 8×8 64-LED matrix
- 3.7 V LiPo battery (proposed; power system not yet approved)
- MT3608 boost module and TP4056 charger module (proposed; suitability not yet verified)
- Breadboards and jumper wires for low-voltage prototyping
- Tactile button and keyring
- Optional diffuser sheet
- Optional 74AHCT125 logic-level buffer; it is not required for the first software prototype, but direct 3.3 V data compatibility with a 5 V WS2812B matrix is not guaranteed.

Do not buy or connect parts solely from the listed dimensions. Measure your exact board, matrix, battery and modules first.

## 3. Review the CAD before printing

1. Install OpenSCAD from https://openscad.org/.
2. Download `cad/chroma_enclosure_refined.scad`.
3. Open it in OpenSCAD and press **F5** for preview.
4. Change the `view_mode` value near the top to inspect `assembled`, `exploded`, `internal`, or an individual part mode such as `body`, `cover`, `tray`, `diffuser`, `retainer`, or `button`.
5. Before printing, measure your actual modules with calipers and update every CAD parameter marked `[MEASURE]`. The current values are placeholders, not confirmed fits.
6. Select one part at a time using `view_mode`, press **F6** to render, then use **File → Export → Export as STL**. Repeat for the parts you intend to print.
7. Test-fit printed parts before final assembly. Adjust clearances for your printer and material.

The diffuser is optional. The enclosure source is editable; the repository does not currently contain the individual STL exports or a native feature-based STEP assembly.

## 4. Prepare the firmware

1. Install Arduino IDE.
2. Add ESP32 board support using the official Espressif Arduino-ESP32 installation instructions: https://docs.espressif.com/projects/arduino-esp32/en/latest/installing.html
3. Select the ESP32-C3 board profile that matches your exact DevKitM-1.
4. Install these libraries through Library Manager:
   - Adafruit NeoPixel
   - ArduinoJson version 6.x
5. Open `firmware/CHROMA.ino`. Keep `web_ui.h` in the same folder as the sketch; it contains the browser editor.
6. The data pin in the sketch is provisional (GPIO4). Confirm the exact board pinout before any connection. The current firmware is starter code and has not been tested on the physical board.

## 5. Prototype and verify safely

Do not connect the proposed LiPo, TP4056 and MT3608 combination based only on this guide. The charging, protection, power-path and 5 V current requirements have not been validated. A 64-pixel matrix can draw significant current. Do not power it through a small breadboard rail or assume the MT3608 module can supply its full load.

Have an experienced adult or electronics mentor review the complete power design, battery protection, connector polarity, wire ratings and current capability before powering the matrix. For initial software checks, use a suitable current-limited bench supply and keep brightness low. Disconnect power before changing wiring. Never short, puncture, crush or leave a LiPo charging unattended.

At a high level, the intended signal arrangement is:
- A regulated 5 V supply feeds the matrix through a suitably rated power path.
- ESP32 ground and matrix ground share a common reference.
- One ESP32 GPIO provides the data signal to matrix DIN.
- A suitable logic-level buffer may be needed if direct 3.3 V data is unreliable.

Use the wiring diagram and notes as architecture references only; they are not a verified final wiring schematic.

## 6. Connect and use the editor

Once the firmware has been reviewed, compiled and safely tested on the actual hardware:

1. Power on the ESP32.
2. On your phone, open Wi-Fi settings and connect to `CHROMA-SETUP`.
3. The starter firmware currently sets the password to `chroma64`.
4. Open `http://192.168.4.1` in your phone browser.
5. Tap cells to paint them using the selected colour.
6. Use **Fill all** or **Clear** if needed.
7. Tap **Send to CHROMA** to update the display and save the design in ESP32 flash.
8. Use **Load saved** to retrieve the stored design.

These are the intended software behaviours; they still need end-to-end testing on the real device.

## 7. Before calling your build complete

- [ ] Exact module dimensions measured and CAD updated
- [ ] Enclosure parts printed and fit checked
- [ ] Power architecture reviewed and safely validated
- [ ] Matrix power supply confirmed for the expected current
- [ ] Data signal compatibility confirmed
- [ ] Firmware compiles for the selected board
- [ ] Phone connects to the access point
- [ ] Editor updates all 64 pixels correctly
- [ ] Saved design survives a power cycle
- [ ] Real photos and a demo video added to the repository

## 8. Be honest about project status

The repository currently describes a design-stage prototype. Do not claim the hardware works, that the battery system is safe, or that the enclosure fits every module until those things have been checked on the actual parts. Add your own build notes, measurements, photos and test results as you complete them.

## Credits and AI disclosure

Keep links to any external references, libraries and third-party designs you use. The project owner should write their own motivation and dated design journal. Disclose AI assistance in accordance with the rules of the event or program.
