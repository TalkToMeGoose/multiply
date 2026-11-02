# Step-by-step guide

Written **2026-10-29** for a first electronics project, and simplified on **2026-10-30**: no dot array, a 2-inch IPS screen, and 12 mm switches with push-on caps. It takes you from ordering parts to a finished board, in small steps. Each step ends with a **Done when** check. Don't move on until it passes; that way a mistake shows up while it is still small and cheap to fix.

You don't need to understand everything now. Each phase teaches what the next one needs. You can ask Claude for help at any step: writing test code, drawing the test caps, setting up KiCad, or checking your work.

## The whole project in one minute

1. **Get ready and order** the parts.
2. **Make the screen work** on a breadboard.
3. **Try four keys** on the breadboard.
4. **Measure the parts and print a few test caps.**
5. **Draw the circuit** in KiCad.
6. **Lay out the PCB and the case together.**
7. **Order the PCB.**
8. **While it ships:** finish the program, print the caps, design the case.
9. **Assemble** the PCB and push on the caps.
10. **Print the case and finish.**

Rough guess: 15–25 evenings over about two months, including waiting for deliveries. That's an estimate, not a promise.

**Ways to keep it simple**
- Nothing is thrown away. The parts you test on the breadboard go into the finished device.
- Build the case plain first. Decoration can be a reprint later, because the keys and electronics don't depend on the top shell.
- Start with sticker labels. Try printed-in labels only if you feel like it.
- Write down every measurement and software version as you go, in the folder it belongs to.

---

## Phase 1: Get ready and order (1 evening)

**1. Check your tools.** You need:
- a soldering iron and electronics solder;
- flush cutters and a small screwdriver;
- a multimeter that beeps for continuity;
- calipers;
- a computer and a micro-USB data cable (some cables only charge).

Borrow or buy what's missing; the [order list](order-list.md) suggests options.
**Done when:** you have each tool, or it's in your basket.

**2. Confirm printer access.** Whose printer, when you can use it, what it costs, and which colours are available: teal and off-white, plus black if you want to try printed-in labels.
**Done when:** you know where and when you'll print.

**3. Place the two orders.** BerryBase and Welectron, as listed in the [order list](order-list.md). The screen was low on stock on 30 October, so don't wait long. Check stock at checkout. Buy three AA cells locally.
**Done when:** both orders are confirmed.

## Phase 2: Make the screen work (about 2 evenings)

