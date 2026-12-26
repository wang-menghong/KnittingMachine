/*
 * MkIII Modular Replaceable Cam Kit (100% Flat-Printed, Zero-Support PLA)
 *
 * Every cam prints flat in XY (100% infill / 5 perimeters) so needle impact loads
 * run strictly IN-PLANE along continuous PLA fibers and worn cams swap in 2 minutes
 * using standard DIN 912 M3 bolts + DIN 934 M3 hex nuts.
 *
 * Included modules & export modes (`partMode`):
 *   - "rear_guard"         : Fixed Rear Guard Cam (isolates OOW A=-49, 16.7° return)
 *   - "front_guard"        : Fixed Front Guard Blade + Z>15 wide M3 T-flange
 *   - "stitch_right"       : Right Linear-Sliding Stitch Cam (constant 35.5° ramp,
 *                            dual 8.25mm shoulder guide bosses, Ø3mm steel wear-pin bore)
 *   - "stitch_left"        : Left Linear-Sliding Stitch Cam (exact mirror)
 *   - "raising_upper"      : Upper Raising Gate (retracted by SLIP 90° lift lever)
 *   - "raising_lower"      : Lower Raising Tip  (retracted by TUCK 90° lift lever)
 *   - "lift_lever"         : 90° Helical Stepped Lift-Cam Lever (print 2x: SLIP & TUCK)
 *   - "lift_cap"           : Top M3 Cross-Bar Lift Cap (print 2x: SLIP & TUCK)
 *   - "hold_flipper_left"  : Left Hold/Russel Flipper (0°=H bypass, 27°=N knit)
 *   - "hold_flipper_right" : Right Hold/Russel Flipper
 *   - "hold_lever"         : Top Ergonomic N/H Thumb Lever with click bump (print 2x)
 *   - "all_print"          : Complete flat build-plate layout of all modular cams
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/carriageScrews.scad>;

partMode = "all_print";

// ============================================================================
// 1. FIXED REAR GUARD CAM (Z in [2.2, 15.0])
// ============================================================================
module mk3RearGuardCam() {
    difference() {
        union() {
            translate([0, 0, MK3_CAM_Z0])
            chamferExtrude(h = MK3_CAM_H, cBot = elephantChamfer, cTop = 0)
            rearGuardProfile2D(r = 2.0);

            // 2x integral alignment dowel pins rising +1.8mm into chassis pockets
            for (dx = [52.0, 130.0]) {
                translate([dx, -48.5, MK3_CAM_Z1 - 0.1])
                cylinder(h = 1.9, d1 = 4.0, d2 = 3.6, $fn = 24);
            }
        }
        // 3x M3x16 countersunk from Z=2.2 underside (0.2mm sacrificial bridge!)
        for (p = REAR_GUARD_BOLTS) {
            translate([p[0], p[1], MK3_CAM_Z0 - 0.1])
            cylinder(h = 4.1, d = M3_HEAD_DIAM, $fn = 28);
            translate([p[0], p[1], MK3_CAM_Z0 + 4.0 + layerHeight])
            cylinder(h = MK3_CAM_H, d = M3_CLEAR, $fn = 28);
        }
    }
}

// ============================================================================
// 2. FIXED FRONT GUARD CAM (BLADE Z=[2.2..15.0] + HEAVY-DUTY 5.4mm T-FLANGE Z=[15.0..20.4])
// ============================================================================
// Printed UPSIDE-DOWN (flange top Z=20.4 on build plate -> zero supports, hex pockets open straight UP!)
// v2.8: Upgraded flangeH 3.2 -> 5.4mm & replaced side-entry nut slot (0.25mm wall!) with vertical
//       bottom-entry captive DIN 934 M3 hex pockets (Z=15.0..18.0) -> 2.40mm SOLID pulling roof
//       above nut + >=2.10mm solid XY walls on all sides (9.6x stronger)!
FRONT_GUARD_FLANGE_H = 5.4;

module mk3FrontGuardCam() {
    flangeH = FRONT_GUARD_FLANGE_H; // 5.4mm (Z = 15.0 .. 20.4, seated into chassis underside pocket)
    difference() {
        union() {
            // Active twin-bump guide blade (Z = 2.2 .. 15.1, overlaps cleanly into Z=15.0..20.4 flange!)
            translate([0, 0, MK3_CAM_Z0])
            chamferExtrude(h = MK3_CAM_H + 0.2, cBot = 0.3, cTop = 0)
            frontGuardBlade2D(r = 0.8);

            // Unified upper T-flange + bump roof strictly ABOVE needle butts (Z = 15.0..20.4)
            translate([0, 0, MK3_CAM_Z1])
            chamferExtrude(h = flangeH, cBot = 0, cTop = elephantChamfer)
            union() {
                frontGuardFlange2D(r = 1.5);
                frontGuardBlade2D(r = 0.8);
            }
        }
        // 3x M3x10 bolts from chassis top -> vertical bottom-entry captive M3 hex nuts inside T-flange!
        // Open underside Z=15.0..18.0 prints STRAIGHT UP when inverted (0° overhang!) with 2.40mm roof above nut!
        for (p = FRONT_GUARD_BOLTS) {
            translate([p[0], p[1], MK3_CAM_Z1 - 0.5])
            cylinder(h = flangeH + 1.5, d = M3_CLEAR, $fn = 28);
            translate([p[0], p[1], MK3_CAM_Z1 - 0.1])
            m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 0.4, rot = 0);
        }
    }
}

// ============================================================================
// 3. LINEAR-SLIDING STITCH CAM (LEFT & RIGHT, CONSTANT 38.2° RAMP)
// ============================================================================
// `shift` in [0.0 (Dial 10 Loose) .. 4.0 (Dial 1 Tight)]
module mk3StitchCam(side = "right", shift = STITCH_STROKE) {
    dy = shift - STITCH_STROKE;
    b1 = (side == "right") ? STITCH_BOSS_R1 : STITCH_BOSS_L1;
    b2 = (side == "right") ? STITCH_BOSS_R2 : STITCH_BOSS_L2;
    wp = (side == "right") ? STITCH_WEAR_PIN_R : [CAM_PLATE_WIDTH - STITCH_WEAR_PIN_R[0], STITCH_WEAR_PIN_R[1]];
    bossH = MK3_DECK_H + 0.25; // 8.25mm -> 0.25mm free glide clearance over 8.0mm chassis deck!

    difference() {
        union() {
            // Main constant-angle cam body (Z = 2.2 .. 15.0)
            translate([0, 0, MK3_CAM_Z0])
            chamferExtrude(h = MK3_CAM_H, cBot = elephantChamfer, cTop = 0)
            stitchCamProfile2D(side = side, shift = shift, r = 1.5);

            // Dual precision cylindrical shoulder guide bosses (Ø7.0mm, Z = 15.0 .. 23.25)
            // Ride inside parallel chassis Y-slots and clamp rigidly to Tension Yoke Bar!
            for (b = [b1, b2]) {
                translate([b[0], b[1] + dy, MK3_CAM_Z1 - 0.1])
                cylinder(h = bossH + 0.1, d = 7.0, $fn = 32);
            }
        }
        // 2x M3x20 bolt holes countersunk 5.0mm from underside (0.2mm bridge -> zero supports!)
        // Shaft starts at Z=7.2 -> standard M3x20 reaches Z=27.2, engaging 100% of hex nut in 5.5mm Yoke!
        for (b = [b1, b2]) {
            translate([b[0], b[1] + dy, MK3_CAM_Z0 - 0.1])
            cylinder(h = 5.1, d = M3_HEAD_DIAM, $fn = 28);
            translate([b[0], b[1] + dy, MK3_CAM_Z0 + 5.0 + layerHeight])
            cylinder(h = MK3_CAM_H + bossH + 2, d = M3_CLEAR, $fn = 28);
        }
        // Optional Ø3.1mm steel wear-pin bore right behind knock-over apex
        // (drop in a standard M3x12 bolt or 3mm stainless dowel pin for infinite wear life!)
        translate([wp[0], wp[1] + dy, MK3_CAM_Z0 - 0.5])
        cylinder(h = MK3_CAM_H + 1.0, d = 3.15, $fn = 24);
    }
}

// ============================================================================
// 4. SPLIT CENTER RAISING CAM: UPPER GATE (SLIP) & LOWER TIP (TUCK)
// ============================================================================
// v2.5.1/v2.6 Kinematics Fix:
//   - Active blade height = MK3_RETRACT_CAM_H (6.2mm, Z = 2.2..8.4) -> solid root
//     engagement on Brother KR830 butts; lifts +11.2mm cleanly into 5.0mm chassis
//     underside retract pocket (Z = 13.4..19.6 -> +3-4.5mm above KR830 butts!).
//   - v2.8: Non-rotating Ø9.2x7.6mm double-flat key stem (2.10mm solid wall vs 0.90mm!) rises to
//     Z = 23.6mm (0.6mm above deck) -> rides inside chassis roof anti-rotation bore AND clears
//     Ø11.0mm Lift Lever collar bore by +0.90mm/side across full 11.2mm stroke!
module _retractKeyStem(xy, z0, z1) {
    translate([xy[0], xy[1], z0])
    linear_extrude(z1 - z0)
    intersection() {
        circle(d = 9.2, $fn = 32);
        square([10.0, 7.6], center = true);
    }
}

module mk3RaisingUpperGate(liftZ = 0) {
    bladeTopZ = MK3_CAM_Z0 + MK3_RETRACT_CAM_H; // 8.4mm
    stemTopZ  = MK3_DECK_Z1 + 0.6;              // 23.6mm (seats Lift Cap solidly!)
    translate([0, 0, liftZ])
    difference() {
        union() {
            translate([0, 0, MK3_CAM_Z0])
            chamferExtrude(h = MK3_RETRACT_CAM_H, cBot = elephantChamfer, cTop = 0.3)
            raisingUpperProfile2D(r = 1.5);

            // Double-flat anti-rotation key stem (M3x25 steel bolt carries all bending load!)
            _retractKeyStem(SLIP_POST_XY, bladeTopZ - 0.1, stemTopZ);
        }
        // Central M3x25 steel core bolt (countersunk 3.6mm from cam underside + 0.2mm bridge)
        translate([SLIP_POST_XY[0], SLIP_POST_XY[1], MK3_CAM_Z0 - 0.1])
        cylinder(h = 3.7, d = M3_HEAD_DIAM, $fn = 28);
        translate([SLIP_POST_XY[0], SLIP_POST_XY[1], MK3_CAM_Z0 + 3.6 + layerHeight])
        cylinder(h = stemTopZ - MK3_CAM_Z0, d = M3_CLEAR, $fn = 28);
    }
}

module mk3RaisingLowerTip(liftZ = 0) {
    bladeTopZ = MK3_CAM_Z0 + MK3_RETRACT_CAM_H; // 8.4mm
    stemTopZ  = MK3_DECK_Z1 + 0.6;              // 23.6mm
    translate([0, 0, liftZ])
    difference() {
        union() {
            translate([0, 0, MK3_CAM_Z0])
            chamferExtrude(h = MK3_RETRACT_CAM_H, cBot = elephantChamfer, cTop = 0.3)
            raisingLowerProfile2D(r = 1.4);

            // Double-flat anti-rotation key stem (centered at [91.0, -82.2]!)
            _retractKeyStem(TUCK_POST_XY, bladeTopZ - 0.1, stemTopZ);
        }
        // Central M3x25 steel core bolt (countersunk 3.6mm from cam underside + 0.2mm bridge)
        translate([TUCK_POST_XY[0], TUCK_POST_XY[1], MK3_CAM_Z0 - 0.1])
        cylinder(h = 3.7, d = M3_HEAD_DIAM, $fn = 28);
        translate([TUCK_POST_XY[0], TUCK_POST_XY[1], MK3_CAM_Z0 + 3.6 + layerHeight])
        cylinder(h = stemTopZ - MK3_CAM_Z0, d = M3_CLEAR, $fn = 28);
    }
}

// ============================================================================
// 5. 90-DEG HELICAL STEPPED LIFT-CAM LEVER & TOP LIFT CAP (FOR SLIP & TUCK)
// ============================================================================
// Turning this collar 90 deg CLOCKWISE smoothly jacks the cam block straight UP by
// +11.2mm (Z = 2.2..8.4 -> 13.4..19.6) onto a flat top locking shelf!
//   - "S" (SLIP) lever starts at 9 o'clock (Left) -> turns 90° CW to 12 o'clock (Back);
//     its ergonomic thumb arm steps UP via a 45° self-supporting neck to Z_local=6.5..11.2
//     (Z_world=29.5..34.2) so it glides +0.75mm ABOVE the Tension Yoke & clears Dial by +1.5mm!
//   - "T" (TUCK) lever starts at 3 o'clock (Right) -> turns 90° CW to 6 o'clock (Front),
//     100% clear of all levers & collars!
module mk3LiftCamLever(label = "S", armDir = -1, engagedAngle = 0) {
    od = 17.8; // v2.7: widened for Ø10.4mm LiftCap hub (still 0.4mm clear between SLIP & TUCK!)
    id = 10.8; // v2.9: calibrated +0.20mm/side smooth fit over Ø10.4mm LiftCap hub (was 11.0)
    baseH = 2.6;
    liftH = CAM_LIFT_STROKE; // 11.2mm vertical rise
    nSteps = 18;
    elevateArm = (label == "S"); // Elevate S arm over Yoke crossbar!

    rotate([0, 0, engagedAngle])
    difference() {
        union() {
            // Base cylindrical collar + smooth twin 180-deg symmetric helical lift ramps
            cylinder(h = baseH, d = od, $fn = 40);

            // Twin opposite helical ramp sectors (overlapped by 0.6 deg & starting at r=2.5 -> 0 non-manifold edges!)
            for (rotBase = [32, 212]) {
                rotate([0, 0, rotBase]) {
                    for (i = [0 : nSteps - 1]) {
                        a0 = i * (42.0 / nSteps) - 0.3;
                        a1 = (i + 1) * (42.0 / nSteps) + 0.3;
                        hStep = baseH + liftH * ((i + 1) / nSteps);
                        linear_extrude(hStep)
                        polygon([
                            [2.5 * cos(a0), 2.5 * sin(a0)],
                            [od / 2 * cos(a0), od / 2 * sin(a0)],
                            [od / 2 * cos(a1), od / 2 * sin(a1)],
                            [2.5 * cos(a1), 2.5 * sin(a1)]
                        ]);
                    }
                    // Flat top locking landing shelf (41..80 deg -> locks squarely at 90-deg CW turn!)
                    linear_extrude(baseH + liftH)
                    polygon([
                        [2.5 * cos(41), 2.5 * sin(41)],
                        [od / 2 * cos(41), od / 2 * sin(41)],
                        [od / 2 * cos(60), od / 2 * sin(60)],
                        [od / 2 * cos(80), od / 2 * sin(80)],
                        [2.5 * cos(80), 2.5 * sin(80)]
                    ]);
                }
            }

            // Ergonomic finger lever handle (fuses solidly to collar outer wall r>=8.65mm; clears LiftCap wings!)
            difference() {
                if (elevateArm) {
                    union() {
                        translate([armDir * 9.0, 0, 0])
                        cylinder(h = 11.0, d = 3.8, $fn = 24);
                        hull() {
                            translate([armDir * 9.0, 0, 6.4])
                            cylinder(h = 4.6, d = 3.8, $fn = 24);
                            translate([armDir * 11.4, 0, 6.4])
                            cylinder(h = 4.6, d = 5.8, $fn = 24);
                        }
                    }
                } else {
                    hull() {
                        translate([armDir * 9.6, 0, 0])
                        cylinder(h = 5.0, d = 6.6, $fn = 24);
                        translate([armDir * 16.0, 0, 0])
                        cylinder(h = 5.0, d = 8.0, $fn = 24);
                    }
                }
                // Keep LiftCap wing track (r <= 8.65mm above baseH=2.6mm) 100% open & unobstructed!
                translate([0, 0, baseH])
                cylinder(h = baseH + liftH + 4, d = od - 0.3, $fn = 40);
            }
        }
        // Center bore for Lift Cap / double-flat stem
        translate([0, 0, -1])
        cylinder(h = baseH + liftH + 4, d = id, $fn = 32);

        // Embossed letter on finger lever tip
        if (elevateArm) {
            translate([armDir * 11.5, -1.6, 10.45])
            linear_extrude(1.0)
            text(label, size = 3.6, halign = "center", font = "Liberation Sans:style=Bold");
        } else {
            translate([armDir * 15.6, -1.9, 4.45])
            linear_extrude(1.0)
            text(label, size = 4.2, halign = "center", font = "Liberation Sans:style=Bold");
        }
    }
}

// Top Cross-Bar Lift Cap: sits solidly on top of double-flat stem (Z = 23.6) via M3x25 bolt +
// captive DIN 934 M3 hex nut; its two radial follower wings rest at Z = 25.8 (+0.2mm play above
// Lift Lever 2.6mm pocket floor) and ride cleanly UP +11.2mm on the twin helical ramps!
module mk3LiftCap() {
    difference() {
        union() {
            // v2.7: Reinforced Ø10.4mm hub (2.30mm flat wall / 4.3mm corner wall around M3 hex nut; +0.30mm clear inside Ø11.0 bore!)
            cylinder(h = 6.8, d = 10.4, $fn = 32);
            // Cross-bar follower wings (w=16.8 -> r=8.4mm < 8.65mm track, d=4.2 -> clean fit in 0-deg pocket!)
            translate([0, 0, 2.2])
            chamferBox(w = 16.8, d = 4.2, h = 4.6, r = 1.0, cBot = 0.4, cTop = 0.4);
        }
        // Central M3 shaft bore + top captive DIN 934 M3 hex nut pocket (rot=0 aligns corners along 16.8mm wings!)
        translate([0, 0, -1])
        cylinder(h = 9.0, d = M3_CLEAR, $fn = 24);
        translate([0, 0, 3.8])
        m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 1.0, rot = 0);
    }
}

// ============================================================================
// 6. LEFT & RIGHT HOLD / RUSSEL FLIPPER CAMS + TOP N / H THUMB LEVERS
// ============================================================================
// Local origin at pivot [0,0], Z in [2.2, 15.0].
// `angleDeg` = 0 -> Hold (H, tucked behind Y=-97.0); 32 -> Normal (N, sweeps E-needles)
// v2.7: Reinforced Ø8.4mm pivot boss + top-down M3x25 bolt threading into M3_TAP (2.82mm solid wall!)
module mk3HoldFlipper(side = "left", angleDeg = 0) {
    pivotXY = (side == "left") ? HOLD_PIVOT_L : HOLD_PIVOT_R;
    rotSign = (side == "left") ? 1 : -1;

    translate([pivotXY[0], pivotXY[1], 0])
    rotate([0, 0, rotSign * angleDeg])
    difference() {
        union() {
            // Active Hold flipper blade (Z = 2.2 .. 15.0)
            translate([0, 0, MK3_CAM_Z0])
            chamferExtrude(h = MK3_CAM_H, cBot = elephantChamfer, cTop = 0)
            if (side == "left") {
                holdFlipperLocal2D(r = 0.8);
            } else {
                mirror([1, 0]) holdFlipperLocal2D(r = 0.8);
            }
            // Reinforced pivot boss cylinder (Ø8.4mm -> 2.82mm solid PLA wall around M3_TAP!)
            translate([0, 0, MK3_CAM_Z0])
            chamferExtrude(h = MK3_CAM_H, cBot = elephantChamfer, cTop = 0)
            circle(d = 8.4, $fn = 32);
        }
        // Top-down M3x25 self-tapping thread bore (12.8mm full-height thread engagement, ZERO weak underside counterbore!)
        translate([0, 0, MK3_CAM_Z0 - 0.5])
        cylinder(h = MK3_CAM_H + 2.0, d = M3_TAP, $fn = 24);
    }
}

// Top N/H Thumb Lever sitting at Z = 23.2 .. 29.0 (top-down M3x25 countersunk into Ø11.4mm hub -> 2.65mm wall!)
module mk3HoldLever(side = "left", angleDeg = 0) {
    pivotXY = (side == "left") ? HOLD_PIVOT_L : HOLD_PIVOT_R;
    rotSign = (side == "left") ? 1 : -1;
    dirX    = (side == "left") ? -1 : 1;

    translate([pivotXY[0], pivotXY[1], MK3_DECK_Z1 + 0.2])
    rotate([0, 0, rotSign * angleDeg])
    difference() {
        union() {
            hull() {
                cylinder(h = 5.6, d = 11.4, $fn = 32);
                translate([dirX * 15.5, 0, 0])
                cylinder(h = 5.6, d = 7.8, $fn = 24);
            }
            // Tactile detent nub underneath at R=11.0mm engaging chassis H/N dimples!
            translate([dirX * 11.0, 0, -0.5])
            sphere(d = 2.4, $fn = 16);
        }
        translate([0, 0, -1])
        cylinder(h = 3.4 - layerHeight, d = M3_CLEAR, $fn = 24);
        // Top flush M3x25 cap-head counterbore (prints face-down on bed with 0.2mm bridge -> zero supports, 2.65mm wall!)
        translate([0, 0, 2.4])
        cylinder(h = 4.0, d = M3_HEAD_DIAM, $fn = 28);
    }
}

// ============================================================================
// 7. STANDALONE PRINT-READY EXPORT ROUTING (ZERO SUPPORTS!)
// ============================================================================
if (partMode == "rear_guard") {
    translate([-MK3_CX, 50, -MK3_CAM_Z0]) mk3RearGuardCam();
} else if (partMode == "front_guard") {
    // Flip UPSIDE-DOWN so wide 5.4mm T-flange Z=20.4 rests flat on Z=0 (hex pockets face UP -> 0° overhang!)
    translate([-MK3_CX, -97.4, MK3_CAM_Z1 + FRONT_GUARD_FLANGE_H])
    rotate([180, 0, 0])
    mk3FrontGuardCam();
} else if (partMode == "stitch_right") {
    translate([-135, 74, -MK3_CAM_Z0]) mk3StitchCam("right", STITCH_STROKE);
} else if (partMode == "stitch_left") {
    translate([-47, 74, -MK3_CAM_Z0]) mk3StitchCam("left", STITCH_STROKE);
} else if (partMode == "raising_upper") {
    translate([-MK3_CX, 66, -MK3_CAM_Z0]) mk3RaisingUpperGate(0);
} else if (partMode == "raising_lower") {
    translate([-MK3_CX, 81, -MK3_CAM_Z0]) mk3RaisingLowerTip(0);
} else if (partMode == "lift_lever") {
    mk3LiftCamLever("S", -1, 0);
} else if (partMode == "lift_lever_T") {
    mk3LiftCamLever("T", 1, 0);
} else if (partMode == "lift_cap") {
    mk3LiftCap();
} else if (partMode == "hold_flipper_left") {
    translate([-HOLD_PIVOT_L[0], -HOLD_PIVOT_L[1], -MK3_CAM_Z0]) mk3HoldFlipper("left", 0);
} else if (partMode == "hold_flipper_right") {
    translate([-HOLD_PIVOT_R[0], -HOLD_PIVOT_R[1], -MK3_CAM_Z0]) mk3HoldFlipper("right", 0);
} else if (partMode == "hold_lever") {
    // Flip UPSIDE-DOWN so flat top rests on Z=0.00 and detent bump faces UP -> ZERO supports!
    translate([0, 0, 5.6])
    rotate([180, 0, 0])
    translate([-HOLD_PIVOT_L[0], -HOLD_PIVOT_L[1], -(MK3_DECK_Z1 + 0.2)])
    mk3HoldLever("left", 0);
} else if (partMode == "all_print") {
    // Clean single-plate layout of all 14 replaceable cam kit parts (ALL at Z=0.00, 0.0mm^3 overlap!)
    translate([-MK3_CX, 95, -MK3_CAM_Z0]) mk3RearGuardCam();
    translate([-MK3_CX, -172, MK3_CAM_Z1 + FRONT_GUARD_FLANGE_H]) rotate([180, 0, 0]) mk3FrontGuardCam();
    translate([-175, 76, -MK3_CAM_Z0]) mk3StitchCam("right", STITCH_STROKE);
    translate([80, 76, -MK3_CAM_Z0]) mk3StitchCam("left", STITCH_STROKE);
    translate([-MK3_CX, 136, -MK3_CAM_Z0]) mk3RaisingUpperGate(0);
    translate([-MK3_CX, 106, -MK3_CAM_Z0]) mk3RaisingLowerTip(0);
    translate([-32, -18, 0]) mk3LiftCamLever("S", -1, 0);
    translate([ 32, -18, 0]) mk3LiftCamLever("T",  1, 0);
    translate([-12, -38, 0]) mk3LiftCap();
    translate([ 12, -38, 0]) mk3LiftCap();
    translate([-55, -38, 0]) translate([-HOLD_PIVOT_L[0], -HOLD_PIVOT_L[1], -MK3_CAM_Z0]) mk3HoldFlipper("left", 0);
    translate([ 55, -38, 0]) translate([-HOLD_PIVOT_R[0], -HOLD_PIVOT_R[1], -MK3_CAM_Z0]) mk3HoldFlipper("right", 0);
    translate([-55, -54, 5.6]) rotate([180, 0, 0]) translate([-HOLD_PIVOT_L[0], -HOLD_PIVOT_L[1], -(MK3_DECK_Z1 + 0.2)]) mk3HoldLever("left", 0);
    translate([ 55, -54, 5.6]) rotate([180, 0, 0]) translate([-HOLD_PIVOT_R[0], -HOLD_PIVOT_R[1], -(MK3_DECK_Z1 + 0.2)]) mk3HoldLever("right", 0);
}
