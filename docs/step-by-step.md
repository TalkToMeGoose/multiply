# Step-by-step guide

Updated **2026-11-29** for the **18-key mechanical-switch, no-PCB** build. Written for a first electronics project: small steps, each ending with a **Done when** check so mistakes show up early while they're easy to fix.

**Progress:** ✅ steps 1–5 done (27 November). 🟡 Step 7 started: one switch soldered (29 November). Details and lessons are in the [build log](build-log.md).

## The whole project in one minute

1. **Order** the parts (no PCB needed).
2. **Make the screen work** wired straight to the Pico H.
3. **Test two switches** on the desk.
4. **Measure the parts & print a 2-key plate/cap fit test.**
5. **Print the full switch plate, caps, and case.**
6. **Snap in the 18 switches and hand-wire them** (shared ground + 18 Dupont wires).
7. **Load the final CircuitPython program**, check battery power, and close the case.

Rough guess: **5–8 evenings** of hands-on work (far faster than the old 81-key PCB plan).

---

## Phase 1: Get ready and order (1 evening)

**1. Check your tools.** You need a soldering iron, solder, wire strippers/flush cutters, small screwdriver, continuity-beep multimeter, calipers, and a micro-USB **data** cable.

**2. Place your orders** from the [order list](order-list.md) (Route A for fast German shipping, or Route B for lowest cost). Buy 3 AA cells locally.
**Done when:** orders are placed and you know when you have 3D printer access.

---

## Phase 2: Make the screen work (1–2 evenings)

