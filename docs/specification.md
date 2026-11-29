# Project specification

Updated **2026-11-29**. It reflects the move from an 81-key custom-PCB board (~€100–115) to a compact **18-key hand-wired mechanical-switch board** (€47.72 in parts as bought, plus local supplies):
- two horizontal rows of `1`–`9` (18 keys total) instead of an 81-key grid;
- Cherry MX RGB Blue mechanical keyboard switches snapped into a 3D-printed plate, with relegendable keycaps;
- direct wiring to 18 GPIOs on a Raspberry Pi Pico H—no custom PCB and no key matrix;
- even/odd colour coding on the keys as well as on the colour screen;
- disposable AA batteries with the diode-to-VSYS circuit;
- 1.54-inch square IPS colour display (ST7789, 240 × 240).

Implementation details still depend on measuring the real parts.

## Purpose and priorities

Build a small, inexpensive physical multiplication board for a nine-year-old, for exploration and parent-guided learning. Priorities, in order:
1. Simple operation.
2. Low cost (€47.72 in parts as bought, plus ~€5–6 of local supplies).
3. Reliable electronics and durable, pleasant-to-press buttons.
4. Legibility and appearance.
5. Easy beginner assembly and repair (no custom PCB).
6. Compactness.

Owned or borrowed tools and labour are not counted, and disposable AA cells are a running cost. See the [order list](order-list.md) for fast vs budget sourcing options.

## Required behaviour

| Item | Requirement |
| --- | --- |
| Keys | 18 mechanical keyboard switches in two horizontal rows of 9: top row `1`–`9` (first factor), bottom row `1`–`9` (second factor), with an engraved `×` between the rows. |
| Key labels & colours | Each cap carries its single digit (`1`–`9`), colour-coded by parity: even numbers (`2, 4, 6, 8`) blue, odd numbers (`1, 3, 5, 7, 9`) orange, printed on `11 × 9 mm` paper inserts under the keycaps' clear covers. |
| Display | One 1.54-inch square colour IPS screen above the keys (ST7789, 240 × 240). |
| Output on screen | Pressing a key updates that factor and immediately shows the product in giant digits (even blue, odd orange). By default, a small `6 × 7` stays visible above the giant `42` so the active factors are always clear; switching to product-only (`42`) is a two-line firmware option. |
| Number colours | Each whole even number is blue; each whole odd number is orange. |
| Operators | `×` (and `=` if shown) are white or light grey. |
| Replacement | Pressing any top-row key replaces the first factor; pressing any bottom-row key replaces the second factor. The product updates immediately. |
| Interface | No modes, menus, reset control, animations, sounds, scores, achievements or exercises. Shell decoration is separate from the learning display. |
| Power | Three disposable AA cells with an on/off switch, no charging circuit. Batteries feed the Pico through a diode, and the display runs from the Pico's 3.3 V. See the [power plan](power.md). |

## Physical requirements

- Compact teal case with rounded corners (~180 × 115 mm); white relegendable caps with blue/orange paper digits. Space-motif decoration (rocket, Saturn, stars) printed into the top shell.
- A 5° rear-up wedge, with a raised display band at the back that makes room for the Pico and display. The batteries sit under the switch area / rear of the case.
- **Keys:** Cherry MX RGB Blue switches (clicky) snap-fitted into a separate 1.5 mm thick 3D-printed switch plate (14 × 14 mm cutouts) under the top shell. Purchased relegendable MX keycaps (17 × 17 mm).
- Clear plastic window over the screen. The case opens with M3 screws for repair and has a screw-fastened battery hatch underneath.
- Rear wall: on/off rocker switch (E-KWS10) and an opening for the Pico's micro-USB port.

## Operating behaviour

- **Power-up:** a faint grey `? × ?` / `?` (or default `1 × 1` / `1`) shows the device is on. Until both a top-row and bottom-row key have been pressed, pressing one row sets that factor and shows `?` for the unset factor; once both are set, pressing either row immediately computes and displays the new product.
- **Key presses:** the last result stays on screen after release. A held key never repeats. Because every key has its own GPIO pin, pressing two keys at once (e.g. one on each row simultaneously) works cleanly with zero ghosting.
- **Idle sleep:** after about 5 minutes without a press, the backlight turns off. The next press wakes the screen and applies that key press straight away.
- **Low battery:** at roughly 1.0 V per cell, show an empty-battery symbol, turn the backlight off and stop responding. Not while USB is connected.
- **Response time:** aim for a visible change within **100 ms** of a press, including debounce.
- **Colours:** black background; provisional blue `#3399FF`, orange `#FF9900`, neutral `#E0E0E0`. Check them on the real screen at desk distance.

## Acceptance of the complete build

1. Every top-row key (`1`–`9`) sets the first factor and every bottom-row key (`1`–`9`) sets the second factor; all 81 products (`1×1` through `9×9`) compute and display accurately.
2. Even products (e.g. `42`) display in blue; odd products (e.g. `81`, both digits) display in orange. If factors are shown, they follow the same rule.
3. Every result fits with no clipping or leftover digits when switching between two-digit and one-digit answers.
4. A single press gives one change, held keys don't repeat, and pressing one top-row key and one bottom-row key together works cleanly.
5. Mechanical switches stay firmly seated in the 1.5 mm plate, caps don't rub the top shell, and the plate doesn't visibly flex.
6. Your child can comfortably read the screen and coloured key labels and press the keys.
7. **Power:**
   - Runs on AA cells with no cable, and the switch turns everything off.
   - Cells change through the underside hatch.
   - With USB plugged in and the batteries switched on, no current flows into the batteries.
   - Runs from USB alone, display included.
   - Idle sleep and the low-battery stop work.
   - Current is measured with the screen lit and with it off.

## Development boundary

One complete 18-key build; no separate prototype and no custom PCB. Bench tests with the purchased Pico, display, and a couple of switches come first, and all those parts go into the finished device. Case clearances and mounting holes come from measuring the real parts and printing a small 2-key switch-plate fit test.
