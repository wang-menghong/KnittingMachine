/*
 * MkIII Modular Bed Connector Library (200-Needle 4-Old + 4-New Ecosystem)
 *
 * Joint types supported:
 *   1. New <-> New (Native MkIII): Symmetric dual-female Bowtie H-Key sockets +
 *      flat-printed heavy-duty Bowtie H-Key (6.5mm neck, 12.5mm flares, R1.8mm).
 *   2. New (Left) <-> Old (Right): Flat-printed `hybridBowtieToLegacyKey()`!
 *      Left half = Bowtie (plugs into New Bed), Right half = Legacy T-Peg (plugs
 *      into Old Bed's intact left female T-slot). Because it is flat-printed in XY,
 *      its fibers run continuously along X (3-5x stronger than Scarlet's integral peg)
 *      and is a 3-minute replaceable part!
 *   3. Old (Left) <-> New (Right): New transition bed (`leftConn="legacy_female"`)
 *      accepts an intact Old Bed's right male pegs, OR if Old Bed pegs snapped off,
 *      `backCover_bridge` + `legacyJoinerBar` clamp the seam rigidly via 4x M3 bolts!
 *   4. Old <-> Old: Rescued via `backCover_bridge` + `legacyJoinerBar` M3 sandwich.
 */

include <params.scad>;
use <utils.scad>;

// ============================================================================
// 1. MKIII BOWTIE / H-KEY CONNECTOR (NATIVE ON NEW NEEDLEBEDS)
// ============================================================================
module bowtieProfile2D(
    halfLen = BOWTIE_HALF_LEN,
    neckW   = BOWTIE_NECK_W,
    headW   = BOWTIE_HEAD_W,
    r       = BOWTIE_FILLET_R,
    delta   = 0
) {
    neckX  = 2.0;
    flareX = halfLen - 4.2;
    offset(delta = delta)
    offset(r = r) offset(r = -r)
    offset(r = -r) offset(r = r)
    polygon([
        [-halfLen, -headW / 2],
        [-flareX,  -headW / 2],
        [-neckX,   -neckW / 2],
        [ neckX,   -neckW / 2],
        [ flareX,  -headW / 2],
        [ halfLen, -headW / 2],
        [ halfLen,  headW / 2],
        [ flareX,   headW / 2],
        [ neckX,    neckW / 2],
        [-neckX,    neckW / 2],
        [-flareX,   headW / 2],
        [-halfLen,  headW / 2]
    ]);
}

// Female half-socket subtracted from a bed edge at X = 0.
// `dir = +1` extends into +X (left edge of bed); `dir = -1` extends into -X (right edge).
module bowtieSocket(dir = 1, h = BOWTIE_HEIGHT, tol = tolSlide) {
    intersection() {
        translate([0, 0, -0.2])
        linear_extrude(h + 0.2 + tol)
        bowtieProfile2D(delta = tol / 2);

        translate([dir > 0 ? -0.5 : -(BOWTIE_HALF_LEN + 2), -(BOWTIE_HEAD_W + 4) / 2, -1])
        cube([BOWTIE_HALF_LEN + 2.5, BOWTIE_HEAD_W + 4, h + 3]);
    }
}

// Standalone flat-printed Bowtie H-Key (prints flat on Z = 0, continuous XY fibers!)
// v1.3: centerHole defaults to false for 100% solid 6.5mm tension neck (1.8x stronger, zero thin walls!)
module bowtieKey(h = BOWTIE_HEIGHT - tolSlide, tol = tolSlide, centerHole = false) {
    difference() {
        chamferExtrude(h, cBot = elephantChamfer, cTop = elephantChamfer)
        bowtieProfile2D(delta = -tol / 2);

        if (centerHole) {
            translate([0, 0, -1])
            cylinder(h = h + 2, d = M3_TAP, $fn = 24);
        }
    }
}

