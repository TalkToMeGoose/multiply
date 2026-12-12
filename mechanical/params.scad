// Shared mechanical parameters for the Multiply! 18-key build (millimetres).
// Keep original fit_test.scad constants intact and add calibrated hull constants below.

// 1. Display: DONGKER 1.54" ST7789 IPS SPI (240x240)
DISP_PCB_W      = 32.0;
DISP_PCB_H      = 44.0;
DISP_HOLE_D     = 2.0;
DISP_HOLE_SX    = 27.0;   // across 32 mm width
DISP_HOLE_SY    = 39.0;   // along 44 mm length
DISP_AA_W       = 28.0;   // lit pixel square width (nominal 27.7 mm)
DISP_AA_H       = 28.0;   // lit pixel square height
DISP_HDR_OFFSET = 6.0;    // header edge to lit pixels
DISP_OPP_OFFSET = 10.0;   // opposite edge to lit pixels
DISP_THICK      = 4.5;    // glass front to tallest rear components

// 2. Switches & Keycaps: Cherry MX Blue + BTXETUEL relegendable caps
MX_CUTOUT       = 14.0;   // nominal MX snap-in cutout (used by fit_test.scad)
MX_CUTOUT_LOOSE = 14.15;  // +0.15 mm alternate for tight printers
MX_PLATE_T      = 1.5;    // nominal thickness (used by fit_test.scad)
MX_PITCH        = 19.0;   // centre-to-centre key pitch
KEYCAP_BASE     = 17.0;   // outer base of BTXETUEL keycap

// Calibrated switch plate values from fit_test.stl (7 x 0.2 mm layers = 1.4 mm)
MX_CUTOUT_FINAL  = 13.95;
MX_PLATE_T_FINAL = 1.4;

// 3. Power switch: BerryBase E-KWS10 (Donau KWS10)
SW_CUT_W        = 19.0;
SW_CUT_H        = 13.0;
SW_BEZEL_W      = 21.0;
SW_BEZEL_H      = 15.0;
SW_DEPTH        = 20.0;   // behind bezel to lug tips
SW_TOL          = 0.2;    // initial fit_test clearance

// Calibrated rocker switch cutout (tightened 0.15 mm in width)
SW_CUT_W_FINAL  = 19.2;
SW_CUT_H_FINAL  = 13.05;

// 4. Micro-USB cable shroud & Pico H
USB_PLUG_W      = 10.0;
USB_PLUG_H      = 6.5;
USB_CLEARANCE   = 2.5;
USB_CUT_W       = USB_PLUG_W + USB_CLEARANCE; // 12.5 mm (verified on fit_test)
USB_CUT_H       = USB_PLUG_H + 2.0;           // 8.5 mm  (verified on fit_test)

PICO_W          = 51.0;
PICO_H          = 21.0;
PICO_HOLE_SX    = 47.0;
PICO_HOLE_SY    = 11.4;
PICO_STACK_H    = 27.0;   // 17 mm plugs + PCB + ~8-10 mm wire bend

// 5. Battery holder: BerryBase BH-331-3A (3x AA)
BAT_L           = 58.0;
BAT_W           = 48.0;
BAT_H           = 17.0;

// 6. General enclosure & calibrated Toom M3 fasteners
CASE_WALL_T     = 2.0;
M3_TAP_D        = 2.8;    // initial fit_test value
M3_CLEAR_D      = 3.2;    // initial fit_test value

M3_TAP_FINAL    = 3.2;    // calibrated self-tapping bore in PLA
M3_CLEAR_FINAL  = 3.6;    // calibrated pass-through clearance bore
M3_HEAD_D       = 6.2;    // clears ~5.5 mm Toom DIN 84 pan head
M3_TUNNEL_D     = 7.2;    // bottom screw access tunnel
M3_NUT_AF       = 5.8;    // captive DIN 934 M3 hex nut across flats (5.5 nom + 0.3)
M3_NUT_H        = 2.7;    // captive M3 hex nut slot height (2.4 nom + 0.3)
