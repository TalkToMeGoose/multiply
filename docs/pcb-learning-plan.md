# PCB design as part of the project

Updated **2026-10-30**. The user is designing the PCB with AI assistance as a first PCB project. Hand-wiring remains the fallback. About €60 is a cost reference, not a hard limit: extra spending should have a clear benefit and be checked before buying.

The full sequence is in the [step-by-step guide](step-by-step.md) and the [build order](build-order.md).

## What the board contains

One two-layer board, all through-hole parts:

- **81 tactile switches**, 12 × 12 mm (legs 5.0 × 12.5 mm apart), 18 mm apart in a 9 × 9 matrix: rows to GP0–GP8, columns to GP9–GP15, GP22 and GP26 (see the pin table in the [architecture](architecture.md)). KiCad's standard 12 mm push-button footprint is a starting point; check it against the real switch.
- **Pico socket:** two rows of female headers, each made of four 1 × 5 pieces, 17.78 mm apart. The Pico H plugs in and stays removable. Its micro-USB port faces the rear edge.
- **Display header:** 8 right-angle male pins for the display cable, with pin 1 marked on the silkscreen. Put it beside the display, under the display band, with room for the flat plugs to point sideways.
- **Power input:** two pads for the battery lead and switch wires, a 1N4001 diode (DO-41 footprint, which a Schottky also fits) into VSYS, and optionally a fuse footprint bridged with a wire link.
- **Mounting holes:** M3 holes for screwing the PCB onto posts in the bottom shell: near the corners, a couple along the sides, and two at the back under the display band. Keep them in the gaps between switches. Leave clear areas where support pillars press from underneath.

No regulator chip, LEDs, per-key diodes or assembly service. The Pico and display stay as plug-in modules.

A rough size is 170 mm wide by about 220 mm tall, with the Pico and display header at the back, under the display band. Check what that size costs early (see below).

## Learn and review in small steps

1. **One row first.** In KiCad, draw one row of nine switches. Trace a key from its row wire to its column wire and explain what a press changes. Then copy the pattern for all nine rows.
2. **Add the rest:** Pico socket, display header, power pads and diode. Use the pin table, and check it against the [official Pico pinout](https://datasheets.raspberrypi.com/pico/Pico-R3-A4-Pinout.pdf).
3. **Check footprints against the real parts.** Switch leg spacing and contact pairs, hole sizes, socket spacing. Print the layout 1:1 on paper and push the real parts through it.
4. **Lay out with the case.** Place the switches at the tested pitch, then add mounting holes, the support areas and the USB path. Use the same coordinates in the case CAD.
5. **Route and check.** Draw the traces, run the electrical and design-rule checks, look at the 3D view, and review the manufacturing files. AI can help with the repetitive parts and with checking; understanding each decision is the learning.
6. **Get the real delivered price.** Include the whole batch, VAT and shipping. Write the new device total into the [order list](order-list.md) before ordering.
7. **Assemble and bring up.** Socket, header and power parts first. Then switches one row at a time, with a continuity check after each row.

## Cost discipline

- Designing in KiCad is free. Get a first quote for the rough outline before spending a lot of time on routing, and refresh it when the files are ready.
- Track the net change: add the PCB batch, shipping and tax; subtract only wiring that is actually no longer needed.
- Allow for a possible second board revision rather than assuming the first is perfect.
- The old €25–45 PCB figure was never a quote. Replace it with a real configured price.
