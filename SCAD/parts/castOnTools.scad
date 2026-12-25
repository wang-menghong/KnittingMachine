/*
 * MkIII Phase 4 Bonus Knitting Essentials (`castOnTools.scad`)
 *
 * Three high-value, zero-support PLA accessories that dramatically improve real knitting
 * reliability (preventing dropped cast-on stitches, curled edges, and carriage run-offs!):
 *
 *   1. `mk3_caston_comb_25n.stl` — Modular 25-Needle (112.5mm, 4.5mm gauge) Cast-On Comb:
 *        - Matches 1 needlebed section exactly; interlocking end-dovetails snap 2-8 sections
 *          together seamlessly across a 200-needle cast-on!
 *        - Uses a single strand of 1.75mm PLA filament (or thin wire) through the aligned top
 *          hook eyes to trap cast-on loops, plus 3x bottom weight-hanger loops for washers/sinkers!
 *   2. `mk3_claw_weight_hanger.stl` — Anti-Snag 5-Hook Edge Claw Weight Hanger (Zero Hardware!):
 *        - Essential for HOLD short-rows, heels, and keeping selvedge edges taut!
 *        - Bottom Ø19mm hanger bar stacks standard US 1/2" fender washers (~30g each at Home Depot)
 *          or clips onto small bags/sinkers for instant adjustable edge weight!
 *   3. `mk3_carriage_end_stop.stl` — Clip-On Carriage Safety End-Stopper:
 *        - Clamps onto the far left/right end of `carriageRest` backRail (Y=-22.5) with 1x M3x14
 *          bolt + hex nut so you NEVER accidentally push the carriage off the bed!
 *
 * 100% Zero-Support Flat PLA Printing (Z0 = 0.00)!
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;

partMode = "all_preview"; // "caston_comb_print" | "claw_weight_print" | "end_stop_print" | "all_preview"

// ============================================================================
// 1. MODULAR 25-NEEDLE 4.5mm CAST-ON COMB (INTERLOCKING END-TO-END!)
// ============================================================================
module castOnComb25N() {
    n = numNeedles;        // 25 needles
    W = n * gauge;         // 112.50mm exact bed module width!
    barH = 18.0;           // Lower weight spine height
    combT = 4.0;           // Flat-printed thickness (XY fibers run along every tooth!)

    difference() {
        union() {
            // (a) Main rigid bottom spine bar (X in [0, W], Y in [0, barH])
            translate([W / 2, barH / 2, 0])
            chamferBox(w = W, d = barH, h = combT, r = 1.5, cBot = elephantChamfer, cTop = 0.4);

            // (b) 25 Precision Rounded 4.5mm Cast-On Teeth rising cleanly along +Y (Y in [barH, barH+14])
            for (i = [0 : n - 1]) {
                tx = (i + 0.5) * gauge;
                translate([tx, barH - 1.0, 0])
                chamferExtrude(h = combT, cBot = 0.25, cTop = 0.25, steps = 2)
                offset(r = 0.35, $fn = 16) offset(r = -0.35)
                polygon([
                    [-1.15,  0.0],
                    [ 1.15,  0.0],
                    [ 1.05, 13.5],
                    [ 0.00, 15.2],
                    [-1.05, 13.5]
                ]);
            }

            // (c) Right-end Male Interlocking Bowtie Tab (snaps into next 25N comb section!)
            translate([W, barH / 2, 0])
            chamferExtrude(h = combT, cBot = elephantChamfer, cTop = 0.3)
            polygon([
                [-0.5, -3.2],
                [ 2.5, -3.2],
                [ 5.2, -5.2],
                [ 5.2,  5.2],
                [ 2.5,  3.2],
                [-0.5,  3.2]
            ]);

            // (d) 3x Sturdy Bottom Weight-Hanger Loops (hang washers / sinkers / S-hooks!)
            for (hx = [18.0, W / 2, W - 18.0]) {
                translate([hx, -4.5, 0])
                chamferExtrude(h = combT, cBot = elephantChamfer, cTop = 0.4)
                hull() {
                    translate([0, 5.5]) circle(d = 12.0, $fn = 24);
                    circle(d = 14.0, $fn = 24);
                }
            }
        }

        // 1. Left-end Female Interlocking Bowtie Socket (+0.25mm snap clearance!)
        translate([0, barH / 2, -1])
        linear_extrude(combT + 2)
        offset(delta = 0.25)
        polygon([
            [-1.0, -3.2],
            [ 2.5, -3.2],
            [ 5.2, -5.2],
            [ 5.2,  5.2],
            [ 2.5,  3.2],
            [-1.0,  3.2]
        ]);

        // 2. Longitudinal 2.2mm Filament/Wire Locking Eye Channel across all 25 teeth!
        //    Slide a piece of 1.75mm PLA filament (or thin brass/steel wire) right through!
        translate([W / 2, barH + 10.5, combT / 2])
        rotate([0, 90, 0])
        cylinder(h = W + 6, d = 2.2, center = true, $fn = 16);

        // 3. 3x Ø8.5mm Weight-Hanger Bore Holes
        for (hx = [18.0, W / 2, W - 18.0]) {
            translate([hx, -4.5, -1])
            cylinder(h = combT + 2, d = 8.5, $fn = 24);
        }
    }
}

// ============================================================================
// 2. ANTI-SNAG 5-HOOK FABRIC EDGE CLAW WEIGHT HANGER (STACK US 1/2" WASHERS!)
// ============================================================================
module clawWeightHanger() {
    // Prints FLAT ON ITS SIDE (Z0 = 0.00 -> continuous XY fibers along curved hooks & weight ring!)
    // Total width = 26mm (5 hooks @ 4.5mm), height = 62mm, thickness = 4.0mm!
    w = 24.0;
    t = 4.2;

    difference() {
        union() {
            // (a) Upper gripper body (X in [-12, +12], Y in [0, 16])
            translate([0, 8.0, 0])
            chamferBox(w = w, d = 16.0, h = t, r = 2.5, cBot = elephantChamfer, cTop = 0.5);

            // (b) 5 Smooth Anti-Snag Curved Fabric Micro-Claws (@ 4.5mm spacing)
            for (i = [-2 : 2]) {
                translate([i * gauge, 15.0, 0])
                chamferExtrude(h = t, cBot = 0.3, cTop = 0.3, steps = 2)
                offset(r = 0.35, $fn = 16) offset(r = -0.35)
                polygon([
                    [-1.05,  0.0],
                    [ 1.05,  0.0],
                    [ 0.85,  9.5],
                    [-0.10, 11.2],
                    [-1.15,  9.2]
                ]);
            }

            // (c) Open C-Hook Weight Loop below (hangs stacked Home Depot 1/2" steel washers!)
            translate([0, -18.0, 0])
            chamferExtrude(h = t, cBot = elephantChamfer, cTop = 0.5)
            hull() {
                translate([0, 20.0]) circle(d = 12.0, $fn = 24);
                circle(d = 28.0, $fn = 32);
            }
        }

        // Open Ø19mm inner washer loop + 7.0mm side entry gate so washers slide straight on/off!
        translate([0, -18.0, -1])
        cylinder(h = t + 2, d = 19.0, $fn = 32);

        translate([11.0, -13.0, -1])
        rotate([0, 0, 25])
        linear_extrude(t + 2)
        square([14.0, 6.5], center = true);

        // Finger grip hole in upper body
        translate([0, 7.5, -1])
        cylinder(h = t + 2, d = 6.5, $fn = 20);
    }
}

// ============================================================================
// 3. CLIP-ON CARRIAGE SAFETY END-STOPPER (MOUNTS ON CARRIAGE REST BACK RAIL!)
// ============================================================================
// Clamps cleanly over the 7.6 x 8.0mm backRail (Y = -22.5) at the outer end of carriageRest!
// Stops the carriage cleanly so you NEVER shove it off the rail and drop 200 stitches!
module carriageEndStop() {
    // Prints FLAT ON ITS X-END FACE (Z0 = 0.00 -> ZERO supports!)
    stopW = 16.0;
    railW = 7.6 + 2 * tolSlide; // 8.10mm
    railH = 8.0 + tolSlide;     // 8.25mm

    difference() {
        union() {
            // (a) Rail-wrapping U-collar + raised 18mm bumper stop tower!
            translate([0, 0, 0])
            chamferBox(w = stopW, d = 18.0, h = 18.5, r = 2.0, cBot = elephantChamfer, cTop = 0.8);
        }

        // 1. Exact backRail saddle channel (open at bottom Z = 0..8.25)
        translate([0, 0, (railH - 1.0) / 2])
        cube([stopW + 2, railW, railH + 1.0], center = true);

        // 2. Side M3x14 locking set-screw + captive DIN 934 M3 hex nut (pinches rail cleanly!)
        translate([0, 0, 4.5])
        teardropHoleY(d = M3_CLEAR, h = 24.0, center = true);

        translate([0, 6.0, 4.5])
        rotate([-90, 0, 0])
        m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 1.0, rot = 0);

        // Embossed "STOP" badge on top
        translate([0, 0, 18.5 - 0.55])
        linear_extrude(0.8)
        text("STOP", size = 4.2, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }
}

// ============================================================================
// 4. PRINT-READY EXPORT ROUTING (ALL AT Z0 = 0.00, ZERO SUPPORTS!)
// ============================================================================
if (partMode == "caston_comb_print") {
    translate([-numNeedles * gauge / 2, -10, 0])
    castOnComb25N();
} else if (partMode == "claw_weight_print") {
    // 2x Claw Weight Hangers side-by-side on one fast plate!
    translate([-18, 0, 0]) clawWeightHanger();
    translate([ 18, 0, 0]) clawWeightHanger();
} else if (partMode == "end_stop_print") {
    // Print flat on X-end face -> ZERO supports! (1 Left + 1 Right pair!)
    for (sx = [-14, 14]) {
        translate([sx, 0, 8.0])
        rotate([0, 90, 0])
        translate([0, 0, -9.25])
        carriageEndStop();
    }
} else if (partMode == "all_preview") {
    translate([-56, 20, 0]) color("#0ea5e9") castOnComb25N();
    translate([-35, -35, 0]) color("#f97316") clawWeightHanger();
    translate([  0, -35, 0]) color("#f97316") clawWeightHanger();
    translate([ 42, -35, 0]) color("#ef4444") carriageEndStop();
}
