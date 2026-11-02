# Decisions

Updated **2026-10-30**.

On 29 October the user accepted:
- the simpler power circuit;
- the locked display connection;
- the screen window and USB opening;
- the new firmware behaviours.

On 30 October the user chose three simplifications:
- drop the dot array;
- switch to the 2-inch IPS screen;
- switch to 12 mm switches with push-on caps, which removes the guide plate.

Nothing has been ordered yet. About €60 remains a flexible cost reference.

| ID | Decision | Choice | Notes |
| --- | --- | --- | --- |
| D1 | Controller | **Pico H**, €5.50, headers fitted | Pico 2 H (€6.50) is an equal alternative. |
| D2 | Display | **Waveshare 17344**, 2-inch IPS, from Welectron (€10.90, cable included). Changed 30 October. | Colours stay true at an angle, so the display needs no tilt. Low stock on 30 October. Fallback: Waveshare 18366 (2.4-inch TFT). The Elecrow sold out on 29 October. |
| D3 | Build approach | **Skip the separate prototype. Design one PCB with AI assistance.** | Bench tests on a breadboard with the purchased parts are not a prototype; all parts go into the final device. Get a real PCB quote before ordering. Hand-wiring remains the fallback. |
| D4 | Switches, caps, spacing | **90 KHT1212PV73 12 mm switches** with printed caps pushed onto their stems, 15 mm caps at 18 mm pitch. Changed 30 October. | Costs about €20 more than the 6 mm switches, but removes the precision guide plate and stop-gap tuning. Firmer press (2.5 N); let your daughter try one. Print a few test caps to get the stem grip right before designing the PCB. |
| D5 | Printing and labels | **Shared teal/off-white filament.** Adhesive labels under clear film by default. | Try printing the text into the caps with a filament swap during the cap test; switch to that if it reads well. |
| D6 | Shell decoration | **Made as part of the shell print** (user choice) | The top shell prints face down. Options: one-colour engraving, or cut-through artwork with a filament change. Suggested for a first project: build with a plain shell first, then reprint with decoration. |
| D7 | Case shape | **5° rear-up wedge with a raised display band at the back**, about 8 mm higher than the keys, following the same slope. | The band makes room for the Pico in its socket and the display. With the IPS screen it no longer needs the 15° angle planned on 29 October. Rough heights: 21 mm at the front, 49 mm at the back. |
| D8 | Power | **3 × AA → toggle switch → 1N4001 diode → Pico VSYS. Display on the Pico's 3V3 OUT.** | Safe with USB connected, and a 1N5817 Schottky diode fits the same holes as an upgrade. See the [power plan](power.md). |
| D9 | Key mechanism | **Push-on caps on the 12 mm switch stems; a lip under the top shell keeps them in.** Changed 30 October. | Replaces the guide-plate key module. The switch guides the cap and takes the press. The PCB screws into posts in the bottom shell. |
| D10 | Display connection | **Supplied cable, latched at the display.** The female plugs go on an 8-pin right-angle header on the PCB, bundled into one block and clipped down. The display screws under the band's window. | Right-angle (added 30 October) so the plugs lie flat, about 5 mm tall, under the band. On a straight header they'd stand 17 mm, which doesn't fit. |
| D11 | Firmware behaviour | Faint `? × ?` / `= ?` at power-up. Idle backlight-off after about 5 minutes. Newest press wins with up to two keys held. Low-battery stop. | Changes the earlier defaults (blank at power-up, no timeout, wait for all keys released). No hardware cost. |
| D12 | Case details | **Clear plastic window over the screen. Rear opening for the Pico's USB port.** | The window protects the display glass. The opening allows firmware updates without opening the case, and running from a charger. |
| D13 | Screen content | **Equation only, in large digits on two lines. No dot array.** Decided 30 October. | Your daughter will glance at the answer rather than study the screen, so big numbers matter more. The array can be added back in software later. |

## Assumptions

| Assumption | Status / when to revisit |
| --- | --- |
| Tools can be owned or borrowed | Soldering iron confirmed. Check the multimeter, calipers and micro-USB data cable before ordering ([order list](order-list.md)). |
| No per-key diodes needed | Ghost keys need three or more held keys, and the firmware ignores those cases. Revisit only if real use shows a problem. |
| Row is the first factor; column is the second | Fixed. Use it the same way for labels, wiring and firmware. |
| A printed cap grips the 12 mm switch stem firmly enough | Test with a few printed caps on real switches. |
| 15 mm caps don't wobble too much on the stem | Test at the corners; shrink to 13–14 mm if needed. |
| The case fits one MK4 bed | The calculated outline fits when rotated. Confirm in the slicer. |
| Three alkaline cells give useful runtime | Rough estimate of 10–20 hours with the screen lit. Measure on the bench. |

## Agreed requirements

Keep:
- the 9 × 9 table;
- big one-equation display with blue even numbers, orange odd numbers and neutral operators;
- disposable AA power;
- a teal body with neutral caps and printed-in decoration.

The dot array is dropped. The separate prototype stays skipped. Implementation has not started yet. Follow the [step-by-step guide](step-by-step.md).
