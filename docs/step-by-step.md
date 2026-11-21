# Step-by-step guide

Updated **2026-11-21** for the **18-key mechanical-switch, no-PCB** build. Written for a first electronics project: small steps, each ending with a **Done when** check so mistakes show up early while they're easy to fix.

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

**3. Put CircuitPython on the Pico H.**
- Download the CircuitPython `.uf2` for the Raspberry Pi Pico from [circuitpython.org](https://circuitpython.org/board/raspberry_pi_pico/).
- Hold the white `BOOTSEL` button while plugging in USB → copy the `.uf2` onto `RPI-RP2` → it reboots as `CIRCUITPY`.
- Install [Mu](https://codewith.mu/) or [Thonny](https://thonny.org/) to edit `code.py`.
**Done when:** your test script blinks the Pico's onboard LED.

**4. Connect the 2-inch IPS display** straight to the Pico H's header pins using its female jumper wires (matching [architecture.md](architecture.md)):

| Display | Pico H |
| --- | --- |
| VCC | `3V3 OUT` (pin 36) — **never 5 V / VBUS** |
| GND | `GND` |
| DIN (MOSI) | `GP19` (pin 25) |
| CLK (SCK) | `GP18` (pin 24) |
| CS | `GP17` (pin 22) |
| DC | `GP16` (pin 21) |
| RST | `GP20` (pin 26) |
| BL | `GP21` (pin 27) |

**5. Show a test answer.** Copy `adafruit_st7789` and `adafruit_display_text` into `CIRCUITPY/lib` and display a giant blue `42` (with small `6 × 7` above) and an orange `81` (`9 × 9`). Check readability from your daughter's seat.
**Done when:** colours, orientation, and font size look crisp and easy to read.

**6. Test battery power.** Wire `3 × AA red → toggle switch → 1N4001 diode (stripe toward Pico) → VSYS (pin 39)` and `battery black → GND`. Measure current in mA with the screen lit and write it down.
**Done when:** the display runs on AA batteries, the switch cuts power completely, and you've recorded the current. Unplug batteries for now.

---

## Phase 3: Test two mechanical switches (1 evening)

**7. Try two keys.** Cut two female Dupont wires in half. Solder one wire to one pin of a switch, and connect the other pin to `GND`. Plug the female end onto `GP0` (top row `1`) and repeat for a second switch on `GP9` (bottom row `1`).
**8. Run a `keypad.Keys` test script** that updates `left` when `GP0` is pressed and `right` when `GP9` is pressed, redrawing the screen.
**Done when:** pressing each switch reliably updates the display without repeating, and your daughter likes how the switches feel.

---

## Phase 4: Measure & print a 2-key fit test (1 evening + printing)

**9. Measure your real parts** with calipers and record them in `mechanical/measurements.md`: display outline/mounting holes, Pico H height with Dupont plugs attached, battery holder, toggle switch thread, and MX switch body.
**10. Print a small 2-key test plate** (1.5 mm thick, two 14 × 14 mm cutouts) and **2–3 test MX keycaps** with slightly different cross-stem tolerances (skip the cap test if you bought blank MX keycaps).
**Done when:** switches snap cleanly into the plate without wobbling, and keycaps press on firmly without cracking.

---

## Phase 5: Print the case, plate, and caps (printing + 1 evening)

**11. Print the 18 keycaps** (off-white PLA, or light blue for `2, 4, 6, 8` and light orange for `1, 3, 5, 7, 9`) and make the colour-coded single-digit labels if using stickers.
**12. Print the compact 5° wedge case** (~180 × 115 mm), switch plate, and battery hatch. Start with a plain top shell if you prefer; space-motif decoration can be printed in now or reprinted later.

---

## Phase 6: Wire all 18 switches (1–2 evenings)

**13. Snap all 18 switches into the printed plate** (two rows of 9).
**14. Solder the shared ground rail:** run one continuous bare copper wire across one pin of all 18 switches and attach a female Dupont wire at the end to plug into a Pico `GND` pin.
**15. Solder the 18 signal wires:** cut 9 female–female Dupont wires in half (= 18 leads). Solder one stripped end to the free pin of each switch, and plug the female sockets onto the Pico H following the pin table in [architecture.md](architecture.md):
- Top row `1`–`9` → `GP0`–`GP8`
- Bottom row `1`–`7` → `GP9`–`GP15`; `8` → `GP22`; `9` → `GP26`

**Done when:** every single key registers its exact row and number in CircuitPython. (If two keys are swapped, just swap their plugs on the Pico!)

---

## Phase 7: Finish and test (1 evening)

**16. Load the complete firmware** (power-up screen, giant colour-coded product + optional small `6 × 7`, 5-minute idle backlight sleep, low-battery stop).
**17. Assemble the case:** fit the clear plastic screen window, mount the display, tuck in the Pico H lined up with the rear USB cutout, mount the toggle switch and battery holder, and screw the case together with M3 screws.
**18. Run the acceptance checks** in [specification.md](specification.md) and the power checks in [power.md](power.md).
**Done when:** all 81 combinations (`1×1` to `9×9`) work on AA batteries and USB, and your daughter approves!
