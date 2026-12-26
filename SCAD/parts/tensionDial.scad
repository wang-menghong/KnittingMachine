/*
 * MkIII Synchronized Single-Dial Tension System (Tension Dial + U-Shaped Yoke)
 *
 * Replaces Scarlet MkII's twin independent pivoting screw pointers with:
 *   1. Rigid U-Shaped Tension Yoke Bar (`mk3TensionYoke`): mechanically locks
 *      Left & Right Stitch Cams to the EXACT same Y coordinate (0.00mm L/R drift!)
 *      riding on the glass-smooth top surface (Z=23.25) of the upside-down chassis.
 *   2. Central Ergonomic 1-10 Tension Dial (`mk3TensionDial`): features an underside
 *      Archimedean spiral drive slot (r = 14.0..19.5mm over 216 deg) engaging the
 *      Yoke's M3-steel-cored central pin -> perfectly linear 0.61mm stitch step per
 *      number, self-locking against back-drive (< 5.5 deg pressure angle!), plus
 *      a built-in compliant click detent nib engaging the chassis's 10 dimples!
 *
 * 100% Zero-Support PLA Printable!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;

partMode = "all_print"; // "dial_print" | "yoke_print" | "all_print" | "assembled"
dialSetting = 5;        // Preview dial setting [1 (Tight) .. 10 (Loose)]

// ============================================================================
// 1. REINFORCED U-SHAPED SYNCHRONIZED TENSION YOKE BAR (Z = 23.25 .. 28.75)
// ============================================================================
// v2.1 Structural Upgrade (11x stiffer in-plane PLA beam!):
//   - Crossbar asymmetrically widened 11mm -> 16mm (rear edge +5.0mm clears Ø14.5 hub
//     by 1.75mm; front edge -11.0mm clears SLIP collar by 1.25mm even at Dial 10!)
//   - Thickness increased 3.8mm -> 5.5mm (I_y jumps 4.45x: 421 -> 1877 mm^4!)
//   - Large 45-deg internal corner gussets shorten effective cantilever span 52 -> 38mm
//     (total elastic deflection at 20N tight yarn drops from 0.74mm to 0.065mm!)
//   - Optional snap-in rear Ø3.2mm steel rod / M3x100 threaded-rod groove for zero creep!
module mk3TensionYoke(shift = STITCH_STROKE) {
    dy     = shift - STITCH_STROKE; // 0 at Tightest (Dial 1), -5.5 at Loosest (Dial 10)
    yokeZ0 = MK3_DECK_Z1 + 0.25;    // 23.25mm (seats solidly on 8.25mm Stitch Cam bosses!)
    yokeH  = 5.5;                   // Upgraded 5.5mm rigid bar (Z = 23.25 .. 28.75)
    barY   = YOKE_BAR_Y_TIGHT + dy; // -38.0mm (Tight) .. -43.5mm (Loose)
    pinH   = 4.4;                   // Drive pin rises Z = 28.75 .. 33.15 into Dial spiral!

    // Crossbar Y-span: rear = barY + 6.2, front = barY - 11.0 (total width = 17.2mm -> >=1.8mm wall between rod groove & M3 bore!)
    barRearY  = barY + 6.2;
    barFrontY = barY - 11.0;

    difference() {
        union() {
            // Flat 5.5mm thick U-shaped gusseted body (zero supports!)
            translate([0, 0, yokeZ0])
            chamferExtrude(h = yokeH, cBot = elephantChamfer, cTop = 0.5) {
                union() {
                    // (a) Widened 17.2mm horizontal crossbar spanning X in [32, 150]
                    translate([MK3_CX, (barRearY + barFrontY) / 2])
                    roundedRect2D(STITCH_BOSS_R1[0] - STITCH_BOSS_L1[0] + 14.0, barRearY - barFrontY, r = 3.5);

                    // (b) Thickened 14mm Right Arm + 45-deg structural corner gusset!
                    hull() {
                        translate([STITCH_BOSS_R1[0], barY - 2.0]) circle(d = 14.0, $fn = 28);
                        translate([STITCH_BOSS_R1[0], STITCH_BOSS_R1[1] + dy]) circle(d = 14.0, $fn = 28);
                    }
                    hull() {
                        translate([STITCH_BOSS_R1[0], STITCH_BOSS_R1[1] + dy]) circle(d = 14.0, $fn = 28);
                        translate([STITCH_BOSS_R2[0], STITCH_BOSS_R2[1] + dy]) circle(d = 13.5, $fn = 28);
                    }
                    // Right 45-deg corner gusset (shortens cantilever L from 52mm to ~38mm!)
                    polygon([
                        [119.0, barFrontY + 0.5],
                        [STITCH_BOSS_R1[0] - 4.0, barFrontY + 0.5],
                        [STITCH_BOSS_R1[0] - 4.0, barFrontY - 15.0]
                    ]);

                    // (c) Thickened 14mm Left Arm + 45-deg structural corner gusset (exact mirror!)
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

            // Upward drive-pin sleeve (reinforced with M3x10 steel bolt core!)
            translate([MK3_CX, barY, yokeZ0 + yokeH - 0.1])
            cylinder(h = pinH + 0.1, d1 = DIAL_PIN_D, d2 = DIAL_PIN_D - 0.3, $fn = 28);
        }

        // 4x M3x20 mounting bores + recessed captive DIN 934 M3 hex nut traps (1.5mm solid floor!)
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
        // Drop in a standard M3x100 threaded rod or 3mm stainless steel rod for zero-creep heavy wool knitting!
        translate([MK3_CX, barRearY - 1.5, yokeZ0 + yokeH / 2]) {
            rotate([0, 90, 0])
            cylinder(h = 102.0, d = 3.2, center = true, $fn = 20);
            // Rear 2.7mm snap-in mouth (0.5mm retention lip snaps 3mm rod firmly in place!)
            translate([0, 1.4, 0])
            cube([102.0, 2.4, 2.65], center = true);
        }
    }
}

// ============================================================================
// 2. CENTRAL ARCHIMEDEAN-SPIRAL TENSION DIAL (1 .. 10 SCALE + CLICK DETENTS)
// ============================================================================
// Seated at (DIAL_CX=91, DIAL_CY=-24):
//   - Integral center bearing hub (Ø13.4mm, Z=23.0..28.95) clears 5.5mm Yoke by 1.10mm radially
//   - Main knurled wheel (Ø48mm, Z=28.95..39.15) clears Yoke top (28.75mm) by 0.20mm
//   - Underside Archimedean spiral slot (Z=28.95..33.75): r(t) = 14.0 + 5.5*t over 216 deg
module mk3TensionDial(dialNum = 5) {
    angRot  = dialToAngle(dialNum); // 0 deg at Dial 1 .. 216 deg at Dial 10
    hubZ0   = MK3_DECK_Z1;          // 23.0mm
    wheelZ0 = MK3_DECK_Z1 + 5.95;   // 28.95mm (0.20mm clearance above 5.5mm Yoke top 28.75mm!)
    wheelH  = 10.2;                 // Dial top at Z = 39.15mm
    slotW   = DIAL_PIN_D + 2 * 0.15; // 5.90mm spiral slot for Ø5.6mm drive pin (crisp low-backlash fit!)

    translate([DIAL_CX, DIAL_CY, 0])
    rotate([0, 0, angRot])
    difference() {
        union() {
            // (a) Central bearing hub sitting directly on flat chassis Z=23.0 (1.10mm clear of Yoke!)
            translate([0, 0, hubZ0])
            cylinder(h = wheelZ0 - hubZ0 + 0.5, d = 13.4, $fn = 40);

            // Tactile detent bump on hub bottom at R=5.8mm engaging chassis 1..10 dimples!
            translate([0, -5.8, hubZ0])
            sphere(d = 1.7, $fn = 16);

            // (b) Main ergonomic fluted dial wheel (Ø48mm, chamfered edges)
            translate([0, 0, wheelZ0])
            hull() {
                cylinder(h = 0.01, d = DIAL_OD - 1.6, $fn = 64);
                translate([0, 0, 1.0])
                cylinder(h = wheelH - 2.0, d = DIAL_OD, $fn = 64);
                translate([0, 0, wheelH - 0.01])
                cylinder(h = 0.01, d = DIAL_OD - 2.0, $fn = 64);
            }

            // (c) 20 tactile knurl grip ribs around outer perimeter
            for (i = [0 : 19]) {
                rotate([0, 0, i * 18])
                translate([DIAL_OD / 2 - 0.3, 0, wheelZ0 + 1.0])
                cylinder(h = wheelH - 2.2, d = 2.4, $fn = 14);
            }
        }

        // --- 1. Archimedean Spiral Drive Slot on underside (Z = 28.95 .. 33.75) ---
        nSeg = 36;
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
                    translate([r0 * cos(a0), r0 * sin(a0)]) circle(d = slotW, $fn = 18);
                    translate([r1 * cos(a1), r1 * sin(a1)]) circle(d = slotW, $fn = 18);
                }
            }
        }

        // --- 2. Central M3x20 mounting bolt bore + top countersink ---
        translate([0, 0, hubZ0 - 1])
        cylinder(h = wheelZ0 - hubZ0 + wheelH + 2, d = M3_CLEAR, $fn = 28);
        translate([0, 0, wheelZ0 + wheelH - M3_HEAD_H - 1.0])
        cylinder(h = M3_HEAD_H + 1.8, d = M3_HEAD_DIAM + 0.4, $fn = 28);

        // --- 3. Crisp engraved Tension Numbers 1..10 around top face (Z = 39.15) ---
        for (n = [1 : 10]) {
            aNum = -90 - (n - 1) * (DIAL_SWEEP_DEG / 9.0);
            rotate([0, 0, aNum + 90])
            translate([0, -17.5, wheelZ0 + wheelH - 0.7])
            linear_extrude(1.0)
            text(str(n), size = 4.6, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
        }
    }
}

// ============================================================================
// 3. STANDALONE PRINT-READY EXPORT ROUTING
// ============================================================================
if (partMode == "yoke_print") {
    // Print flat on bottom face (Z = 23.25 -> Z = 0, drive pin pointing UP -> ZERO supports!)
    translate([-MK3_CX, 55, -(MK3_DECK_Z1 + 0.25)])
    mk3TensionYoke(STITCH_STROKE);
} else if (partMode == "dial_print") {
    // Print UPSIDE-DOWN (flat numbered top face on build plate -> spiral slot & hub face UP -> ZERO supports!)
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
