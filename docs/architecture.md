# Architecture

Updated **2026-10-30**. Technical proposals first written on 2026-10-08.

**Changes on 29 October:**
- Batteries feed the Pico directly through a diode, with no booster.
- Locked display connection.
- New firmware behaviours: power-up sign, idle sleep, two-key rule, low-battery stop.
- A raised display band at the back. Drawing the side cutaway showed the Pico and display don't fit under a flat top.

**Changes on 30 October, to simplify:**
- The dot array is dropped, so the screen shows just a big equation.
- The screen is now the 2-inch IPS Waveshare 17344.
- The 6 mm switches with precision guided caps are replaced by 12 mm switches whose stems carry push-on caps, so there's no guide plate.

The separate 3 × 3 prototype stays skipped. Dimensions marked as estimates are design allowances, not manufacturing data. For the order of work, see the [step-by-step guide](step-by-step.md).

Pictures: [side cutaway](../board-pcb-mounting.png), [layers](../board-assembly.png), [layout](../board-layout.png), [tilt](../board-tilt-mockup.png), [screen and decoration](../board-array-decoration-mockup.png).

## Electronics overview

```mermaid
flowchart LR
    BAT[3 × AA] --> SW[Toggle switch]
    SW --> D[Diode]
    D --> MCU[Pico H, VSYS]
    MCU -->|3V3 OUT| LCD[2-inch IPS display]
    MATRIX[9 × 9 key matrix] -->|18 GPIO| MCU
    MCU -->|SPI + control, 6 GPIO| LCD
```

A **Pico H** in a socket on the custom PCB reads the 81 keys and drives a **2-inch colour IPS display**. The Pico has enough pins for the whole board, so no expanders or second controller are needed. See the [order list](order-list.md) and [power plan](power.md).

### Components

