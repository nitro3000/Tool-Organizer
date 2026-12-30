// =============================================================================
// Modular Interlocking Tool Organizer Bins (200x50x30 & 70x50x30 mm)
// =============================================================================
// Based on the exact interlocking dovetail concept from:
//   - Container50x50.stl
//   - Containers200x50_wavy.STL
//   - Connector_fit.STL / Connector_fit_extra.STL / Connector_loose.stl
//
// Exact measured female dovetail slot geometry (compatible with existing clips!):
//   - Outer opening width : 15.00 mm
//   - Straight entry      :  0.40 mm deep
//   - Flared pocket       :  2.00 mm deep (15.00 -> 17.80 mm, +1.40 mm/side)
//   - Total slot depth    :  2.40 mm
//   - Slot height (from top rim down): 20.50 mm (fits 20.30 mm connector clips!)
//
// Zero supports required. Smooth rounded interior scoop for easy part pickup.
// =============================================================================

/* [Part Selector] */
// "200x50x30" | "70x50x30" | "pair_preview"
mode = "200x50x30";

$fn = 36;

/* [Organizer Dimensions (mm)] */
bin_w     = 200.0;   // Outer width (X)
bin_d     = 50.0;    // Outer depth (Y)
bin_h     = 30.0;    // Outer height (Z)

wall_t    = 4.2;     // Solid outer wall thickness (leaves 1.8 mm behind 2.4 mm slot)
floor_t   = 3.2;     // Bottom floor thickness
corner_r  = 5.0;     // Outer vertical corner radius
bot_ch    = 1.6;     // Gentle 45-deg bottom outer chamfer (zero overhang!)
inner_r   = 4.0;     // Soft rounded inner scoop radius (easy finger pickup)

/* [Exact Dovetail Interlocking Slot (compatible with Connector_*.stl)] */
slot_outer_w = 15.0;  // Opening width at outer wall face
slot_inner_w = 17.8;  // Width at deepest part of dovetail flare
slot_entry_d = 0.4;   // Short straight entry collar
slot_total_d = 2.4;   // Total depth into wall
slot_h       = 20.5;  // Height measured down from top rim (fits 20.3 mm clip)
slot_bot_ch  = 2.0;   // 45-deg chamfer on bottom of slot for crisp support-free print

eps = 0.02;

// 2D rounded rectangle centered at (w/2, d/2)
module rrect(w, d, r) {
    hull() {
        for (x = [r, w - r], y = [r, d - r])
            translate([x, y]) circle(r = r);
    }
}

// 2D dovetail slot profile in X-Y plane, opening at Y=0 going into +Y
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

// 3D dovetail slot cutter placed at Z = (bin_h - slot_h) .. bin_h,
// with a clean 45-degree sloped bottom floor -> zero overhangs!
module dovetail_slot_cutter(h_bin) {
    z_bot = h_bin - slot_h;
    union() {
        // Main straight vertical slot
        translate([0, 0, z_bot])
            linear_extrude(height = slot_h + eps, convexity = 6)
                dovetail_2d();

        // Subtle sloped bottom transition (45-deg printable ramp below slot)
        hull() {
            translate([0, 0, z_bot])
                linear_extrude(height = 0.01, convexity = 6)
                    dovetail_2d();
            translate([0, -slot_total_d, z_bot - slot_bot_ch])
                linear_extrude(height = 0.01, convexity = 6)
                    square([slot_outer_w, 0.01], center = true);
        }
    }
}

// Smooth interior cavity with curved finger-scoop floor
module bin_cavity(w, d, h) {
    iw = w - 2 * wall_t;
    id = d - 2 * wall_t;
    ir = min(inner_r, min(iw, id) * 0.25);

    hull() {
        // Bottom scoop layer (inset by ir for smooth rounded bottom)
        translate([wall_t + ir, wall_t + ir, floor_t + ir])
            minkowski() {
                cube([iw - 2 * ir, id - 2 * ir, 0.01]);
                sphere(r = ir, $fn = 24);
            }
        // Upper straight interior walls up past top rim
        translate([wall_t, wall_t, floor_t + ir])
            linear_extrude(height = h - floor_t - ir + 2.0)
                rrect(iw, id, max(2.0, corner_r - wall_t + 1.5));
    }
}

// Complete modular organizer bin with dovetail slots on all 4 sides
module organizer_bin(w, d, h, x_slots, y_slots) {
    difference() {
        // Outer body with crisp 45-degree bottom chamfer (zero overhangs)
        hull() {
            translate([bot_ch, bot_ch, 0])
                linear_extrude(height = 0.01)
                    rrect(w - 2 * bot_ch, d - 2 * bot_ch, max(1.0, corner_r - bot_ch));
            translate([0, 0, bot_ch])
                linear_extrude(height = h - bot_ch)
                    rrect(w, d, corner_r);
        }

        // Hollow scooped interior
        bin_cavity(w, d, h);

        // Front & back wall dovetail slots (along X)
        for (sx = x_slots) {
            // Front wall (Y = 0)
            translate([sx, 0, 0])
                dovetail_slot_cutter(h);
            // Back wall (Y = d)
            translate([sx, d, 0])
                rotate([0, 0, 180])
                    dovetail_slot_cutter(h);
        }

        // Left & right wall dovetail slots (along Y)
        for (sy = y_slots) {
            // Left wall (X = 0)
            translate([0, sy, 0])
                rotate([0, 0, -90])
                    dovetail_slot_cutter(h);
            // Right wall (X = w)
            translate([w, sy, 0])
                rotate([0, 0, 90])
                    dovetail_slot_cutter(h);
        }
    }
}

// -----------------------------------------------------------------------------
// Selector
// -----------------------------------------------------------------------------
if (mode == "200x50x30") {
    // 4 evenly spaced front/back slots (50 mm pitch) + 1 centered on each 50 mm end
    organizer_bin(200.0, 50.0, 30.0, [25.0, 75.0, 125.0, 175.0], [25.0]);
} else if (mode == "70x50x30") {
    // 1 centered slot on each 70 mm side + 1 centered on each 50 mm end
    organizer_bin(70.0, 50.0, 30.0, [35.0], [25.0]);
} else if (mode == "pair_preview") {
    // Preview both bins side-by-side interlocking via the exact uploaded connector!
    color([0.20, 0.62, 0.78])
        organizer_bin(200.0, 50.0, 30.0, [25.0, 75.0, 125.0, 175.0], [25.0]);
    color([0.92, 0.65, 0.20])
        translate([200.5, 0, 0])
            organizer_bin(70.0, 50.0, 30.0, [35.0], [25.0]);
    color([0.25, 0.25, 0.28])
        translate([200.25 - 2.65, 25.0 - 8.43, 9.7])
            rotate([0, 0, 90])
                translate([0, -5.3, 0])
                    import("/home/antigravity/Tool-Organizer/Connector_fit.STL", convexity = 6);
} else {
    organizer_bin(bin_w, bin_d, bin_h, [bin_w / 2], [bin_d / 2]);
}
