# Build order and dependencies

Updated **2026-10-30**. One complete device: AA power, a custom PCB designed with AI assistance, 12 mm switches with push-on caps, and a 2-inch IPS screen. The separate 3 × 3 device stays skipped. Breadboard bench tests with the purchased parts come first; all parts go into the final build.

For the same sequence in plain, beginner-sized steps, use the [step-by-step guide](step-by-step.md). This page shows how the stages depend on each other.

## Stages

| Stage | Work | Needs first |
| --- | --- | --- |
| 1. Order | Check tools and printer access. Place the BerryBase and Welectron orders from the [order list](order-list.md). | Nothing. |
| 2. Bench test | Install CircuitPython. Run the display on a breadboard and check the big equation and colours. Wire four keys as a 2 × 2 matrix and test the scanning. Measure the current draw. | The parts. |
| 3. Measure and test caps | Measure the switch (including its stem), display, Pico in its socket, battery holder and toggle switch. Print a few test caps and a small piece of top shell; pick the socket size and cap size. | The parts. Can run alongside stage 2. |
| 4. Schematic | Draw the circuit in KiCad: one row first, then the full matrix, the Pico socket, display header, power input and diode. | Stage 2 (the pin assignment is proven). |
| 5. PCB and case layout together | Place the switches, Pico socket, display header, power parts and screw holes. Draw the case outline using the same coordinates. Get a first PCB quote. | Stages 3 and 4. |
| 6. Finish and order the PCB | Route, run the design-rule check, print 1:1 on paper and push the real parts through. Get the final quote and update the budget. Order. | Stage 5. |
| 7. While the PCB ships | Write the full firmware on the breadboard setup. Finish the case design. Print the caps. Prepare the labels. | Stage 6. |
| 8. Assemble | Inspect the bare board. Solder the Pico socket, display header and power parts first, then the switches row by row, checking each row. Push on the caps. | The PCB has arrived. |
| 9. Case and finish | Print the case (plain first is fine), assemble, and run the acceptance checks in the [specification](specification.md). Decoration can be a later reprint. | Stage 8 working. |

## Dependency map

```mermaid
flowchart TD
    A[Order parts] --> B[Bench test: display, 4 keys, current]
    A --> C[Measure parts + test caps]
    B --> D[Schematic]
    C --> E[PCB + case layout together]
    D --> E
    E --> F[Check, quote, order PCB]
    F --> G[Firmware, caps, labels]
    F --> H[Assemble and test the PCB]
    G --> H
    H --> I[Print case, assemble, final checks]
```

## Dimensions to fix before ordering the PCB

- Key pitch (18 mm), matrix orientation, and the 12 mm switch footprint (legs 5.0 × 12.5 mm) with its contact pairs.
- PCB outline, M3 screw holes into the case posts (two at the back, under the display band), and support points under the middle of the board.
- Top-shell holes lined up over the switches, with a little clearance around the caps and room for the caps' lips underneath.
- Pico socket position and height, with a straight path from the micro-USB port to the rear opening.
- Right-angle display header beside the display, under the display band, with room for the flat plugs to point sideways. Also the cable route, and where the connector clip sits.
- Power: battery lead and switch wire pads, the diode (DO-41 footprint), an optional fuse footprint, and room for the battery holder and hatch underneath.
- Front and rear case heights and the display band's height, from the measured Pico and display stack.

Corner radii, label artwork and decoration can change later without touching the PCB. Any change to a mounting hole or part position must be checked in both the PCB and the case files.

## Current next step

Check tools and printer access, then place the two orders in the [order list](order-list.md). The screen was low on stock on 30 October. Nothing has been ordered yet.
