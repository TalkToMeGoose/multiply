# Build log

What has actually been built and tested, with the lessons learned along the way. The plan itself is in the [step-by-step guide](step-by-step.md).

## Where things stand (29 November 2026)

| Part | Status |
| --- | --- |
| Parts | ✅ All arrived (ordered 21 November). Receipts checked against the [order list](order-list.md) on 29 November: they match. |
| Pico H + CircuitPython | ✅ CircuitPython 10.3.2 installed, LED blink test passed (27 November). |
| Screen | ✅ Wires soldered on, wired to the Pico and tested (27 November). |
| Key switches | 🟡 One spare switch soldered for practice (29 November). Not tested in code yet. |
| Wiring the 18 keys | ⬜ Not started. Planned in the [key wiring diagram](../hardware/key-wiring.png). |
| Battery holder, rocker switch, diode | ⬜ Not started. |
| Measuring parts, 3D printing (plate, caps, case) | ⬜ Not started. |
| Firmware | 🟡 Screen test only ([`firmware/screen_test.py`](../firmware/screen_test.py)). |

Step-by-step guide progress: steps 1–5 done; step 7 started (one switch soldered); steps 6 and 8–18 to do.

## Next steps

1. **Two-key test (steps 7–8):** a second switch, then the `keypad.Keys` test script. Wire switch 1 to `GP0` + `GND` (pins 1 and 3) and switch 2 to `GP9` + `GND` (pins 12 and 13).
2. **Battery test (step 6):** 3 × AA → rocker switch → 1N4001 → `VSYS`, and measure the current.
3. **Measure the parts** with calipers into [mechanical/measurements.md](../mechanical/measurements.md). The case design waits for these numbers.
4. **Print the 2-key test plate.** It needs no measurements, so it can happen any time.

## 27 November: Pico and screen

**Pico H**
- Installed **CircuitPython 10.3.2** (build of 2026-11-11) from Thonny: *Configure interpreter → CircuitPython (generic) → Install or update CircuitPython (UF2)*, variant *Raspberry Pi • Pico*. Thonny talks to it on a COM port.
- The onboard LED blink test worked.
- Libraries copied from the Adafruit **bundle for 10.x** into `CIRCUITPY/lib`: `adafruit_st7789.mpy` and the `adafruit_display_text` folder. The bundle also contains an unrelated `st7789.mpy`, which isn't needed.

**Screen (ZJY 1.54" IPS 240 × 240, ST7789)**
- The module's 8 holes are labelled `GND VCC SCL SDA RES DC CS BLK`. `SCL`/`SDA` are the SPI clock and data lines (not I2C).
- **No pin header came with it**, so the wires are soldered straight into the holes. An 8-wire strip was peeled off the Dupont ribbon and cut in half: one half for the screen, the other half kept for keys.
- Wires go in **from the back** and are soldered on the label side, where the labels stay visible. This was much easier than laying the wire on top of the pad, which was tried first.

| Screen | Wire | Pico | Pin |
| --- | --- | --- | --- |
| DC | green | `GP16` | 21 |
| CS | yellow | `GP17` | 22 |
| GND | black | `GND` | 23 |
| SCL | grey | `GP18` | 24 |
| SDA | purple | `GP19` | 25 |
| RES | blue | `GP20` | 26 |
| BLK | orange | `GP21` | 27 |
| VCC | white | `3V3` | 36 |

- The labels for `GP16` and `GP17` on the Pico's underside are hidden under the black plastic header strip. They're the last two pins at the end away from USB.
- **Checks before power:** multimeter beep test showed no short between `GND` and `VCC`, and all 8 wires conduct from plug to pad. The first GND/VCC joints were overheated (burnt flux) but are electrically fine.
- **Result:** [`firmware/screen_test.py`](../firmware/screen_test.py) works. `rowstart=80` is correct for this screen (the picture fills it edge to edge). The picture is upright when the wires leave the **bottom** edge; `rotation=180` would flip it if the case needs the wires at the top.
- Good to know:
  - Thonny's STOP button prints `KeyboardInterrupt`. That's normal, not an error.
  - Once a program stops, CircuitPython shows its console text on the screen.
  - Saved as `code.py`, the program starts by itself whenever the Pico gets power.
- Also confirmed: the screen shows 240 × 240 BMP pictures (`displayio.OnDiskBitmap`), and `gifio` can play short GIFs. The ~1 MB drive limits a full-screen video-style GIF to a few seconds.

## 29 November: first key switch and wiring plan

- Soldered one spare Cherry MX Blue for practice. Solder on the outer half of each pin, away from the plastic, with each touch under about 3 seconds.
- Drew the [key wiring diagram](../hardware/key-wiring.png) (to scale, x-ray view from above):
  - **one wire per key**, from each switch's right pin to its own Pico pin;
  - plus **one shared bare-copper ground wire** across the left pin of all 18 switches;
  - the ground wire's plug lead goes to `GND` pin 3.
- **Wire lengths** (estimate, if the Pico sits centred just behind the switch plate; allow about 3 cm extra for the drop and slack):

  | Lead | Keys |
  | --- | --- |
  | 10 cm half wire is enough | top row 1–7, bottom row 5–6 |
  | 11–20 cm (full 20 cm wire with one plug cut off) | top row 8–9, bottom row 1–4 and 7–9 |

  Bottom-row 8 and 9 are the longest (about 17–20 cm) because `GP22` and `GP26` are on the far side of the Pico. Re-check once the case design fixes where the Pico sits.
- Dupont wires left: about 30 whole wires plus a few spare half wires, plenty for all keys.
- Checked the BerryBase invoice and the three Amazon orders against the order list; everything matches.
- **Case planning:** the switch plate stays a **separate part** from the top shell, so the switches can be wired on the desk and the shell can be reprinted without desoldering (see [mechanical](../mechanical/README.md)).
- **Measurements:** the Pico and the MX switch/plate sizes are standard. The screen, keycaps, rocker switch, battery holder and Pico-with-plugs height still need measuring (see [measurements](../mechanical/measurements.md)).
