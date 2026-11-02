# Mechanical sources

Planned home for the parametric OpenSCAD sources, a `measurements.md` file with the measured part dimensions, and approved STL exports. Nothing exists yet.

**Parts to design** (see the [architecture](../docs/architecture.md)):

1. **Test caps:** four or five caps with slightly different socket sizes for the 12 mm switch stem, plus a small piece of top shell with a few holes. Print and try these before the PCB is designed.
2. **Caps:** 81 caps, about 15 mm square. Each has a socket that grips the switch stem and a small lip at the bottom that sits under the top shell, so it can't be pulled out.
3. **Case:**
   - teal top and bottom shells, 5° wedge, screw-assembled;
   - top shell with a hole over each switch, leaving a little room around the caps;
   - raised display band at the back, about 8 mm above the keys and following the same slope, with the display screwed under its window;
   - clear window over the screen;
   - opening in the back for the Pico's micro-USB port, and a hole for the toggle switch;
   - posts in the bottom shell for the PCB's M3 screws, plus support pillars under the middle of the PCB;
   - screw-fastened battery hatch underneath, holder at the back;
   - decoration kept in its own part of the design.

The [side cutaway](../board-pcb-mounting.png) shows how these parts fit.

Measure first and write the numbers down:
- switch: body, stem size and shape, height;
- display module and its mounting holes;
- Pico height in its socket;
- battery holder;
- toggle switch thread;
- USB plug.

Use the same coordinates as the PCB layout. Keep battery contacts and wires clear of PCB pins and screws.
