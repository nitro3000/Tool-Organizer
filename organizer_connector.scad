// =============================================================================
// Modular Tool Organizer Butterfly Dovetail Connectors
// =============================================================================
// Exact match for `modular_organizer.scad` (200x50x30 & 70x50x30 bins) AND the
// original uploaded Container50x50.stl / Containers200x50_wavy.STL slots.
//
// Female slot per bin wall:
//   - Outer opening width : 15.00 mm
//   - Straight entry      :  0.40 mm deep
//   - Flared pocket       :  2.00 mm deep (15.00 -> 17.80 mm, +1.40 mm/side)
//   - Total depth/bin     :  2.40 mm  (4.80 mm combined when bins touch)
//   - Slot height         : 20.50 mm  (clip height = 20.00 mm for clean seat)
//
// Prints flat on Z=0 with ZERO supports!
// =============================================================================

/* [Connector Variant] */
// "fit" (standard snug, recommended) | "tight" (press fit) | "loose" (easy slide)
variant = "fit";

$fn = 32;

/* [Shared Slot Reference Dimensions (mm)] */
slot_outer_w = 15.0;
slot_inner_w = 17.8;
slot_entry_d = 0.4;
slot_total_d = 2.4;

/* [Connector Dimensions] */
clip_h       = 20.0;   // Fits cleanly inside 20.50 mm slot height (0.5 mm clearance)
top_chamfer  = 0.5;    // Soft edge break on top face
bot_lead_in  = 1.2;    // Tapered bottom lead-in for easy drop-in insertion
lead_shrink  = 0.5;    // Narrower by 0.5 mm/side at the bottom tip
corner_cham  = 0.35;   // Soft vertical tip chamfers so corners never catch

// Variant clearances:
//   c_w     = horizontal width clearance per side
//   half_t  = half of total clip thickness (2.40 mm = flush when bins touch)
params = (variant == "tight") ? [0.12, 2.45] :
         (variant == "loose") ? [0.35, 2.25] :
                                [0.22, 2.36];  // "fit" (default)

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

// 3D connector standing upright (Z = 0 = insertion bottom, Z = clip_h = flush top)
module dovetail_connector() {
    union() {
        // Tapered bottom lead-in for smooth one-handed drop-in
        hull() {
            linear_extrude(height = 0.01, convexity = 6)
                butterfly_2d(lead_shrink);
            translate([0, 0, bot_lead_in])
                linear_extrude(height = 0.01, convexity = 6)
                    butterfly_2d(0);
        }

        // Main straight locking body
        translate([0, 0, bot_lead_in])
            linear_extrude(height = clip_h - bot_lead_in - top_chamfer, convexity = 6)
                butterfly_2d(0);

        // Soft top rim chamfer
        hull() {
            translate([0, 0, clip_h - top_chamfer])
                linear_extrude(height = 0.01, convexity = 6)
                    butterfly_2d(0);
            translate([0, 0, clip_h])
                linear_extrude(height = 0.01, convexity = 6)
                    butterfly_2d(0.3);
        }
    }
}

dovetail_connector();
