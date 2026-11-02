# Current component order list

Checked **2026-10-29** on the live product pages, with the switch and screen changes checked **2026-10-30**. Delivery to Germany; prices include VAT. Stock is not reserved, so check again at checkout. Nothing has been ordered yet.

**What changed:**
- **29 October:** five items on the 18 October list sold out, including the Elecrow display and the Pololu 5 V booster. The power circuit became simpler and no longer needs a booster (see the [power plan](power.md)).
- **30 October:** the dot array was dropped from the screen. That allowed a smaller 2-inch IPS screen whose colours don't fade at an angle. The tiny 6 mm switches became 12 mm switches whose stems carry the caps, which removes the precision guide plate.

## Order 1: BerryBase

| Qty | Part | Unit | Total | What it is for |
| ---: | --- | ---: | ---: | --- |
| 1 | [RPI-PICO-H: Raspberry Pi Pico H, headers fitted](https://www.berrybase.de/raspberry-pi-pico-rp2040-mikrocontroller-board-mit-headern) | €5.50 | €5.50 | The controller. |
| 90 | [KHT1212PV73: tactile switch, 12 × 12 mm, 7.3 mm high, 2.5 N](https://www.berrybase.de/kurzhubtaster-printmontage-vertikale-montage-12x12mm-h-7-30mm) | €0.35 | €31.50 | 81 keys plus 9 spares. The stem is made to carry a cap; your printed caps push onto it. |
| 10 | [FEMH-1X5P: female header, 1 × 5, 2.54 mm, 8.5 mm high](https://www.berrybase.de/buchsenleiste-1x-5-polig-rm-2-54-h-8-4-gerade) | €0.10 | €1.00 | Socket for the Pico on the PCB: four pieces end to end on each side make a 20-pin row. Two spare. |
| 1 | [PINH-1X40P-90: right-angle male header, 1 × 40, 2.54 mm](https://www.berrybase.de/stiftleiste-1x-40-polig-rm-2-54-gewinkelt) | €0.65 | €0.65 | Cut 8 pins for the display connector on the PCB. Right-angle so the cable's plugs lie flat and fit under the display band. |
| 1 | [PINH-1X20P: straight male header, 1 × 20, 2.54 mm](https://www.berrybase.de/stiftleiste-1x-20-polig-rm-2-54-gerade) | €0.20 | €0.20 | For plugging the display cable into the breadboard. |
| 1 | [BH-331-3A: 3 × AA holder with 150 mm leads](https://www.berrybase.de/batteriehalter-fuer-3x-mignon-aa-r6-zellen-mit-150mm-anschlusskabel) | €0.85 | €0.85 | Battery holder behind the underside hatch. |
| 1 | [10013: subminiature toggle switch, 2 pin, ON–OFF, 3 A](https://www.berrybase.de/subminiatur-kippschalter-2-pin-ein-aus) | €0.60 | €0.60 | Power switch in the back wall, mounted with its nut. |
| 3 | [1N4001: diode, 1 A, DO-41](https://www.berrybase.de/1n4001-gleichrichterdiode-tht-50v-1a-do41) | €0.05 | €0.15 | Stops USB pushing current into the batteries, and blocks batteries fitted backwards. One used, two spare. |
| 2 | [BB-400P: breadboard, 400 contacts](https://www.berrybase.de/breadboard-mit-400-kontakten) | €1.60 | €3.20 | Bench testing before the PCB: Pico on one board, a few keys and the display header on the other. They clip together. |
| 1 | [JUMPER-WIRE-65: male–male breadboard jumper set](https://www.berrybase.de/jumper-kabel-kit-set-mit-65-kabeln-in-4-laengen-fuer-breadboards) | €1.40 | €1.40 | Breadboard wiring. |
| 1 if needed | [RPI-MUSB-1: micro-USB data cable](https://www.berrybase.de/offizielles-raspberry-pi-micro-usb-kabel-rot-1-0m) | €1.80 | (€1.80) | Only if you don't already have a micro-USB cable that carries data, not just charging. |

Parts **€45.05**, plus **€4.95** shipping = **€50.00**. With the USB cable: **€51.80**.

The breadboards and jumpers (€4.60) are not part of the finished device. They let you get the screen and a few keys working before you design the PCB. The 12 mm switches straddle the breadboard's centre gap, so they're easy to test.

**About the switches:** they cost €19.80 more than the 6 mm ones, but they remove the hardest part of the build: precision caps guided by a plate, tuned to a 0.3 mm stop gap. They press a little firmer (2.5 N instead of 1.6 N), which is normal for a keypad; let your daughter try one early. BerryBase's own caps for this switch are round and out of stock, so you print square caps that push onto the stem.

## Order 2: Welectron

| Qty | Part | Unit | Total | What it is for |
| ---: | --- | ---: | ---: | --- |
| 1 | [Waveshare 17344: 2-inch IPS SPI LCD, ST7789V, 320 × 240](https://www.welectron.com/Waveshare-17344-2inch-LCD-Module) | €10.90 | €10.90 | The screen. IPS, so colours stay true when looked at from an angle. Comes with its 8-wire cable. |

Parts **€10.90**, plus **€4.95** shipping ([Welectron rates](https://www.welectron.com/Zahlung-und-Versand)) = **€15.85**.

**Low stock:** Welectron showed "knapper Bestand" (low stock) on 30 October, so order soon. If it sells out, the Waveshare 18366 (2.4-inch, €12.90, 10+ in stock on 29 October) also works with big numbers. It's a TFT panel, though, so check its viewing angle and tilt the display band if the colours fade.

**Optional spare display (+€10.90):** the case is designed around this exact module. Two displays stay below Welectron's €49 free-shipping threshold.

## Total

| | Amount |
| --- | ---: |
| BerryBase, including shipping | €50.00 |
| Welectron, including shipping | €15.85 |
| **Electronics total** | **€65.85** |
| With the USB cable | €67.65 |

That covers all the electronics except the custom PCB. It's above the €60 guide: the 12 mm switches add about €20, which buys out the riskiest part of the build. Keeping the 6 mm switches would bring it back to about €46.05, but brings the precision cap mechanism back too.

**Still to add later:** the PCB (get a quote once the layout exists), 3 alkaline AA cells (buy locally), M3 screws, filament, label paper, and a small piece of clear plastic sheet for the screen window.

## Removed from earlier lists

| Part | Why |
| --- | --- |
| Elecrow DLS22024B-NT display | Out of stock (29 October). |
| Waveshare 18366 2.4-inch display | Replaced by the 2-inch IPS once the dot array was dropped (30 October). Kept as the fallback. |
| KHT66PV43 6 mm switches | Replaced by 12 mm switches that carry the caps (30 October). |
| DUPK-40-FF-20 jumper cable | The Waveshare display comes with its own cable. |
| Pololu U3V16F5 5 V booster | Out of stock, and no longer needed: the batteries feed the Pico directly through a diode. |
| NIN-S22L slide switch | Out of stock. Replaced by a toggle switch. |
| FEMH-1X40P female strip | Out of stock. Replaced by 1 × 5 female headers. |

## Tools to have or borrow

- Soldering iron, electronics solder, flush cutters, small screwdriver.
- A multimeter that beeps for continuity. If you need one, BerryBase has the [M-330D for €8.90](https://www.berrybase.de/digitalmultimeter-m-330d-3-stellig-akustischer-durchgangspruefer-schwarz) (in stock on 29 October).
- Calipers (digital ones are easiest) for measuring parts and prints.
- A computer and a micro-USB data cable.
- Printer access with teal and off-white filament. Black too, if you try printing the labels into the caps.
- A few M3 screws for fixing the PCB to the case posts.

See the [step-by-step guide](step-by-step.md) for what happens after the parts arrive.
