# Wiring notes — provisional only

This is an intended architecture, not a verified wiring schematic. Confirm exact pin labels and module documentation before connecting hardware.

## Intended signal path
- ESP32-C3 GPIO (provisional GPIO4) to suitable 3.3V-to-5V logic buffer to WS2812B DIN.
- ESP32 GND, matrix GND and regulated supply GND must share a common reference.
- Matrix power must come from a supply sized for the measured load. Do not route full matrix current through breadboard power rails.
- Battery, charger/protection, power path and 5V regulator must be designed as one compatible system.

## Unresolved checks
1. Confirm exact DevKitM-1 pinout and connector orientation.
2. Confirm matrix connector order from PCB markings or datasheet.
3. Obtain a fully assembled logic-level module requiring no soldering.
4. Verify regulator continuous current and thermal performance.
5. Verify battery dimensions, connector polarity, protection and discharge rating.
6. Verify charger compatibility and whether operation while charging is supported.
7. Confirm power connections use suitable connectors and wire gauge.

GPIO4 and all power choices are provisional. Keep brightness conservative until the power system is verified.
