/*
 * MkIII v2.4 Zero-Hardware Dovetail Yarn Carrier Fairing & Dual-Choice Handles
 *
 * Major upgrades in v2.4 (directly incorporating user's physical MkII mod feedback!):
 *   1. ZERO-HARDWARE TWIN DOVETAIL LOCK (Fairing <-> Chassis):
 *        - Eliminated all 4x M3 Fairing mounting bolts!
 *        - Slides straight UP onto Chassis's twin 12.5mm-tall dovetail tenons (X=36, 146)
 *          until the Fairing's solid Z=10.5mm floor seats dead-solid against the tenons
 *          (knitting upward force locks it TIGHTER!), while twin integral compliant PLA
 *          snap-detent clips click into the Z=16.5mm V-grooves against gravity drop!
 *   2. ZERO-HARDWARE SNAP-LATCH FOR QUICK-SWAP YARN FEEDER INSERT:
 *        - Eliminated the last M3x10 feeder lock bolt! Built-in rear snap-catch slot
 *          receives `mk3YarnFeederInsert`'s flat-printed compliant snap tab!
 *   3. UNOBSTRUCTED FRONT-CENTER SPIRAL STEEL WIRE YARN GUIDE ZONE (X=91, Y=-117.5):
 *        - Sculpted 45-deg center saddle drops cleanly below the Chassis's front-center
 *          M3 spiral-wire clamp so yarn flows straight down into the feeder funnel!
 *   4. DUAL-CHOICE ZERO-SUPPORT HANDLES (BOTH STL OPTIONS INCLUDED!):
 *        - Option A (`mk3CarriageHandleRear`): Rear Over-Dial Bridge Handle (Y=-18.5..-6.5,
 *          strictly inside Y=0 clear of DIGITEN sensor & Magnet Shuttle, arches +8.3mm over
 *          Tension Dial while leaving front dial rim wide open for finger adjustment!).
 *        - Option B (`mk3CarriageHandleFrontSplit`): Front Split Twin-Wing Handles leaving a
 *          generous 54mm center opening around the Spiral Steel Wire Guide & full exposed Dial!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/carriageScrews.scad>;

partMode = "all_print"; // "fairing_print" | "handle_rear_print" | "handle_front_split_print" |
                        // "handle_print" (alias -> rear) | "all_print" | "assembled"

FAIRING_APRON_Z0 = 5.0;  // 5.0mm above comb top (Z=0), flat on print bed!
FAIRING_APRON_H  = 5.5;  // Rigid 5.5mm monolithic front apron (Z = 5.0 .. 10.5)
FAIRING_FRONT_Y  = -(NEEDLE_BED_DEPTH + NEEDLE_EXTENSION + 6.0); // -184.5mm
FAIRING_REAR_Y   = FAIRING_DOVE_Y0; // -121.0mm (flush with Chassis front wall — ZERO top deck overlap!)

// ============================================================================
// 1. MKIII v2.4 ZERO-HARDWARE DOVETAIL YARN CARRIER FAIRING (ZERO SUPPORTS!)
// ============================================================================
module mk3YarnCarrierFairing() {
    clr = tolSnug; // v2.9: 0.10mm perpendicular snug fit (zero wobble on calibrated printers!)
    difference() {
        union() {
            // (a) Monolithic Horizontal Front Apron spanning Y in [-184.5, -121.0], Z in [5.0, 10.5]
            //     Solid floor under Z=10.5 acts as hard upward knitting stop against Chassis tenons!
            translate([CAM_PLATE_WIDTH / 2, (FAIRING_FRONT_Y + FAIRING_REAR_Y) / 2, FAIRING_APRON_Z0])
            chamferBox(
                w = CAM_PLATE_WIDTH,
                d = FAIRING_REAR_Y - FAIRING_FRONT_Y, // 63.5mm
                h = FAIRING_APRON_H,
                r = 3.5,
                cBot = elephantChamfer,
                cTop = 0.6
            );

            // (b) Twin Heavy-Duty Vertical Dovetail Receiver Towers at X = 36 & X = 146 (Z = 5.0 .. 23.0)
            //     With sleek 45-deg self-supporting front buttress sloping cleanly into apron!
            for (dx = FAIRING_DOVE_XS) {
                hull() {
                    translate([dx, -128.25, FAIRING_APRON_Z0])
                    chamferBox(w = 29.0, d = 14.5, h = FAIRING_DOVE_Z1 - FAIRING_APRON_Z0, r = 2.5, cBot = 0, cTop = 0.8);
                    translate([dx, -141.0, FAIRING_APRON_Z0])
                    chamferBox(w = 29.0, d = 10.0, h = FAIRING_APRON_H, r = 2.5, cBot = 0, cTop = 0.5);
                }
            }

            // (c) Sculpted 45-deg Center Yarn-Guide Saddle (X = 48..134, rises Y=-131 -> -121 to Z=20.0)
            //     Stiffens full width between towers while sitting 3.0mm BELOW Spiral Wire Guide crest!
            hull() {
                translate([MK3_CX, -123.0, FAIRING_APRON_Z0])
                chamferBox(w = 100.0, d = 4.0, h = 15.0, r = 1.5, cBot = 0, cTop = 0.6);
                translate([MK3_CX, -130.5, FAIRING_APRON_Z0])
                chamferBox(w = 100.0, d = 5.0, h = FAIRING_APRON_H, r = 1.5, cBot = 0, cTop = 0.4);
            }

            // (d) Outer Left & Right 45-deg Stiffening Wing Ramps (X = 0..24 and X = 158..182)
            for (wx = [13.5, CAM_PLATE_WIDTH - 13.5]) {
                hull() {
                    translate([wx, -123.5, FAIRING_APRON_Z0])
                    chamferBox(w = 27.0, d = 5.0, h = FAIRING_DOVE_Z1 - FAIRING_APRON_Z0, r = 2.5, cBot = 0, cTop = 0.8);
                    translate([wx, -135.0, FAIRING_APRON_Z0])
                    chamferBox(w = 27.0, d = 6.0, h = FAIRING_APRON_H, r = 2.5, cBot = 0, cTop = 0.5);
                }
            }
        }

        // --- 1. Twin Open-Top Vertical Female Dovetail Mortises (Z = 10.5 .. 23.5, SOLID Z=10.5 FLOOR!) ---
        for (dx = FAIRING_DOVE_XS) {
            translate([dx, 0, 0]) {
                // v2.9: Shared fairingDovetailProfile2D(tolSnug) -> 100% parallel flanks, exact 0.10mm gap!
                translate([0, 0, FAIRING_DOVE_Z0])
                linear_extrude(FAIRING_DOVE_Z1 - FAIRING_DOVE_Z0 + 2.0)
                union() {
                    fairingDovetailProfile2D(clr);
                    // Clean straight rear exit past Y = -121.0 (does NOT distort the 15.3° flanks!)
                    translate([0, FAIRING_DOVE_Y0 + 1.1])
                    square([FAIRING_DOVE_W_ROOT + 2 * clr / cos(15.3), 2.2], center = true);
                }

                // Integral Compliant PLA Snap-Detent Spring Leaf (8.0mm wide x 1.8mm thick x 11.8mm tall!)
                // (a) Open-front relief bay cutting ALL THE WAY OUT past Y=-150 (ZERO front membrane!)
                //     Leaves exact 1.8mm elastic leaf wall (Y = -133.90 .. -132.10)!
                translate([0, -142.90, FAIRING_DOVE_Z0 + 0.5])
                chamferBox(w = 10.4, d = 18.0, h = FAIRING_DOVE_Z1 - FAIRING_DOVE_Z0 + 2.0, r = 0.6, cBot = 0, cTop = 0);

                // (b) Perfectly symmetric twin 1.2mm flexure slits cutting COMPLETELY THROUGH the 1.8mm leaf!
                //     Spans Y = -136.0 .. -131.0 (overlaps both open front bay & dovetail pocket -> ZERO sealing skin!)
                for (sx = [-4.6, 4.6]) {
                    translate([sx - 0.6, -136.0, FAIRING_DOVE_Z0 + 0.7])
                    cube([1.2, 5.0, FAIRING_DOVE_Z1 - FAIRING_DOVE_Z0 + 1.5], center = false);
                }
            }
        }

        // --- 2. Wide Central Yarn-Visibility Window (strictly Y <= -150.5 -> 100% preserves 45° Feeder Dovetail!) ---
        hull() {
            translate([MK3_CX, -168.5, FAIRING_APRON_Z0 - 2])
            cylinder(h = 26, r = 18.0, $fn = 48); // Rear edge = -168.5 + 18.0 = -150.5mm!
            translate([MK3_CX, FAIRING_FRONT_Y - 4.0, FAIRING_APRON_Z0 - 2])
            cylinder(h = 26, r = 34.0, $fn = 48);
        }

        // --- 3. INTEGRATED 45-DEG DOVETAIL RECEIVER + ZERO-HARDWARE SNAP POCKET FOR FEEDER INSERT ---
        //     v2.9: Exact parallel slope ([±10.5 @ Z=5.0] -> [±6.8 @ Z=10.5]) with vertical relief extensions -> 0.000mm^3 clash!
        translate([MK3_CX, -141.5, FAIRING_APRON_Z0])
        rotate([90, 0, 0])
        linear_extrude(14.0)
        polygon([
            [-10.5, -0.3],
            [ 10.5, -0.3],
            [ 10.5,  0.0],
            [  6.8,  FAIRING_APRON_H],
            [  6.8,  FAIRING_APRON_H + 0.3],
            [ -6.8,  FAIRING_APRON_H + 0.3],
            [ -6.8,  FAIRING_APRON_H],
            [-10.5,  0.0]
        ]);

        // Open-top cantilever channel for Feeder Insert's rear snap-latch arm (Z = 8.7 .. 10.7 -> 0° overhang!)
        translate([MK3_CX, -136.5, FAIRING_APRON_Z0 + FAIRING_APRON_H - 1.8])
        chamferBox(w = 9.6, d = 11.5, h = 2.5, r = 1.0, cBot = 0, cTop = 0);

        // Snap-catch window behind the 3.2mm catch bridge (Y = -138.3 .. -134.5) where barb clicks down!
        translate([MK3_CX, -136.4, FAIRING_APRON_Z0 - 1.0])
        chamferBox(w = 9.6, d = 3.8, h = FAIRING_APRON_H + 2.5, r = 0.8, cBot = 0, cTop = 0);

        // --- 4. 4x M3x12 Mounting Bolts for Replaceable Stripper Plate Halves (kept bolted!) ---
        for (p = STRIPPER_BOLTS) {
            translate([p[0], p[1], FAIRING_APRON_Z0 - 2])
            cylinder(h = FAIRING_APRON_H + 4, d = M3_CLEAR, $fn = 28);
            translate([p[0], p[1], FAIRING_APRON_Z0 + FAIRING_APRON_H - M3_HEAD_H - 0.1])
            cylinder(h = M3_HEAD_H + 1.0, d = M3_HEAD_DIAM, $fn = 28);
        }
    }

    // Add integral 45-deg Snap-Detent Nubs on the inside of both compliant vertical leaves (Z = 16.5)!
    for (dx = FAIRING_DOVE_XS) {
        translate([dx, FAIRING_DOVE_Y0 - FAIRING_DOVE_DEPTH - clr, FAIRING_SNAP_Z])
        rotate([0, 90, 0])
        linear_extrude(7.4, center = true)
        polygon([[-1.1, -0.4], [1.1, -0.4], [0, 0.80]]);
    }
}

// ============================================================================
// 2A. OPTION A: REAR OVER-DIAL BRIDGE HANDLE (4x M3x16, SIDE-PRINTED ZERO SUPPORTS!)
// ============================================================================
// Clean flat outer mounting feet (X=6..28 & X=154..176) + inner bridge feet (X=38..56 & X=126..144)
// so ALL 4 M3x16 bolts seat cleanly on flat 6.0mm pads without ever clipping the arch!
module mk3CarriageHandleRear() {
    baseZ  = MK3_DECK_Z1; // 23.0mm
    archY  = -12.5;
    depthY = 12.0;        // Spans Y in [-18.5, -6.5] (+1.3mm clear of Magnet Shuttle!)
    topZ   = 59.5;        // Inner ceiling Z = 47.5mm (+8.35mm clear above Ø48mm Dial top 39.15mm!)

    translate([0, archY, 0])
    difference() {
        translate([0, depthY / 2, 0])
        rotate([90, 0, 0])
        chamferExtrude(h = depthY, cBot = 1.0, cTop = 1.0, steps = 2)
        union() {
            // Flat 6.0mm horizontal mounting wings spanning both outer & inner rear bolts!
            offset(r = 2.0) offset(delta = -2.0)
            polygon([[7.0, baseZ], [56.0, baseZ], [56.0, baseZ + 6.5], [7.0, baseZ + 6.5]]);
            offset(r = 2.0) offset(delta = -2.0)
            polygon([[126.0, baseZ], [175.0, baseZ], [175.0, baseZ + 6.5], [126.0, baseZ + 6.5]]);

            // Clean sculpted central bridge arch rising ONLY between X = 24 .. 158 (leaves X=16 & 166 100% open!)
            difference() {
                offset(r = 3.5) offset(delta = -3.5)
                polygon([
                    [ 24.0, baseZ],
                    [158.0, baseZ],
                    [156.0, baseZ + 12.0],
                    [146.0, topZ],
                    [ 36.0, topZ],
                    [ 26.0, baseZ + 12.0]
                ]);
                // Central Dial clearance window (X = 55..127, Z <= 47.5)
                offset(r = 4.5) offset(delta = -4.5)
                polygon([
                    [ 55.0, baseZ - 3.0],
                    [127.0, baseZ - 3.0],
                    [134.0, topZ - 12.0],
                    [ 48.0, topZ - 12.0]
                ]);
                // Inner bolt wrench-access windows directly above X=46 & X=136 (flat 6.0mm seat!)
                for (bx = [46.0, 136.0]) {
                    offset(r = 2.5) offset(delta = -2.5)
                    polygon([
                        [bx - 6.0, baseZ + 6.0],
                        [bx + 6.0, baseZ + 6.0],
                        [bx + 6.0, baseZ + 22.0],
                        [bx - 6.0, baseZ + 22.0]
                    ]);
                }
            }
        }

        // 4x M3x16 clean through-bores (ONLY 6.5mm long through flat feet -> tiny overhang!)
        for (p = HANDLE_REAR_BOLTS) {
            translate([p[0], 0, baseZ - 1.0])
            cylinder(h = 10.0, d = M3_CLEAR, $fn = 20);
        }
    }
}

// ============================================================================
// 2B. OPTION B: FRONT SPLIT TWIN-WING HANDLES (4x M3x16, SIDE-PRINTED ZERO SUPPORTS!)
// ============================================================================
// Clean flat 6.0mm outer/inner bolt ears at X=14, 56 & X=126, 168 with sculpted ergonomic finger loop!
module mk3CarriageHandleFrontSplitSide(side = "left") {
    baseZ  = MK3_DECK_Z1; // 23.0mm
    archY  = -115.0;      // v2.7: Spans Y in [-121.0, -109.0] (12.0mm deep -> 2.95mm walls around M3!)
    depthY = 12.0;
    topZ   = 46.5;        // Sleek 23.5mm rise with comfortable ergonomic grip loop!

    module leftWing() {
        translate([0, archY, 0])
        difference() {
            translate([0, depthY / 2, 0])
            rotate([90, 0, 0])
            chamferExtrude(h = depthY, cBot = 0.9, cTop = 0.9, steps = 2)
            union() {
                // Full flat 6.0mm mounting flange covering BOTH bolts (X = 6 .. 64 -> ZERO clipped corners!)
                offset(r = 2.0) offset(delta = -2.0)
                polygon([[6.0, baseZ], [64.0, baseZ], [64.0, baseZ + 6.0], [6.0, baseZ + 6.0]]);

                // Sculpted ergonomic grip arch rising cleanly between the two bolts (X = 19 .. 51)!
                difference() {
                    offset(r = 3.0) offset(delta = -3.0)
                    polygon([
                        [19.0, baseZ],
                        [51.0, baseZ],
                        [54.0, topZ],
                        [16.0, topZ]
                    ]);
                    offset(r = 2.5) offset(delta = -2.5)
                    polygon([
                        [25.5, baseZ + 6.0],
                        [44.5, baseZ + 6.0],
                        [45.5, topZ - 9.5],
                        [24.5, topZ - 9.5]
                    ]);
                }
            }

            // 2x M3x16 clean through-bores right on the open flat 6.0mm mounting ears ([14,-116.5] & [56,-116.5])!
            for (bx = [HANDLE_FRONT_BOLTS[0][0], HANDLE_FRONT_BOLTS[1][0]]) {
                translate([bx, HANDLE_FRONT_BOLTS[0][1] - archY, baseZ - 1.0])
                cylinder(h = 12.0, d = M3_CLEAR, $fn = 20);
            }
        }
    }

    if (side == "left") {
        leftWing();
    } else {
        translate([CAM_PLATE_WIDTH, 0, 0])
        mirror([1, 0, 0])
        leftWing();
    }
}

module mk3CarriageHandleFrontSplit() {
    mk3CarriageHandleFrontSplitSide("left");
    mk3CarriageHandleFrontSplitSide("right");
}

// Legacy alias points to Rear Over-Dial Bridge Handle so older scripts compile cleanly
module mk3CarriageHandle() {
    mk3CarriageHandleRear();
}

// ============================================================================
// 3. VISUAL PREVIEW HELPER ONLY: SPIRAL STEEL WIRE YARN GUIDE (NOT AN STL!)
// ============================================================================
module mk3PreviewSpiralWireGuide() {
    // M3x10 stainless SHCS clamping bolt head at YARN_GUIDE_BOLT = [91.0, -117.5, 23.0]
    color("#94a3b8")
    translate([YARN_GUIDE_BOLT[0], YARN_GUIDE_BOLT[1], MK3_DECK_Z1])
    cylinder(h = 3.0, d = 5.5, $fn = 20);

    // Bent Ø1.2mm spring steel wire matching user's real installation (photo-2.jpg):
    // Clamped under M3 screw -> exits REARWARD (+Y, toward Tension Dial) -> rises steeply upward
    // and forms a 2.8-turn conical pigtail whose WIDE OPEN MOUTH faces +Y (toward Tension Dial / Yarn Mast)!
    // Stays strictly Y <= -94.0 so it clears TUCK LiftCap (Y = -82.2 +/- 8.0) by >= 4mm even when lifted!
    color("#cbd5e1")
    union() {
        // Clamping loop tail sitting inside rear-exit (+Y) anti-rotation groove
        hull() {
            translate([YARN_GUIDE_BOLT[0] - 2.8, YARN_GUIDE_BOLT[1] - 0.8, MK3_DECK_Z1 + 0.5]) sphere(d = 1.2, $fn = 10);
            translate([YARN_GUIDE_BOLT[0] - 2.8, YARN_GUIDE_BOLT[1] + 5.2, MK3_DECK_Z1 + 0.8]) sphere(d = 1.2, $fn = 10);
        }
        // Stem rising steeply upward & slightly rearward (+Y) toward spiral base
        hull() {
            translate([YARN_GUIDE_BOLT[0] - 2.8, YARN_GUIDE_BOLT[1] + 5.2, MK3_DECK_Z1 + 0.8]) sphere(d = 1.2, $fn = 10);
            translate([YARN_GUIDE_BOLT[0] + 4.2, YARN_GUIDE_BOLT[1] + 9.0, MK3_DECK_Z1 + 11.5]) sphere(d = 1.2, $fn = 10);
        }
        // 2.8-turn conical helical pigtail expanding UP (+Z) and REARWARD (+Y, opening facing Tension Dial!)
        nPts = 42;
        for (i = [0 : nPts - 1]) {
            t0 = i / nPts;
            t1 = (i + 1) / nPts;
            a0 = t0 * 360 * 2.8;
            a1 = t1 * 360 * 2.8;
            r0 = 4.2 + t0 * 5.0;
            r1 = 4.2 + t1 * 5.0;
            // Helix axis leans toward +Y (+35° from vertical), opening directly toward Tension Dial (+Y) with +8mm TUCK clearance!
            p0 = [
                YARN_GUIDE_BOLT[0] + r0 * cos(a0),
                YARN_GUIDE_BOLT[1] + 9.0 + t0 * 8.5 + r0 * sin(a0) * 0.50,
                MK3_DECK_Z1 + 11.5 + t0 * 22.0 - r0 * sin(a0) * 0.32
            ];
            p1 = [
                YARN_GUIDE_BOLT[0] + r1 * cos(a1),
                YARN_GUIDE_BOLT[1] + 9.0 + t1 * 8.5 + r1 * sin(a1) * 0.50,
                MK3_DECK_Z1 + 11.5 + t1 * 22.0 - r1 * sin(a1) * 0.32
            ];
            hull() {
                translate(p0) sphere(d = 1.2, $fn = 10);
                translate(p1) sphere(d = 1.2, $fn = 10);
            }
        }
    }
}

// ============================================================================
// 4. STANDALONE PRINT-READY EXPORT ROUTING (ALL Z0 = 0.00, 100% ZERO SUPPORTS!)
// ============================================================================
if (partMode == "fairing_print") {
    // Print upright with flat Z=5.0 front apron on build plate -> 0° overhangs!
    translate([-MK3_CX, 152.75, -FAIRING_APRON_Z0])
    mk3YarnCarrierFairing();
} else if (partMode == "handle_rear_print" || partMode == "handle_print") {
    // Lay flat on Y=-6.5 face at Z=0 -> continuous XY fibers, ZERO supports!
    translate([-MK3_CX, -41.0, 12.0 / 2])
    rotate([-90, 0, 0])
    translate([0, 12.5, 0])
    mk3CarriageHandleRear();
} else if (partMode == "handle_front_split_print") {
    // Lay BOTH left & right wing handles flat on Y-side face at Z=0 on one plate -> ZERO supports!
    translate([-35.0, -35.0, 12.0 / 2])
    rotate([-90, 0, 0])
    translate([0, 115.0, 0])
    mk3CarriageHandleFrontSplitSide("left");

    translate([-115.0, -35.0, 12.0 / 2])
    rotate([-90, 0, 0])
    translate([0, 115.0, 0])
    mk3CarriageHandleFrontSplitSide("right");
} else if (partMode == "all_print") {
    translate([-MK3_CX, 150.0, -FAIRING_APRON_Z0])
    mk3YarnCarrierFairing();

    translate([-MK3_CX, -60.0, 12.0 / 2])
    rotate([-90, 0, 0])
    translate([0, 12.5, 0])
    mk3CarriageHandleRear();
} else if (partMode == "assembled") {
    color("#475569") mk3YarnCarrierFairing();
    color("#0ea5e9") mk3CarriageHandleRear();
    mk3PreviewSpiralWireGuide();
}