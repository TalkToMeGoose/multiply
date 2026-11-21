# Mechanical measurements

Created **2026-11-21** for the exact parts ordered for the **18-key mechanical-switch** build. Datasheet/listing values are filled in as starting points; **measure every physical part with calipers on arrival** before exporting the final OpenSCAD STLs.

## 1. Display — DONGKER 1.54" ST7789 IPS SPI (240 × 240, 3.3 V)

- **Listed PCB outline:** `44.0 × 32.0 mm` *(verify with calipers)*
- **Active screen area:** ~`27.7 × 27.7 mm` *(verify and measure offset from PCB edges)*
- **Mounting holes (4×):**
  - Hole diameter: `[ ] ___ mm`
  - Centre-to-centre X spacing: `[ ] ___ mm`
  - Centre-to-centre Y spacing: `[ ] ___ mm`
- **Total thickness** (PCB + glass + ribbon bend): `[ ] ___ mm`
- **Header position & height** (8-pin top edge, with soldered header + Dupont plugs or direct-soldered wires): `[ ] ___ mm`

## 2. Switches — CHERRY MX RGB Blue (23-pack, 18 used)

- **Standard plate cutout:** `14.0 × 14.0 mm` (snap-in)
- **Standard plate thickness:** `1.5 mm`
- **Key pitch (centre-to-centre):** `19.0 mm` (standard 1u MX is 19.05 mm; 9 keys = `8 × 19 + 17 = 169 mm` span)
- **Depth below top of switch plate** (body + pins + soldered Dupont wire bend): ~`9–11 mm` *(verify on real switch)*
- **Height above switch plate** (housing + stem): ~`6.6 mm` *(verify with keycap fitted)*

## 3. Keycaps — Relegendable Double-Layer MX Keycaps (24-pack, white bottom)

- **Listed base footprint:** `17.0 × 17.0 mm` *(leaves ~2.0 mm gap between caps at 19 mm pitch)*
- **Listed paper insert size:** `11.0 × 9.0 mm` *(for blue/orange printed digits `1`–`9`)*
- **Total cap height** (base to top of clear lens): `[ ] ___ mm`
- **Total key height above switch plate** (switch + cap, unpressed & pressed): `[ ] ___ mm` / `[ ] ___ mm`

## 4. Controller — Raspberry Pi Pico H (RPI-PICO-H)

- **PCB outline:** `51.0 × 21.0 mm`
- **Mounting holes (4× M2):** `47.0 × 11.4 mm` centre-to-centre
- **Total height with Dupont female plugs on headers:** ~`22–25 mm` *(verify with DUPK-40-FF-20 plugged in!)*
- **Micro-USB port:** centred on short edge; measure cable plug shroud width/height for rear cutout: `[ ] ___ × ___ mm`

## 5. Power switch — BerryBase E-KWS10 (Wippschalter, 1-polig, ON-OFF, I/O)

- **Panel cutout (snap-in rectangle):** `[ ] ___ × ___ mm` *(typically ~13 × 19 mm or ~9 × 13 mm—measure real switch!)*
- **Outer bezel size:** `[ ] ___ × ___ mm`
- **Depth behind panel** (body + solder lugs + wire clearance): `[ ] ___ mm`

## 6. Battery holder — BerryBase BH-331-3A (3 × AA, 150 mm leads)

- **Outer dimensions (L × W × H):** `[ ] ___ × ___ × ___ mm` *(typically ~58 × 48 × 16 mm)*
- **Wire exit side:** `[ ] note which end the 150 mm leads exit`

## 7. Hardware & case targets

- **Case screws:** M3 × `[ ] ___ mm`
- **Clear screen window sheet thickness:** `[ ] ___ mm`
- **Target case outline:** ~`180 × 115 mm` (confirm after measuring display + Pico + battery holder)
