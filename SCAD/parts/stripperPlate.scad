/*
 * MkIII Reinforced Anti-Snag Stripper Plate (Left & Right Pair)
 *
 * Major upgrades over Scarlet MkII (`stripperPlate.scad`):
 *   1. Unified DIN 912 M3x12 bolts + DIN 934 M3 captive hex nuts (completely
 *      replaces Scarlet's tiny fragile #4-40 screws!)
 *   2. Thickened 3.8mm rigid sweeping wings with R2.5 bullnose anti-snag edges
 *      so knitted loops are gently held down below the needle hooks without ever
 *      catching yarn or colliding with the MkIII rounded comb teeth!
 *   3. Clean 45-degree climbing mounting boss -> prints flat on its front nose
 *      face with ZERO supports!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/carriageScrews.scad>;

partMode = "all_print"; // "left_print" | "right_print" | "all_print" | "assembled"

STRIPPER_TOP_Z   = 5.0;                     // Mates flush against underside of Fairing front apron (Z=5.0)
STRIPPER_SHOE_Z  = YARN_DEPOSIT_Z - 3.25;   // -7.25mm on 7.50mm slot beds (holds fabric loops cleanly below hooks!)
STRIPPER_FRONT_Y = -(NEEDLE_BED_DEPTH + NEEDLE_EXTENSION + 5.5); // -184.0mm

// ============================================================================
// 1. SINGLE STRIPPER PLATE HALF (side = "left" spans X in [4..66], "right" [116..178])
// ============================================================================
module mk3StripperHalf(side = "left") {
    bolts = (side == "left") ? [STRIPPER_BOLTS[0], STRIPPER_BOLTS[1]]
                             : [STRIPPER_BOLTS[2], STRIPPER_BOLTS[3]];

    module leftBody() {
        union() {
            // (a) Upper M3 Mounting Flange resting against Fairing underside (Z = -0.8 .. 5.0, h = 5.8mm!)
            //     v2.8: deepened downward +1.0mm (+2.35mm clear of hooks Z=-3.15!) -> >= 1.80mm solid wall above/below M3 hex nut!
            translate([33.0, -178.75, -0.8])
            chamferBox(w = 58.0, d = 10.5, h = 5.8, r = 2.0, cBot = 0.5, cTop = 0);

            // (b) Rigid curved vertical front lip descending smoothly from Z=5.0 to Z=-6.4
            hull() {
                translate([33.0, -178.75, -0.8])
                chamferBox(w = 58.0, d = 10.5, h = 2.4, r = 2.0, cBot = 0, cTop = 0);

                translate([34.5, -178.0, STRIPPER_SHOE_Z])
                chamferBox(w = 61.0, d = 8.0, h = 3.8, r = 2.5, cBot = 0.8, cTop = 0.6);
            }

            // (c) Anti-Snag Swept Loop-Holding Wing extending smoothly back toward comb (-148.5)
            //     Tapers cleanly inward to X = 70.0 near yarn feeder without touching hooks or comb!
            translate([0, 0, STRIPPER_SHOE_Z])
            chamferExtrude(h = 3.6, cBot = 0.6, cTop = 0.8, steps = 3)
            smoothPoly2D([
                [ 4.0,  -181.5],
                [64.0,  -181.5],
                [72.5,  -164.0], // Gentle anti-snag curve around yarn deposit zone
                [66.0,  -148.5], // Stops 4.5mm clear of comb tips (-144.0)!
                [ 8.0,  -148.5],
                [ 4.0,  -156.0]
            ], r = 3.5);
        }
    }

    difference() {
        if (side == "left") {
            leftBody();
        } else {
            translate([CAM_PLATE_WIDTH, 0, 0])
            mirror([1, 0, 0])
            leftBody();
        }

        // 2x DIN 912 M3x10 blind bolt holes (stopping at Z=-2.0 -> 100% smooth anti-snag underside!)
        for (p = bolts) {
            translate([p[0], p[1], -2.0])
            cylinder(h = STRIPPER_TOP_Z + 3.0, d = M3_CLEAR, $fn = 24);
            // Captive M3 hex nut trap at Z = 0.4 .. 3.2 (1.80mm solid pulling roof above nut!)
            translate([p[0], p[1], 1.8])
            rotate([0, 0, -90])
            sideEntryNutSlot(af = M3_NUT_AF, h = M3_NUT_H + 0.1, slotLen = 8.0, rot = 30);
        }
    }
}

// ============================================================================
// 2. STANDALONE PRINT-READY EXPORT ROUTING (FLAT ON FRONT FACE -> ZERO SUPPORTS!)
// ============================================================================
if (partMode == "left_print") {
    // Rotate +90 around X so front lip (Y = -184.0) maps cleanly to Z = 0.00 (wing grows UP)!
    translate([-35, 0, -STRIPPER_FRONT_Y])
    rotate([90, 0, 0])
    mk3StripperHalf("left");
} else if (partMode == "right_print") {
    translate([-145, 0, -STRIPPER_FRONT_Y])
    rotate([90, 0, 0])
    mk3StripperHalf("right");
} else if (partMode == "all_print") {
    translate([-75, 0, -STRIPPER_FRONT_Y])
    rotate([90, 0, 0])
    mk3StripperHalf("left");

    translate([-107, 0, -STRIPPER_FRONT_Y])
    rotate([90, 0, 0])
    mk3StripperHalf("right");
} else if (partMode == "assembled") {
    color("#0284c7") mk3StripperHalf("left");
    color("#0284c7") mk3StripperHalf("right");
}
