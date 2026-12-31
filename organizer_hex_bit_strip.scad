// =============================================================================
// Modular Tool Organizer — 270 mm Narrow 2-Row 1/4" Hex Bit Strip (46 Bits)
// =============================================================================
// Obeys the 270 mm Drawer Master Puzzle Grid so it locks flush (0 mm .. 270 mm)
// alongside any combination of bins (200+70, 150+120, 100+170, etc.).
//
// Optimized for fast, low-filament printing (10% Lightning/Gyroid, 0.26 mm layers):
//   - Narrowed to 30.0 mm outer width (-14% material vs 35 mm)
//   - 46 x 1/4" hex bit sockets (2 rows x 23, 12.5 mm deep -> fewer retractions)
//   - 10x bottom magnet placeholders (Ø10.2 x 3.12 mm — exact 12 layers @ 0.26 mm):
//     a pair (2) on the bottom face at every lock station [25, 75, 125, 175, 235]
//   - Available in 30.0 mm (full bin height, fits 29.5 mm clips) & 20.0 mm (ultra-fast)
//   - Pre-rotated 45 deg in "print" mode -> 208 x 208 mm on 260x260 Kobra X bed!
// =============================================================================

/* [Mode] */
// "print" (45-deg rotated for 260x260 Kobra X bed) | "straight" | "puzzle_preview"
mode = "print";

$fn = 48;

/* [Outer Strip Dimensions (mm)] */
strip_l   = 270.0;   // Exact full drawer depth
strip_w   = 30.0;    // Narrow 2-row bit strip width (saves filament & drawer width)
strip_h   = 30.0;    // 30.0 mm (fits 29.5 mm clips) or 20.0 mm (ultra-light/fast)
corner_r  = 5.0;     // Matches modular bins
bot_ch    = 1.6;     // 45-deg bottom chamfer (zero overhang)
top_ch    = 0.6;     // Clean top perimeter chamfer

/* [270 mm Drawer Master Puzzle Grid] */
master_x_grid = [25.0, 75.0, 125.0, 175.0, 235.0];
end_y_slots   = [strip_w / 2];

/* [Exact Dovetail Interlocking Slot (full-height open top & bottom)] */
slot_outer_w = 15.0;
slot_inner_w = 17.8;
slot_entry_d = 0.4;
slot_total_d = 2.4;

/* [1/4" Hex Bit Socket Grid (2 rows x 23 = 46 bits)] */
hex_af       = 6.75;  // 6.35 mm (1/4") + 0.40 mm FDM clearance (smooth drop-in slip fit)
hex_d        = hex_af / cos(30); // Circumdiameter for $fn=6 (7.794 mm)
socket_depth = 12.5;  // Optimized depth: holds 25 mm & 50+ mm bits securely w/ less time
socket_cham  = 0.8;   // 45-deg hex lead-in funnel on top face
bits_per_row = 23;
bit_pitch_x  = 11.0;  // 22 * 11 = 242 mm span -> 14.0 mm end margins
bit_pitch_y  = 11.0;  // Rows at Y = 9.5 & 20.5 mm (3.73 mm solid behind side grooves)

/* [Bottom Magnet Placeholders — Pair (2x) Near Each Lock (10 total)] */
magnet_d     = 10.2;  // 10.0 mm magnet + 0.2 mm press-fit clearance
magnet_t     = 3.12;  // 3.0 mm magnet + 0.12 mm flush recess (exact 12 layers @ 0.26 mm)
magnet_cham  = 0.4;   // 45-deg mouth chamfer on Z=0 (fights elephant's foot)
magnet_y_pos = [9.0, strip_w - 9.0]; // Pair near left/right locks (1.5 mm behind groove, 1.8 mm bridge)

eps = 0.02;

module rrect(w, d, r) {
    hull() {
        for (x = [r, w - r], y = [r, d - r])
            translate([x, y]) circle(r = r);
    }
}

module dovetail_2d() {
    wo = slot_outer_w / 2;
    wi = slot_inner_w / 2;
    polygon(points = [
        [-wo, -eps],
        [ wo, -eps],
        [ wo,  slot_entry_d],
        [ wi,  slot_total_d],
        [-wi,  slot_total_d],
        [-wo,  slot_entry_d]
    ]);
}

module dovetail_slot_cutter(h_part) {
    translate([0, 0, -eps])
        linear_extrude(height = h_part + 2 * eps, convexity = 6)
            dovetail_2d();
}

