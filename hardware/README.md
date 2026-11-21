# Hardware & wiring guide

Updated **2026-11-21** for the **18-key hand-wired mechanical-switch** design (no custom PCB needed).

The full pin table is also in [docs/architecture.md](../docs/architecture.md), and the battery circuit is in [docs/power.md](../docs/power.md). Always double-check both the **GPIO name** (e.g. `GP18`) and the **physical Pico pin number** (e.g. `pin 24`)—they are not the same.

## Pico H wiring map (USB port at the top)

```text
                      ┌─────[ USB ]─────┐
    Top row 1  ◀── GP0 │  1         40 │ VBUS    (leave empty)
    Top row 2  ◀── GP1 │  2         39 │ VSYS  ◀── Battery + (via switch & diode)
       (free)      GND │  3         38 │ GND   ◀── Battery −
    Top row 3  ◀── GP2 │  4         37 │ 3V3_EN  (leave empty)
    Top row 4  ◀── GP3 │  5         36 │ 3V3   ──▶ Display VCC
    Top row 5  ◀── GP4 │  6         35 │ VREF    (leave empty)
    Top row 6  ◀── GP5 │  7         34 │ GP28    (spare)
       (free)      GND │  8         33 │ GND     (free)
    Top row 7  ◀── GP6 │  9         32 │ GP27    (spare)
    Top row 8  ◀── GP7 │ 10         31 │ GP26  ──▶ Bottom row 9
    Top row 9  ◀── GP8 │ 11         30 │ RUN     (leave empty)
 Bottom row 1  ◀── GP9 │ 12         29 │ GP22  ──▶ Bottom row 8
       (free)      GND │ 13         28 │ GND   ◀── Shared ground from all 18 keys
 Bottom row 2  ◀─ GP10 │ 14         27 │ GP21  ──▶ Display BL  (backlight)
 Bottom row 3  ◀─ GP11 │ 15         26 │ GP20  ──▶ Display RST (reset)
 Bottom row 4  ◀─ GP12 │ 16         25 │ GP19  ──▶ Display DIN (data)
 Bottom row 5  ◀─ GP13 │ 17         24 │ GP18  ──▶ Display CLK (clock)
       (free)      GND │ 18         23 │ GND   ◀── Display GND
 Bottom row 6  ◀─ GP14 │ 19         22 │ GP17  ──▶ Display CS  (chip select)
 Bottom row 7  ◀─ GP15 │ 20         21 │ GP16  ──▶ Display DC  (data/cmd)
                      └─────────────────┘
```

## Key wiring notes

1. **Shared ground rail:** solder one continuous bare copper wire across **one pin of all 18 mechanical switches** and connect it to `GND` (e.g. pin 28).
2. **Individual key wires:** cut 9 female–female Dupont jumper wires (20 cm) in half (= 18 leads). Solder the stripped end to the free pin of each switch and push the female plug straight onto the Pico H's header pin.
3. **Power safety check before turning on:**
   - Display `VCC` goes to **`3V3` (pin 36)**—**never `VBUS` (pin 40)**.
   - The 1N4001 diode's **silver stripe points toward `VSYS` (pin 39)**.
   - Beep-test with a multimeter that `VSYS` and `3V3` are **not** shorted to `GND` before plugging in USB or batteries.
