// Multiply! 18-Key Enclosure & Switch Plate (5-degree wedge, calibrated 2026-12-12)
// Prints completely flat with ZERO supports across 4 plates:
//   PART = "top_shell"     (face down Z=0; ELLI on left, horse on right)
//   PART = "switch_plate"  (flat 1.4 mm snap-in plate for 18 Cherry MX switches)
//   PART = "bottom_shell"  (flat bottom down Z=0; Pico, 3xAA bay, rocker, USB)
//   PART = "small_parts"   (battery hatch, recessed display clamp, Pico clamp)
// Preview modes:
//   PART = "assembly"      (closed board in desk orientation)
//   PART = "exploded"      (parts separated vertically for inspection)

include <params.scad>;

PART = "assembly"; // [assembly, exploded, top_shell, switch_plate, bottom_shell, small_parts]

$fn = 40;

// --- ENCLOSURE GEOMETRY ---
CASE_W   = 179.6;                 // fits <= 180 mm print beds
CASE_CX  = CASE_W / 2;            // 89.8
CASE_D   = 118.0;                 // horizontal footprint depth
CASE_R   = 6.0;                   // outer corner radius
WALL     = 2.4;
FLOOR_T  = 2.4;
TOP_T    = 2.4;

TILT     = 5.0;                   // 5-degree wedge tilt
H_FRONT  = 31.0;                  // front top height at Y = 0 (+3 mm for Dupont wire bend room)
SEAM_Z0  = H_FRONT - TOP_T / cos(TILT); // ~28.591 mm
TOP_D    = CASE_D / cos(TILT);    // ~118.451 mm sloped top length

function seam_z(y) = SEAM_Z0 + y * tan(TILT);

// 7 perimeter M3 screw positions in world (X, Y)
PERIM_SCREWS = [
    [8.0,   5.8],
    [89.8,  5.8],
    [171.6, 5.8],
    [8.0,   111.5],
    [53.5,  111.5],
    [126.1, 111.5],
    [171.6, 111.5]
];

// Top-shell alignment skirt & boss specs
BOSS_H        = 7.4;   // boss extends Z_local = 2.4 .. 9.8
BOSS_HOLE_Z0  = 2.0;   // leaves 2.0 mm solid top above blind M3 hole
BOSS_D        = 7.6;
FLANGE_T      = 3.0;   // bottom_shell tower flange thickness

// 18-key grid in top_shell local coordinates (X_local, Y_local)
ROW1_YL      = 50.5;   // top row (1..9 -> GP0..GP8)
ROW2_YL      = 21.5;   // bottom row (1..9 -> GP9..GP15, GP22, GP26)
PLATE_W      = 170.0;
PLATE_X0     = (CASE_W - PLATE_W) / 2; // 4.8
PLATE_Y0_L   = 11.5;
PLATE_Y1_L   = 60.5;
PLATE_D      = PLATE_Y1_L - PLATE_Y0_L; // 49.0

// Display window & PCB pocket in top_shell local coords
// Note: in assembled world view, X_world = CASE_W - X_local.
// 8-wire header sits on LEFT in world view (X_world = 69.8) -> X_local = 109.8.
DISP_WIN_W   = 28.4;
DISP_WIN_H   = 28.4;
DISP_WIN_XL  = CASE_CX;           // 89.8 (centered)
DISP_WIN_YL  = 90.5;
// PCB center shifted 2.0 mm toward non-header side (left in X_local = right in X_world)
DISP_PCB_XL  = DISP_WIN_XL - (DISP_OPP_OFFSET - DISP_HDR_OFFSET) / 2; // 87.8
DISP_PCB_YL  = DISP_WIN_YL;
DISP_PKT_TOL = 0.6;
DISP_PKT_W   = 1.8;
DISP_CLAMP_DY = 42.0;

// Display clamp Y_local positions
DCLAMP_YL1   = 68.5;
DCLAMP_YL2   = 110.5;

