/*
  CHROMA - ESP32-C3 DevKitM-1 + WS2812B 8x8 matrix
  DESIGN-SUBMISSION STARTER FIRMWARE - NOT HARDWARE-TESTED.

  Libraries (Arduino Library Manager):
    - Adafruit NeoPixel
    - ArduinoJson (6.x)

  Board: ESP32C3 Dev Module / compatible DevKitM-1
  DATA_PIN is a provisional GPIO assignment. Verify the exact board pinout
  and level-shifter wiring before connecting the matrix.
*/
#include <WiFi.h>
#include <WebServer.h>
#include <Preferences.h>
#include <Adafruit_NeoPixel.h>
#include <ArduinoJson.h>
#include "web_ui.h"

#define LED_DATA_PIN 4
#define LED_COUNT 64
#define LED_BRIGHTNESS 16
#define LED_TYPE (NEO_GRB + NEO_KHZ800)

const char* AP_SSID = "CHROMA-SETUP";
const char* AP_PASSWORD = "chroma64";

WebServer server(80);
Preferences prefs;
Adafruit_NeoPixel matrix(LED_COUNT, LED_DATA_PIN, LED_TYPE);
uint32_t pixels[LED_COUNT];

uint32_t parseHex(const char* s) {
  if (!s || strlen(s) != 7 || s[0] != '#') return 0;
  char* end = nullptr;
  unsigned long v = strtoul(s + 1, &end, 16);
  if (!end || *end != '\0') return 0;
  return matrix.Color((v >> 16) & 0xFF, (v >> 8) & 0xFF, v & 0xFF);
}
String toHex(uint32_t c) {
  char out[8];
  snprintf(out, sizeof(out), "#%02X%02X%02X", (unsigned)((c >> 16) & 0xFF),
           (unsigned)((c >> 8) & 0xFF), (unsigned)(c & 0xFF));
  return String(out);
}
void showPixels() {
  matrix.setBrightness(LED_BRIGHTNESS);
  for (int i = 0; i < LED_COUNT; ++i) matrix.setPixelColor(i, pixels[i]);
  matrix.show();
}
void savePixels() {
  StaticJsonDocument<1200> doc;
  JsonArray arr = doc.createNestedArray("pixels");
  for (int i = 0; i < LED_COUNT; ++i) arr.add(toHex(pixels[i]));
  String encoded; serializeJson(doc, encoded);
  prefs.putString("design", encoded);
}
void loadPixels() {
  for (int i = 0; i < LED_COUNT; ++i) pixels[i] = 0;
  String encoded = prefs.getString("design", "");
  if (encoded.length()) {
    StaticJsonDocument<1200> doc;
    if (deserializeJson(doc, encoded) == DeserializationError::Ok) {
      JsonArray arr = doc["pixels"].as<JsonArray>();
      if (arr.size() == LED_COUNT) {
        for (int i = 0; i < LED_COUNT; ++i) {
          String value = arr[i].as<String>();
          pixels[i] = parseHex(value.c_str());
        }
      }
    }
  }
  showPixels();
}
void handleRoot() { server.send_P(200, "text/html", CHROMA_HTML); }
void handleGetDesign() {
  StaticJsonDocument<1200> doc;
  JsonArray arr = doc.createNestedArray("pixels");
  for (int i = 0; i < LED_COUNT; ++i) arr.add(toHex(pixels[i]));
  String out; serializeJson(doc, out);
  server.send(200, "application/json", out);
}
void handleSetDesign() {
  if (!server.hasArg("plain")) { server.send(400, "text/plain", "Missing JSON body"); return; }
  StaticJsonDocument<1400> doc;
  if (deserializeJson(doc, server.arg("plain")) != DeserializationError::Ok) {
    server.send(400, "text/plain", "Invalid JSON"); return;
  }
  JsonArray arr = doc["pixels"].as<JsonArray>();
  if (arr.size() != LED_COUNT) { server.send(400, "text/plain", "Expected 64 colours"); return; }
  for (int i = 0; i < LED_COUNT; ++i) {
    String value = arr[i].as<String>();
    if (value.length() != 7 || value[0] != '#') { server.send(400, "text/plain", "Invalid colour"); return; }
    pixels[i] = parseHex(value.c_str());
  }
  showPixels();
  savePixels();
  server.send(200, "application/json", "{\"ok\":true,\"saved\":true}");
}
void setup() {
  Serial.begin(115200);
  matrix.begin(); matrix.clear(); matrix.setBrightness(LED_BRIGHTNESS); matrix.show();
  prefs.begin("chroma", false);
  loadPixels();
  WiFi.mode(WIFI_AP);
  WiFi.softAP(AP_SSID, AP_PASSWORD);
  server.on("/", HTTP_GET, handleRoot);
  server.on("/api/design", HTTP_GET, handleGetDesign);
  server.on("/api/design", HTTP_POST, handleSetDesign);
  server.begin();
  Serial.print("CHROMA AP address: "); Serial.println(WiFi.softAPIP());
}
void loop() { server.handleClient(); }
