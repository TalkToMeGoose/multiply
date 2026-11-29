# Decisions

Updated **2026-11-29**.

On **21 November**, to bring the total project cost down from ~€100–115 to ~€27–45 and make the build much friendlier as a first electronics project, the user switched to:
- **18 keys (two horizontal rows of `1`–`9`)** instead of an 81-key grid;
- **real Cherry MX-style mechanical keyboard switches** snapped into a 3D-printed switch plate;
- **direct hand-wiring to 18 GPIOs on the Pico H**—no custom PCB and no key matrix;
- **even/odd colour coding** on the single-digit keys as well as on the colour display;
- **giant colour-coded product on screen** (with an optional small `6 × 7` header above it, easily toggled in firmware).

Parts were ordered on 21 November (see the [order list](order-list.md)). Bench testing started on 27 November (see the [build log](build-log.md)).

| ID | Decision | Choice | Notes |
| --- | --- | --- | --- |
| D1 | Controller | **Raspberry Pi Pico H**, €5.50, headers fitted | Has 26 GPIOs: 18 for keys + 6 for display = 24 used, 2 spare. Pico 2 H (€6.50) is an equal alternative. |
| D2 | Display | **1.54" ST7789 IPS SPI LCD** (240 × 240, 3.3 V). Changed 21 November. | DONGKER module from Amazon.de (€10.49). Replaced the earlier 2.0" Waveshare 17344 plan. Wired and tested 27 November. |
| D3 | Build approach | **Hand-wired, no custom PCB.** Changed 21 November. | With 18 switches, direct GPIO wiring with female Dupont leads takes ~1 hour, avoids KiCad, and saves €25–35. |
| D4 | Switches and keycaps | **23 Cherry MX RGB Blue switches** (clicky; 18 used + 5 spare) and **24 relegendable double-layer MX keycaps** (17 × 17 mm), 19 mm pitch. Bought 21 November. | Switches snap-lock directly into a 1.5 mm 3D-printed switch plate (14 × 14 mm cutouts). No printed keycaps needed. |
| D5 | Even/odd colour coding & labels | **Single-digit keys `1`–`9` colour-coded** (even blue, odd orange). Changed 21 November. | Colour-printed `11 × 9 mm` paper digits under the keycaps' clear covers. See [labels](../labels/README.md). |
| D6 | Shell decoration | **Made as part of the shell print** (space motifs: rocket, planet, stars) | Build with a plain shell first if desired; decoration can be a later reprint. |
| D7 | Case shape | **Compact 5° rear-up wedge with raised display band**, ~180 × 115 mm. Changed 21 November. | Roughly half the depth and filament of the old 81-key case; fits easily on any standard 3D printer bed. |
| D8 | Power | **3 × AA → rocker switch (E-KWS10) → 1N4001 diode → Pico VSYS. Display on Pico 3V3 OUT.** | Safe with USB connected; 1N5817 Schottky diode is an optional upgrade. See [power plan](power.md). |
| D9 | Key mounting | **Separate 1.5 mm 3D-printed MX switch plate**, screwed under the top shell. Changed 21 November; kept separate on 29 November. | Standard 14 × 14 mm MX cutouts positively lock each switch with zero glue and zero wobble. The plate is separate from the shell so the switches can be wired on the desk and the decorated shell can be reprinted without desoldering. |
| D10 | Wiring method | **Shared ground wire + one female Dupont lead per key.** Changed 21 November. | Solder the stripped end to each switch pin and plug the female connector onto the Pico H's pre-soldered headers—zero soldering on the Pico. Keys far from the Pico need a whole 20 cm lead. |
| D11 | Firmware behaviour | `keypad.Keys` (direct GPIO, no matrix). Top row sets factor 1, bottom row sets factor 2. Idle backlight-off after 5 min. Low-battery stop. | No ghosting possible; pressing a top-row key and bottom-row key simultaneously works cleanly. |
| D12 | Case details | **Clear plastic window over the screen. Rear opening for the Pico's USB port.** | Window protects the glass; USB opening allows easy firmware tweaks (like toggling the small `6 × 7` header). |
| D13 | Screen content | **Giant colour-coded product (`42`)** with optional small `6 × 7` above it. Changed 21 November. | Because momentary switches pop back up, keeping a small `6 × 7` above the giant `42` reminds the child which factors are active; trivial to hide in code if preferred. |

## Assumptions

| Assumption | Status / when to revisit |
| --- | --- |
| Tools can be owned or borrowed | ✅ Soldering iron, desoldering wick, multimeter, calipers and a micro-USB data cable are all on hand (27 November). |
| 1.5 mm printed switch plate grips MX switches snugly | Verify with a tiny 2-switch test print before printing the full plate. |
| 3D-printed MX cross-stems fit the purchased switches | No longer needed: relegendable keycaps were bought. |
| Three alkaline AA cells give useful runtime | Roughly 10–20 hours with the screen lit; measure on the bench. |

## Agreed requirements

Keep:
- `1`–`9` × `1`–`9` multiplication exploration;
- 1.54-inch square colour IPS display with blue even numbers and orange odd numbers;
- disposable AA power with safe USB access;
- teal wedge body with space-motif decoration and clicky physical keys.

Bench testing started on 27 November; see the [build log](build-log.md). Follow the [step-by-step guide](step-by-step.md).
