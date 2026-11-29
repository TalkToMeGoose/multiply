# Multiply!

A simple, AA-battery-powered multiplication board for a child: 18 mechanical keys (two rows of `1`–`9`) and one colour display showing the answer in big digits.

**Status (29 November 2026): bench testing.** The Pico H runs CircuitPython and the screen is wired and working; one practice key switch is soldered. Not started yet: the two-key test, the battery and power switch, 3D printing, and wiring all 18 keys. See the [build log](docs/build-log.md).

First electronics project for the builder: hand-wired direct to a Raspberry Pi Pico H (no custom PCB), Cherry MX Blue mechanical switches with relegendable keycaps snapped into a 3D-printed plate, a 1.54" ST7789 IPS screen, and disposable AA batteries. Parts ordered 21 November 2026 (€47.72 delivered).

## Start here

**[Step-by-step guide](docs/step-by-step.md):** what to do, in order, from bench testing to the finished board, with a check at the end of each step.

**[Build log](docs/build-log.md):** what's been built and tested so far, and what's next.

## The design in brief

- **Controller:** Raspberry Pi Pico H (headers fitted), wired directly to the 18 switches and display—no custom PCB needed.
- **Screen:** 1.54-inch colour IPS SPI display (ST7789, 240 × 240, 3.3 V). Shows the product in giant digits (even numbers blue, odd numbers orange), with an optional small `6 × 7` above so the active factors stay visible.
- **Keys:** 18 Cherry MX Blue mechanical switches (23 bought, 5 spare) in two horizontal rows of `1`–`9`, with an engraved `×` between the rows. Relegendable 17 × 17 mm MX keycaps (24 bought) hold colour-printed `11 × 9 mm` paper digits (`2, 4, 6, 8` blue; `1, 3, 5, 7, 9` orange).
- **Wiring:** Each switch snaps into a separate 1.5 mm 3D-printed switch plate. One female Dupont lead per key connects each switch directly to its own GPIO pin on the Pico H, plus a shared bare-copper ground wire (no matrix, no soldering on the Pico). See the [key wiring diagram](hardware/key-wiring.png).
- **Power:** three AA cells, a flush rocker switch (`E-KWS10`) at the back, and one `1N4001` diode into the Pico. The display runs from the Pico's 3.3 V. USB stays usable for programming.
- **Case:** compact teal 5° wedge with a raised display band at the back, about 180 × 115 mm. Includes an underside battery hatch, clear screen window, rear USB opening, and space-motif decoration printed into the shell.
- **Software:** CircuitPython (`keypad.Keys`), OpenSCAD for the case and switch plate, colour-printed paper inserts for the keycaps.

Actual parts cost: **€47.72 delivered** (€13.65 BerryBase + €34.07 Amazon.de), plus local AA cells, M3 screws, and teal filament. See the [order list](docs/order-list.md) and [mechanical measurements](mechanical/measurements.md).

## Pictures

| Picture | Shows |
| --- | --- |
| [18-key concept mockup](board-18key-mockup.jpg) | Current compact two-row 18-key design (updated 21 November). The real screen is square (1.54"), not wide as drawn. |
| [Key wiring diagram](hardware/key-wiring.png) | How the 18 switches, the shared ground wire and the screen connect to the Pico, to scale (29 November) |
| [Earlier 81-key drawings](board-tilt-mockup.png) | Historical 81-key tilt, [layers](board-assembly.png), [layout](board-layout.png), [cutaway](board-pcb-mounting.png), and [screen detail](board-array-decoration-mockup.png) kept for reference |

## Documents

**Current plan (18-key, no PCB)**

| Document | What's in it |
| --- | --- |
| [Step-by-step guide](docs/step-by-step.md) | The whole project in small steps, for a first project |
| [Build log](docs/build-log.md) | Progress so far, test results, and lessons learned |
| [Order list](docs/order-list.md) | What to buy, fast vs budget sourcing options, and estimated costs |
| [Specification](docs/specification.md) | What the device must do, and how to check the finished build |
| [Decisions](docs/decisions.md) | Choices made so far, including the 21 November switch to 18 keys |
| [Architecture](docs/architecture.md) | Parts, direct 18-GPIO pin assignment, wiring, firmware, case size, labels |
| [Power](docs/power.md) | Battery circuit, why it is built that way, and checks |

**Background and history** (earlier 81-key and PCB plans, kept for reference)

| Document | What's in it |
| --- | --- |
| [Build order (81-key PCB)](docs/build-order.md) | Earlier 81-key PCB stage map |
| [PCB learning plan](docs/pcb-learning-plan.md) | Earlier KiCad PCB guide (no longer needed for 18 keys) |
| [Hand-wired cost baseline](docs/budget-60.md) | 15 October €54.80 81-key hand-wired plan |
| [Build comparison](docs/build-options.md) | Earlier 81-key hand-wiring versus PCB trade-offs |
| [Original BOM](docs/bom.md) and [data](bom/provisional.csv) | 8 October estimate |
| [Earlier 3 × 3 plan](docs/prototype.md) | Superseded prototype plan; its test checklist is still useful |

## Folder structure

```text
docs/              Requirements, planning, decisions, and later build notes
bom/               Purchasing data and later actual costs
hardware/          Wiring diagrams / notes (no PCB needed)
mechanical/        OpenSCAD sources, measurements and STL exports (measuring next)
firmware/          CircuitPython source (screen test so far)
labels/            Keycap insert sheet and print instructions (not started)
tools/             Mockup renderers and later helper scripts
```

The project is hosted at [TalkToMeGoose/multiply](https://github.com/TalkToMeGoose/multiply), with development on `main`. Documents are UTF-8, dimensions are in millimetres and prices in EUR. When building, record the exact parts, software versions and measurements next to the files.
