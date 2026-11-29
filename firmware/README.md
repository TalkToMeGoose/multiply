# Firmware

Stack: **CircuitPython** with `keypad.Keys` (one GPIO per key, no matrix), `adafruit_st7789` for the 1.54" ST7789 screen (240 × 240), and `adafruit_display_text`.

## Versions in use

| Item | Version |
| --- | --- |
| CircuitPython | **10.3.2** (build of 2026-11-11), Raspberry Pi Pico variant, installed through Thonny on 27 November 2026 |
| Library bundle | Adafruit CircuitPython bundle for **10.x** (`-mpy`) |
| Libraries in `CIRCUITPY/lib` | `adafruit_st7789.mpy`, `adafruit_display_text/` |
| Editor | Thonny, interpreter *CircuitPython (generic)* |
| Font | Built-in `terminalio.FONT` so far. Record the licence here if a custom font is added. |

## Programs

| File | What it does | Status |
| --- | --- | --- |
| [`screen_test.py`](screen_test.py) | White frame plus a cycling `6 x 7` / `42` (even answers blue, odd answers orange) | ✅ Works (27 November) |

To run one, open it in Thonny and save it to the Pico as `code.py`. It then starts by itself whenever the Pico gets power.

## Screen settings that work

```python
display = ST7789(bus, width=240, height=240, rowstart=80, backlight_pin=board.GP21)
```

- **`rowstart=80`** is right for this screen.
- With `rotation=0` the picture is upright when the wires leave the screen's **bottom** edge. Use `rotation=180` if the case puts the wires at the top, and re-check the white frame of `screen_test.py`: if one edge shows random dots, try `rowstart=0`.

## Still to build

1. Two-key test: `keypad.Keys` on `GP0` and `GP9`, updating the screen when a key is pressed (step-by-step steps 7–8).
2. The full program. The behaviour is in the [specification](../docs/specification.md) and the firmware section of the [architecture](../docs/architecture.md):
   - the power-up screen;
   - top row sets the first number, bottom row the second;
   - idle backlight-off after 5 minutes;
   - the low-battery stop.

Keep the pin numbers in one place at the top of the program, matching the pin table in the architecture.