| Component | Key facts | Status |
| --- | --- | --- |
| Raspberry Pi Pico H, RP2040 | 26 usable GPIO, two SPI controllers, USB, built-in 1.8–5.5 V input regulator. Board about 51 × 21 mm. | **Chosen.** [Documentation](https://www.raspberrypi.com/documentation/microcontrollers/pico-series.html), [listing](https://www.berrybase.de/raspberry-pi-pico-rp2040-mikrocontroller-board-mit-headern) |
| Pico 2 H, RP2350 | Same size and pinout, more memory, €1 more. | Acceptable alternative. Use pull-up matrix scanning on it. [Listing](https://www.berrybase.de/raspberry-pi-pico-2-rp2350-mikrocontroller-board-mit-headern) |
| **Waveshare 17344**, 2-inch IPS, ST7789V | 320 × 240 in landscape. Active area 40.8 × 30.6 mm, board 58 × 35 mm. Runs on 3.3 V or 5 V, and **supply and signal voltage must match**. 8-pin PH2.0 socket plus holes for a pin header. Supplied with an 8-wire cable. IPS, so colours stay true at an angle. | **Chosen 30 October.** €10.90 at Welectron, low stock. Measure the mounting holes and connector position on the real part. [Listing](https://www.welectron.com/Waveshare-17344-2inch-LCD-Module), [wiki](https://www.waveshare.com/wiki/2inch_LCD_Module) |
| Waveshare 18366, 2.4-inch TFT, ILI9341 | Same pins and supply rule, larger board (70.5 × 43.3 mm), TFT panel whose colours fade at an angle. | Fallback if the 17344 sells out (needs the `adafruit_ili9341` driver instead). [Listing](https://www.welectron.com/Waveshare-18366-24inch-LCD-Module) |
| **BerryBase KHT1212PV73** tactile switch | 12 × 12 mm body, button 7.3 mm above the PCB, square stem made to carry a cap, 2.5 N, legs 5.0 × 12.5 mm. Rated 50 mA at 12 V, plenty for logic signals. | **Chosen 30 October.** €0.35. Measure the stem on arrival before drawing the caps' socket. [Listing](https://www.berrybase.de/kurzhubtaster-printmontage-vertikale-montage-12x12mm-h-7-30mm) |
| BerryBase KHT66PV43, 6 × 6 mm | Cheaper (€0.13) but only 4.3 mm tall with a tiny button, so caps need a precision guide plate. | Dropped 30 October; possible only if the budget matters more than simplicity. |

Avoid touch versions, bare LCD panels, Raspberry Pi display HATs, and Pico plug-on displays (they use the pins the matrix needs).

## Matrix and pins

Each key connects one row wire to one column wire when pressed. Nine rows and nine columns use **18 GPIO**. The display needs **6 GPIO** (clock, data, chip select, data/command, reset, backlight). That makes **24 of 26**, with GP27 and GP28 spare. The display's MISO line isn't needed.

**Starting pin assignment** (adjust during PCB layout if routing is easier another way, and check against the [official pinout](https://datasheets.raspberrypi.com/pico/Pico-R3-A4-Pinout.pdf)):

| Function | GPIO | Pico pins |
| --- | --- | --- |
| Rows R1–R9 (first factor 1–9) | GP0–GP8 | Left side, pins 1–11 |
| Columns C1–C7 (second factor 1–7) | GP9–GP15 | Left side, pins 12–20 |
| Columns C8, C9 | GP22, GP26 | Right side, pins 29, 31 |
| Display DC | GP16 | Pin 21 |
| Display CS | GP17 | Pin 22 |
| Display CLK (clock) | GP18 | Pin 24 |
| Display DIN (MOSI) | GP19 | Pin 25 |
| Display RST | GP20 | Pin 26 |
| Display BL (backlight) | GP21 | Pin 27 |
| Display VCC | 3V3 OUT | Pin 36 |
| Battery in (through the diode) | VSYS | Pin 39 |
| Ground | GND | Any GND pin |

GP16–GP19 are the Pico's SPI0 pins, so the display uses hardware SPI. Battery voltage is read internally (`board.VOLTAGE_MONITOR`) and doesn't use an exposed pin.

**Backlight pin:** Waveshare's own examples drive BL straight from a Raspberry Pi GPIO, which suggests BL is a control input with its own transistor on the module. Confirm on the bench: the current into BL should be a few mA at most. If it is much more, add a small transistor.

**Switch contacts:** each four-leg switch has two pairs of legs that are always connected inside. Find the pairs with the multimeter's beep test. Connecting a row and a column to the same pair makes a key that is permanently "pressed".

**No diodes per key.** Scan with the selected row driven low and the other rows left as inputs with pull-ups. Without diodes, a false "ghost" key can only appear when three or more keys are held. With one or two keys held, the firmware always knows exactly which ones they are.

## Display connection

The supplied cable latches into the display's PH2.0 socket. Its other end is eight separate female jumper plugs, which go onto an **8-pin right-angle male header on the PCB**, beside the display under the band. Right-angle, because the plugs then lie flat at about 5 mm tall; on a straight header they would stand about 17 mm, more than the 14 mm of room under the band. Single jumper plugs work loose when a device gets carried and dropped, so:
- glue or tape the eight plugs into one block, so they act like a single connector;
- mark pin 1 on the block and on the PCB;
- hold the block down with a printed clip or the case, and clip the cable along the way.

The display screws to bosses under the band's window, behind a clear plastic sheet.

## Power

See the [power plan](power.md). In short: 3 × AA → toggle switch → 1N4001 diode → Pico VSYS. The display runs from the Pico's 3V3 OUT pin. USB can stay connected while the batteries are in. There is no booster module, charger or charging socket.

## Firmware

**CircuitPython**, with `keypad.KeyMatrix`, `displayio`/`fourwire`, `adafruit_st7789` and `adafruit_display_text`. The module's rotation, colour order and inversion need checking on the real screen. Record the CircuitPython and library-bundle versions you use. [Pico support](https://circuitpython.org/board/raspberry_pi_pico/), [ST7789 driver](https://docs.circuitpython.org/projects/st7789/en/latest/), [keypad API](https://docs.circuitpython.org/en/latest/shared-bindings/keypad/index.html)

- **Scanning:** `KeyMatrix` handles scanning and debounce. Start with a scan interval of about 5 ms and tune it. Use `columns_to_anodes=True` for pull-up scanning, on either Pico model.
- **Which key wins:** show the most recently pressed key while one or two keys are held. If three or more are held, ignore new presses until no more than two are held, because one of them could be a ghost. A held key never repeats.
- **Equation:** big, on two lines: `6 × 7` on top and `= 42` underneath. Each number is coloured by whether it is even or odd; `×` and `=` are light grey. With 120 pixels per line, the digits can be roughly 1 cm tall. Create the labels once and update them together.
- **No dot array** (dropped 30 October). It can be added back later in software if wanted, with no hardware change.
- **Font:** a large bitmap font with digits, space, `×` and `=`. Check its licence and that the `×` really is a multiplication sign.
- **Power-up:** show a faint grey `? × ?` / `= ?`, so it's obvious the device is on.
- **Idle sleep:** after about 5 minutes without a press, turn the backlight off. The next press wakes the screen and shows that key's equation straight away.
- **Low battery:** read `board.VOLTAGE_MONITOR`. Below the calibrated threshold (about 1.0 V per cell), show an empty-battery symbol, turn the backlight off and stop. Skip this while `board.VBUS_SENSE` shows USB is connected.

MicroPython is a fallback if a driver misbehaves. C/C++ isn't needed.

## Keys

Each key is a **12 × 12 mm tactile switch with a printed cap pushed onto its stem**. The stem is made to carry a cap, so the switch keeps the cap straight and takes the force of a press. No guide plate or fine tuning is needed.

```text
              label
         ┌─────────────┐
         │  cap face   │   ← off-white, about 15 mm square
  ═══════╡             ╞═══════   top shell (holes with room to spare)
       ┌─┘   ┌─────┐   └─┐   ← lip under the shell: cap can't be pulled out
       └─┐   │stem │   ┌─┘
         │   │     │   │      socket in the cap grips the stem
      [══╧═══╧═════╧═══╧══]   12 × 12 mm switch
  ═══════════════════════════   PCB
```

- **Fit on the stem:** the cap's socket grips the stem by friction. Measure the real stem and print a few test caps with slightly different socket sizes until one pushes on firmly.
- **Can't be pulled out:** a small lip at the bottom of each cap sits under the top shell, with a millimetre or so of room. Push the caps on before fitting the top shell.
- **Hard presses** go into the switch, which is designed for that, like any keypad.
- **The top shell's holes** only need a little clearance around the caps. If a cap rubs, enlarge the hole; nothing else depends on it.
- **Support:** put pillars from the bottom shell under the middle of the PCB as well as at its edges, so the board doesn't flex under presses.

The cap test is small: print a few caps, push them onto real switches, and press at the middle and corners. If wide caps wobble too much, make them a little smaller (13–14 mm). Do it before designing the PCB, so the pitch and footprint are settled.

Use ordinary PLA. Keep everything screw-assembled, with no glue.

## Case and size

- **Pitch:** 18 mm between key centres, 15 mm cap faces. Grid span `8 × 18 + 15 = 159 mm`.
- **Outline:** about 10 mm side margins, a 10 mm bottom margin, and a 55 mm band at the top for the display and Pico. Overall about **180 × 225–235 mm**.
- **5° wedge with a raised display band.** The key surface sits about 8 mm above the PCB. The Pico in its socket stands about 12.5 mm tall, including its USB plug, and the display needs room for its connector.
  - So the back 55 mm of the top shell is a raised band, about 8 mm higher than the keys. The IPS screen doesn't need an angle, so the band follows the same 5° slope.
  - The battery holder fits under the PCB at the back, where the wedge leaves the most room.
  - Rough heights: about 21 mm at the front and about 49 mm at the back. Check them against your measured stack.
  - See the [side cutaway](../board-pcb-mounting.png).
- **PCB mounting:** M3 screws through the PCB into posts in the bottom shell, before the top shell goes on. Add pillars under the middle of the board, and put two of the screw holes at the back, under the display band.
- **Printer:** a 180 × 235 mm part, rotated, fits a Prusa MK4's 250 × 210 mm bed. Confirm on the actual printer and slicer.
- **Screen window:** cover the display with a piece of clear plastic sheet set into the window, so a poke can't crack the glass.
- **USB opening:** put a hole in the back wall in line with the Pico's micro-USB port. You can then update the firmware without opening the case, and run it from a charger when the batteries are flat.
- **Back wall:** toggle switch hole (measure the switch thread first).
- **Underside:** screw-fastened battery hatch at the back.

**Decoration:** keep the artwork in its own part of the shell design, away from the caps, screws and screen window. Printing the top shell face down, there are two single-printer options:
- engrave the artwork into the surface (one colour);
- cut it through the first few layers and change filament, so the second colour shows through.

Keys and electronics don't depend on the top shell, so it can be reprinted with decoration later.

## Labels

| Method | Trade-off |
| --- | --- |
| Black print on white adhesive label, clear film on top | **Default.** Cheap, sharp, replaceable. Keep label and film inside the cap edge. |
| Text printed into the cap | **Worth trying.** Print the caps face down with the text cut through the first layers. Swap to black filament for a couple of layers, then back to off-white. Nothing can peel off, and all 81 caps fit on one MK4 bed (two filament swaps in total). Small text can close up, so test it on the trial caps. |
| Engraved text filled with paint | One filament, durable, but painting 81 caps is slow. |

Start with a label area of about 12 mm square and characters 3–4 mm tall. Check with a 100 % paper print against a real cap. Key labels stay black; colours belong on the screen.
