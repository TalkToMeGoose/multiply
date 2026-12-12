# Mechanical measurements

Updated **2026-12-12** with fit-test calibration results from Christian's printer (`fit_test.stl`) and purchased Toom fasteners.

## 1. Display — DONGKER 1.54" ST7789 IPS SPI (240 × 240, 3.3 V)

- **PCB outline:** `[x] 44.0 × 32.0 mm` *(verified; mounts horizontally with 8-wire header edge on left toward Pico H)*
- **Lit pixel area:** `[x] ~28.0 × 28.0 mm` (`27.7 × 27.7 mm` nominal; bezel window `28.4 × 28.4 mm`, open `2.4 mm` recessed bezel with no plastic window sheet)
  - Offset from 8-pin header edge to lit pixels: `[x] 6.0 mm`
  - Offset from opposite edge (near board diode) to lit pixels: `[x] 10.0 mm`
  - Across `32.0 mm` width: centered (`~2.0 mm` margin each side)
- **Mounting holes (4×):**
  - Hole diameter: `[x] 2.0 mm` *(held in hull by rear locating pocket + 3D-printed M3 clamp bar; zero M2 screws needed)*
  - Centre-to-centre spacing: `[x] 27.0 × 39.0 mm`
- **Total thickness:** `[x] ~4.2–4.5 mm`
- **Header & wiring:** `[x] No pin header installed — 8 wires soldered directly into the PCB holes from the front/glass side`.
  - *Fit-test finding:* Solder tips on the glass side protrude ~`0.7 mm`, so the real `top_shell` includes a **`1.2 mm`-deep wire-solder relief groove** along the header edge so the display sits 100% flush.

## 2. Switches — CHERRY MX RGB Blue (23-pack, 18 used)

- **Fit-test calibration:** `14.0 mm` felt slightly tighter than `14.15 mm`, and `1.5 mm` plate thickness rounds up to `1.6 mm` at `0.2 mm` layers, preventing the MX clips from clicking fully open underneath.
- **Final plate cutout:** `[x] 13.95 × 13.95 mm`
- **Final plate thickness:** `[x] 1.4 mm` *(exact `7 × 0.2 mm` print layers so snap-clips latch crisply)*
- **Key pitch (centre-to-centre):** `19.0 mm` (9 keys = `169 mm` keycap span; no rubbing confirmed on test coupon)
- **Overall height with keycap fitted** (top of cap to bottom tip of switch pins): `[x] ~24.0 mm`

## 3. Keycaps — BTXETUEL Relegendable Double-Layer MX Keycaps (24-pack, white bottom)

- **Base footprint:** `17.0 × 17.0 mm` *(verified zero rub at `19.0 mm` pitch)*
- **Paper insert size:** `11.0 × 9.0 mm` *(for blue/orange printed digits `1`–`9`)*

## 4. Controller — Raspberry Pi Pico H (RPI-PICO-H)

- **PCB outline:** `51.0 × 21.0 mm` *(cradled in `bottom_shell` rear-left with locating rails + printed M3 clamp bar)*
- **Height from bottom of PCB to top of female Dupont plastic housings:** `[x] 17.0 mm` *(budget `26–28 mm` internal height for Pico + bent Dupont wires)*
- **Micro-USB cable plug shroud:** `[x] 10.0 × 6.5 mm` → rear cutout **`12.5 × 8.5 mm`** *(verified clean pass-through on fit-test coupon)*

## 5. Power switch — BerryBase E-KWS10 (Donau Elektronik KWS10, ON-OFF)

- **Fit-test calibration:** `19.2 × 13.2 mm` snapped cleanly lengthways with slight width play.
- **Final rear cutout:** `[x] 19.2 × 13.05 mm` *(0.15 mm tighter width in a locally `2.0 mm`-thick rear wall pocket)*
- **Datasheet outer bezel size:** `[x] 15.0 × 21.0 mm`
- **Depth behind front bezel to lug tips:** `[x] 20.0 mm`

## 6. Battery holder — BerryBase BH-331-3A (COMF, 3 × AA, 150 mm leads)

- **Datasheet outer dimensions (L × W × H):** `[x] 58.0 × 48.0 × 17.0 mm`
- **Wire exit side:** `[x] Short (48 mm) end` *(faces right toward the `E-KWS10` rocker switch)*

## 7. Hardware, printer calibration & shell decoration

- **Purchased fasteners (Toom):** `18× M3 × 10 mm` zinc-plated machine screws (`Zylinderschrauben DIN 84, PH1` cross-head, ~`5.5 mm` head) + `18× M3` hex nuts (`DIN 934`).
- **Calibrated FDM M3 hole diameters (verified on Christian's printer):**
  - Self-tapping M3 bore: `[x] 3.2 mm` *(test `2.8` was too tight; `3.2` threaded cleanly)*
  - Pass-through M3 clearance bore: `[x] 3.6 mm`
  - Captive M3 hex nut trap (battery hatch): `[x] 5.8 mm` across flats × `2.7 mm` tall
- **Screen cover:** `[x] None` — open `2.4 mm` recessed bezel (brighter, zero glare).
- **Shell decoration (recessed `0.6 mm` into `top_shell`):**
  - Left of display: **`ELLI`**
  - Right of display: **Elli's chosen prancing horse** (`mechanical/horse_motif.svg`), facing left toward the screen
- **Target case outline:** `179.6 × 118.0 mm` (`5°` wedge, `31.0 mm` front → `41.3 mm` rear; fits `180 × 180 mm` print beds with zero supports).
