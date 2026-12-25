/*
 * MkIII Needlebed Screw Layout Module (Unified Metric M3)
 *
 * Fixes Scarlet's original double-cut bug in `needlebedScrews.scad` and
 * standardizes all needlebed fasteners to DIN 912 M3 Socket Head Cap Screws.
 *
 * Backwards-compatibility guarantee:
 *   Exact X/Y screw coordinates match Scarlet's `needlebed_std.stl` to 0.00mm:
 *     - X_left  = (screwPlacement - 0.5) * gauge = 11.25mm (13.5mm from left edge)
 *     - X_right = (numNeedles - screwPlacement - 0.5) * gauge = 96.75mm (13.5mm from right edge)
 *     - Y_rear  = -5.0mm, Y_front = -40.0mm (backCover), Y_sponge = -109.0mm (spongeBar)
 *   Standard M3 bolts (Ø3.0mm) self-tap directly into existing printed 2.79mm holes!
 */

include <params.scad>;
use <utils.scad>;
use <hardware.scad>;

// Returns the 2 standard X screw positions for a single bed
function stdScrewXs(n = numNeedles, sp = screwPlacement, g = gauge) = [
    screwColLeftX(sp, g),
    screwColRightX(n, sp, g)
];

// Single column of needlebed screws (3 holes: rear backCover, front backCover, spongeBar)
module needlebedScrewColumn(mode = "needlebed", includeSponge = true, includeBack = true) {
    yRear   = -5.0;
    yFront  = -BACK_COVER + 5.0;
    ySponge = -(NEEDLE_BED_DEPTH - COMB) + SPONGE_BAR / 2;

    if (includeBack) {
        for (yPos = [yRear, yFront]) {
            translate([0, yPos, 0]) {
                if (mode == "needlebed") {
                    // Self-tapping M3 through-hole (matches legacy 2.79mm holes; allows through-bolting to under-bed joiner!)
                    cylinder(h = NEEDLE_BED_HEIGHT * 2 + 2, d = M3_TAP, center = true, $fn = 28);
                } else if (mode == "backCover") {
                    // M3 clearance hole + flush DIN 912 SHCS counterbore below Z = 0
                    // (top of backCover is Z = 0; underside is Z = -3.80mm)
                    translate([0, 0, 0.2])
                    metricBoltHole(
                        shaftD = M3_CLEAR,
                        shaftLen = 10,
                        headD = M3_HEAD_DIAM,
                        headDepth = M3_HEAD_H + 0.1, // sinks head cleanly below Z = 0
                        sacrificialBridge = false,   // prints face-up -> no bridge needed!
                        fn = 30
                    );
                }
            }
        }
    }

    if (includeSponge) {
        translate([0, ySponge, 0]) {
            if (mode == "needlebed") {
                cylinder(h = NEEDLE_BED_HEIGHT * 2 + 2, d = M3_TAP, center = true, $fn = 28);
            } else if (mode == "spongeBar") {
                // M3 clearance hole + flush counterbore sunk from top of frontRail (Z = +8.0)
                translate([0, 0, railHeight + 0.2])
                metricBoltHole(
                    shaftD = M3_CLEAR,
                    shaftLen = railHeight + 6,
                    headD = M3_HEAD_DIAM,
                    headDepth = M3_HEAD_H + 0.4,
                    sacrificialBridge = false,
                    fn = 30
                );
            }
        }
    }
}

// Place screw cutouts at an arbitrary list of X positions (enables standard, bridge, and end-cap backCovers!)
module needlebedScrewsAt(xList, mode = "needlebed", includeSponge = true, includeBack = true) {
    for (xPos = xList) {
        translate([xPos, 0, 0])
        needlebedScrewColumn(mode = mode, includeSponge = includeSponge, includeBack = includeBack);
    }
}

// Drop-in replacement for legacy `needleBedScrews()`
module needleBedScrews(mode = "needlebed") {
    needlebedScrewsAt(stdScrewXs(), mode = mode, includeSponge = true, includeBack = true);
}