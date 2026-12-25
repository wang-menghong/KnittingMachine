/*
 * MkIII Bed Connector Keys & Old<->New Transition Hardware
 *
 * `partMode` options:
 *   - "bowtie"        : Single flat-printed MkIII Bowtie H-Key (New <-> New)
 *   - "bowtie_set"    : Print plate of 6 Bowtie H-Keys (for 3 New|New seams)
 *   - "hybrid_key"    : Flat-printed Hybrid Bowtie-to-Legacy Key (New Left <-> Old Right,
 *                       OR Bowtie Left Carriage Rest <-> Old Bed Left!)
 *   - "hybrid_set"    : Pair of 2 Hybrid Keys (1 complete New|Old seam)
 *   - "legacy_joiner" : Under-Bed M3 Cross-Seam Rescue Bar (Old <-> Old or broken-peg
 *                       Old <-> New seams, clamps through existing 27mm holes!)
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
use <../modules/connector.scad>;

partMode = "bowtie"; // "bowtie" | "bowtie_set" | "hybrid_key" | "hybrid_set" | "legacy_joiner"

// Under-bed clamping joiner bar sitting beneath the seam (X = 0) of two adjacent beds.
module legacyJoinerBar(thickness = 6.0) {
    seamScrewHalfX = screwPlacement * gauge; // 13.5mm each side of seam (27.0mm span)
    barW = seamScrewHalfX * 2 + 16.0;        // 43.0mm wide
    barD = BACK_COVER;                       // 45.0mm deep (Y in [-45, 0])
    holeYs = [-5.0, -BACK_COVER + 5.0];      // -5.0mm and -40.0mm

    difference() {
        translate([0, -barD / 2, 0])
        chamferBox(barW, barD, thickness, r = 2.5, cBot = elephantChamfer, cTop = 0.4);

        // Center seam alignment groove
        translate([0, -barD / 2, thickness - 0.5])
        cube([0.8, barD + 2, 1.2], center = true);

        // 4x M3 through-holes + bottom captive DIN 934 M3 hex nut traps + 0.2mm bridge
        for (sx = [-seamScrewHalfX, seamScrewHalfX]) {
            for (sy = holeYs) {
                translate([sx, sy, 0]) {
                    translate([0, 0, -0.1])
                    m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 0.6, rot = 30);

                    translate([0, 0, M3_NUT_H + 0.5 + layerHeight])
                    cylinder(h = thickness + 2, d = M3_CLEAR, $fn = 28);
                }
            }
        }
    }
}

if (partMode == "bowtie") {
    bowtieKey();
} else if (partMode == "bowtie_set") {
    for (ix = [0 : 2]) {
        for (iy = [0 : 1]) {
            translate([ix * (BOWTIE_HALF_LEN * 2 + 5), iy * (BOWTIE_HEAD_W + 5), 0])
            bowtieKey();
        }
    }
} else if (partMode == "hybrid_key") {
    hybridBowtieToLegacyKey();
} else if (partMode == "hybrid_set") {
    translate([0, -9, 0]) hybridBowtieToLegacyKey();
    translate([0,  9, 0]) hybridBowtieToLegacyKey();
} else if (partMode == "legacy_joiner") {
    legacyJoinerBar();
}
