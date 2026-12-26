/*
 * MkIII Phase 2 All-in-One Minimal Carriage Debug Test Kit (v2.5)
 *
 * Ultra-compact (~36g PLA, ~1 hr zero-support print!) functional test kit that
 * lets you physically verify EVERY Phase 2 joint, moving mechanism, AND real
 * needle-butt pushing directly on your existing printed Scarlet needlebeds —
 * BEFORE printing the full ~184g Carriage Chassis & Fairing!
 *
 * ZERO-WASTE DESIGN: Bolts directly onto REAL production small moving parts
 * (Right Stitch Cam, Tension Dial, TUCK Raising Tip + Lift Lever + Lift Cap,
 * Right Hold Flipper + Lever, Magnet Shuttle, and v2.5 Toroidal Yarn Feeder)
 * which you simply unbolt and reuse on your final full MkIII Carriage!
 *
 * What this 3-piece kit tests simultaneously:
 *   1. Piece 1 (`mk3TestChassisCoupon`, 68mm wide right-end functional slice):
 *      - REAL Front & Rear Guide Rail Channels + Flared Seam Lead-In (slides
 *        right onto your Scarlet needlebed + tests 1/4" PTFE tape & bed seams!)
 *      - REAL Right Stitch Cam Y-Slots + Live Tension Dial 1-10 Pivot & Detents
 *        (turn Dial 1..10 to slide the real Stitch Cam 4.0mm & push real needles!)
 *      - REAL TUCK 90° Helical Lift Retract Pocket (Z=15..20) + Double-Flat
 *        Anti-Rotation Bore (test smooth +11.2mm jack-up & top flat lock!)
 *      - REAL Right Hold (N/H) Flipper Pivot + 0°/27° Tactile Click Detents
 *      - REAL Right Zero-Hardware Fairing Dovetail Tenon + Z=16.5 Snap V-Groove
 *      - REAL Spiral Steel Wire Anti-Rotation Horseshoe Groove + Side-Entry M3 Nut
 *      - REAL Rear 45° Bottom-Access Handle Nut Chimneys + DIGITEN Magnet Dock
 *   2. Piece 2 (`mk3TestFairingFeederCoupon`, 34mm compact dual-dovetail block):
 *      - Slides UP onto Piece 1's Fairing Dovetail Tenon (tests 0.25mm dovetail
 *        fit, Z=10.5 hard stop, and 1.8mm integral PLA snap-detent leaf!)
 *      - Front receives REAL v2.5 Toroidal PLA Yarn Feeder Insert (tests 45°
 *        feeder dovetail + flat-printed rear snap-latch click + yarn pull!)
 *   3. Piece 3 (`mk3TestMiniYoke`, ~2.5g):
 *      - Links real Right Stitch Cam bosses to the test Dial pivot [152, -24]
 *        so you can test full 1..10 Archimedean-spiral tension sync live!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/carriageScrews.scad>;
use <carriageChassis.scad>;
use <carriageCams.scad>;
use <tensionDial.scad>;
use <yarnCarrierCover.scad>;
use <yarnFeeder.scad>;

partMode = "all_print"; // "chassis_coupon" | "fairing_coupon" | "mini_yoke" | "all_print" | "assembled"

TEST_X0        = 114.0; // Clean 68mm right-end functional slice (X = 114 .. 182)
TEST_X1        = CAM_PLATE_WIDTH; // 182.0mm (preserves real flared rail lead-in!)
TEST_DIAL_XY   = [152.0, DIAL_CY]; // [152.0, -24.0] over solid rear rail beam
TEST_TUCK_XY   = [127.0, -54.0];   // Clear of Dial, MiniYoke & Stitch Cams!
TEST_FEED_YOFF = -8.0;             // Cleanly separates Feeder receiver in front of Fairing snap leaf
FAIRING_APRON_Z0 = 5.0;            // Matches yarnCarrierCover.scad
FAIRING_APRON_H  = 5.5;            // Matches yarnCarrierCover.scad

// ============================================================================
// 1. PIECE 1: 68mm FUNCTIONAL CARRIAGE CHASSIS TEST COUPON
// ============================================================================
module mk3TestChassisCoupon() {
    difference() {
        // Exact functional slice of real v2.5 Chassis (X in [114, 182])
        intersection() {
            mk3CarriageChassis();
            translate([TEST_X0, -140.0, -2.0])
            cube([TEST_X1 - TEST_X0 + 2.0, 145.0, 30.0]);
        }

        // --- Embedded Test Feature A: Live 1-10 Tension Dial Pivot at [152.0, -24.0] ---
        translate([TEST_DIAL_XY[0], TEST_DIAL_XY[1], MK3_DECK_Z0 - 1])
        cylinder(h = MK3_DECK_H + 2, d = M3_CLEAR, $fn = 28);
        translate([TEST_DIAL_XY[0], TEST_DIAL_XY[1], MK3_DECK_Z0 - 0.1])
        m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 0.8, rot = 30);
        for (i = [0 : 9]) {
            ang = -90 + i * (DIAL_SWEEP_DEG / 9.0);
            translate([TEST_DIAL_XY[0] + 5.8 * cos(ang), TEST_DIAL_XY[1] + 5.8 * sin(ang), MK3_DECK_Z1 - 0.65])
            cylinder(h = 1.0, d1 = 1.2, d2 = 2.2, $fn = 16);
        }
        // Index notch arrow at front rim of test dial
        translate([TEST_DIAL_XY[0], TEST_DIAL_XY[1] - DIAL_OD / 2 - 2.2, MK3_DECK_Z1 - 0.7])
        linear_extrude(1.0)
        polygon([[-2.0, -2.2], [2.0, -2.2], [0, 1.4]]);

        // --- Embedded Test Feature B: Live TUCK 90° Helical Lift Retract Pocket at [127.0, -54.0] ---
        tuckDx = TEST_TUCK_XY[0] - TUCK_POST_XY[0];
        tuckDy = TEST_TUCK_XY[1] - TUCK_POST_XY[1];
        translate([tuckDx, tuckDy, MK3_DECK_Z0 - 0.1])
        linear_extrude(MK3_RETRACT_POCKET_Z1 - MK3_DECK_Z0 + 0.1)
        offset(delta = 0.20) raisingLowerProfile2D(r = 1.4);

        translate([TEST_TUCK_XY[0], TEST_TUCK_XY[1], MK3_DECK_Z0 - 1])
        linear_extrude(MK3_DECK_H + 2)
        intersection() {
            circle(d = 9.2 + 2 * tolPrecise, $fn = 32);
            square([10.5, 7.6 + 2 * tolPrecise], center = true);
        }

        // --- Embedded Test Feature C: Spiral Steel Wire Anti-Rotation Horseshoe Groove (+Y toward Dial) at [126.0, -115.0] ---
        translate([HANDLE_FRONT_BOLTS[2][0], HANDLE_FRONT_BOLTS[2][1], MK3_DECK_Z1 - 1.2])
        linear_extrude(1.6) {
            difference() {
                circle(r = 3.7, $fn = 28);
                circle(r = 1.9, $fn = 24);
                translate([-5, 0]) square([10, 5]);
            }
            translate([-3.7, -0.2]) square([1.8, 6.2], center = false);
            translate([ 1.9, -0.2]) square([1.8, 6.2], center = false);
        }
    }
}

// ============================================================================
// 2. PIECE 2: COMPACT DUAL-DOVETAIL FAIRING + FEEDER TEST COUPON (~8g PLA)
// ============================================================================
module mk3TestFairingFeederCoupon() {
    clr = tolSlide;
    cx  = FAIRING_DOVE_XS[1]; // 146.0mm (mated directly to Piece 1's right tenon!)

    difference() {
        union() {
            // (a) Exact 32mm slice of production Fairing Right Dovetail Tower + Compliant Snap Leaf!
            //     Spans X in [130, 162], Y in [-144.5, -121.0], Z in [5.0, 23.0]
            intersection() {
                mk3YarnCarrierFairing();
                translate([cx - 16.0, -144.5, FAIRING_APRON_Z0 - 1.0])
                cube([32.0, 25.0, 22.0]);
            }

            // (b) Forward Apron Extension (Y in [-163.5, -142.0], Z in [5.0, 10.5]) carrying
            //     EXACT production 45° Feeder Dovetail + Snap-Catch Window (shifted -8mm in Y)!
            translate([cx, -152.75, FAIRING_APRON_Z0])
            chamferBox(w = 32.0, d = 21.5, h = FAIRING_APRON_H, r = 2.5, cBot = elephantChamfer, cTop = 0.5);
        }

        // Exact production visibility window cutout (shifted X -> cx, Y -> +TEST_FEED_YOFF)
        translate([cx, -168.5 + TEST_FEED_YOFF, FAIRING_APRON_Z0 - 2])
        cylinder(h = 12, r = 18.0, $fn = 48);

        // Exact production 45° Feeder Dovetail receiver (Y = -158.5 .. -149.5, v2.9 exact parallel slope!)
        translate([cx, -141.5 + TEST_FEED_YOFF, FAIRING_APRON_Z0])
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

        // Open-top cantilever channel for Feeder Insert's rear snap-latch arm
        translate([cx, -136.5 + TEST_FEED_YOFF, FAIRING_APRON_Z0 + FAIRING_APRON_H - 1.8])
        chamferBox(w = 9.6, d = 11.5, h = 2.5, r = 1.0, cBot = 0, cTop = 0);

        // Snap-catch window behind the 3.2mm catch bridge where Feeder barb clicks down!
        translate([cx, -136.4 + TEST_FEED_YOFF, FAIRING_APRON_Z0 - 1.0])
        chamferBox(w = 9.6, d = 3.8, h = FAIRING_APRON_H + 2.5, r = 0.8, cBot = 0, cTop = 0);
    }
}

// ============================================================================
// 3. PIECE 3: MINI TEST YOKE (LINKS REAL STITCH CAM TO TEST DIAL [152, -24]!)
// ============================================================================
module mk3TestMiniYoke(shift = STITCH_STROKE) {
    dy     = shift - STITCH_STROKE;
    yokeZ0 = MK3_DECK_Z1 + 0.25; // 23.25mm
    yokeH  = 5.5;
    pinH   = 4.4;
    pinXY  = [TEST_DIAL_XY[0], TEST_DIAL_XY[1] - DIAL_R_MIN + dy]; // [152.0, -38.0 + dy]

    difference() {
        union() {
            translate([0, 0, yokeZ0])
            chamferExtrude(h = yokeH, cBot = elephantChamfer, cTop = 0.5)
            union() {
                hull() {
                    translate([STITCH_BOSS_R2[0], STITCH_BOSS_R2[1] + dy]) circle(d = 13.5, $fn = 28);
                    translate([STITCH_BOSS_R1[0], STITCH_BOSS_R1[1] + dy]) circle(d = 14.0, $fn = 28);
                }
                hull() {
                    translate([STITCH_BOSS_R1[0], STITCH_BOSS_R1[1] + dy]) circle(d = 14.0, $fn = 28);
                    translate(pinXY) circle(d = 13.0, $fn = 28);
                }
            }
            // M3-reinforced central drive pin engaging real Tension Dial spiral!
            translate([pinXY[0], pinXY[1], yokeZ0 + yokeH - 0.1])
            cylinder(h = pinH + 0.1, d1 = DIAL_PIN_D, d2 = DIAL_PIN_D - 0.3, $fn = 28);
        }

        // 2x M3x20 bores + captive DIN 934 M3 hex nut traps matching real Stitch Cam Right!
        for (b = [STITCH_BOSS_R1, STITCH_BOSS_R2]) {
            translate([b[0], b[1] + dy, yokeZ0 - 1])
            cylinder(h = yokeH + 2, d = M3_CLEAR, $fn = 24);
            translate([b[0], b[1] + dy, yokeZ0 + 1.5])
            m3RetentionPocket(style = nutStyle, depth = yokeH, rot = 0);
        }
        // M3 steel reinforcement bore inside drive pin
        translate([pinXY[0], pinXY[1], yokeZ0 - 0.5])
        cylinder(h = yokeH + pinH + 1.0, d = M3_TAP, $fn = 24);
    }
}

// ============================================================================
// 3B. RIGHT-END TEST SLICES OF REAR GUARD & FRONT GUARD (MATCHES 68mm COUPON!)
// ============================================================================
module mk3TestRearGuardSlice() {
    intersection() {
        mk3RearGuardCam();
        translate([TEST_X0, -70, 0]) cube([75, 40, 25]);
    }
}

module mk3TestFrontGuardSlice() {
    intersection() {
        mk3FrontGuardCam();
        translate([TEST_X0, -110, 0]) cube([50, 30, 25]);
    }
}

// ============================================================================
// 4. PRINT-READY & ASSEMBLED EXPORT ROUTING (ALL 14 PARTS ON ONE PLATE, Z0=0!)
// ============================================================================
if (partMode == "chassis_coupon") {
    // Print UPSIDE-DOWN (Z_world = 23.0 flat on build plate -> 0° dovetail & retract pocket!)
    translate([0, 0, MK3_DECK_Z1])
    rotate([180, 0, 0])
    translate([-(TEST_X0 + TEST_X1) / 2, CAM_PLATE_DEPTH / 2, 0])
    mk3TestChassisCoupon();
} else if (partMode == "fairing_coupon") {
    // Print UPRIGHT (Z_world = 5.0 flat on build plate -> ZERO supports!)
    translate([-FAIRING_DOVE_XS[1], 142.0, -FAIRING_APRON_Z0])
    mk3TestFairingFeederCoupon();
} else if (partMode == "mini_yoke") {
    // Print FLAT (Z_world = 23.25 on build plate, drive pin pointing UP -> ZERO supports!)
    translate([-142.0, 58.0, -(MK3_DECK_Z1 + 0.25)])
    mk3TestMiniYoke(STITCH_STROKE);
} else if (partMode == "all_print") {
    // COMPLETE 14-PART ALL-IN-ONE BUILD PLATE (~176 x 170mm, ~55g PLA, ZERO SUPPORTS!)
    // Includes 5 compact test coupons + ALL 9 real reusable production cams/levers/dial/feeder!

    // 1. Test Chassis Coupon (68mm right-end slice) -> X=[-85..-17], Y=[-58..74]
    translate([-51, 8, MK3_DECK_Z1])
    rotate([180, 0, 0])
    translate([-(TEST_X0 + TEST_X1) / 2, CAM_PLATE_DEPTH / 2, 0])
    mk3TestChassisCoupon();

    // 2. Fairing + Feeder Test Coupon -> X=[-11..21], Y=[18..61]
    translate([5, 34, -FAIRING_APRON_Z0])
    translate([-FAIRING_DOVE_XS[1], 142.0, 0])
    mk3TestFairingFeederCoupon();

    // 3. Mini Test Yoke -> X=[-10..17], Y=[-54..-1]
    translate([4, -27, -(MK3_DECK_Z1 + 0.25)])
    translate([-142.0, 58.0, 0])
    mk3TestMiniYoke(STITCH_STROKE);

    // 4. Right Rear Guard Test Slice (bolted @ [170,-50.25] + dowel @ [130,-48.5]) -> X=[-85..-22], Y=[-78..-64]
    translate([-54, -71, -MK3_CAM_Z0])
    translate([-145.0, 50.0, 0])
    mk3TestRearGuardSlice();

    // 5. Right Front Guard Test Slice (upside-down, bolted @ [140,-97.4]) -> X=[-14..26], Y=[-78..-61]
    translate([6, -70, MK3_CAM_Z1 + 5.4])
    rotate([180, 0, 0])
    translate([-134.0, 94.0, 0])
    mk3TestFrontGuardSlice();

    // 6. REAL Production Right Stitch Cam -> X=[27..76], Y=[36..64]
    translate([52, 50, -MK3_CAM_Z0])
    translate([-142.0, 74.0, 0])
    mk3StitchCam("right", STITCH_STROKE);

    // 7. REAL Production Tension Dial (1-10) -> X=[31..80], Y=[-18..31]
    translate([56, 6, MK3_DECK_Z1 + 5.95 + 10.2])
    rotate([180, 0, 0])
    translate([-DIAL_CX, -DIAL_CY, 0])
    mk3TensionDial(1);

    // 8. REAL Production TUCK Raising Lower Tip -> X=[30..52], Y=[-38..-24]
    translate([41, -31, -MK3_CAM_Z0])
    translate([-MK3_CX, 82.0, 0])
    mk3RaisingLowerTip(0);

    // 9. REAL Production TUCK Lift-Cam Lever ("T") -> X=[57..86], Y=[-41..-23]
    translate([67, -32, 0])
    mk3LiftCamLever("T", 1, 0);

    // 10. REAL Production Lift Cap -> X=[30..48], Y=[-54..-43]
    translate([39, -49, 0])
    mk3LiftCap();

    // 11. REAL Production Right Hold Flipper -> X=[56..77], Y=[-53..-44]
    translate([62, -49, -MK3_CAM_Z0])
    translate([-HOLD_PIVOT_R[0], -HOLD_PIVOT_R[1], 0])
    mk3HoldFlipper("right", 0);

    // 12. REAL Production Right Hold Thumb Lever -> X=[56..82], Y=[-68..-57]
    translate([64, -63, 5.6])
    rotate([180, 0, 0])
    translate([-HOLD_PIVOT_R[0], -HOLD_PIVOT_R[1], -(MK3_DECK_Z1 + 0.2)])
    mk3HoldLever("right", 0);

    // 13. REAL Production Magnet Shuttle (FIXED 1-piece!) -> X=[31..50], Y=[-77..-57]
    translate([40, -68, 0])
    rotate([-90, 0, 0])
    translate([-MAGNET_DOCK_X, 0, -15.0])
    mk3MagnetShuttle();

    // 14. REAL Production v2.5 Toroidal Yarn Feeder Insert -> X=[-4..17], Y=[67..92] (cleanly above FairingCoupon!)
    translate([6, 80, 10.5])
    rotate([180, 0, 0])
    translate([-MK3_CX, -YARN_DEPOSIT_Y, 0])
    mk3YarnFeederInsert();
} else if (partMode == "assembled") {
    // Showcase assembled test rig with REAL production small moving parts plugged in!
    color("#334155") mk3TestChassisCoupon();
    color("#64748b") mk3TestRearGuardSlice();
    color("#475569") mk3TestFrontGuardSlice();
    color("#ef4444") mk3MagnetShuttle();
    color("#f97316") mk3StitchCam("right", dialToShift(5));
    color("#14b8a6") mk3TestMiniYoke(dialToShift(5));
    translate([TEST_DIAL_XY[0] - DIAL_CX, 0, 0])
    color("#f59e0b") mk3TensionDial(5);
    // Real TUCK cam + lift lever + lift cap mounted in test retract pocket
    translate([TEST_TUCK_XY[0] - TUCK_POST_XY[0], TEST_TUCK_XY[1] - TUCK_POST_XY[1], 0])
    color("#1d4ed8") mk3RaisingLowerTip(0);
    translate([TEST_TUCK_XY[0], TEST_TUCK_XY[1], MK3_DECK_Z1])
    color("#1e40af") mk3LiftCamLever("T", 1, 0);
    translate([TEST_TUCK_XY[0], TEST_TUCK_XY[1], MK3_DECK_Z1 + 0.6])
    color("#60a5fa") mk3LiftCap();
    // Real Hold Flipper + Lever
    color("#a855f7") mk3HoldFlipper("right", HOLD_ANGLE_N);
    color("#9333ea") mk3HoldLever("right", HOLD_ANGLE_N);
    // Piece 2 Fairing/Feeder Coupon + REAL v2.5 Yarn Feeder Insert!
    color("#475569") mk3TestFairingFeederCoupon();
    translate([FAIRING_DOVE_XS[1] - MK3_CX, TEST_FEED_YOFF, 0])
    color("#fbbf24") mk3YarnFeederInsert();
}
