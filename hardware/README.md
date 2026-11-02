# Hardware sources

Planned home for the KiCad schematic and PCB. Nothing exists yet. Follow the [PCB learning plan](../docs/pcb-learning-plan.md).

The board has:
- the 9 × 9 matrix of 12 mm switches;
- the Pico socket;
- an 8-pin display header;
- the battery input with its diode;
- M3 holes for screwing it onto the case posts.

The pin assignment is in the [architecture](../docs/architecture.md), and the power circuit is in the [power plan](../docs/power.md).

Before drawing footprints, check the real switch's contact pairs and leg spacing with the multimeter and calipers. In every wiring table, write both the GPIO name (e.g. GP18) and the physical Pico pin number (e.g. pin 24). They are not the same.
