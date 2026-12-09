// Multiply! All-in-One 3D Print Fit-Test Calibration Coupon
// Print orientation: FLAT AS-IS (Z = 0 is the front/top face on the build plate).
// Recommended settings: PLA, 0.2 mm layer height, 15-20% infill, NO supports.

include <params.scad>;

$fn = 36;

// Overall coupon dimensions
W       = 94.0;
D       = 54.0;
H_FEET  = 9.5;
RIM     = 2.4;
DIV_X   = 42.0;   // internal divider: X = 42.0 .. 44.4
DIV_W   = 2.4;

// Zone 1 (Left): 1.54" Display check (X: 2.4..42.0, Y: 2.4..51.6)
DISP_CX = 22.2;
DISP_CY = 27.0;
DISP_WIN_TOL = 0.4;
DISP_PCB_TOL = 0.6;
DISP_PKT_WALL = 1.8;
DISP_FACE_T = 2.0;
// Shift lit window toward header edge (Y=0 side):
// PCB height = 44 (Y: 5.0..49.0 nominally).
// Lit area 28 mm: 6 mm from header (5.0+6.0=11.0) to 39.0 (10 mm from 49.0) -> center Y = 25.0.
DISP_WIN_CY = DISP_CY - (DISP_OPP_OFFSET - DISP_HDR_OFFSET) / 2;

// Zone 2 Top (Right-top): 2-key MX plate (X: 44.4..91.6, Y: 27.0..51.6)
MX_CY   = 39.3;
MX1_CX  = 58.5;
MX2_CX  = MX1_CX + MX_PITCH; // 77.5

// Zone 2 Bottom (Right-bottom): Rocker switch, Micro-USB, M3 bosses (X: 44.4..91.6, Y: 2.4..27.0)
BOT_FACE_T = 2.0;
SW_CX   = 56.5;
SW_CY   = 14.7;
USB_CX  = 79.5;
USB_CY  = 19.0;
M3_TAP_CX   = 74.5;
M3_CLEAR_CX = 84.5;
M3_CY       = 9.0;
M3_BOSS_D   = 7.0;
M3_BOSS_H   = 7.5; // total Z from 0

