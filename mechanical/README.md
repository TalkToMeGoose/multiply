# Mechanical design

Home for the OpenSCAD sources and STL exports of the 18-key board. Nothing is designed yet: first fill in the [measurements](measurements.md) of the real parts.

## Parts to print

1. **2-key test plate.** A small 1.5 mm plate with 14 × 14 mm cutouts at 19 mm pitch, to check the switches clip in firmly. Print a few cutout sizes side by side (for example 13.9, 14.0 and 14.1 mm) and keep the one that fits best. This needs no measurements, so it can be printed first.
2. **Switch plate**, a separate part:
   - 1.5 mm thick at the 18 cutouts (two rows of 9, 19 mm pitch), with a gap between the rows for the engraved `×` strip above;
   - ribs underneath so it doesn't flex;
   - screw holes to fix it under the top shell.
3. **Top shell** (teal, 5° wedge):
   - two key openings, one per row, about 1 mm bigger all round than the 17 × 17 mm keycaps;
   - the engraved `×` between the rows;
   - the raised display band at the back with a square window for the 1.54" screen and posts for its mounting holes;
   - space decoration kept in its own module, so it can change without touching the rest.
4. **Bottom shell:**
   - the floor, with posts for the M3 case screws;
   - M2 posts for the Pico;
   - the battery bay with a hatch opening underneath;
   - the back wall with the rocker switch cutout and the micro-USB opening.
5. **Battery hatch**, screwed on, with the battery polarity marked inside.
6. **Screen window**, cut from clear plastic packaging (not printed).

No keycaps need printing: the relegendable caps were bought. The digits are paper inserts (see [labels](../labels/README.md)).

## Why the switch plate is separate from the top shell

MX switches clip into a 1.5 mm thick plate. A top shell that thin would be flimsy, so a shell with the plate built in would need thinned pockets at each key. A separate plate is simpler, and it suits a first build:

- **Wiring is easier.** The switches clip into the loose plate, and you solder all 18 on the desk with nothing in the way of the iron. Then the finished plate drops into the case.
- **The shell can be reprinted** (decoration, colour, a mistake) without desoldering any switches.
- **The fit is tested first.** The 2-key test plate proves the cutout size, and the full plate reuses it.
- **It prints well.** A flat plate prints fast and accurately, and the shell can be thicker and stronger.

The cost is one more part and a few screws.

## Old drawings

The [side cutaway](../board-pcb-mounting.png) and the other 81-key drawings in the project root show the earlier PCB plan and no longer match this design.
