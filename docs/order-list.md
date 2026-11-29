# Component order list (ordered 2026-11-21)

Updated **2026-11-29**. **All electronics, switches, display, and relegendable keycaps were ordered on 21 November and had all arrived by 27 November.** The BerryBase invoice and the three Amazon orders were checked against this list on 29 November and match it.

## Order 1: BerryBase — €13.65 delivered

Includes 19% VAT (€2.18).

| Qty | Part | Unit | Total | What it is for |
| ---: | --- | ---: | ---: | --- |
| 1 | [RPI-PICO-H: Raspberry Pi Pico H, headers fitted](https://www.berrybase.de/raspberry-pi-pico-rp2040-mikrocontroller-board-mit-headern) | €5.50 | €5.50 | Controller (26 GPIOs: 18 keys + 6 display + 2 spare). |
| 1 | [DUPK-40-FF-20: 40-pin Jumper / Dupont cable, Female–Female, 20 cm](https://www.berrybase.de/40pin-jumper-dupont-kabel-female-female-trennbar/laenge-0-20-m) | €1.80 | €1.80 | Ready-to-plug leads: 8 for the screen (one 8-wire strip cut in half), one per key, and one for the key ground wire. Keys far from the Pico need a whole 20 cm wire with one plug cut off. |
| 1 | [BH-331-3A: 3 × AA holder with 150 mm leads](https://www.berrybase.de/batteriehalter-fuer-3x-mignon-aa-r6-zellen-mit-150mm-anschlusskabel) | €0.85 | €0.85 | Battery holder behind the underside hatch. |
| 1 | [E-KWS10: Wippschalter, 1-polig, schwarz, ON-OFF, I/O](https://www.berrybase.de/wippschalter-1-polig-schwarz-on-off-io-beschriftung) | €0.40 | €0.40 | Flush rocker power switch in the back wall. |
| 3 | [1N4001: diode, 1 A, DO-41](https://www.berrybase.de/1n4001-gleichrichterdiode-tht-50v-1a-do41) | €0.05 | €0.15 | Protects batteries when USB is plugged in (1 used, 2 spare). |
| — | Standard German shipping | — | €4.95 | |
| | **BerryBase total** | | **€13.65** | |

## Order 2: Amazon.de (Prime) — €34.07 delivered

Three separate orders, each delivered as its own parcel.

| Qty | Part | Total | Delivered | What it is for |
| ---: | --- | ---: | --- | --- |
| 1 | CHERRY MX RGB Blue Switch Kit, 23 mechanical switches (clear housing, clicky) | €9.99 | 24 Nov | 18 clicky keys + 5 spares. |
| 1 | BTXETUEL Instant Customizable DIY Double Layer Keycaps with Transparent Cover (24 pcs, white bottom, 17 × 17 mm, 11 × 9 mm inserts) | €13.59 | by 27 Nov | 18 relegendable MX caps + 6 spares for blue/orange paper digits. |
| 1 | DONGKER LCD TFT Display Module, 1.54" SPI, ST7789, 240 × 240, 3.3 V, IPS (listed 44 × 32 mm; the board is marked `ZJY-1.54 IPS`) | €10.49 | 26 Nov | Colour display (€11.04 minus 5% voucher). Came **without a pin header**, so the wires are soldered straight on. |
| — | Amazon Prime shipping | €0.00 | |
| | **Amazon.de total** | **€34.07** | |

## Actual total paid

- **All electronics, switches, display, and relegendable keycaps:** **€47.72 delivered** (down from ~€100–115 for the earlier 81-key PCB plan).

## Remaining local / shared supplies (~€5–6)

- 3 × alkaline AA batteries.
- ~150–180 g teal PLA filament for the 3D-printed case and 1.5 mm switch plate.
- A handful of M3 × 8–10 mm screws (case + battery hatch).
- A few M2 × 6 mm screws for the Pico (its holes are 2.1 mm) and the screen's corner holes (check their size first).
- About 40 cm of bare solid copper wire for the key ground wire, for example one core of an old network (Ethernet) cable.
- Plain colour-printed paper for the 18 × `11 × 9 mm` keycap inserts (`2, 4, 6, 8` blue; `1, 3, 5, 7, 9` orange).
- Electrical tape (or heat-shrink) for insulating the diode and power-switch joints, and a scrap of clear plastic packaging for the screen window.
- Micro-USB **data** cable (✅ owned, works).

See [mechanical/measurements.md](../mechanical/measurements.md) for the dimensions to measure before designing the case.
