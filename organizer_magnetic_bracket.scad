// =============================================================================
// Modular Tool Organizer — One-Sided Magnetic Wall Bracket / End Cap
// =============================================================================
// Mounts flat onto any steel wall / toolbox / cabinet via two Ø10 x 3 mm round
// disc magnets, allowing any organizer bin from `modular_organizer.scad` to
// slide down onto the bracket from the top and rest on the bottom stopper.
//
// Features:
//   - One-sided verified "tight" male dovetail (c_w = 0.12 mm, fits 30 mm bins)
//   - Integrated 3.0 mm bottom stopper ledge (6.0 mm under bin) -> bin cannot slide down
//   - Flush top (0.5 mm below bin rim) & slim 2.4 mm wall stand-off
//   - 2x recessed pockets for Ø10 x 3 mm round magnets flush with steel-wall face
//   - Prints FLAT on its steel-wall back face with ZERO supports & ZERO brim!
// =============================================================================

/* [Mode] */
// "print" (flat on back face, 0% supports) | "mounted" (upright) | "assembly_preview"
mode = "print";

$fn = 48;

/* [Shared Bin Groove Reference (mm)] */
slot_outer_w = 15.0;
slot_inner_w = 17.8;
slot_entry_d = 0.4;
slot_total_d = 2.4;

/* [Verified Tight Dovetail Fit (Anycubic Kobra X)] */
c_w          = 0.12;   // Horizontal clearance per side (verified tight fit)
rail_d       = 2.38;   // 0.02 mm shy of 2.40 mm groove so bin outer face sits dead flush
corner_cham  = 0.35;   // Soft vertical tip chamfers so rail slides smoothly

/* [Bracket & Stopper Dimensions (mm)] */
plate_w      = 20.0;   // Back plate width (fits inside every 50/70/100/120/150/200 bin)
plate_t      = 2.4;    // Slim wall stand-off between steel wall and bin outer face
rail_h       = 29.5;   // Fits flush inside 30.0 mm tall bin (0.5 mm below top rim)
stopper_h    = 3.0;    // Vertical thickness of bottom stopper ledge
stopper_d    = 6.0;    // Forward projection under the bin wall & floor
total_h      = stopper_h + rail_h; // 32.5 mm

/* [2x Round Magnet Insert Pockets (10 mm dia x 3 mm thick)] */
magnet_d     = 10.2;   // 10.0 mm magnet + 0.2 mm FDM press-fit clearance
magnet_t     = 3.2;    // 3.0 mm magnet + 0.2 mm flush headroom for clean bridging
magnet_cham  = 0.4;    // 45-deg entry chamfer on steel-wall face (prevents elephant's foot)

eps = 0.02;

// One-sided male dovetail cross-section in X-Y plane (base at Y=0 extending into +Y)
module half_dovetail_2d() {
    slope = (slot_inner_w - slot_outer_w) / 2.0 / (slot_total_d - slot_entry_d);
    dy    = max(0.01, rail_d - slot_entry_d);
    w_mid = slot_outer_w / 2.0 - c_w;
    w_tip = slot_outer_w / 2.0 + slope * dy - c_w;
    cc    = min(corner_cham, (w_tip - w_mid) * 0.4);

    polygon(points = [
        [-w_mid,      -eps],
        [ w_mid,      -eps],
        [ w_mid,       slot_entry_d],
        [ w_tip - cc,  rail_d],
        [-w_tip + cc,  rail_d],
        [-w_mid,       slot_entry_d]
    ]);
}

// Single circular magnet pocket opening on the flat steel-wall back face (Y = -plate_t)
module back_magnet_pocket() {
    translate([0, -plate_t - eps, 0])
        rotate([-90, 0, 0]) {
            // Main cylindrical pocket
            cylinder(d = magnet_d, h = magnet_t + eps);
            // 45-deg mouth chamfer on steel-wall face
            cylinder(d1 = magnet_d + 2 * magnet_cham, d2 = magnet_d, h = magnet_cham + eps);
        }
}

// Complete bracket in mounted orientation:
//   X = [-plate_w/2 .. +plate_w/2]
//   Y = -plate_t (steel wall) -> 0 (bin outer wall) -> +rail_d (dovetail) / +stopper_d (bottom ledge)
//   Z = 0 (bottom of stopper) -> stopper_h (bin rests here) -> total_h (top of rail)
module magnetic_wall_bracket_mounted() {
    // Symmetric vertical spacing for 2 magnets along full 32.5 mm height
    z1 = (total_h - 2 * magnet_d) / 3 + magnet_d / 2;   // 9.13 mm (clear above 3.0 mm stopper)
    z2 = total_h - z1;                                  // 23.37 mm

    difference() {
        union() {
            // Slim flat back plate (steel wall face at Y = -plate_t, bin contact face at Y = 0)
            translate([-plate_w / 2, -plate_t, 0])
                cube([plate_w, plate_t, total_h]);

            // One-sided male dovetail rail above the bottom stopper
            translate([0, 0, stopper_h])
                linear_extrude(height = rail_h, convexity = 6)
                    half_dovetail_2d();

            // Bottom stopper ledge (prevents bin from sliding down) with clean front-bottom bevel
            hull() {
                translate([-plate_w / 2, -plate_t, 0])
                    cube([plate_w, plate_t + stopper_d - 1.0, stopper_h]);
                translate([-plate_w / 2, -plate_t, 1.0])
                    cube([plate_w, plate_t + stopper_d, stopper_h - 1.0]);
            }
        }

        // Two Ø10 x 3 mm magnet pockets flush on the steel-wall back face
        translate([0, 0, z1]) back_magnet_pocket();
        translate([0, 0, z2]) back_magnet_pocket();
    }
}

// -----------------------------------------------------------------------------
// Selector
// -----------------------------------------------------------------------------
if (mode == "print") {
    // Lay FLAT on steel-wall back face (Y = -plate_t -> Z = 0):
    //   - Massive flat bed contact (20 x 32.5 mm), ZERO brim needed
    //   - Stopper points straight UP (+Z), dovetail bevels at 28 deg -> ZERO supports!
    //   - Both Ø10.2 mm magnet pockets print as crisp horizontal XY circles
    translate([0, total_h / 2, plate_t])
        rotate([90, 0, 0])
            magnetic_wall_bracket_mounted();
} else if (mode == "mounted") {
    magnetic_wall_bracket_mounted();
} else if (mode == "assembly_preview") {
    // Show a 70x50x30 bin slid down onto the magnetic wall bracket, resting on the bottom stopper!
    color([0.88, 0.36, 0.22])
        magnetic_wall_bracket_mounted();
    color([0.20, 0.62, 0.78, 0.85])
        translate([-35.0, 0.0, stopper_h])
            import("/home/antigravity/Tool-Organizer/organizer_70x50x30.stl", convexity = 10);
}
