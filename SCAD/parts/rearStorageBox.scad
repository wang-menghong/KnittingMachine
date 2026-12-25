/*
 * MkIII Phase 4 — Modular Rear Tool Caddy & Storage Box (`rearStorageBox.scad`)
 *
 * Clips onto the Phase 4 Universal 54mm Rear Dock Mount Shoe anywhere along the 200-needle bed,
 * resting its flat 112 x 44mm base directly on the tabletop (Z = -20.0mm) with ZERO carriage interference!
 *
 * Organized Dual-Zone Layout:
 *   - Left Zone  (54 x 38mm): Deep Parts Bin with rounded bottom finger-scoop for effortlessly
 *                             picking up spare needles, M3 nuts, rubber bands, stitch markers!
 *   - Right Zone (52 x 38mm): Precision Upright Tool Rack holding:
 *                               * 1x FlexPusher 8N (or 16N) upright slot
 *                               * 3x PatternRunner Rockers (4N / 6N / 8N) organized upright slots
 *                               * 3x Ø9.0mm holes for transfer tools, latch hook & 2.5mm Allen key!
 *
 * 100% Zero-Support Flat-Bottom PLA Print (Z0 = 0.00)!
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/rearDock.scad>;

partMode = "assembled"; // "box_print" | "assembled"

module rearStorageBox() {
    boxW  = 112.0; // Matches 1 full needlebed section width (112.5mm)!
    boxY0 = P4_MOUNT_Y0;       // +24.0mm
    boxY1 = P4_MOUNT_Y1 + 44.5;// +72.0mm (48.0mm deep -> >=3.0mm solid dividers everywhere!)
    boxD  = boxY1 - boxY0;
    boxCY = (boxY0 + boxY1) / 2;
    boxH  = 46.0; // Z = -20.0 .. +26.0mm (stays well behind carriage Y=0!)

    wall  = 3.0;

    difference() {
        // Main rounded-corner caddy body resting flat on Z = -20.0mm
        translate([0, boxCY, -NEEDLE_BED_HEIGHT])
        chamferBox(w = boxW, d = boxD, h = boxH, r = 4.0, cBot = elephantChamfer, cTop = 1.0);

        // 1. Standardized Phase 4 female 45° dovetail slide-in receiver (centered on X = 0!)
        rearDockFemaleCutout(width = boxW);

        // 2. 2x M3x16 locking bolts from inside front wall into Shoe's captive hex nuts!
        for (bx = P4_MOUNT_BOLT_XS) {
            translate([bx, P4_MOUNT_Y1 + 2.5, P4_MOUNT_BOLT_Z])
            teardropHoleY(d = M3_CLEAR, h = 14.0, center = true);
            // Extra clearance pocket on rear of inner front wall for easy hex key access
            translate([bx, P4_MOUNT_Y1 + 5.5, P4_MOUNT_BOLT_Z])
            rotate([-90, 0, 0])
            cylinder(h = 42.0, d = 7.0, $fn = 20);
        }

        // 3. LEFT ZONE: Deep Parts Bin (X in [-53, -3], Y in [+31.5, +68.5]) with rounded scoop floor!
        translate([-28.0, 50.0, -NEEDLE_BED_HEIGHT + 3.5])
        chamferBox(w = 50.0, d = 37.0, h = boxH, r = 4.0, cBot = 4.0, cTop = 0);

        // 4. RIGHT ZONE — Dedicated Upright Precision Tool Slots (ALL dividers >= 3.0mm!):
        //    (a) FlexPusher 8N / 16N upright handle slot (Y in [+54.5, +68.0], 4.0mm rear wall!)
        translate([27.0, 61.25, -NEEDLE_BED_HEIGHT + 6.0])
        chamferBox(w = 48.0, d = 13.5, h = boxH, r = 2.0, cBot = 0, cTop = 0);

        //    (b) 3x Upright PatternRunner Rocker Slots (Y in [+42.5, +51.1] -> 3.4mm wall to FlexPusher!)
        for (rx = [11.0, 27.0, 43.0]) {
            translate([rx, 46.8, -NEEDLE_BED_HEIGHT + 12.0])
            chamferBox(w = 11.0, d = 8.6, h = boxH, r = 1.5, cBot = 0, cTop = 0);
        }

        //    (c) 3x Round Tool Holes (Y = +35.0, Ø8.4 -> Y in [+30.8, +39.2] -> 3.3mm wall to Rocker Slots!)
        for (tx = [11.0, 27.0, 43.0]) {
            translate([tx, 35.0, -NEEDLE_BED_HEIGHT + 8.0])
            cylinder(h = boxH, d = 8.4, $fn = 24);
        }

        // 5. Crisp embossed label on rear outer rim
        translate([0, boxY1 - 0.5, 16.0])
        rotate([90, 0, 180])
        linear_extrude(0.8)
        text("MkIII TOOLS & SPARES", size = 5.0, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }
}

if (partMode == "box_print") {
    translate([0, -46.75, NEEDLE_BED_HEIGHT])
    rearStorageBox();
} else if (partMode == "assembled") {
    color("#475569") rearDockMountShoe(54);
    color("#f39c12") rearDockClampWedge(54);
    color("#14b8a6") rearStorageBox();
}