// Single 1/4" hex bit socket with 45-deg top lead-in funnel
module hex_socket_cutter() {
    z_bot = strip_h - socket_depth;
    union() {
        translate([0, 0, z_bot])
            cylinder(d = hex_d, h = socket_depth + eps, $fn = 6);
        translate([0, 0, strip_h - socket_cham])
            cylinder(
                d1 = hex_d,
                d2 = hex_d + 2 * socket_cham / cos(30),
                h  = socket_cham + eps,
                $fn = 6
            );
    }
}

// Single bottom Ø10 x 3 mm magnet placeholder opening at Z = 0
module bottom_magnet_cutter() {
    translate([0, 0, -eps]) {
        cylinder(d = magnet_d, h = magnet_t + eps);
        cylinder(d1 = magnet_d + 2 * magnet_cham, d2 = magnet_d, h = magnet_cham + eps);
    }
}

module hex_bit_strip() {
    x_first = (strip_l - (bits_per_row - 1) * bit_pitch_x) / 2; // 14.0 mm
    y_rows  = [strip_w / 2 - bit_pitch_y / 2, strip_w / 2 + bit_pitch_y / 2];

    difference() {
        // Outer body: 45-deg bottom chamfer, vertical walls, subtle top chamfer
        hull() {
            translate([bot_ch, bot_ch, 0])
                linear_extrude(height = 0.01)
                    rrect(strip_l - 2 * bot_ch, strip_w - 2 * bot_ch, max(1.0, corner_r - bot_ch));
            translate([0, 0, bot_ch])
                linear_extrude(height = strip_h - bot_ch - top_ch)
                    rrect(strip_l, strip_w, corner_r);
            translate([top_ch, top_ch, strip_h - 0.01])
                linear_extrude(height = 0.01)
                    rrect(strip_l - 2 * top_ch, strip_w - 2 * top_ch, max(1.0, corner_r - top_ch));
        }

        // 2 rows x 23 = 46 hex bit sockets on top face
        for (i = [0 : bits_per_row - 1], y_pos = y_rows) {
            translate([x_first + i * bit_pitch_x, y_pos, 0])
                hex_socket_cutter();
        }

        // Pair of Ø10 x 3 mm magnet placeholders on bottom face at each of the 5 lock stations (10 total)
        for (sx = master_x_grid, my = magnet_y_pos) {
            translate([sx, my, 0])
                bottom_magnet_cutter();
        }

        // Master 270 mm puzzle grid side grooves (all 5 slots on both long sides)
        for (sx = master_x_grid) {
            translate([sx, 0, 0])
                dovetail_slot_cutter(strip_h);
            translate([sx, strip_w, 0])
                rotate([0, 0, 180])
                    dovetail_slot_cutter(strip_h);
        }

        // Centered end grooves on both 30 mm ends (fits magnetic wall bracket)
        for (sy = end_y_slots) {
            translate([0, sy, 0])
                rotate([0, 0, -90])
                    dovetail_slot_cutter(strip_h);
            translate([strip_l, sy, 0])
                rotate([0, 0, 90])
                    dovetail_slot_cutter(strip_h);
        }
    }
}

// -----------------------------------------------------------------------------
// Selector
// -----------------------------------------------------------------------------
if (mode == "print") {
    // Centered & rotated 45 deg -> 208.0 x 208.0 mm bounding box on 260x260 Kobra X bed!
    rotate([0, 0, 45])
        translate([-strip_l / 2, -strip_w / 2, 0])
            hex_bit_strip();
} else if (mode == "straight") {
    hex_bit_strip();
} else if (mode == "puzzle_preview") {
    color([0.90, 0.42, 0.20])
        hex_bit_strip();
    color([0.20, 0.62, 0.78])
        translate([0, strip_w + 0.2, 0])
            import("/home/antigravity/Tool-Organizer/organizer_200x50x30.stl", convexity = 10);
    color([0.92, 0.65, 0.20])
        translate([200.2, strip_w + 0.2, 0])
            import("/home/antigravity/Tool-Organizer/organizer_70x50x30.stl", convexity = 10);
    color([0.32, 0.72, 0.45])
        translate([0, strip_w + 50.4, 0])
            import("/home/antigravity/Tool-Organizer/organizer_150x100x30.stl", convexity = 10);
    color([0.78, 0.42, 0.52])
        translate([150.2, strip_w + 50.4, 0])
            import("/home/antigravity/Tool-Organizer/organizer_120x100x30.stl", convexity = 10);
}
