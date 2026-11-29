# Architecture

Updated **2026-11-29**. Redesigned from the earlier 81-key custom-PCB layout to a compact **18-key hand-wired mechanical-switch board** with no PCB. All parts below were bought on 21 November; see the [order list](order-list.md).

Picture: [18-key concept mockup](../board-18key-mockup.jpg).

## Electronics overview

```mermaid
flowchart LR
    BAT[3 × AA] --> SW[Rocker switch]
    SW --> D[1N4001 diode]
    D --> MCU[Pico H, VSYS]
    MCU -->|3V3 OUT| LCD[1.54-inch IPS display]
    ROW1[Top row: 1–9] -->|9 direct GPIO| MCU
    ROW2[Bottom row: 1–9] -->|9 direct GPIO| MCU
    MCU -->|SPI + control, 6 GPIO| LCD
```

A **Raspberry Pi Pico H** (with pre-soldered headers) reads 18 mechanical switches directly—one GPIO pin per key—and drives a **1.54-inch colour IPS display**. No custom PCB, no key matrix, and no soldering on the Pico itself. See the [order list](order-list.md) and [power plan](power.md).

### Components

| Component | Key facts | Status |
| --- | --- | --- |
| **Raspberry Pi Pico H** (RP2040) | 26 usable GPIO, two SPI controllers, USB, built-in 1.8–5.5 V input regulator. Headers pre-fitted so female Dupont wires plug straight on. | **Chosen.** €5.50 at BerryBase. Pico 2 H (€6.50) is an equal alternative. |
| **1.54" ST7789 IPS SPI LCD** | 240 × 240, 3.3 V logic and supply (**never connect VCC to 5 V**). IPS so colours stay true at an angle. Pins labelled `GND VCC SCL SDA RES DC CS BLK`. CircuitPython needs `rowstart=80`. | **Bought** (DONGKER, €10.49, 21 November). **Wired and tested 27 November.** No pin header came with it, so wires are soldered straight on. |
| **Cherry MX RGB Blue switches** (23×) | 18 installed + 5 spare. Clicky, clear housing (no LED fitted). Standard 14 × 14 mm plate cutout, 1.5 mm plate thickness, 19 mm standard pitch. Two metal pins on the bottom; either pin can be either side. | **Bought** (€9.99, Amazon.de). One soldered for practice on 29 November. |
| **Relegendable double-layer MX keycaps** (24×) | 17 × 17 mm, white base with a clear cover; an `11 × 9 mm` paper insert shows the digit. | **Bought** (BTXETUEL, €13.59, Amazon.de). 18 used + 6 spare. |
| **40-wire female–female Dupont ribbon** (20 cm) | Ready-to-plug leads: solder the stripped end to a switch pin or screen pad, plug the female end onto the Pico header. One lead per key. | **Bought** (DUPK-40-FF-20, €1.80, BerryBase). 8 used for the screen. |
| **3 × AA battery holder** | 150 mm leads. | **Bought** (BH-331-3A, €0.85, BerryBase). |
| **Rocker power switch** | Small snap-in rocker, 1-pole ON-OFF, marked I/O. Snaps into a rectangular cutout in the back wall. | **Bought** (E-KWS10, €0.40, BerryBase). |
| **1N4001 diodes** (3×) | 1 A, DO-41. One in the battery lead; 2 spare. | **Bought** (€0.15, BerryBase). |

## Direct 18-GPIO pin assignment (no matrix)

Each switch connects one GPIO pin to `GND` when pressed, using the Pico's built-in pull-up resistors. **18 keys + 6 display pins = 24 of 26 GPIOs**, leaving `GP27` and `GP28` spare.

| Function | GPIO | Pico pins |
| --- | --- | --- |
| Top row `1`–`9` (first factor) | `GP0`–`GP8` | Left side, pins 1–11 |
| Bottom row `1`–`7` (second factor) | `GP9`–`GP15` | Left side, pins 12–20 |
| Bottom row `8`, `9` (second factor) | `GP22`, `GP26` | Right side, pins 29, 31 |
| Display DC | `GP16` | Pin 21 |
| Display CS | `GP17` | Pin 22 |
| Display CLK (SCK) | `GP18` | Pin 24 |
| Display DIN (MOSI) | `GP19` | Pin 25 |
| Display RST | `GP20` | Pin 26 |
| Display BL (backlight) | `GP21` | Pin 27 |
| Display VCC | `3V3 OUT` | Pin 36 |
| Battery in (through diode) | `VSYS` | Pin 39 |
| Shared switch ground + display GND + battery GND | `GND` | Any GND pins (pins 3, 8, 13, 18, 23, 28, 33, 38) |

