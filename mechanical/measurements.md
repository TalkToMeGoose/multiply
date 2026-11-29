# Mechanical measurements

Updated **2026-11-29** for the parts actually bought (see the [order list](../docs/order-list.md)). The case can't be designed until the 📏 rows are filled in.

- ✅ values are standard sizes or from a datasheet, safe to design with.
- 📏 values must be measured on the real part with calipers. Write the number in the Value column, to 0.1 mm.

**How to measure with calipers**
- **Outside sizes:** the big outer jaws, closed gently. Don't squeeze.
- **Hole diameters:** the small inner jaws.
- **Hole positions:** measure from the board edge to the *near* side of the hole, then add half the hole's diameter. That gives the edge-to-centre distance.
- **Depths and heights:** the thin rod that slides out of the end.
- Measure each thing twice. If the two readings differ, measure a third time.

## 1. Screen — ZJY 1.54" ST7789 IPS (240 × 240)

Sets the screen window, the 4 mounting posts in the display band, and the space behind the screen for the wires.

Hold it with the pin row at the **top** (the picture is upright this way with wires leaving the bottom; it can be flipped in software).

| What | Value | Status |
| --- | --- | --- |
| Board width × height | listed 32 × 44 mm (pin row on a 32 mm edge) | 📏 verify |
| Glass outline width × height | | 📏 |
| Lit picture area width × height (measure with the screen test running) | listed ~27.7 × 27.7 mm | 📏 verify |
| Picture area: distance from the board's left edge | | 📏 |
| Picture area: distance from the board's top edge (pin row) | | 📏 |
| Mounting hole diameter (4 corner holes) | | 📏 |
| Hole centres: left–right spacing | | 📏 |
| Hole centres: top–bottom spacing | | 📏 |
| Hole centre: distance from the left edge, and from the top edge | | 📏 |
| Thickness of the board alone | | 📏 |
| Thickness of board + glass | | 📏 |
| Tallest part on the back | | 📏 |
| Space the soldered wires need behind the pin row before they can bend | | 📏 |

## 2. Switches — Cherry MX RGB Blue (18 used)

Sets the switch plate and how much room the case needs under it. The **plate line** is the small ledge around the switch body where it clips into the plate.

| What | Value | Status |
| --- | --- | --- |
| Plate cutout | 14.0 × 14.0 mm | ✅ standard |
| Plate thickness at the cutouts | 1.5 mm | ✅ standard (the clips need 1.2–1.5 mm) |
| Key pitch, centre to centre | 19.0 mm (standard 1u is 19.05 mm) | ✅ |
| Width of the switch top above the plate line | | 📏 |
| Height above the plate line (housing + stem, no cap) | | 📏 |
| Depth below the plate line to the pin tips | | 📏 |
| Depth below the plate line to the lowest wire, on the practice switch with wires soldered on | | 📏 |

## 3. Keycaps — relegendable double-layer MX caps

Sets the size of the key openings in the top shell, and how high the shell can be around the keys.

| What | Value | Status |
| --- | --- | --- |
| Base width × depth | listed 17.0 × 17.0 mm | 📏 verify |
| Cap height | | 📏 |
| Cap top above the plate line, key **up** (cap fitted on a switch) | | 📏 |
| Cap top above the plate line, key **pressed** fully | | 📏 |
| Paper insert window width × height (for the label sheet) | listed 11 × 9 mm | 📏 verify |

## 4. Controller — Raspberry Pi Pico H

Sets the Pico's mounting posts and the rear USB opening.

| What | Value | Status |
| --- | --- | --- |
| Board outline | 51.0 × 21.0 mm, 1.0 mm thick | ✅ datasheet |
| Mounting holes | 4 × Ø2.1 mm (for M2), centres 47.0 × 11.4 mm apart, 2.0 mm from the short edges and 4.8 mm from the long edges | ✅ datasheet |
| Height from the board's top to the bottom of the Dupont plugs, with the plugs on | ~22–25 mm | 📏 measure with the screen's plugs on |
| Extra space for the wires to bend away from the plugs | | 📏 |
| Your micro-USB cable: hard plug body width × height | | 📏 |
| Your micro-USB cable: hard plug body length (before the cable bends) | | 📏 |

## 5. Power switch — E-KWS10 rocker (1-pole, ON-OFF, I/O)

Sets the cutout in the back wall. The BerryBase listing values could not be checked, so measure all of these.

| What | Value | Status |
| --- | --- | --- |
| Body width × height, just under the bezel (the cutout is this plus ~0.2 mm) | | 📏 |
| Bezel (front frame) width × height | | 📏 |
| Gap between the bezel and the clip tips (the wall thickness it snaps into) | | 📏 |
| Depth behind the bezel, including the terminals | | 📏 (add ~10 mm for soldered wires) |

## 6. Battery holder — BH-331-3A (3 × AA, 150 mm leads)

Sets the battery bay and the hatch.

| What | Value | Status |
| --- | --- | --- |
| Outer length × width × height, empty | typically ~58 × 48 × 16 mm | 📏 |
| Height with the 3 cells fitted | | 📏 |
| Which end the leads come out of | | 📏 note it |
| Mounting holes (size and positions), if any | | 📏 |

## 7. Hardware and case targets

| What | Value | Status |
| --- | --- | --- |
| Case screws | M3 × ___ mm | 📏 choose once the wall heights are known |
| Clear window sheet thickness | | 📏 |
| Case outline | ~180 × 115 mm, 5° wedge | Target; confirm once the parts above are measured |

## What these numbers decide

- **Front height of the wedge:** case floor + space below the plate (switch + wires, section 2) + plate. The 5° slope adds about 10 mm of height over the 115 mm depth.
- **Height of the display band at the back:** the screen's thickness and wire space (section 1), and the Pico with its plugs (section 4) if it sits under the band.
- **Battery bay:** section 6 plus room for the leads. The hatch goes underneath.
- **Key openings in the top shell:** cap size (section 3) plus about 1 mm all round, so the caps don't rub.
- **Back wall:** the rocker cutout (section 5) and the USB opening (section 4) are both in it.