// Rear-compartment world (X, Y) coordinates in bottom_shell (Pico mounted upside-down: pins UP, USB/JST DOWN)
PICO_CX       = 34.0;
PICO_CY       = 88.7;  // Y = 63.2 .. 114.2; USB shell overhangs to Y = 115.5 flush with rear wall
PICO_RAIL_H   = 6.0;   // rail tops at Z = 2.4 + 6.0 = 8.4 mm (6 mm trench for USB & JST)
PICO_PCB_TOPZ = FLOOR_T + PICO_RAIL_H + 1.0; // 9.4 mm (green PCB top surface)
PICO_CLAMP_Y  = 57.5;  // clamp crossbar cleanly in front of Pico & pins
PICO_CLAMP_X1 = 24.0;
PICO_CLAMP_X2 = 44.0;

BAT_CX       = 89.8;
BAT_CY       = 89.8;
BAT_BAY_W    = 59.0;  // X: 60.3 .. 119.3
BAT_BAY_D    = 49.0;  // Y: 65.3 .. 114.3
BAT_FENCE_T  = 2.0;
BAT_FENCE_H  = 20.5;  // Z from 0
HATCH_SCREW_DX = 33.5; // screws at BAT_CX +/- 33.5 -> X = 56.3 and 123.3

SW_WORLD_X   = 148.5;
SW_WORLD_Z   = 18.0;
USB_WORLD_X  = PICO_CX;
USB_WORLD_Z  = 7.05;  // center of upside-down micro-USB shell (8.4 - 1.35)

// --- 2D HELPERS ---
module rrect_2d(w, h, r, center = false) {
    if (center) {
        offset(r = r) square([w - 2 * r, h - 2 * r], center = true);
    } else {
        translate([r, r]) offset(r = r) square([w - 2 * r, h - 2 * r], center = false);
    }
}

// Convert world (X, Y) -> top_shell local (X_l, Y_l) at Z_local = 2.4 seam
function world_to_topl_x(xw) = CASE_W - xw;
function world_to_topl_y(yw) = (yw - TOP_T * sin(TILT)) / cos(TILT);

// Transform top_shell from print orientation (Z=0 face down) into world 5-deg wedge
module place_top_in_world(z_lift = 0) {
    translate([CASE_W, 0, H_FRONT + z_lift])
        rotate([TILT, 0, 0])
            rotate([0, 180, 0])
                children();
}

// --- PART 1: TOP SHELL ---
module top_shell() {
    skirt_in  = WALL + 0.25; // 2.65 mm from outer edge -> leaves 0.25 mm assembly gap
    skirt_w   = 1.7;         // inner wall at 4.35 mm, clears switch_plate (4.8) by 0.45 mm
    skirt_h   = 2.0;         // Z_local = 2.4 .. 4.4