**3. Put CircuitPython on the Pico H.** ✅ *Done 27 November (CircuitPython 10.3.2).*
- Install [Thonny](https://thonny.org/) to edit `code.py`.
- Hold the white `BOOTSEL` button while plugging in USB, so the `RPI-RP2` drive appears.
- In Thonny, choose *Configure interpreter → CircuitPython (generic) → Install or update CircuitPython (UF2)*, variant *Raspberry Pi • Pico*. Or copy the `.uf2` from [circuitpython.org](https://circuitpython.org/board/raspberry_pi_pico/) onto `RPI-RP2` yourself.
- It reboots as `CIRCUITPY`.

**Done when:** your test script blinks the Pico's onboard LED.

**4. Connect the 1.54-inch IPS display** straight to the Pico H's header pins. ✅ *Done 27 November.* The module came without a pin header, so 8 wires with female plugs are soldered straight into its holes (in from the back, soldered on the label side). The labels on the module are the first column:

| Display label | Wire used | Pico H |
| --- | --- | --- |
| VCC | white | `3V3 OUT` (pin 36). **Never 5 V / VBUS** |
| GND | black | `GND` (pin 23) |
| SDA (data, MOSI) | purple | `GP19` (pin 25) |
| SCL (clock, SCK) | grey | `GP18` (pin 24) |
| CS | yellow | `GP17` (pin 22) |
| DC | green | `GP16` (pin 21) |
| RES (reset) | blue | `GP20` (pin 26) |
| BLK (backlight) | orange | `GP21` (pin 27) |

Beep-test with a multimeter that `GND` and `VCC` aren't joined before plugging in USB.

**5. Show a test answer.** ✅ *Done 27 November.* Copy `adafruit_st7789.mpy` and the `adafruit_display_text` folder from the Adafruit bundle (same major version as CircuitPython) into `CIRCUITPY/lib`, then run [`firmware/screen_test.py`](../firmware/screen_test.py) as `code.py`. It shows a giant blue `42` (with small `6 x 7` above) and an orange `81` (`9 x 9`). Check readability from your daughter's seat.
**Done when:** colours, orientation, and font size look crisp and easy to read.

**6. Test battery power.** Wire `3 × AA red → rocker switch → 1N4001 diode (stripe toward Pico) → VSYS (pin 39)` and `battery black → GND`. Measure current in mA with the screen lit and write it down.
**Done when:** the display runs on AA batteries, the switch cuts power completely, and you've recorded the current. Unplug batteries for now.

---

## Phase 3: Test two mechanical switches (1 evening)

**7. Try two keys.** 🟡 *One switch soldered 29 November.* Cut two female Dupont wires in half. Solder one wire to one pin of a switch, and connect the other pin to `GND`. Plug the female end onto `GP0` (top row `1`) and repeat for a second switch on `GP9` (bottom row `1`).

- Use `GND` pin 3 for the first switch and `GND` pin 13 for the second. Each sits right next to its key pin.
- To avoid melting the switch, solder on the outer half of each pin and keep each touch under about 3 seconds.
**8. Run a `keypad.Keys` test script** that updates `left` when `GP0` is pressed and `right` when `GP9` is pressed, redrawing the screen.
**Done when:** pressing each switch reliably updates the display without repeating, and your daughter likes how the switches feel.

---

## Phase 4: Measure & print a 2-key fit test (1 evening + printing)

**9. Measure your real parts** with calipers and record them in `mechanical/measurements.md`: display outline/mounting holes, Pico H height with Dupont plugs attached, battery holder, rocker switch cutout, and MX switch body.
**10. Print a small 2-key test plate** (1.5 mm thick, 14 × 14 mm cutouts, 19 mm apart; try a few cutout sizes such as 13.9 / 14.0 / 14.1 mm). No keycap test is needed: the relegendable keycaps were bought.
**Done when:** switches snap cleanly into the plate without wobbling, and the bought keycaps press on firmly.

---

## Phase 5: Print the case, plate, and caps (printing + 1 evening)

**11. Make the 18 keycap inserts:** print the digits on paper at 100% (`2, 4, 6, 8` blue; `1, 3, 5, 7, 9` orange; two of each), cut them out and slide them under the keycaps' clear covers. See [labels](../labels/README.md).
**12. Print the compact 5° wedge case** (~180 × 115 mm), the **separate** switch plate, and the battery hatch. Start with a plain top shell if you prefer; space-motif decoration can be printed in now or reprinted later. See [mechanical](../mechanical/README.md) for the parts list.

---

## Phase 6: Wire all 18 switches (1–2 evenings)

The [key wiring diagram](../hardware/key-wiring.png) shows the finished wiring to scale.

**13. Snap all 18 switches into the printed plate** (two rows of 9), all turned the same way. Write each key's number on the underside of the plate first: left and right swap when you turn it over.
**14. Solder the shared ground rail:** run one continuous bare copper wire across one pin of all 18 switches (the left pin when seen from above). A solid core from an old network cable works well. Attach a female Dupont wire at the end to plug into a Pico `GND` pin (pin 3 in the diagram).
**15. Solder the 18 signal wires:** one wire per key. Solder the stripped end to the free pin of each switch (hook it around the pin first), and plug the female sockets onto the Pico H following the pin table in [architecture.md](architecture.md):
- Top row `1`–`9` → `GP0`–`GP8`
- Bottom row `1`–`7` → `GP9`–`GP15`; `8` → `GP22`; `9` → `GP26`

A half Dupont wire (10 cm) only reaches the middle keys. For the keys further from the Pico, use a whole 20 cm wire with one plug cut off. Lay each wire along its route before cutting, and allow about 3 cm extra. The [build log](build-log.md) has estimates per key.

**Done when:** every single key registers its exact row and number in CircuitPython. (If two keys are swapped, just swap their plugs on the Pico!)

---

## Phase 7: Finish and test (1 evening)

**16. Load the complete firmware** (power-up screen, giant colour-coded product + optional small `6 × 7`, 5-minute idle backlight sleep, low-battery stop).
**17. Assemble the case:** fit the clear plastic screen window, mount the display, tuck in the Pico H lined up with the rear USB cutout, mount the rocker switch and battery holder, and screw the case together with M3 screws.
**18. Run the acceptance checks** in [specification.md](specification.md) and the power checks in [power.md](power.md).
**Done when:** all 81 combinations (`1×1` to `9×9`) work on AA batteries and USB, and your daughter approves!
