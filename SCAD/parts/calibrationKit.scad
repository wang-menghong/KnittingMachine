/*
 * MkIII Phase 1 Calibration & Fit Test Kit (v1.1 — Native 20mm Bed Rail & Hybrid Joints)
 *
 * ~20 min PLA print (ZERO supports) testing EVERY Phase 1 mechanical fit before
 * printing your 4 new needlebeds:
 *   1. Native 20mm-tall Bed Rear Dovetail Rail stub (28mm wide) + 2-Piece Quick-Clamp
 *      Accessory Shoe (Body + M3 Locking Wedge) -> test drop-on clamping & M3 nut trap!
 *   2. MkIII Bowtie female socket + Bowtie H-Key + Hybrid Bowtie-to-Legacy Key
 *      -> test BOTH New|New fit AND test plugging the Hybrid Key right into your
 *      existing printed Scarlet needlebeds' left female T-slots!
 *   3. Bottom captive DIN 934 M3 hex nut trap + 0.2mm sacrificial bridge + M3 self-tap hole.
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
use <../modules/connector.scad>;
use <../modules/rearDock.scad>;

// Main calibration coupon (20mm tall matching needlebed height, flat on Z = 0)
module calibrationBlock() {
    W = 54;
    D = 30;
    H = NEEDLE_BED_HEIGHT; // 20.0mm matching exact needlebed height!

    difference() {
        union() {
            // Base block
            translate([W / 2, D / 2, 0])
            chamferBox(W, D, H, r = 2.0, cBot = elephantChamfer, cTop = 0.3);

            // Native 20mm-tall Rear Dovetail Rail stub along back face Y = D (Z in [0, 20])
            translate([W / 2, D, H])
            bedRearRail(width = 30);
        }

        // 1. Bowtie female half-socket on left edge (X = 0)
        translate([0, D / 2, 0])
        bowtieSocket(dir = 1, h = BOWTIE_HEIGHT, tol = tolSlide);

        // 2. Bottom captive DIN 934 M3 hex nut trap + 0.2mm sacrificial bridge + top counterbore
        translate([22, 11, 0]) {
            translate([0, 0, -0.1])
            hexNutTrap(af = M3_NUT_AF, h = M3_NUT_H + 0.8, rot = 30);
            translate([0, 0, M3_NUT_H + 0.7 + layerHeight])
            cylinder(h = H, d = M3_CLEAR, $fn = 28);
            translate([0, 0, H - M3_HEAD_H])
            cylinder(h = M3_HEAD_H + 1, d = M3_HEAD_DIAM, $fn = 28);
        }

        // 3. M3 self-tapping test hole (Ø2.75mm, identical to legacy bed holes)
        translate([34, 11, -1])
        cylinder(h = H + 2, d = M3_TAP, $fn = 28);

        // 4. Needle slot (1.50mm) & rail clearance (7.6mm + tol) test notches
        translate([45, 5, H - 5])
        cube([needleSlotWidth, 12, 6], center = true);
    }
}

// 1. Main calibration coupon (with native 20mm Rear Dovetail Rail!)
calibrationBlock();

// 2. Bowtie H-Key (test in socket on left of block)
translate([-16, 8, 0])
bowtieKey();

// 3. Hybrid Bowtie-to-Legacy Key (test in socket AND directly in your existing Scarlet bed!)
translate([-16, 25, 0])
hybridBowtieToLegacyKey();

// 4. Quick-Clamp Accessory Shoe Body (20mm test width, flat on Z = 0, ZERO supports!)
translate([82, 2, 10])
rotate([0, 90, 0])
rearDockShoeBody(width = 20);

// 5. Quick-Clamp Lower Locking Wedge (20mm test width, flat on Z = 0, ZERO supports!)
translate([112, 2, 9.7])
rotate([0, 90, 0])
rearDockClampWedge(width = 20);
