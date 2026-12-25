/*
 * MkIII Sponge Bar & Front Guide Rail (v1.2 — Chamfered Anti-Snag + M3)
 *
 * v1.2 DFM upgrades:
 *   - 0.4mm x 45-deg bottom elephant-foot chamfer (seats cleanly inside spongeBarCutout!)
 *   - 0.5mm x 45-deg top lip chamfer facing the comb (eliminates sharp edge near yarn!)
 *   - 0.8mm x 45-deg beveled top edges on `frontRail` for smoother carriage glide
 *   - Unified DIN 912 M3 flush countersinks
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/needlebedScrews.scad>;
use <../modules/roundedRail.scad>;

partMode = "standard"; // "standard" | "bridge" | "end_left" | "end_right"

module spongeBarPlate(width = bedWidth()) {
    plateH = 2.0;
    plateD = SPONGE_BAR - tolerance * 2; // 11.60mm
    translate([0, -(NEEDLE_BED_DEPTH - COMB) + SPONGE_BAR / 2, -plateH])
    chamferBox(width, plateD, plateH, r = 0.6, cBot = elephantChamfer, cTop = 0.5);
}

module frontRail(width = bedWidth(), rounded = true, tol = tolerance) {
    translate([0, -(NEEDLE_BED_DEPTH - COMB) + SPONGE_BAR / 2, railHeight / 2]) {
        if (rounded) {
            roundedRail(width, railDepth - tol * 2, railHeight, leadIn = true, topBevel = 0.5);
        } else {
            cube([width, railDepth - tol * 2, railHeight], center = true);
        }
    }
}

module spongeBarMk3(mode = partMode) {
    W = bedWidth();
    seamHalfX = screwPlacement * gauge; // 13.50mm

    if (mode == "standard") {
        cx = bedCenterX();
        difference() {
            union() {
                translate([cx, 0, 0]) frontRail(W - tolerance, rounded = true);
                translate([cx, 0, 0]) spongeBarPlate(W - tolerance);
            }
            needleBedScrews(mode = "spongeBar");
        }
    } else if (mode == "bridge") {
        difference() {
            union() {
                frontRail(W - tolerance, rounded = true);
                spongeBarPlate(W - tolerance);
            }
            needlebedScrewsAt([-seamHalfX, seamHalfX], mode = "spongeBar", includeBack = false);
        }
    } else if (mode == "end_left") {
        halfW = W / 2;
        cx = bedLeftX() + halfW / 2;
        difference() {
            union() {
                translate([cx, 0, 0]) frontRail(halfW - tolerance, rounded = true);
                translate([cx, 0, 0]) spongeBarPlate(halfW - tolerance);
            }
            needlebedScrewsAt([screwColLeftX()], mode = "spongeBar", includeBack = false);
        }
    } else if (mode == "end_right") {
        halfW = W / 2;
        cx = bedRightX() - halfW / 2;
        difference() {
            union() {
                translate([cx, 0, 0]) frontRail(halfW - tolerance, rounded = true);
                translate([cx, 0, 0]) spongeBarPlate(halfW - tolerance);
            }
            needlebedScrewsAt([screwColRightX()], mode = "spongeBar", includeBack = false);
        }
    }
}

spongeBarMk3(partMode);
