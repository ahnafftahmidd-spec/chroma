#!/usr/bin/env python3
"""Export the six Chroma OpenSCAD parts as STL files.

Run from any directory:
    python cad/export_parts.py

Requires OpenSCAD on PATH. STEP conversion is a separate FreeCAD operation;
see cad/convert_stl_to_step.FCMacro.
"""
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "cad" / "chroma_enclosure_refined.scad"
OUT = ROOT / "cad" / "stl"
PARTS = ("body", "cover", "tray", "diffuser", "retainer", "button")

openscad = shutil.which("openscad") or shutil.which("openscad.exe")
if not openscad:
    sys.exit("ERROR: OpenSCAD was not found on PATH. Install OpenSCAD, then rerun.")

if not SOURCE.is_file():
    sys.exit(f"ERROR: Source SCAD file not found: {SOURCE}")

OUT.mkdir(parents=True, exist_ok=True)
failed = []
for part in PARTS:
    target = OUT / f"chroma_{part}.stl"
    command = [
        openscad,
        "-D", f'view_mode="{part}"',
        "-D", "$fn=96",
        "-o", str(target),
        str(SOURCE),
    ]
    print(f"Exporting {part} -> {target.name}")
    result = subprocess.run(command, text=True, capture_output=True)
    if result.stdout:
        print(result.stdout.strip())
    if result.stderr:
        print(result.stderr.strip())
    if result.returncode != 0 or not target.is_file() or target.stat().st_size == 0:
        failed.append(part)
        print(f"FAILED: {part}")
    else:
        print(f"OK: {target.stat().st_size:,} bytes")

if failed:
    sys.exit("Some exports failed: " + ", ".join(failed))

print("\nAll six STL files exported to cad/stl/.")
print("To create STEP files, open cad/convert_stl_to_step.FCMacro in FreeCAD.")
print("Note: STL-to-STEP conversion creates faceted solids, not native parametric CAD.")