// Debossed label helper on Z = 0 front face.
// Mirrored along X in local space so text reads forward (left-to-right) when flipped face-up.
module front_label(txt, x, y, sz = 2.6, depth = 0.4) {
    translate([x, y, -0.05])
        mirror([1, 0, 0])
            linear_extrude(height = depth + 0.05)
                text(txt, size = sz, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

module rounded_slot_2d(w, h, r) {
    offset(r = r)
        square([w - 2 * r, h - 2 * r], center = true);
}

module fit_test_coupon() {
    difference() {
        union() {
            // 1. Outer perimeter frame (full height feet)
            difference() {
                cube([W, D, H_FEET]);
                translate([RIM, RIM, -0.1])
                    cube([W - 2 * RIM, D - 2 * RIM, H_FEET + 0.2]);
            }

            // 2. Internal stiffening divider between Display bay and Switch/IO bays
            translate([DIV_X, 0, 0])
                cube([DIV_W, D, H_FEET]);

            // 3. Zone 1 floor (Display face, 2.0 mm thick)
            translate([RIM - 0.1, RIM - 0.1, 0])
                cube([DIV_X - RIM + 0.2, D - 2 * RIM + 0.2, DISP_FACE_T]);

            // 4. Zone 1 rear PCB locating pocket walls (Z: 1.9 .. 4.5 mm)
            translate([DISP_CX, DISP_CY, DISP_FACE_T - 0.1])
                linear_extrude(height = DISP_THICK - DISP_FACE_T + 0.1)
                    difference() {
                        square([DISP_PCB_W + DISP_PCB_TOL + 2 * DISP_PKT_WALL,
                                DISP_PCB_H + DISP_PCB_TOL + 2 * DISP_PKT_WALL], center = true);
                        square([DISP_PCB_W + DISP_PCB_TOL,
                                DISP_PCB_H + DISP_PCB_TOL], center = true);
                    }

            // 5. Zone 2 Top floor (MX plate bay, strictly 1.5 mm thick)
            translate([DIV_X + DIV_W - 0.1, 27.0, 0])
                cube([W - RIM - (DIV_X + DIV_W) + 0.2, D - RIM - 27.0 + 0.1, MX_PLATE_T]);

            // 6. Zone 2 Bottom floor (Switch / USB / M3 bay, 2.0 mm thick)
            translate([DIV_X + DIV_W - 0.1, RIM - 0.1, 0])
                cube([W - RIM - (DIV_X + DIV_W) + 0.2, 27.0 - RIM + 0.2, BOT_FACE_T]);

            // 7. M3 test bosses on back of Zone 2 Bottom
            for (cx = [M3_TAP_CX, M3_CLEAR_CX]) {
                translate([cx, M3_CY, BOT_FACE_T - 0.1])
                    cylinder(d = M3_BOSS_D, h = M3_BOSS_H - BOT_FACE_T + 0.1);
            }
        }

        // --- CUTOUTS ---

        // A. Display lit-pixel window (shifted toward HDR edge)
        translate([DISP_CX - (DISP_AA_W + DISP_WIN_TOL) / 2,
                   DISP_WIN_CY - (DISP_AA_H + DISP_WIN_TOL) / 2,
                   -0.1])
            cube([DISP_AA_W + DISP_WIN_TOL, DISP_AA_H + DISP_WIN_TOL, DISP_FACE_T + 0.2]);

        // B. Display 4x M2 mounting holes (27.0 x 39.0 mm centre-to-centre)
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([DISP_CX + sx * DISP_HOLE_SX / 2,
                       DISP_CY + sy * DISP_HOLE_SY / 2,
                       -0.1])
                cylinder(d = DISP_HOLE_D + 0.1, h = DISP_THICK + 0.5);
        }

        // C. Display wire-exit notch on header edge (Y = 0..5.0, Z = 2.0..9.6)
        translate([DISP_CX - 12.0, -0.1, DISP_FACE_T])
            cube([24.0, 5.1, H_FEET - DISP_FACE_T + 0.2]);

        // D. Cherry MX switch cutouts (14.0 mm & 14.15 mm at 19.0 mm pitch)
        translate([MX1_CX - MX_CUTOUT / 2, MX_CY - MX_CUTOUT / 2, -0.1])
            cube([MX_CUTOUT, MX_CUTOUT, MX_PLATE_T + 0.2]);
        translate([MX2_CX - MX_CUTOUT_LOOSE / 2, MX_CY - MX_CUTOUT_LOOSE / 2, -0.1])
            cube([MX_CUTOUT_LOOSE, MX_CUTOUT_LOOSE, MX_PLATE_T + 0.2]);

        // E. E-KWS10 rocker switch cutout (19.2 x 13.2 mm)
        translate([SW_CX - (SW_CUT_W + SW_TOL) / 2,
                   SW_CY - (SW_CUT_H + SW_TOL) / 2,
                   -0.1])
            cube([SW_CUT_W + SW_TOL, SW_CUT_H + SW_TOL, BOT_FACE_T + 0.2]);

        // F. Micro-USB shroud slot (12.5 x 8.5 mm, r = 2.0 mm)
        translate([USB_CX, USB_CY, -0.1])
            linear_extrude(height = BOT_FACE_T + 0.2)
                rounded_slot_2d(USB_CUT_W, USB_CUT_H, 2.0);

        // G. M3 through-holes (2.8 mm self-tap, 3.2 mm clearance)
        translate([M3_TAP_CX, M3_CY, -0.1])
            cylinder(d = M3_TAP_D, h = M3_BOSS_H + 0.2);
        translate([M3_CLEAR_CX, M3_CY, -0.1])
            cylinder(d = M3_CLEAR_D, h = M3_BOSS_H + 0.2);

        // --- FRONT-FACE DEBOSSED LABELS (Z = 0) ---
        front_label("HDR",   DISP_CX,     7.5,  sz = 2.6);
        front_label("14.0",  MX1_CX,      29.2, sz = 2.6);
        front_label("14.15", MX2_CX,      29.2, sz = 2.6);
        front_label("SW",    SW_CX,       5.2,  sz = 2.6);
        front_label("USB",   USB_CX,      25.1, sz = 2.2);
        front_label("2.8",   M3_TAP_CX,   4.8,  sz = 2.4);
        front_label("3.2",   M3_CLEAR_CX, 4.8,  sz = 2.4);
    }
}

fit_test_coupon();
