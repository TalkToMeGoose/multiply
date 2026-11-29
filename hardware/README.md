# Hardware & wiring guide

Updated **2026-11-29** for the **18-key hand-wired mechanical-switch** design (no custom PCB needed).

The full pin table is also in [docs/architecture.md](../docs/architecture.md), and the battery circuit is in [docs/power.md](../docs/power.md). Always double-check both the **GPIO name** (e.g. `GP18`) and the **physical Pico pin number** (e.g. `pin 24`)—they are not the same.

The GPIO names are printed on the Pico's **underside**. The labels for `GP16` and `GP17` are hidden under the black plastic header strip: they're the last two pins at the end away from USB.

## Key wiring diagram

![Key wiring diagram](key-wiring.png)

X-ray view from above, drawn to scale ([SVG](key-wiring.svg), made by [`tools/render-key-wiring.py`](../tools/render-key-wiring.py)).

## Pico H wiring map (USB port at the top)

```text
                      ┌─────[ USB ]─────┐
    Top row 1  ◀── GP0 │  1         40 │ VBUS    (leave empty)
    Top row 2  ◀── GP1 │  2         39 │ VSYS  ◀── Battery + (via switch & diode)
   Key ground  ◀── GND │  3         38 │ GND   ◀── Battery −
    Top row 3  ◀── GP2 │  4         37 │ 3V3_EN  (leave empty)
    Top row 4  ◀── GP3 │  5         36 │ 3V3   ──▶ Display VCC
    Top row 5  ◀── GP4 │  6         35 │ VREF    (leave empty)
    Top row 6  ◀── GP5 │  7         34 │ GP28    (spare)
       (free)      GND │  8         33 │ GND     (free)
    Top row 7  ◀── GP6 │  9         32 │ GP27    (spare)
    Top row 8  ◀── GP7 │ 10         31 │ GP26  ──▶ Bottom row 9
    Top row 9  ◀── GP8 │ 11         30 │ RUN     (leave empty)
 Bottom row 1  ◀── GP9 │ 12         29 │ GP22  ──▶ Bottom row 8
       (free)      GND │ 13         28 │ GND     (free)
 Bottom row 2  ◀─ GP10 │ 14         27 │ GP21  ──▶ Display BLK (backlight)
 Bottom row 3  ◀─ GP11 │ 15         26 │ GP20  ──▶ Display RES (reset)
 Bottom row 4  ◀─ GP12 │ 16         25 │ GP19  ──▶ Display SDA (data)
 Bottom row 5  ◀─ GP13 │ 17         24 │ GP18  ──▶ Display SCL (clock)
       (free)      GND │ 18         23 │ GND   ◀── Display GND
 Bottom row 6  ◀─ GP14 │ 19         22 │ GP17  ──▶ Display CS  (chip select)
 Bottom row 7  ◀─ GP15 │ 20         21 │ GP16  ──▶ Display DC  (data/cmd)
                      └─────────────────┘
```

## Key wiring notes

1. **Shared ground rail:** solder one continuous bare copper wire across **one pin of all 18 mechanical switches** and connect it to `GND` (pin 3, next to `GP1`; any `GND` pin works).
2. **Individual key wires:** one wire per key. Solder the stripped end of a female Dupont lead to the free pin of each switch and push the female plug straight onto the Pico H's header pin.
   - A half wire (10 cm) reaches the middle keys.
   - The outer keys need a whole 20 cm wire with one plug cut off. Bottom-row `8` and `9` go to `GP22`/`GP26` on the far side of the Pico and need the most length.
   - See the [build log](../docs/build-log.md) for per-key estimates.
3. **Soldering to switch pins:** solder on the outer half of each pin, away from the plastic, and keep each touch under about 3 seconds.
4. **Power safety check before turning on:**
   - Display `VCC` goes to **`3V3` (pin 36)**—**never `VBUS` (pin 40)**.
   - The 1N4001 diode's **silver stripe points toward `VSYS` (pin 39)**.
   - Beep-test with a multimeter that `VSYS` and `3V3` are **not** shorted to `GND` before plugging in USB or batteries.
