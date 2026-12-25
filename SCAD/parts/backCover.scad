/*
 * MkIII Back Cover (v1.2 — Chamfered Zero-Support M3 Cover + Cross-Seam Bridging)
 *
 * Note on Backwards Compatibility:
 *   Your already-printed Scarlet `backCover_std.stl` fits 100% into new MkIII
 *   needlebeds (no need to reprint existing covers!). Print this v1.2 cover for
 *   your 4 NEW needlebeds (or in `bridge` mode across broken-peg old seams).
 *
 * v1.2 DFM upgrades:
 *   - 0.4mm x 45-deg bottom elephant-foot chamfer (drops cleanly into bed recess!)
 *   - 0.5mm x 45-deg top exposed edge chamfer (smooth edges, zero burrs!)
 *   - 0.8mm x 45-deg beveled top edges on `backRail` for smoother carriage glide
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/needlebedScrews.scad>;
use <../modules/roundedRail.scad>;

partMode             = "standard"; // "standard" | "bridge" | "end_left" | "end_right"
forLegacyRailAdapter = false;

module backCoverPlate(width = bedWidth()) {
    plateH = BACK_COVER_RECESS - 0.15; // 3.80mm
    plateD = BACK_COVER - tolerance;   // 44.80mm
    difference() {
        translate([0, -BACK_COVER / 2, -plateH])
        chamferBox(width, plateD, plateH, r = 0.8, cBot = elephantChamfer, cTop = 0.5);

        if (forLegacyRailAdapter) {
            translate([0, -5.0, -plateH / 2])
            cube([width + 2, 10.2, plateH + 2], center = true);
        }
    }
}

module backRail(width = bedWidth(), rounded = true, tol = tolerance) {
    translate([0, -BACK_COVER / 2, railHeight / 2]) {
        if (rounded) {
            roundedRail(width, railDepth - tol * 2, railHeight, leadIn = true, topBevel = 0.8);
        } else {
            cube([width, railDepth - tol * 2, railHeight], center = true);
        }
    }
}

module backCoverMk3(mode = partMode) {
    W = bedWidth(); // 112.50mm
    seamHalfX = screwPlacement * gauge; // 13.50mm

    if (mode == "standard") {
        cx = bedCenterX();
        difference() {
            union() {
                translate([cx, 0, 0]) backCoverPlate(W - tolerance);
                translate([cx, 0, 0]) backRail(W - tolerance, rounded = true);
            }
            needleBedScrews(mode = "backCover");
        }
    } else if (mode == "bridge") {
        difference() {
            union() {
                backCoverPlate(W - tolerance);
                backRail(W - tolerance, rounded = true);
            }
            needlebedScrewsAt([-seamHalfX, seamHalfX], mode = "backCover", includeSponge = false);
        }
    } else if (mode == "end_left") {
        halfW = W / 2;
        cx = bedLeftX() + halfW / 2;
        difference() {
            union() {
                translate([cx, 0, 0]) backCoverPlate(halfW - tolerance);
                translate([cx, 0, 0]) backRail(halfW - tolerance, rounded = true);
            }
            needlebedScrewsAt([screwColLeftX()], mode = "backCover", includeSponge = false);
        }
    } else if (mode == "end_right") {
        halfW = W / 2;
        cx = bedRightX() - halfW / 2;
        difference() {
            union() {
                translate([cx, 0, 0]) backCoverPlate(halfW - tolerance);
                translate([cx, 0, 0]) backRail(halfW - tolerance, rounded = true);
            }
            needlebedScrewsAt([screwColRightX()], mode = "backCover", includeSponge = false);
        }
    }
}

backCoverMk3(partMode);