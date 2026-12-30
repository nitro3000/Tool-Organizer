// =============================================================================
// Modular Tool Organizer Butterfly Dovetail Connectors (Hollow Open Sleeve)
// =============================================================================
// Exact match for `modular_organizer.scad` (200x50x30 & 70x50x30 bins) AND the
// original uploaded Container50x50.stl / Containers200x50_wavy.STL slots.
//
// Features:
//   - Tapered bottom lead-in for effortless drop-in insertion
//   - Open bottom AND open top (hollow straight-through channel)
//   - Springy, lighter, faster to print, ZERO supports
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
clip_h       = 20.0;   // Fits cleanly inside 20.50 mm slot height
wall_t       = 1.25;   // Hollow sleeve wall thickness (~3 walls w/ 0.4 mm nozzle)
top_chamfer  = 0.5;    // Soft edge break on top rim
bot_lead_in  = 2.0;    // Longer tapered bottom lead-in for smooth insertion
lead_shrink  = 0.6;    // Narrower by 0.6 mm/side at bottom tip (Z = 0)
corner_cham  = 0.35;   // Soft vertical tip chamfers so corners never catch

// Variant clearances:
//   c_w    = horizontal width clearance per side
//   half_t = half of total clip thickness (2.40 mm = flush when bins touch)
params = (variant == "tight") ? [0.12, 2.45] :
         (variant == "loose") ? [0.35, 2.25] :
                                [0.22, 2.36];  // "fit" (default)

c_w    = params[0];
half_t = params[1];

// 2D butterfly cross-section centered at (0, 0)
module butterfly_2d(shrink = 0) {
    slope  = (slot_inner_w - slot_outer_w) / 2.0 / (slot_total_d - slot_entry_d);
    dy     = max(0.01, half_t - slot_entry_d);
    w_mid  = slot_outer_w / 2.0 - c_w - shrink;
    w_tip  = slot_outer_w / 2.0 + slope * dy - c_w - shrink;
    yt     = half_t - shrink;
    ym     = min(slot_entry_d, yt * 0.4);
    cc     = min(corner_cham, max(0.05, (w_tip - w_mid) * 0.4));

    polygon(points = [
        [-w_mid,        ym],
        [-w_tip + cc,   yt],
        [ w_tip - cc,   yt],
        [ w_mid,        ym],
        [ w_mid,       -ym],
        [ w_tip - cc,  -yt],
        [-w_tip + cc,  -yt],
        [-w_mid,       -ym]
    ]);
}

// Solid outer envelope with tapered bottom & soft top chamfer
module connector_outer() {
    union() {
        // Tapered bottom lead-in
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
                    butterfly_2d(0.25);
        }
    }
}

// Straight-through open inner bore (open bottom Z=0 AND open top Z=clip_h)
module connector_bore() {
    inset = wall_t;
    union() {
        // Tapered lower bore keeping wall thickness even at Z = 0
        hull() {
            translate([0, 0, -0.05])
                linear_extrude(height = 0.01, convexity = 6)
                    butterfly_2d(lead_shrink + inset);
            translate([0, 0, bot_lead_in])
                linear_extrude(height = 0.01, convexity = 6)
                    butterfly_2d(inset);
        }

        // Straight upper bore out past top rim
        translate([0, 0, bot_lead_in])
            linear_extrude(height = clip_h - bot_lead_in + 0.1, convexity = 6)
                butterfly_2d(inset);
    }
}

// Hollow open-ended tapered butterfly connector
difference() {
    connector_outer();
    connector_bore();
}
