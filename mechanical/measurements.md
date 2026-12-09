# Mechanical measurements

Updated **2026-12-04** for the **18-key mechanical-switch** build with physical measurements from the ordered parts and manufacturer datasheets. Keep verifying any remaining hardware choices (M3 screw length, clear screen window sheet) before exporting the final enclosure STLs.

## 1. Display — DONGKER 1.54" ST7789 IPS SPI (240 × 240, 3.3 V)

- **PCB outline:** `[x] 44.0 × 32.0 mm` *(verified)*
- **Lit pixel area:** `[x] ~28.0 × 28.0 mm` (`27.7 × 27.7 mm` nominal)
  - Offset from 8-pin header edge to lit pixels: `[x] 6.0 mm`
  - Offset from opposite edge (near board diode) to lit pixels: `[x] 10.0 mm`
  - Across `32.0 mm` width: centered (`~2.0 mm` margin each side)
- **Mounting holes (4×):**
  - Hole diameter: `[x] 2.0 mm`
  - Centre-to-centre X spacing (across `32.0 mm` width): `[x] 27.0 mm`
  - Centre-to-centre Y spacing (along `44.0 mm` length): `[x] 39.0 mm`
- **Total thickness** (glass front to tallest rear components): `[x] ~4.2–4.5 mm` *("a bit over 4 mm")*
- **Header & wiring:** `[x] No pin header installed — 8 wires soldered directly into the PCB holes` *(low profile; budget ~6–8 mm behind PCB for wire bend)*

## 2. Switches — CHERRY MX RGB Blue (23-pack, 18 used)

- **Standard plate cutout:** `14.0 × 14.0 mm` *(snap-in; calibration coupon tests `14.0 mm` and `14.15 mm`)*
- **Standard plate thickness:** `1.5 mm`
- **Key pitch (centre-to-centre):** `19.0 mm` (9 keys = `8 × 19 + 17 = 169 mm` span)
- **Overall height with keycap fitted** (top of keycap to bottom tip of switch pins): `[x] ~24.0 mm` *(verified on BTXETUEL keycap + MX switch)*

## 3. Keycaps — BTXETUEL Relegendable Double-Layer MX Keycaps (24-pack, white bottom)

- **Base footprint:** `17.0 × 17.0 mm` *(leaves ~2.0 mm gap between caps at 19 mm pitch)*
- **Paper insert size:** `11.0 × 9.0 mm` *(for blue/orange printed digits `1`–`9`)*
- **Overall switch + cap height** (top of cap to bottom tip of switch pins): `[x] ~24.0 mm`

## 4. Controller — Raspberry Pi Pico H (RPI-PICO-H)

- **PCB outline:** `51.0 × 21.0 mm`
- **Mounting holes (4× M2):** `47.0 × 11.4 mm` centre-to-centre
- **Height from bottom of PCB to top of female Dupont plastic housings:** `[x] 17.0 mm` *(does not include PCB thickness or wire bend radius → budget `26–28 mm` internal height for Pico + bent Dupont wires)*
- **Micro-USB cable plug shroud:** `[x] 10.0 × 6.5 mm` → design rear case cutout `12.5 × 8.5 mm`

## 5. Power switch — BerryBase E-KWS10 (Donau Elektronik KWS10, ON-OFF)

- **Datasheet panel cutout (snap-in rectangle):** `[x] 13.0 × 19.0 mm` *(calibration coupon tests `13.2 × 19.2 mm` for 3D-print clearance)*
- **Datasheet outer bezel size:** `[x] 15.0 × 21.0 mm`
- **Depth behind front bezel to lug tips:** `[x] 20.0 mm` *(verified; budget ~26–28 mm behind wall for bent leads)*

## 6. Battery holder — BerryBase BH-331-3A (COMF, 3 × AA, 150 mm leads)

- **Datasheet outer dimensions (L × W × H):** `[x] 58.0 × 48.0 × 17.0 mm`
- **Wire exit side:** `[x] Short (48 mm) end`

## 7. Hardware & case targets

- **3D printing plan:** Friend's printer or university printer (PLA); start with `mechanical/fit_test.stl`.
- **Case screws:** M3 × `[ ] ___ mm` *(calibration coupon tests `Ø 2.8 mm` self-tap and `Ø 3.2 mm` clearance holes)*
- **Clear screen window sheet thickness:** `[ ] ___ mm`
- **Target case outline:** ~`180 × 115 mm` (confirm final height/depth from `27 mm` Pico+wire stack and `24 mm` switch+cap stack)