**4. Put CircuitPython on the Pico.**
- Download the CircuitPython `.uf2` file for the Raspberry Pi Pico from [circuitpython.org](https://circuitpython.org/board/raspberry_pi_pico/).
- Hold the white BOOTSEL button on the Pico while plugging in USB. A drive called `RPI-RP2` appears; copy the file onto it.
- The Pico restarts as a drive called `CIRCUITPY`.
- Install an editor: [Mu](https://codewith.mu/) or [Thonny](https://thonny.org/).

**Done when:** your own code makes the Pico's little LED blink.

**5. Wire the display on the breadboard.**
- Clip the two breadboards together and press the Pico into the middle of one.
- On the other, push in a strip of 8 male header pins and plug the display cable's eight plugs onto it.
- Connect each wire with jumpers, following the pin table in the [architecture](architecture.md):

| Display wire | Pico |
| --- | --- |
| VCC | 3V3 OUT (pin 36) |
| GND | GND |
| DIN | GP19 (pin 25) |
| CLK | GP18 (pin 24) |
| CS | GP17 (pin 22) |
| DC | GP16 (pin 21) |
| RST | GP20 (pin 26) |
| BL | GP21 (pin 27) |

**Never connect the display's VCC to 5 V or VBUS.**
**Done when:** you have checked every wire against the table, with USB unplugged.

**6. Show a test equation.**
- Copy the display libraries (`adafruit_st7789` and `adafruit_display_text`) from the matching Adafruit library bundle into `CIRCUITPY/lib`.
- Run a test that shows a big coloured `6 × 7` with `= 42` underneath.
- Fix rotation or colour order if they're wrong.

**Done when:** the numbers are big and clear, the colours are right (6 and 42 blue, 7 orange), the `×` sign looks right, and `9 × 9` / `= 81` fits.

**7. Check it from her seat.** Put the breadboard roughly where the device will sit and have your daughter sit normally.
**Done when:** she can read it comfortably. The IPS screen keeps its colours at an angle, so the display shouldn't need tilting. If something is hard to read, note why: too small, glare, or the wrong colours.

**8. Try battery power** (and learn what your circuit draws).
- Tin the battery holder's wire ends with a little solder so they push into the breadboard.
- Wire: battery red → toggle switch → 1N4001 diode → Pico VSYS (pin 39). The diode's stripe points towards the Pico. Battery black → GND.
- Put the multimeter in series in the red lead, set to mA, and write down the current with the screen lit.
- Move the meter's red probe back to the V socket afterwards.

**Done when:** the screen works on batteries, the switch turns everything off, and you have the current written down. Then unplug the batteries for now.

## Phase 3: Try four keys (1 evening)

**9. Find a switch's contact pairs.** Use the multimeter's beep mode on the four legs. Two pairs beep all the time: they're connected inside. Across the pairs, it beeps only while you press.
**Done when:** you can sketch a switch and mark its two pairs.

**10. Build a 2 × 2 key matrix.**
- Put four of the 12 mm switches across the centre gap of the second breadboard. They're made to fit there.
- Wire two rows to GP0 and GP1, and two columns to GP9 and GP10. Each switch connects one row to one column.
- Run a small `keypad.KeyMatrix` program that shows the right equation for each key (`1×1`, `1×2`, `2×1`, `2×2`).
- Let your daughter press them: is the 2.5 N press comfortable?

**Done when:**
- each key shows its own equation;
- holding a key doesn't repeat;
- while holding one key, pressing another shows the new one.

You've now proven the display, the keys, the power and the pin plan, before drawing anything.

## Phase 4: Measure the parts and print test caps (1–2 evenings plus printing)

**11. Measure the parts** with calipers, and write the numbers into `mechanical/measurements.md`:
- the switch: body, height to the top of the stem, the stem's size and shape, leg spacing;
- the display: outline, mounting holes, where the connector is, thickness;
- the Pico plugged into its female headers: total height;
- the battery holder;
- the toggle switch: thread diameter and body;
- the micro-USB plug.

**Done when:** every number is written down.

**12. Print a few test caps.** With Claude's help in OpenSCAD:
- four or five caps with slightly different socket sizes for the stem;
- a small piece of top shell with a few holes, to check the lip and clearance.

See the keys section in the [architecture](architecture.md).
**Done when:** they're printed.

**13. Get the caps right.** Push each cap onto a real switch.
- Pick the socket size that pushes on firmly and doesn't fall off when you shake it.
- Press in the middle and at the corners: every press should click. If wide caps wobble too much, try 13–14 mm caps.
- While you're at it, try a sticker label on one cap and printed-in text on another.

**Done when:** you like the fit and feel, and have written down the winning sizes.

## Phase 5: Draw the circuit (2–4 evenings)

**14. Install KiCad** and follow its official getting-started tutorial once, to learn the basics.

**15. Draw the schematic.**
- One row of nine switches first. Then the full 9 × 9.
- The Pico socket, the 8-pin display header, and the battery pads with the diode into VSYS.
- Use the pin table in the [architecture](architecture.md).
- Run the electrical rules check.

**Done when:** the check is clean and you can explain how pressing `6×7` connects row 6 to column 7.

## Phase 6: Lay out the PCB and the case together (3–5 evenings)

**16. Check the footprints.** Print the PCB layout 1:1 on paper and push the real switch, header pieces and diode through it.
**Done when:** every leg goes through its hole.

**17. Place the parts.**
- Switches 18 mm apart.
- The Pico socket at the top, with its USB port at the back edge.
- The right-angle display header beside the display, under the raised band, with room for the flat plugs. The power pads near the back.
- M3 screw holes for fixing the PCB to the case posts (two of them at the back, under the band), and clear areas for support pillars underneath.

**18. Get a first price.** Upload the rough outline to a PCB maker for a quote: for example JLCPCB, or AISLER in the EU, which avoids customs. Include shipping and tax.
**Done when:** you know roughly what the board costs.

**19. Route the traces** (connect everything with copper). Run the design-rule check and look at the 3D view.

**20. Draw the case outline** in OpenSCAD, using the same coordinates as the PCB, so every top-shell hole sits over its switch.
**Done when:** the design-rule check is clean, a fresh paper print still fits the parts, and the price is OK.

## Phase 7: Order the PCB (1 evening)

**21.** Export the manufacturing files (Gerbers and drill file), upload them, check the maker's preview picture carefully, and order. Write the real cost into the [order list](order-list.md).
**Done when:** the board is ordered.

## Phase 8: While the PCB ships (1–3 weeks)

**22. Finish the program** on the breadboard: all 81 equations and colours, plus:
- the faint `? × ?` / `= ?` at power-up;
- idle backlight-off after about 5 minutes;
- the low-battery stop.

Add a test that loops through all 81 equations on screen, so you can check them without keys.

**23. Print the 81 caps,** and make the labels.

**24. Design the case:**
- plain first;
- 5° wedge with the raised display band at the back, following the same slope;
- holes for the caps, screen window, USB opening and switch hole at the back;
- battery hatch underneath.

The [side cutaway](../board-pcb-mounting.png) shows how it all fits.

## Phase 9: Assemble (2–3 evenings)

**25. Inspect the bare board.** Compare it with your layout and check that the screw holes line up with the case posts.

**26. Solder the small things first.**
- Pico socket: plug the Pico into the headers while soldering them, so they stay straight.
- Display header.
- Diode: stripe towards VSYS.
- Battery and switch wires.

Before plugging in the Pico, beep-test that VSYS and 3V3 are **not** connected to GND.
**Done when:** the Pico and display work on the board from USB.

**27. Solder the switches one row at a time.** After each row, run the program and press all nine keys of that row.
**Done when:** all 81 keys show the right equation.

**28. Push the caps on,** in the right order: row 1 is `1×1` to `1×9`, row 9 is `9×1` to `9×9`.

**29. Check the power** with the checks at the bottom of the [power plan](power.md):
- nothing flows when switched off;
- nothing flows into the batteries while USB is plugged in;
- it works on batteries alone and on USB alone.

## Phase 10: Case and finish (2–3 evenings plus printing)

**30. Print the case.** Screw the PCB onto the bottom shell's posts, then fit the battery holder, toggle switch, display and clear window. Put the top shell over the caps.

**31. Run the acceptance checks** in the [specification](specification.md).

**32. Hand it over.** Decoration, printed-in labels or a nicer shell can come later as reprints.