    difference() {
        union() {
            // 1. Main sloped-bevel top plate (sheared -tan(5) along Y_l so front/back sit vertical in world)
            multmatrix([
                [1, 0, 0, 0],
                [0, 1, -tan(TILT), 0],
                [0, 0, 1, 0],
                [0, 0, 0, 1]
            ])
                linear_extrude(height = TOP_T)
                    rrect_2d(CASE_W, TOP_D, CASE_R);

            // 2. Inner perimeter alignment skirt (Z_local = 2.4 .. 4.4), notched around screw bosses
            difference() {
                translate([0, 0, TOP_T - 0.05])
                    linear_extrude(height = skirt_h + 0.05)
                        difference() {
                            translate([skirt_in, skirt_in])
                                rrect_2d(CASE_W - 2 * skirt_in, TOP_D - 2 * skirt_in, max(1.0, CASE_R - skirt_in));
                            translate([skirt_in + skirt_w, skirt_in + skirt_w])
                                rrect_2d(CASE_W - 2 * (skirt_in + skirt_w), TOP_D - 2 * (skirt_in + skirt_w), max(0.5, CASE_R - skirt_in - skirt_w));
                        }
                // Clear skirt cleanly around all 7 perimeter bosses and display clamp rear boss
                for (pt = PERIM_SCREWS) {
                    translate([world_to_topl_x(pt[0]), world_to_topl_y(pt[1]), TOP_T - 0.1])
                        cylinder(d = BOSS_D + 1.2, h = skirt_h + 0.3);
                }
            }

            // 3. Display PCB locating pocket walls (Z_local = 2.3 .. 6.4), header opening on X_local high side (world left)
            difference() {
                translate([DISP_PCB_XL, DISP_PCB_YL, TOP_T - 0.1])
                    linear_extrude(height = 4.0 + 0.1)
                        difference() {
                            square([DISP_PCB_H + DISP_PKT_TOL + 2 * DISP_PKT_W,
                                    DISP_PCB_W + DISP_PKT_TOL + 2 * DISP_PKT_W], center = true);
                            square([DISP_PCB_H + DISP_PKT_TOL,
                                    DISP_PCB_W + DISP_PKT_TOL], center = true);
                        }
                // Wire-exit notch through header-edge pocket wall (+X_local = world left toward Pico)
                translate([DISP_PCB_XL + (DISP_PCB_H + DISP_PKT_TOL) / 2 - 0.2,
                           DISP_PCB_YL - 13.0,
                           TOP_T])
                    cube([DISP_PKT_W + 0.6, 26.0, 4.4]);
            }

            // 4. Display clamp M3 bosses (Z_local = 2.3 .. 9.0)
            for (yl = [DCLAMP_YL1, DCLAMP_YL2]) {
                translate([DISP_PCB_XL, yl, TOP_T - 0.1])
                    cylinder(d = BOSS_D, h = 6.6 + 0.1);
            }

            // 5. Switch-plate corner locating pins (Z_local = 2.3 .. 4.0, 0.2 mm clearance around plate)
            for (sx = [-1, 1], sy = [-1, 1]) {
                px = CASE_CX + sx * (PLATE_W / 2 + 1.5);
                py = (PLATE_Y0_L + PLATE_Y1_L) / 2 + sy * (PLATE_D / 2 + 1.5);
                translate([px, py, TOP_T - 0.1])
                    cylinder(d = 2.6, h = 1.7);
            }

            // 6. 7x Perimeter M3 bosses tilted -5 deg around X so they align vertically in world space
            for (pt = PERIM_SCREWS) {
                bx = world_to_topl_x(pt[0]);
                by = world_to_topl_y(pt[1]);
                translate([bx, by, TOP_T])
                    rotate([TILT, 0, 0])
                        translate([0, 0, -0.5])
                            cylinder(d = BOSS_D, h = BOSS_H + 0.5);
            }
        }

        // --- CUTOUTS ---

        // A. Two key-row bezel openings (171.0 x 19.4 mm, r = 2.5)
        for (ry = [ROW1_YL, ROW2_YL]) {
            translate([CASE_CX, ry, -0.1])
                linear_extrude(height = TOP_T + 0.4)
                    rrect_2d(171.0, 19.4, 2.5, center = true);
        }

        // B. Centered 1.54" Display window (28.4 x 28.4 mm, r = 1.0)
        translate([DISP_WIN_XL, DISP_WIN_YL, -0.1])
            linear_extrude(height = TOP_T + 0.4)
                rrect_2d(DISP_WIN_W, DISP_WIN_H, 1.0, center = true);

        // C. 1.2 mm-deep wire-solder relief groove along PCB header edge (+X_local = world left)
        translate([DISP_PCB_XL + DISP_PCB_H / 2 - 5.2, DISP_PCB_YL - 12.6, TOP_T - 1.2])
            cube([5.8, 25.2, 1.4]);

        // D. Display clamp M3 self-tapping bores (3.2 mm)
        for (yl = [DCLAMP_YL1, DCLAMP_YL2]) {
            translate([DISP_PCB_XL, yl, BOSS_HOLE_Z0])
                cylinder(d = M3_TAP_FINAL, h = 9.0);
        }

        // E. 7x Perimeter M3 self-tapping bores (3.2 mm, tilted coaxial with bosses)
        for (pt = PERIM_SCREWS) {
            bx = world_to_topl_x(pt[0]);
            by = world_to_topl_y(pt[1]);
            translate([bx, by, TOP_T])
                rotate([TILT, 0, 0])
                    translate([0, 0, BOSS_HOLE_Z0 - TOP_T])
                        cylinder(d = M3_TAP_FINAL, h = BOSS_H + 2.0);
        }

        // --- FRONT-FACE RECESSED ENGRAVINGS (Z_local = 0) ---

        // F. Display band subtle trim frame (0.45 mm deep, 1.0 mm wide)
        translate([CASE_CX, 90.0, -0.05])
            linear_extrude(height = 0.50)
                difference() {
                    rrect_2d(169.0, 47.0, 4.0, center = true);
                    rrect_2d(167.0, 45.0, 3.2, center = true);
                }

        // G. Multiplication sign "x" centered between key rows (0.6 mm deep)
        translate([CASE_CX, (ROW1_YL + ROW2_YL) / 2, -0.05])
            linear_extrude(height = 0.65)
                union() {
                    rotate([0, 0, 45])  square([8.2, 1.5], center = true);
                    rotate([0, 0, -45]) square([8.2, 1.5], center = true);
                }

        // H. "ELLI" on LEFT of screen in world view (X_world = 40.0 -> X_local = 139.6)
        translate([world_to_topl_x(40.0), DISP_WIN_YL, -0.05])
            mirror([1, 0, 0])
                linear_extrude(height = 0.65)
                    text("ELLI", size = 14.5, spacing = 1.12, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");

        // I. Elli's prancing horse on RIGHT of screen in world view (X_world = 140.0 -> X_local = 39.6), facing LEFT
        translate([world_to_topl_x(140.0), DISP_WIN_YL, -0.05])
            mirror([1, 0, 0])
                linear_extrude(height = 0.65)
                    import("horse_motif.svg", center = true);
    }
}

// --- PART 2: 1.4 mm 18-KEY SWITCH PLATE ---
module switch_plate() {
    difference() {
        linear_extrude(height = MX_PLATE_T_FINAL)
            rrect_2d(PLATE_W, PLATE_D, 2.0);

        // 18 Cherry MX cutouts (13.95 x 13.95 mm, 19 mm pitch)
        for (c = [0:8]) {
            kx = (PLATE_W / 2) + (c - 4) * MX_PITCH;
            for (ry_abs = [ROW1_YL, ROW2_YL]) {
                ky = ry_abs - PLATE_Y0_L;
                translate([kx - MX_CUTOUT_FINAL / 2, ky - MX_CUTOUT_FINAL / 2, -0.1])
                    cube([MX_CUTOUT_FINAL, MX_CUTOUT_FINAL, MX_PLATE_T_FINAL + 0.2]);
            }
        }

        // Orientation marker on center bridge
        translate([PLATE_W / 2, PLATE_D / 2, MX_PLATE_T_FINAL - 0.35])
            linear_extrude(height = 0.45)
                text("TOP ROW (GP0-8) ^", size = 3.2, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
}

// --- PART 3: BOTTOM SHELL ---
// Zero-support stepped M3 counterbore screw tower
module perim_screw_tower(xw, yw) {
    sz = seam_z(yw);
    flange_top = sz - BOSS_H;
    flange_bot = flange_top - FLANGE_T;
    bridge_h   = 0.4; // 2 print layers for support-free bridge

    difference() {
        translate([xw, yw, 0])
            cylinder(d = BOSS_D + 3.2, h = flange_top);

        // Lower counterbore tunnel for M3 screw head
        translate([xw, yw, -0.1])
            cylinder(d = M3_TUNNEL_D, h = flange_bot - bridge_h + 0.1);

        // Staggered slot bridge (printable flat with ZERO supports)
        translate([xw, yw, flange_bot - bridge_h - 0.05])
            linear_extrude(height = bridge_h + 0.1)
                square([M3_CLEAR_FINAL, M3_TUNNEL_D], center = true);

        // Upper M3 clearance hole through 3.0 mm flange
        translate([xw, yw, flange_bot - 0.1])
            cylinder(d = M3_CLEAR_FINAL, h = FLANGE_T + 0.3);
    }
}

module bottom_shell() {
    hx0 = BAT_CX - BAT_BAY_W / 2; // 60.3
    hx1 = BAT_CX + BAT_BAY_W / 2; // 119.3
    hy0 = BAT_CY - BAT_BAY_D / 2; // 65.3
    hy1 = BAT_CY + BAT_BAY_D / 2; // 114.3

    difference() {
        union() {
            // 1. Sloped outer shell wall + 2.4 mm floor
            intersection() {
                // Big sloped clip prism matching Z_top = seam_z(Y) with bottom well below Z=0
                multmatrix([
                    [1, 0, 0, 0],
                    [0, 1, 0, 0],
                    [0, tan(TILT), 1, 0],
                    [0, 0, 0, 1]
                ])
                    translate([-1, -1, -25.0])
                        cube([CASE_W + 2, CASE_D + 2, SEAM_Z0 + 25.001]);

                union() {
                    // Perimeter wall
                    linear_extrude(height = 45.0)
                        difference() {
                            rrect_2d(CASE_W, CASE_D, CASE_R);
                            translate([WALL, WALL])
                                rrect_2d(CASE_W - 2 * WALL, CASE_D - 2 * WALL, CASE_R - WALL);
                        }
                    // Solid floor
                    linear_extrude(height = FLOOR_T)
                        rrect_2d(CASE_W, CASE_D, CASE_R);
                }
            }

            // 2. 7x Perimeter M3 screw towers
            for (pt = PERIM_SCREWS) {
                perim_screw_tower(pt[0], pt[1]);
            }

            // 3. Two mid-plate anti-flex support ribs under switch_plate (Y_world ~ 36.0)
            for (rx = [46.0, 133.6]) {
                rib_h = seam_z(36.0) - MX_PLATE_T_FINAL - 0.25;
                translate([rx - 7.0, 36.0 - 1.2, FLOOR_T - 0.1])
                    cube([14.0, 2.4, rib_h - FLOOR_T + 0.1]);
            }

            // 4. Rear-left upside-down Pico H cradle (raised outer shelves over 6 mm center trench)
            // Outer support shelves at X = 23.4..25.8 and 42.2..44.6 (Z = 2.4 .. 8.4), leaving a 16.4 mm center trench for USB & JST
            for (sx_x = [PICO_CX - 10.6, PICO_CX + 8.2]) {
                translate([sx_x, PICO_CY - 25.5, FLOOR_T - 0.1])
                    cube([2.4, 51.0, PICO_RAIL_H + 0.1]);
            }
            // Outer side alignment walls (Z = 2.4 .. 10.8, 21.6 mm inner span for 21.0 mm PCB)
            translate([PICO_CX - 12.4, PICO_CY - 25.5, FLOOR_T - 0.1])
                cube([1.6, 51.0, PICO_RAIL_H + 2.4 + 0.1]);
            translate([PICO_CX + 10.8, PICO_CY - 25.5, FLOOR_T - 0.1])
                cube([1.6, 51.0, PICO_RAIL_H + 2.4 + 0.1]);
            // Split front corner stops (Y = 62.0..63.0, Z = 2.4..10.4), leaving 13 mm center open for T-clamp spine
            for (fx = [PICO_CX - 10.5, PICO_CX + 6.5]) {
                translate([fx, PICO_CY - 26.7, FLOOR_T - 0.1])
                    cube([4.0, 1.0, PICO_RAIL_H + 2.0 + 0.1]);
            }
            // Narrow rear corner stops (Y = 114.4..115.6, Z = 2.4..10.8), leaving 14 mm center open for micro-USB shell
            for (rx = [PICO_CX - 10.5, PICO_CX + 7.0]) {
                translate([rx, PICO_CY + 25.7, FLOOR_T - 0.1])
                    cube([3.5, 1.2, PICO_RAIL_H + 2.4 + 0.1]);
            }
            // 2x front Pico T-clamp M3 bosses at (24.0, 57.5) and (44.0, 57.5), flush with PCB top (Z = 9.4)
            for (cx = [PICO_CLAMP_X1, PICO_CLAMP_X2]) {
                translate([cx, PICO_CLAMP_Y, FLOOR_T - 0.1])
                    cylinder(d = BOSS_D, h = (PICO_RAIL_H + 1.0) + 0.1);
            }

            // 5. Rear-center 3xAA Battery Bay fence + captive M3 nut ear bosses
            // Left, Front, Right fence walls (Z = 0 .. 20.5)
            translate([hx0 - BAT_FENCE_T, hy0 - BAT_FENCE_T, FLOOR_T - 0.1])
                cube([BAT_FENCE_T, BAT_BAY_D + 2 * BAT_FENCE_T, BAT_FENCE_H - FLOOR_T + 0.1]);
            translate([hx0 - BAT_FENCE_T, hy0 - BAT_FENCE_T, FLOOR_T - 0.1])
                cube([BAT_BAY_W + 2 * BAT_FENCE_T, BAT_FENCE_T, BAT_FENCE_H - FLOOR_T + 0.1]);
            translate([hx1, hy0 - BAT_FENCE_T, FLOOR_T - 0.1])
                cube([BAT_FENCE_T, BAT_BAY_D + 2 * BAT_FENCE_T, BAT_FENCE_H - FLOOR_T + 0.1]);
            // Rear inner fence liner against rear wall
            translate([hx0 - 0.2, hy1, FLOOR_T - 0.1])
                cube([BAT_BAY_W + 0.4, CASE_D - WALL - hy1 + 0.2, BAT_FENCE_H - FLOOR_T + 0.1]);

            // 45-deg self-supporting upward retention lips embedded 0.5 mm into front/rear walls
            translate([hx0 + 1.0, hy0, 18.7])
                rotate([0, 90, 0])
                    linear_extrude(height = BAT_BAY_W - 2.0)
                        polygon([[0, -0.5], [-1.6, -0.5], [-1.6, 1.6]]);
            translate([hx0 + 1.0, hy1, 18.7])
                rotate([0, 90, 0])
                    linear_extrude(height = BAT_BAY_W - 2.0)
                        polygon([[0, 0.5], [-1.6, 0.5], [-1.6, -1.6]]);

            // Captive M3 hex nut bosses flanking battery bay (X = 56.3 and 123.3, Y = 89.8)
            for (nx = [BAT_CX - HATCH_SCREW_DX, BAT_CX + HATCH_SCREW_DX]) {
                translate([nx - 4.2, BAT_CY - 4.2, FLOOR_T - 0.1])
                    cube([8.4, 8.4, 6.2 + 0.1]); // Z up to 8.6 mm
            }
        }

        // --- CUTOUTS ---

        // A. Underside battery hatch opening + 45-deg chamfered flush seat (zero overhang)
        translate([hx0, hy0, -0.1])
            cube([BAT_BAY_W, BAT_BAY_D, FLOOR_T + 0.3]);
        // 45-deg recessed hatch lip (63.4 x 53.4 at Z=0 sloping to inside BAT_BAY at Z=2.2)
        translate([BAT_CX, BAT_CY, -0.02])
            hull() {
                linear_extrude(height = 0.02)
                    rrect_2d(BAT_BAY_W + 4.4, BAT_BAY_D + 4.4, 2.0, center = true);
                translate([0, 0, 2.2])
                    linear_extrude(height = 0.25)
                        rrect_2d(BAT_BAY_W - 0.4, BAT_BAY_D - 0.4, 0.4, center = true);
            }

        // B. Hatch M3 ear clearance pockets (Z=0..2.2) + vertical screw holes + side-loading M3 hex nut traps!
        for (idx = [0, 1]) {
            side = (idx == 0) ? -1 : 1;
            nx = BAT_CX + side * HATCH_SCREW_DX;
            // Outer flush ear recess
            translate([nx, BAT_CY, -0.02])
                linear_extrude(height = 2.22)
                    rrect_2d(10.0, 10.0, 2.5, center = true);
            // Vertical M3 hole
            translate([nx, BAT_CY, -0.1])
                cylinder(d = M3_CLEAR_FINAL, h = 9.0);
            // Side-loading captive M3 nut slot opening outward (left into Pico bay, right into Switch bay)
            translate([nx + (side < 0 ? -5.0 : -M3_NUT_AF / 2), BAT_CY - M3_NUT_AF / 2, 4.6])
                cube([M3_NUT_AF / 2 + 5.0, M3_NUT_AF, M3_NUT_H]);
        }

        // C. Battery wire exit slot in right fence wall (facing E-KWS10 rocker switch)
        translate([hx1 - 0.1, BAT_CY - 8.0, 8.0])
            cube([BAT_FENCE_T + 0.2, 16.0, BAT_FENCE_H - 8.0 + 0.2]);

        // D. Pico clamp M3 blind self-tapping bores (3.2 mm), starting at Z = 2.0 for M3 x 10 mm screws
        for (cx = [PICO_CLAMP_X1, PICO_CLAMP_X2]) {
            translate([cx, PICO_CLAMP_Y, FLOOR_T - 0.4])
                cylinder(d = M3_TAP_FINAL, h = 8.0);
        }

        // E. Rear wall Micro-USB cable cutout (12.5 x 8.5 mm, r = 2.0)
        translate([USB_WORLD_X, CASE_D + 0.2, USB_WORLD_Z])
            rotate([90, 0, 0])
                linear_extrude(height = WALL + 0.5)
                    offset(r = 2.0)
                        square([USB_CUT_W - 4.0, USB_CUT_H - 4.0], center = true);

        // F. Rear wall E-KWS10 rocker switch cutout (19.2 x 13.05 mm) + local 2.0 mm wall pocket
        translate([SW_WORLD_X, CASE_D - WALL / 2, SW_WORLD_Z])
            cube([SW_CUT_W_FINAL, WALL + 1.0, SW_CUT_H_FINAL], center = true);
        // Thin rear wall locally from 2.4 -> 2.0 mm on inside so rocker clips snap crisply
        translate([SW_WORLD_X - 12.5, CASE_D - WALL - 0.1, SW_WORLD_Z - 9.5])
            cube([25.0, 0.5, 19.0]);
    }
}

// --- PART 4: SMALL PARTS (BATTERY HATCH, DISPLAY CLAMP, PICO CLAMP) ---
module battery_hatch() {
    difference() {
        union() {
            // Chamfered main lid matching bottom_shell hatch seat (0.4 mm total clearance)
            hull() {
                linear_extrude(height = 0.02)
                    rrect_2d(BAT_BAY_W + 3.8, BAT_BAY_D + 3.8, 1.8, center = true);
                translate([0, 0, 2.0])
                    linear_extrude(height = 0.02)
                        rrect_2d(BAT_BAY_W - 0.6, BAT_BAY_D - 0.6, 0.4, center = true);
            }
            // Side screw ears (fit into 10 x 10 mm ear recesses)
            for (sx = [-1, 1]) {
                translate([sx * HATCH_SCREW_DX, 0, 0])
                    linear_extrude(height = 2.0)
                        rrect_2d(9.2, 9.2, 2.2, center = true);
            }
            // Subtle inner guide pads to gently brace battery holder
            translate([-20.0, 0, 2.0]) cube([3.0, 34.0, 1.0], center = true);
            translate([ 20.0, 0, 2.0]) cube([3.0, 34.0, 1.0], center = true);
        }

        // M3 clearance holes
        for (sx = [-1, 1]) {
            translate([sx * HATCH_SCREW_DX, 0, -0.1])
                cylinder(d = M3_CLEAR_FINAL, h = 2.4);
        }

        // Outside subtle grip/arrow label on Z = 0
        translate([0, -14.0, -0.05])
            mirror([1, 0, 0])
                linear_extrude(height = 0.45)
                    text("3 x AA", size = 5.0, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
}

module display_clamp() {
    // 14 x 50 mm bar with 2.0 mm arch clearance over center SMD components
    span = DCLAMP_YL2 - DCLAMP_YL1; // 42.0
    difference() {
        union() {
            // Main structural bridge beam (Z = 0..3.0)
            linear_extrude(height = 3.0)
                rrect_2d(14.0, span + 8.6, 2.5, center = true);
            // Two end clamp feet pressing only the bare PCB top/bottom borders (Z = 3.0..5.0)
            for (sy = [-1, 1]) {
                translate([0, sy * 14.0, 3.0 - 0.1])
                    cube([12.0, 3.2, 2.0 + 0.1], center = true);
            }
        }
        // M3 clearance holes at +/- 21.0 mm
        for (sy = [-1, 1]) {
            translate([0, sy * (span / 2), -0.1])
                cylinder(d = M3_CLEAR_FINAL, h = 4.0);
        }
    }
}

module pico_clamp() {
    span = PICO_CLAMP_X2 - PICO_CLAMP_X1; // 20.0
    difference() {
        linear_extrude(height = 3.0)
            union() {
                rrect_2d(span + 9.0, 8.6, 2.5, center = true);
                // Center spine running +Y between the two rows of Dupont housings (3.7 mm clear per side)
                translate([0, 25.5, 0])
                    rrect_2d(7.8, 51.0, 2.0, center = true);
            }
        for (sx = [-1, 1]) {
            translate([sx * (span / 2), 0, -0.1])
                cylinder(d = M3_CLEAR_FINAL, h = 3.2);
        }
    }
}

module small_parts() {
    translate([42.0, 30.0, 0]) battery_hatch();
    translate([96.0, 30.0, 0]) display_clamp();
    translate([132.0, 12.0, 0]) pico_clamp();
}

// --- ASSEMBLY / DISPATCH ---
if (PART == "top_shell") {
    top_shell();
} else if (PART == "switch_plate") {
    switch_plate();
} else if (PART == "bottom_shell") {
    bottom_shell();
} else if (PART == "small_parts") {
    small_parts();
} else if (PART == "assembly") {
    bottom_shell();
    place_top_in_world(0) top_shell();
    place_top_in_world(0)
        translate([PLATE_X0, PLATE_Y0_L, TOP_T])
            switch_plate();
    translate([BAT_CX, BAT_CY, 0]) battery_hatch();
} else if (PART == "exploded") {
    bottom_shell();
    translate([BAT_CX, BAT_CY, -18.0]) battery_hatch();
    place_top_in_world(20.0)
        translate([PLATE_X0, PLATE_Y0_L, TOP_T])
            switch_plate();
    place_top_in_world(42.0) top_shell();
    place_top_in_world(42.0)
        translate([DISP_PCB_XL, (DCLAMP_YL1 + DCLAMP_YL2) / 2, 13.0])
            rotate([0, 180, 0])
                display_clamp();
}
