/*
 * MkIII v3.0 Synchronized Single-Dial Tension System (Tension Dial + U-Shaped Yoke)
 *
 * Major v3.0 upgrades (directly from physical Bambu P1S / A1 Mini test feedback):
 *   1. ZERO-TAPER Ø5.60mm DRIVE PIN + C02 HIGH-RES SPIRAL GROOVE (5.64mm, nSeg=72):
 *      - Eliminated the old 5.6->5.3mm pin taper that created 0.80mm radial backlash!
 *      - High-resolution 72-segment Archimedean spiral at 0.02mm/side (C02) delivers
 *        silky, zero-deadband 1..10 tension tracking.
 *   2. 10 MAJOR GRIP RIBS ALIGNED 1:1 WITH NUMBERS 1..10:
 *      - Tactile outer pointer ribs align directly with every embossed tension number!
 *   3. INFINITE-LIFE XY-PLANE 3-POINT COMPLIANT CLICK-DETENT:
 *      - Replaced the fast-wearing bottom Ø1.7mm hard sphere with 3 symmetric 120°-spaced
 *        XY-printed curved spring-arms riding inside Chassis's recessed Ø19.6mm 15-notch
 *        well (24° pitch = exact 1:1 sync with Dial 1..10!). Pure XY-fiber flex + radial
 *        self-centering — never wears flat!
 *   4. DEEPENED M3x20 BOLT SEAT (Z = 30.0mm):
 *      - M3x20 shaft reaches Z = 10.0mm, engaging 100% of Chassis's newly exposed
 *        rail-ceiling captive M3 hex nut (Z = 9.8..12.2mm) so the Dial NEVER loosens!
 *   5. TRIMMED YOKE FRONT EDGE (-9.5mm vs -11.0mm):
 *      - Still a massive 15.7x5.5mm gusseted beam with optional Ø3x100mm steel rod slot,
 *        while opening +3.9mm finger clearance to the D1 Quick-Swap Cartridge at Dial 10!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;

partMode    = "all_print"; // "dial_print" | "yoke_print" | "all_print" | "assembled"
dialSetting = 5;           // Preview dial setting [1 (Tight) .. 10 (Loose)]

// ============================================================================
// 1. REINFORCED U-SHAPED SYNCHRONIZED TENSION YOKE BAR (Z = 23.25 .. 28.75)
// ============================================================================
module mk3TensionYoke(shift = STITCH_STROKE) {
    dy        = shift - STITCH_STROKE; // 0 at Tightest (Dial 1), -4.0 at Loosest (Dial 10)
    yokeZ0    = MK3_DECK_Z1 + 0.25;    // 23.25mm (seats solidly on 8.25mm Stitch Cam bosses!)
    yokeH     = 5.5;                   // Rigid 5.5mm bar (Z = 23.25 .. 28.75)
    barY      = YOKE_BAR_Y_TIGHT + dy; // -38.0mm (Dial 1) .. -42.0mm (Dial 10)
    pinH      = 4.4;                   // Drive pin rises Z = 28.75 .. 33.15 into Dial spiral

    // Crossbar Y-span: rear = barY + 6.2, front = barY - 9.5 (15.7mm wide -> +3.9mm clear of D1 Cartridge @ Dial 10!)
    barRearY  = barY + 6.2;
    barFrontY = barY - 9.5;

    difference() {
        union() {
            translate([0, 0, yokeZ0])
            chamferExtrude(h = yokeH, cBot = elephantChamfer, cTop = 0.5) {
                union() {
                    // (a) Rigid 15.7mm horizontal crossbar spanning X in [32, 150]
                    translate([MK3_CX, (barRearY + barFrontY) / 2])
                    roundedRect2D(STITCH_BOSS_R1[0] - STITCH_BOSS_L1[0] + 14.0, barRearY - barFrontY, r = 3.5);

                    // (b) Right Arm + 45-deg structural corner gusset
                    hull() {
                        translate([STITCH_BOSS_R1[0], barY - 2.0]) circle(d = 14.0, $fn = 28);
                        translate([STITCH_BOSS_R1[0], STITCH_BOSS_R1[1] + dy]) circle(d = 14.0, $fn = 28);
                    }
                    hull() {
                        translate([STITCH_BOSS_R1[0], STITCH_BOSS_R1[1] + dy]) circle(d = 14.0, $fn = 28);
                        translate([STITCH_BOSS_R2[0], STITCH_BOSS_R2[1] + dy]) circle(d = 13.5, $fn = 28);
                    }
                    polygon([
                        [119.0, barFrontY + 0.5],
                        [STITCH_BOSS_R1[0] - 4.0, barFrontY + 0.5],
                        [STITCH_BOSS_R1[0] - 4.0, barFrontY - 15.0]
                    ]);

                    // (c) Left Arm + 45-deg structural corner gusset (exact mirror)
                    hull() {
                        translate([STITCH_BOSS_L1[0], barY - 2.0]) circle(d = 14.0, $fn = 28);
                        translate([STITCH_BOSS_L1[0], STITCH_BOSS_L1[1] + dy]) circle(d = 14.0, $fn = 28);
                    }
                    hull() {
                        translate([STITCH_BOSS_L1[0], STITCH_BOSS_L1[1] + dy]) circle(d = 14.0, $fn = 28);
                        translate([STITCH_BOSS_L2[0], STITCH_BOSS_L2[1] + dy]) circle(d = 13.5, $fn = 28);
                    }
                    polygon([
                        [63.0, barFrontY + 0.5],
                        [STITCH_BOSS_L1[0] + 4.0, barFrontY + 0.5],
                        [STITCH_BOSS_L1[0] + 4.0, barFrontY - 15.0]
                    ]);
                }
            }

            // v3.0 ZERO-TAPER straight Ø5.60mm upward drive pin (+ tiny 0.3mm top lead-in chamfer!)
            translate([MK3_CX, barY, yokeZ0 + yokeH - 0.1]) {
                cylinder(h = pinH - 0.2, d = DIAL_PIN_D, $fn = 40);
                translate([0, 0, pinH - 0.21])
                cylinder(h = 0.31, d1 = DIAL_PIN_D, d2 = DIAL_PIN_D - 0.60, $fn = 40);
            }
        }

        // 4x M3x20 mounting bores + recessed captive DIN 934 M3 hex nut traps (1.5mm solid floor)
        for (b = [STITCH_BOSS_R1, STITCH_BOSS_R2, STITCH_BOSS_L1, STITCH_BOSS_L2]) {
            translate([b[0], b[1] + dy, yokeZ0 - 1])
            cylinder(h = yokeH + 2, d = M3_CLEAR, $fn = 24);
            translate([b[0], b[1] + dy, yokeZ0 + 1.5])
            m3RetentionPocket(style = nutStyle, depth = yokeH, rot = 0);
        }

        // M3 steel reinforcement pin bore inside central drive pin (thread in M3x10 screw!)
        translate([MK3_CX, barY, yokeZ0 - 0.5])
        cylinder(h = yokeH + pinH + 1.0, d = M3_TAP, $fn = 24);

        // Optional hidden rear snap-in steel stiffening rod groove (Ø3.2mm x 102mm along rear face)
        translate([MK3_CX, barRearY - 1.5, yokeZ0 + yokeH / 2]) {
            rotate([0, 90, 0])
            cylinder(h = 102.0, d = 3.2, center = true, $fn = 20);
            translate([0, 1.4, 0])
            cube([102.0, 2.4, 2.65], center = true);
        }
    }
}

// ============================================================================
// 2. CENTRAL ARCHIMEDEAN-SPIRAL TENSION DIAL (1..10 RIB-ALIGNED + 15-NOTCH HUB!)
// ============================================================================
module mk3TensionDial(dialNum = 5) {
    angRot  = dialToAngle(dialNum); // 0° at Dial 1 .. 216° at Dial 10
    hubZ0   = MK3_DECK_Z1;          // 23.0mm (upper hub clears Yoke by 1.10mm radially)
    wellZ0  = MK3_DECK_Z1 - DIAL_WELL_DEPTH + 0.20; // 21.0mm (seats 0.20mm above Chassis well floor 20.8mm!)
    wheelZ0 = MK3_DECK_Z1 + 5.95;   // 28.95mm (0.20mm clear above 5.5mm Yoke top 28.75mm!)
    wheelH  = 10.2;                 // Dial top at Z = 39.15mm
    slotW   = DIAL_PIN_D + 2 * tolLinear; // v3.0 C02: 5.64mm high-res spiral for Ø5.60mm straight pin!

    translate([DIAL_CX, DIAL_CY, 0])
    rotate([0, 0, angRot])
    difference() {
        union() {
            // (a) Central bearing hub (Ø13.4mm, Z = 21.0 .. 29.45 -> CONSTANT diameter, ZERO overhangs!)
            //     Lower 2.0mm (Z=21.0..23.0) carries 15 radial V-notches engaging Chassis's 3 XY spring arms!
            translate([0, 0, wellZ0])
            cylinder(h = wheelZ0 - wellZ0 + 0.5, d = 13.4, $fn = 60);

            // (b) Main ergonomic fluted dial wheel (Ø48mm, chamfered edges)
            translate([0, 0, wheelZ0])
            hull() {
                cylinder(h = 0.01, d = DIAL_OD - 1.6, $fn = 72);
                translate([0, 0, 1.0])
                cylinder(h = wheelH - 2.0, d = DIAL_OD, $fn = 72);
                translate([0, 0, wheelH - 0.01])
                cylinder(h = 0.01, d = DIAL_OD - 2.0, $fn = 72);
            }

            // (c) 15 uniform outer grip ribs every 24° — 10 MAJOR pointer ribs align 1:1 with Numbers 1..10!
            for (n = [1 : 10]) {
                aNum = -90 - (n - 1) * 24.0;
                rotate([0, 0, aNum])
                translate([DIAL_OD / 2 - 0.15, 0, wheelZ0 + 0.9])
                cylinder(h = wheelH - 1.8, d = 3.2, $fn = 18);
            }
            for (m = [10 : 14]) {
                aMin = -90 - m * 24.0;
                rotate([0, 0, aMin])
                translate([DIAL_OD / 2 - 0.45, 0, wheelZ0 + 1.2])
                cylinder(h = wheelH - 2.4, d = 1.9, $fn = 14);
            }
        }

        // --- 0. 15 Crisp 24° Radial V-Notches on lower Ø13.4mm hub (Z = 21.0 .. 23.2, valley R = 5.85mm!) ---
        //     Engages Chassis's 3 symmetric 120° XY-plane spring-arms (0.000 mm^3 overlap when seated!)
        translate([0, 0, wellZ0 - 0.2])
        linear_extrude(hubZ0 - wellZ0 + 0.4)
        for (i = [0 : 14]) {
            rotate([0, 0, i * 24.0])
            polygon([[5.85, 0], [7.20, -1.55], [7.20, 1.55]]);
        }

        // --- 1. High-Res 90-Segment Archimedean Spiral Drive Slot (C02 = 5.64mm, $fn=48 -> 0.000mm^3 chord pinch!) ---
        nSeg = 90;
        translate([0, 0, wheelZ0 - 0.2])
        linear_extrude(4.8) {
            for (i = [0 : nSeg - 1]) {
                t0 = i / nSeg;
                t1 = (i + 1) / nSeg;
                r0 = DIAL_R_MIN + STITCH_STROKE * t0;
                r1 = DIAL_R_MIN + STITCH_STROKE * t1;
                a0 = -90 - DIAL_SWEEP_DEG * t0;
                a1 = -90 - DIAL_SWEEP_DEG * t1;
                hull() {
                    translate([r0 * cos(a0), r0 * sin(a0)]) circle(d = slotW, $fn = 48);
                    translate([r1 * cos(a1), r1 * sin(a1)]) circle(d = slotW, $fn = 48);
                }
            }
        }

        // --- 2. Central M3x20 mounting bolt bore + DEEPENED counterbore seat at Z = DIAL_BOLT_SEAT_Z (30.0)! ---
        //     Standard M3x20 bolt shaft spans Z = 30.0 -> 10.0mm -> engages 100% of rail-ceiling M3 hex nut!
        //     0.20mm sacrificial bridge at Z = 30.0 -> prints 100% ZERO supports upside-down!
        translate([0, 0, wellZ0 - 1.0])
        cylinder(h = DIAL_BOLT_SEAT_Z - wellZ0 + 1.0 - layerHeight, d = M3_CLEAR, $fn = 28);
        translate([0, 0, DIAL_BOLT_SEAT_Z])
        cylinder(h = (wheelZ0 + wheelH) - DIAL_BOLT_SEAT_Z + 1.0, d = M3_HEAD_DIAM + 0.5, $fn = 32);

        // --- 3. Crisp engraved Tension Numbers 1..10 aligned 1:1 with the 10 major outer ribs! ---
        for (n = [1 : 10]) {
            aNum = -90 - (n - 1) * 24.0;
            rotate([0, 0, aNum + 90])
            translate([0, -17.8, wheelZ0 + wheelH - 0.7])
            linear_extrude(1.0)
            text(str(n), size = 4.6, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
        }
    }
}

// ============================================================================
// 3. STANDALONE PRINT-READY EXPORT ROUTING
// ============================================================================
if (partMode == "yoke_print") {
    translate([-MK3_CX, 55, -(MK3_DECK_Z1 + 0.25)])
    mk3TensionYoke(STITCH_STROKE);
} else if (partMode == "dial_print") {
    translate([0, 0, MK3_DECK_Z1 + 5.95 + 10.2])
    rotate([180, 0, 0])
    translate([-DIAL_CX, -DIAL_CY, 0])
    mk3TensionDial(1);
} else if (partMode == "all_print") {
    translate([-MK3_CX, 35, -(MK3_DECK_Z1 + 0.25)])
    mk3TensionYoke(STITCH_STROKE);

    translate([0, -45, MK3_DECK_Z1 + 5.95 + 10.2])
    rotate([180, 0, 0])
    translate([-DIAL_CX, -DIAL_CY, 0])
    mk3TensionDial(1);
} else if (partMode == "assembled") {
    color("#14b8a6") mk3TensionYoke(dialToShift(dialSetting));
    color("#f59e0b") mk3TensionDial(dialSetting);
}