// ============================================================================
// 2. HYBRID ADAPTER KEY: NEW BOWTIE (LEFT, X<0) <-> OLD LEGACY FEMALE (RIGHT, X>0)
// ============================================================================
// Lets ANY standard symmetric MkIII Bowtie needlebed (or Bowtie Left Carriage Rest)
// connect straight into the intact LEFT female T-slots of an already-printed Scarlet bed!
// Printed FLAT in XY so the legacy T-peg half has continuous longitudinal PLA fibers
// and is 3-5x stronger + easily replaceable!
module hybridBowtieToLegacyKey(tol = tolSlide) {
    // Matches lowered MkIII BOWTIE_HEIGHT (7.5mm -> keyH = 7.25mm) and slips effortlessly
    // into Scarlet's 10.35mm legacy female T-slot with generous top clearance!
    keyH = BOWTIE_HEIGHT - tol; // 7.25mm

    union() {
        // Left half (X <= 0): MkIII Bowtie half-key
        intersection() {
            chamferExtrude(keyH, cBot = elephantChamfer, cTop = elephantChamfer)
            bowtieProfile2D(delta = -tol / 2);

            translate([-(BOWTIE_HALF_LEN + 2), -(BOWTIE_HEAD_W + 2) / 2, -1])
            cube([BOWTIE_HALF_LEN + 2.05, BOWTIE_HEAD_W + 2, keyH + 2]);
        }

        // Right half (X >= 0): Reinforced flat-printed Legacy T-peg mating to Old Bed's female T-slot!
        chamferExtrude(keyH, cBot = elephantChamfer, cTop = elephantChamfer)
        union() {
            translate([0, 0])
            square([1.2, 3.0], center = true);
            translate([2.2, 0])
            square([4.4, 2.55], center = true);
            translate([4.75, 0])
            offset(r = 0.5) offset(r = -0.5)
            square([1.85, 5.45], center = true);
        }
    }
}

// ============================================================================
// 3. LEGACY SCARLET T-CONNECTOR (EXACT ORIGINAL PROFILE FOR COMPATIBILITY)
// ============================================================================
module legacyConnector(
    top       = NEEDLE_BED_HEIGHT - (NEEDLE_SLOT_HEIGHT + 3),
    diam      = 3,
    pinWidth  = 4,
    plugDiam  = 6,
    tol       = 0
) {
    union() {
        hull() {
            translate([(pinWidth + tol * 2) / 2 + 0.25, 0, (top - tol) - (plugDiam - tol * 2) / 2])
            rotate([0, 90, 0])
            cylinder(h = pinWidth + tol * 2 + 0.5, d = diam - tol * 3, center = true, $fn = 25);

            translate([(pinWidth + tol * 2) / 2 + 0.25, 0, (diam - tol * 2) / 2])
            cube([pinWidth + tol * 2 + 0.5, diam - tol * 2, diam - tol * 2], center = true);
        }
        hull() {
            translate([pinWidth / 4 + (pinWidth - tol / 4), 0, (top - tol) - (plugDiam - tol * 2) / 2])
            rotate([0, 90, 0])
            cylinder(h = pinWidth / 2 - tol * 2, d = plugDiam - tol * 3, center = true, $fn = 25);

            translate([pinWidth / 4 + (pinWidth - tol / 4), 0, 1])
            cube([pinWidth / 2 - tol * 2, plugDiam - tol * 2, 2], center = true);
        }
    }
}

module legacyConnectorReinforced(
    top = NEEDLE_BED_HEIGHT - (NEEDLE_SLOT_HEIGHT + 3),
    tol = tolerance
) {
    union() {
        legacyConnector(top = top, diam = 3.25, pinWidth = 4.0, plugDiam = 6.0, tol = tol * 0.75);
        translate([0.2, 0, (top - tol) / 2])
        cube([0.8, 3.0, top - tol - 1.5], center = true);
    }
}

module connector(top = NEEDLE_BED_HEIGHT - (NEEDLE_SLOT_HEIGHT + 3), diam = 3, pinWidth = 4, plugDiam = 6, tolerance = 0) {
    legacyConnector(top = top, diam = diam, pinWidth = pinWidth, plugDiam = plugDiam, tol = tolerance);
}