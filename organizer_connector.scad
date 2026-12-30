// =============================================================================
// Modular Tool Organizer Butterfly Dovetail Connectors (Full-Height 29.5 mm)
// =============================================================================
// Exact match for `modular_organizer.scad` full-height open-ended bin grooves
// (30.0 mm tall bins -> 29.5 mm connector sits 0.25 mm recessed at top & bottom).
//
// Verified Anycubic Kobra X fit: "tight" (c_w = 0.12 mm, half_t = 2.45 mm).
// Prints flat on Z=0 with ZERO supports!
// =============================================================================

/* [Connector Variant] */
// "tight" (verified Kobra X default) | "fit" (standard snug) | "loose" (easy slide)
variant = "tight";

/* [Magnetic Insert Option] */
// Adds 2 round cutouts for 10 mm dia x 3 mm thick disc magnets & lays flat (pockets up, 0% supports)
magnetic     = false;
magnet_d     = 10.2;   // 10.0 mm magnet + 0.2 mm FDM clearance (snug press-fit)
magnet_t     = 3.1;    // 3.0 mm magnet + 0.1 mm flush recess (leaves 1.80 mm solid back wall)
magnet_cham  = 0.4;    // 45-deg lead-in chamfer around pocket mouth for easy magnet drop-in

/* [Plate Layout] */
// Set cols=1, rows=1 for a single connector; e.g. 2x5 (10x) or 4x5 (20x) for a print plate
plate_cols = 1;
plate_rows = 1;
pitch_x    = 24.0;   // ~7 mm gap between connectors along X (brim-friendly)
pitch_y    = 13.0;   // ~8 mm gap between connectors along Y (brim-friendly)

$fn = 48;

/* [Shared Slot Reference Dimensions (mm)] */
slot_outer_w = 15.0;
slot_inner_w = 17.8;
slot_entry_d = 0.4;
slot_total_d = 2.4;

/* [Connector Dimensions] */
clip_h       = 29.5;   // Full-height for 30.0 mm bins (0.5 mm clearance)
corner_cham  = 0.35;   // Soft vertical tip chamfers so corners never catch

// Variant clearances:
//   c_w     = horizontal width clearance per side
//   half_t  = half of total clip thickness (2.40 mm = flush when bins touch)
params = (variant == "tight") ? [0.12, 2.45] :
         (variant == "loose") ? [0.35, 2.25] :
                                [0.22, 2.36];  // "fit"

c_w    = params[0];
half_t = params[1];

// 2D butterfly cross-section centered at (0, 0)
module butterfly_2d(shrink = 0) {
    // Exact slope matches female dovetail: 1.40 mm flare over 2.00 mm depth
    slope  = (slot_inner_w - slot_outer_w) / 2.0 / (slot_total_d - slot_entry_d);
    dy     = max(0.01, half_t - slot_entry_d);
    w_mid  = slot_outer_w / 2.0 - c_w - shrink;
    w_tip  = slot_outer_w / 2.0 + slope * dy - c_w - shrink;
    yt     = half_t - shrink;
    ym     = min(slot_entry_d, yt * 0.4);
    cc     = min(corner_cham, (w_tip - w_mid) * 0.4);

    polygon(points = [
        // Top half (+Y)
        [-w_mid,        ym],
        [-w_tip + cc,   yt],
        [ w_tip - cc,   yt],
        [ w_mid,        ym],
        // Bottom half (-Y)
        [ w_mid,       -ym],
        [ w_tip - cc,  -yt],
        [-w_tip + cc,  -yt],
        [-w_mid,       -ym]
    ]);
}

// Single circular magnet pocket opening on +Y face (Y = half_t inward by magnet_t)
module magnet_pocket() {
    translate([0, half_t - magnet_t, 0])
        rotate([-90, 0, 0]) {
            // Main cylindrical pocket
            cylinder(d = magnet_d, h = magnet_t + 0.05);
            // Soft 45-deg entry chamfer on mouth
            translate([0, 0, magnet_t - magnet_cham])
                cylinder(d1 = magnet_d, d2 = magnet_d + 2 * magnet_cham, h = magnet_cham + 0.05);
        }
}

// 3D connector standing upright (Z = 0 to Z = clip_h)
// Pure linear_extrude — NO hull() — so the concave waist grooves stay
// 100% sharp and open from bottom to top with zero capping.
module dovetail_connector() {
    // Symmetric Z centers for 2 magnets: equal ~3.0 mm margins at bottom, middle, and top
    z1 = (clip_h - 2 * magnet_d) / 3 + magnet_d / 2;   // 8.13 mm
    z2 = clip_h - z1;                                  // 21.37 mm

    if (magnetic) {
        // Lay flat on -Y face (Z=0) with both circular pockets facing straight UP (+Z)
        // -> perfectly round magnet holes, large bed footprint, 27.9-deg max overhang (0% supports)
        translate([0, clip_h / 2, half_t])
            rotate([90, 0, 0])
                difference() {
                    linear_extrude(height = clip_h, convexity = 6)
                        butterfly_2d(0);
                    translate([0, 0, z1]) magnet_pocket();
                    translate([0, 0, z2]) magnet_pocket();
                }
    } else {
        linear_extrude(height = clip_h, convexity = 6)
            butterfly_2d(0);
    }
}

// Centered single connector or multi-connector print plate
px = magnetic ? max(pitch_x, 24.0) : pitch_x;
py = magnetic ? max(pitch_y, clip_h + 6.5) : pitch_y;
for (cx = [0 : plate_cols - 1], cy = [0 : plate_rows - 1]) {
    translate([
        (cx - (plate_cols - 1) / 2) * px,
        (cy - (plate_rows - 1) / 2) * py,
        0
    ])
        dovetail_connector();
}
