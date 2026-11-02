# Firmware

Planned stack: CircuitPython with `keypad.KeyMatrix`, `adafruit_st7789` for the Waveshare 17344 display, and `adafruit_display_text`. No firmware exists yet.

Start on the breadboard (see the [step-by-step guide](../docs/step-by-step.md)):

1. Show a big coloured `6 × 7` over `= 42` on the display.
2. Read a 2 × 2 key matrix.
3. Grow to the full program.

The behaviour to build is in the [specification](../docs/specification.md) and the firmware section of the [architecture](../docs/architecture.md):
- the power-up sign;
- the newest press winning while up to two keys are held;
- idle backlight-off;
- the low-battery stop.

There is no dot array; it was dropped on 30 October and could be added back later in software.

Keep the pin numbers in one place at the top of the program, matching the pin table in the architecture. Record the CircuitPython version, the library bundle version and the font licence here when you start.
