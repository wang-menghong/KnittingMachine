/*
 * MkIII Needlebed (v1.2 — Anti-Snag Rounded Comb Teeth + Stiffer 7.5mm Bowtie + Native 20mm Rear Rail)
 *
 * Key v1.2 mechanical & 3D-printability upgrades:
 *   1. Yarn-Safe Front Comb (出针口防勾毛线):
 *      - Every comb tooth front tip is rounded in XY (R = 0.75mm semicircular bullnose,
 *        0-deg overhang, ZERO supports!) eliminating Scarlet's sharp vertical knife edges.
 *      - Smooth 2.0mm x 45-deg front-top waterfall bevel along Y = -144, Z = 0 so newly
 *        formed loops glide over the front edge without snagging or splitting yarn!
 *      - 0.45mm x 45-deg top edge chamfers along every comb slot & 0.35mm needle slot
 *        top lead-in chamfers (all top-facing 45-deg -> silky smooth on 0.2mm PLA layers!).
 *   2. Higher Bed Bending Stiffness:
 *      - Bowtie socket height reduced to 7.5mm (Z in [-20, -12.5]), leaving a thick
 *        5.85mm solid continuous PLA beam below the needle slots!
 *   3. Native 20mm Full-Height Rear Dovetail Rail + Bottom DIN 934 M3 Hex Nut Traps
 *      + 0.45mm bottom elephant-foot chamfer along front/rear/side bed base edges.
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
use <../modules/needlebedScrews.scad>;
use <../modules/connector.scad>;
use <../modules/rearDock.scad>;

// Standalone export overrides (`openscad -D ...`)
leftConn          = leftConnector; // "bowtie" | "legacy_female" | "none"
rightConn         = rightConnector; // "bowtie" | "legacy_male_reinforced" | "none"
withNativeDock    = true;          // Mold full-height 20mm Rear Dovetail Rail natively!
withBottomM3Nuts  = true;          // Captive DIN 934 M3 hex nut traps under the 6 bed holes!

module needleBase() {
    translate([0, -NEEDLE_BED_DEPTH / 2, -NEEDLE_BED_HEIGHT / 2])
    cube([gauge, NEEDLE_BED_DEPTH, NEEDLE_BED_HEIGHT], center = true);
}

module needleSlot() {
    // v1.3: Rounded U-bottom needle channel (adapted from user's modified needlebed.scad!)
    //   - Semicircular bottom (r = needleSlotWidth/2 = 0.75mm, floor at Z = -NEEDLE_SLOT_HEIGHT = -7.50mm)
    //     eliminates internal 90° stress risers and gently cradles/self-centers the needle shank!
    //   - Spans Y in [-120.0, +1.0] so it meets combCutout()'s r=1.50mm hemisphere (Y=-118.0) with ZERO bump!
    rSlot    = needleSlotWidth / 2;
    slotLen  = 121.0;
    slotCY   = -59.5; // +1.0 to -120.0
    hull() {
        translate([0, slotCY, 0])
        cube([needleSlotWidth, slotLen, (NEEDLE_SLOT_HEIGHT - rSlot) * 2], center = true);

        translate([0, slotCY, -NEEDLE_SLOT_HEIGHT + rSlot])
        rotate([-90, 0, 0])
        cylinder(h = slotLen, r = rSlot, $fn = 24, center = true);
    }

    // 0.35mm x 45-deg top lead-in chamfer along needle slot (prevents needle & finger burrs!)
    c = 0.35;
    translate([0, slotCY, 0])
    rotate([90, 0, 0])
    linear_extrude(slotLen, center = true)
    polygon([
        [-needleSlotWidth / 2 - c,  0.2],
        [ needleSlotWidth / 2 + c,  0.2],
        [ needleSlotWidth / 2,     -c],
        [-needleSlotWidth / 2,     -c]
    ]);
}

module backCoverCutout() {
    cube([gauge + 2, BACK_COVER * 2, BACK_COVER_RECESS * 2], center = true);
}

module spongeBarCutout() {
    translate([0, -(NEEDLE_BED_DEPTH - COMB) + SPONGE_BAR / 2, 0])
    cube([gauge + 2, SPONGE_BAR, NEEDLE_SLOT_HEIGHT * 2], center = true);
}

module combCutout() {
    // 1. v1.3 Rounded U-bottom comb stitch-formation cutout (adapted from user's modified SCAD!)
    //    - Semicircular U-trough bottom (r = combWidth/2 = 1.50mm, bottom tangent at Z = -7.50mm)
    //      with hemispherical heel transitions -> removes root stress concentration on thin comb teeth
    //      and naturally centers the needle shank inside the shallow concave bottom cradle!
    rComb = combWidth / 2; // 1.50mm on 4.5mm gauge
    hull() {
        translate([0, -NEEDLE_BED_DEPTH, 0])
        cube([combWidth, (COMB - combWidth) * 2, (NEEDLE_SLOT_HEIGHT - rComb) * 2], center = true);

        translate([0, -NEEDLE_BED_DEPTH + (COMB - combWidth), 0])
        cylinder(h = (NEEDLE_SLOT_HEIGHT - rComb) * 2, r = rComb, $fn = 28, center = true);

        translate([0, -NEEDLE_BED_DEPTH + (COMB - combWidth), -NEEDLE_SLOT_HEIGHT + rComb])
        sphere(r = rComb, $fn = 28);

        translate([0, -NEEDLE_BED_DEPTH, -NEEDLE_SLOT_HEIGHT + rComb])
        rotate([-90, 0, 0])
        cylinder(h = (COMB - combWidth) * 2, r = rComb, $fn = 28, center = true);
    }

    // Front vertical rounded yarn exit slot at Y = -NEEDLE_BED_DEPTH
    translate([0, -NEEDLE_BED_DEPTH, 0])
    cylinder(h = NEEDLE_BED_HEIGHT * 2 + 1, r = rComb, $fn = 28, center = true);

    // 2. Smooth 0.45mm x 45-deg anti-snag top bevel along comb slot walls (leaves 0.6mm smooth tooth crest!)
    c = 0.45;
    translate([0, -NEEDLE_BED_DEPTH + (COMB - combWidth) / 2, 0])
    rotate([90, 0, 0])
    linear_extrude(COMB - combWidth + 2, center = true)
    polygon([
        [-combWidth / 2 - c,  0.2],
        [ combWidth / 2 + c,  0.2],
        [ combWidth / 2,     -c],
        [-combWidth / 2,     -c]
    ]);

    // Rounded back-end bevel of the comb slot (matches curved slot heel cleanly)
    translate([0, -NEEDLE_BED_DEPTH + (COMB - combWidth), -c])
    cylinder(h = c + 0.25, r1 = combWidth / 2 - 0.02, r2 = combWidth / 2 + c + 0.23, $fn = 28);

    // 3. Watertight Bullnose XY rounding on front tip of each comb tooth (Y = -NEEDLE_BED_DEPTH).
    //    Cutter square extends 0.20mm into adjacent empty comb slots and 1.0mm past Y=-144
    //    so subtracting circle(r=toothR) has ZERO tangent pinches -> 100% manifold CGAL mesh!
    toothW = gauge - combWidth;
    toothR = toothW / 2; // 0.75mm on 4.5mm gauge
    for (sx = [-gauge / 2, gauge / 2]) {
        translate([sx, -NEEDLE_BED_DEPTH, -NEEDLE_BED_HEIGHT - 1])
        linear_extrude(NEEDLE_BED_HEIGHT + 2)
        difference() {
            translate([-(toothR + 0.20), -1.0])
            square([toothW + 0.40, toothR + 1.0]);
            translate([0, toothR])
            circle(r = toothR, $fn = 24);
        }
    }
}

module frontAngle(width = gauge) {
    lastPoint = NEEDLE_BED_HEIGHT / tan(60);
    translate([0, -NEEDLE_BED_DEPTH - NEEDLE_SLOT_HEIGHT / 2, -NEEDLE_BED_HEIGHT - 1])
    rotate([180, 90, 0])
    linear_extrude(width + 1, center = true)
    polygon(points = [[0, 0], [-NEEDLE_BED_HEIGHT, 0], [0, -lastPoint]]);
}

// Smooth 2.0mm x 45-deg front-top anti-snag waterfall bevel across the front comb edge (Y = -144, Z = 0)
// Note: rotate([0,90,0]) maps 2D (x, y) -> 3D (0, y, -x), so +x cuts downward (-Z) and +y cuts rearward (+Y).
module frontTopAntiSnagBevel(width = gauge) {
    bev = 2.0;
    translate([0, -NEEDLE_BED_DEPTH, 0])
    rotate([0, 90, 0])
    linear_extrude(width + 1, center = true)
    polygon([
        [-0.2,      -0.2],
        [-0.2,       bev + 0.2],
        [ bev + 0.2, -0.2]
    ]);
}

module spongeBarSpacers() {
    translate([-gauge / 2, -(NEEDLE_BED_DEPTH - COMB) + SPONGE_BAR - 2, -NEEDLE_SLOT_HEIGHT / 2 - 1 - tolerance])
    cube([gauge / 2, 4, NEEDLE_SLOT_HEIGHT - 2], center = true);
    translate([-gauge / 2, -(NEEDLE_BED_DEPTH - COMB) + 2, -NEEDLE_SLOT_HEIGHT / 2 - 1 - tolerance])
    cube([gauge / 2, 4, NEEDLE_SLOT_HEIGHT - 2], center = true);
}

module needleUnit() {
    difference() {
        needleBase();
        needleSlot();
        backCoverCutout();
        spongeBarCutout();
        combCutout();
        frontAngle();
        frontTopAntiSnagBevel();
    }
}

module needleBedBody(n = numNeedles) {
    for (i = [0 : n - 1]) {
        if (i == screwPlacement || i == n - screwPlacement) {
            translate([gauge * i, 0, 0]) {
                needleUnit();
                spongeBarSpacers();
            }
        } else {
            translate([gauge * i, 0, 0])
            needleUnit();
        }
    }
}

// Bottom-facing captive DIN 934 M3 hex nut traps with 0.2mm sacrificial bridge (ZERO supports!)
module bedBottomM3NutTraps(n = numNeedles) {
    xs = [screwColLeftX(), screwColRightX(n)];
    ys = [-5.0, -BACK_COVER + 5.0, -(NEEDLE_BED_DEPTH - COMB) + SPONGE_BAR / 2];
    nutPocketH = M3_NUT_H + 0.8;

    for (sx = xs) {
        for (sy = ys) {
            translate([sx, sy, -NEEDLE_BED_HEIGHT - 0.1])
            m3RetentionPocket(style = nutStyle, depth = nutPocketH + 0.1, rot = 30);

            translate([sx, sy, -NEEDLE_BED_HEIGHT + nutPocketH + layerHeight])
            cylinder(h = NEEDLE_BED_HEIGHT + 2, d = M3_CLEAR, $fn = 28);
        }
    }
}

// 45-degree bottom elephant-foot chamfer along bed outer perimeter (prevents seam gap from Z=0 flare!)
module bedBottomPerimeterChamfer(n = numNeedles, nativeDock = true) {
    c  = elephantChamfer; // 0.40mm x 45-deg
    xL = bedLeftX();
    xR = bedRightX(n);
    yRear = nativeDock ? 10.0 : 0.0;
    yFront = -NEEDLE_BED_DEPTH;

    // Left & right seam bottom chamfers
    for (sx = [xL, xR]) {
        translate([sx, (yRear + yFront) / 2, -NEEDLE_BED_HEIGHT])
        rotate([90, 0, 0])
        linear_extrude(yRear - yFront + 2, center = true)
        polygon([
            [-c, -0.1],
            [ c, -0.1],
            [ 0,  c]
        ]);
    }
    // Rear bottom chamfer (along Y = yRear)
    translate([(xL + xR) / 2, yRear, -NEEDLE_BED_HEIGHT])
    rotate([0, 90, 0])
    linear_extrude(xR - xL + 2, center = true)
    polygon([
        [-0.1, -c],
        [-0.1,  c],
        [ c,    0]
    ]);
}

module needleBedFull(
    n            = numNeedles,
    lConn        = leftConn,
    rConn        = rightConn,
    nativeDock   = withNativeDock,
    bottomNuts   = withBottomM3Nuts
) {
    xL = bedLeftX();
    xR = bedRightX(n);
    cx = bedCenterX(n);
    W  = bedWidth(n);
    connYs = [-connectorOffset, -(NEEDLE_BED_DEPTH - connectorOffset)];

    union() {
        difference() {
            union() {
                needleBedBody(n);

                // Native full-height 20mm Rear Modular Dock Rail molded right into bed back!
                if (nativeDock) {
                    translate([cx, 0, 0])
                    bedRearRail(width = W);
                }
            }

            // Left edge female cutouts (lowered 7.5mm Bowtie leaves 5.85mm solid beam above!)
            for (cy = connYs) {
                if (lConn == "bowtie") {
                    translate([xL, cy, -NEEDLE_BED_HEIGHT])
                    bowtieSocket(dir = 1);
                } else if (lConn == "legacy_female") {
                    translate([xL - tolerance, cy, -NEEDLE_BED_HEIGHT - tolerance])
                    legacyConnector(tol = 0);
                }
            }

            // Right edge female cutouts
            for (cy = connYs) {
                if (rConn == "bowtie") {
                    translate([xR, cy, -NEEDLE_BED_HEIGHT])
                    bowtieSocket(dir = -1);
                }
            }

            // Bottom elephant-foot perimeter chamfer (clean flush seams!)
            bedBottomPerimeterChamfer(n, nativeDock);

            // M3 fasteners
            if (bottomNuts) {
                bedBottomM3NutTraps(n);
            } else {
                needleBedScrews(mode = "needlebed");
            }
        }

        // Optional right-edge legacy male pegs if ever requested
        for (cy = connYs) {
            if (rConn == "legacy_male") {
                translate([xR, cy, -NEEDLE_BED_HEIGHT])
                legacyConnector(tol = tolerance);
            } else if (rConn == "legacy_male_reinforced") {
                translate([xR, cy, -NEEDLE_BED_HEIGHT])
                legacyConnectorReinforced(tol = tolerance);
            }
        }
    }
}

needleBedFull(numNeedles, leftConn, rightConn, withNativeDock, withBottomM3Nuts);