`GP16`–`GP19` use hardware SPI0. Battery voltage (`board.VOLTAGE_MONITOR`) and USB detection (`board.VBUS_SENSE`) are internal and use no extra pins.

## Hand-wiring the 18 switches (no PCB)

```text
  Switch 1  ──┬── Dupont wire ──▶ GP0
  Switch 2  ──┼── Dupont wire ──▶ GP1
    ...       │                    ...
  Switch 18 ──┼── Dupont wire ──▶ GP26
              │
         (one bare copper wire linking one pin of all 18 switches to GND)
```

1. Snap all 18 switches into the 1.5 mm 3D-printed switch plate.
2. Run a single stripped copper wire across **one pin of every switch** (top row + bottom row linked together) and plug its end into any `GND` pin on the Pico.
3. Give each switch one female Dupont lead: strip the cut end, solder it to the second pin of the switch, and plug the female socket straight onto the Pico H's header pin.
   - A half wire (10 cm) reaches the middle keys.
   - Keys further from the Pico need a whole 20 cm wire with one plug cut off.
   - See the [key wiring diagram](../hardware/key-wiring.png).
4. Keep the Pico's display cable grouped/taped into one block so plugs don't work loose when carried.

## Power

Unchanged from the [power plan](power.md): `3 × AA → rocker switch → 1N4001 diode → Pico VSYS`. The display runs from `3V3 OUT`. Safe with USB plugged in at the same time.

## Firmware

**CircuitPython**, using `keypad.Keys` (direct GPIO, much simpler than `KeyMatrix`), `displayio`/`fourwire`, `adafruit_st7789`, and `adafruit_display_text`.

- **Scanning:** `keypad.Keys(pins, value_when_pressed=False, pull=True)` handles all 18 keys with built-in debouncing and zero ghosting.
- **State:** keeps two numbers: `left` (top row, `1`–`9`) and `right` (bottom row, `1`–`9`). Pressing any top-row key updates `left`; pressing any bottom-row key updates `right`. Held keys never repeat.
- **Display layout:** giant colour-coded product (`42` in blue `#3399FF` for even, orange `#FF9900` for odd) filling most of the screen, with a small subtle `6 × 7` above it so the active factors stay visible after fingers lift. Switching to product-only is a one-flag change in code.
- **Power-up:** faint grey `? × ?` / `?` until keys are pressed.
- **Idle sleep:** after ~5 minutes without a press, turn backlight (`GP21`) off; any press wakes the screen and applies that key immediately.
- **Low battery:** read `board.VOLTAGE_MONITOR` (ignored while `board.VBUS_SENSE` is true); below ~1.0 V/cell, show an empty-battery icon, turn off backlight, and stop.

## Keys, case, and size

- **Pitch:** standard mechanical keyboard pitch, **19 mm** centre-to-centre (9 keys = `8 × 19 + 18 ≈ 170 mm` wide, plus margins ≈ **180 mm** total width).
- **Depth:** two rows (with an engraved `×` strip between them) + ~50 mm raised display band at the back ≈ **115 mm** total depth—about half the size and filament of the earlier 81-key board.
- **Switch plate:** a **separate** 1.5 mm thick PLA plate with 18 standard **14 × 14 mm** cutouts; MX switches clip in firmly from the top. Add supporting ribs underneath so the plate doesn't flex. It sits under the top shell's key openings and is screwed to it from below.
  - The switches clip in and get wired with the plate out on the desk.
  - The decorated shell can be reprinted without desoldering anything.
  - The cutout fit is proven first on the 2-key test plate.
- **Keycaps & even/odd colour coding:** the bought relegendable caps hold colour-printed paper digits (`2, 4, 6, 8` in blue; `1, 3, 5, 7, 9` in orange) under their clear covers. See [labels](../labels/README.md). No printed keycaps needed.
- **Case:** 5° wedge with raised display band, clear plastic screen window, rear rocker-switch cutout, rear micro-USB opening, underside M3-screwed battery hatch, and space-motif shell decoration.
