# Project specification

Updated **2026-10-30**. It includes the user's decisions:
- skip the separate prototype;
- design a PCB with AI assistance;
- use disposable AA batteries;
- drop the dot array (30 October).

It also includes the design choices from 29–30 October:
- a 2-inch IPS display (Waveshare 17344) powered at 3.3 V through the diode-to-VSYS circuit;
- 12 mm switches with push-on caps;
- a raised display band, a clear screen window and a rear USB opening;
- the new firmware behaviours.

Implementation details still depend on measuring the real parts.

## Purpose and priorities

Build a small, inexpensive physical multiplication table for a nine-year-old, for exploration and parent-guided learning. Priorities, in order:
1. Simple operation.
2. Low cost.
3. Reliable electronics and durable buttons.
4. Legibility and appearance.
5. Easy assembly and repair.
6. Compactness.

Cost reference: **about €60 including shipping**, flexible for clearly justified improvements. No new maximum is agreed. Owned or borrowed tools and labour are not counted, and disposable cells are a running cost. The electronics now come to €65.85 before the PCB, because of the 12 mm switches (see the [order list](order-list.md)). The PCB cost comes from a real quote later.

## Required behaviour

| Item | Requirement |
| --- | --- |
| Keys | 81 physical tactile buttons in a square 9 × 9 grid. |
| Order | Row 1: `1×1` to `1×9`; row 9: `9×1` to `9×9`. The row is the first factor and the column is the second. |
| Labels | Each cap carries only its multiplication expression, clearly legible. |
| Display | One 2-inch colour IPS screen above the keys, used in landscape: Waveshare 17344. |
| Equation | A press shows the complete equation in large digits, e.g. `6 × 7` over `= 42`, using the multiplication sign `×`. |
| Number colours | Each whole even number is blue; each whole odd number is orange. Both factors and the product are coloured separately. |
| Operators | `×` and `=` are white or light grey. |
| Replacement | The next press immediately replaces the previous equation. |
| Interface | No modes, menus, reset control, animations, sounds, scores, achievements or exercises. No dot array. Shell decoration is separate from the learning display. |
| Power | Three disposable AA cells with an on/off switch, no charging circuit. The batteries feed the Pico through a diode, and the display runs from the Pico's 3.3 V. See the [power plan](power.md). |

## Physical requirements

- Teal case with rounded corners; off-white or light-grey caps. Decoration is made as part of the shell print; artwork and colour method are still open.
- A 5° rear-up wedge, with a raised display band at the back that makes room for the Pico and display. The batteries sit under the PCB at the back.
- Buttons click; no lights are needed.
- **Keys:** 12 mm tactile switches carry push-on printed caps. A lip under the top shell stops a cap being pulled out. Keys work when pressed in the middle and at the corners.
- Clear plastic window over the screen. The case supports the electronics, opens with screws for repair, and has a screw-fastened battery hatch underneath. Battery contacts and wires stay clear of PCB pins and screws.
- Rear wall: on/off toggle switch, and an opening for the Pico's micro-USB port.
- Prefer tactile switches and printed parts over keyboard switches.

## Operating behaviour

- **Power-up:** a faint grey `? × ?` / `= ?` shows the device is on, until the first press.
- **Key presses:** the last equation stays on screen after release. While one or two keys are held, the most recently pressed one is shown. With three or more held, new presses are ignored until no more than two are held. A held key never repeats.
- **Idle sleep:** after about 5 minutes without a press, the backlight turns off. The next press wakes the screen and shows that key's equation straight away.
- **Low battery:** at roughly 1.0 V per cell, show an empty-battery symbol, turn the backlight off and stop responding. Not while USB is connected.
- **Response time:** aim for a visible change within **100 ms** of a press, including debounce.
- **Colours:** black background; provisional blue `#3399FF`, orange `#FF9900`, neutral `#E0E0E0`. Check them on the real screen at desk distance.

## Acceptance of the complete build

1. Every key shows its correct factors and product; all 81 combinations work.
2. `6 × 7 = 42` shows blue, orange, blue. `9 × 9 = 81` shows three orange numbers, including both digits of `81`.
3. Every equation fits with no clipping, leftover digits or misplaced operators, and the `×` glyph is correct. Switching from a two-digit to a one-digit answer leaves nothing behind.
4. A single press gives one change, and a held key doesn't repeat. With a finger resting on one key, pressing another shows the new one. Holding three or more keys never shows a wrong equation.
5. Caps spring back, can't be pulled out with the top shell on, and work when pressed in the middle and at the corners. The board doesn't visibly flex.
6. Your child can comfortably read the screen and labels and press the keys.
7. **Power:**
   - Runs on AA cells with no cable, and the switch turns everything off.
   - Cells change through the underside hatch.
   - With USB plugged in and the batteries switched on, no current flows into the batteries.
   - Runs from USB alone, display included.
   - Idle sleep and the low-battery stop work.
   - Current is measured with the screen lit and with it off.

## Development boundary

One complete 9 × 9 build follows planning; the separate 3 × 3 device is skipped. Bench tests on a breadboard with the purchased parts come before the PCB design, and all those parts go into the finished device. Footprints, case clearances and mounting holes all come from measuring the real parts and a small cap test print.
