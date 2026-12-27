/*
 * MkIII v3.1 Minimal Functional Carriage Debug Test Kit (`carriageTestKit.scad`)
 *
 * Ultra-compact (~52g PLA, zero-support A1-Mini compatible plate!) functional verification kit
 * for MkIII v3.1 BEFORE printing the full Carriage Chassis & Fairing:
 *
 *   1. Piece 1 (`mk3TestChassisCoupon`, 74x121mm right-end slice of v3.1 Monolithic Chassis):
 *      - Real Front & Rear Guide Rail Channels (+0.25mm PTFE tape relief) + Flared Seam Lead-In
 *      - Real Continuous Monolithic Front Guard + Rear Guard
 *      - Real Double-Female Bowtie Right Half-Socket ([146,-121]) + Front Rail-Ceiling M3 Lift-Lock Nut Trap ([146,-109])
 *      - Real C02 Right Stitch Cam Y-Slots + Live 1-10 Dial Pivot (exposed rail-ceiling M3 nut trap + 3-pt XY detent!)
 *      - Real M06 True Vertical XY-Dovetail Magnet Dock + M3 Keeper Bore
 *      - Real D1@0.06 Quick-Swap Plug L Socket carved at [124.0, -78.5] for snap-in test!
 *   2. Piece 2 (`mk3TestFairingFeederCoupon`, 54x42mm dual-feature block):
 *      - Right Half (X=146): exact slice of production Solid Double-Female Bowtie Fairing Tower!
 *      - Left Half (X=120): exact shifted slice of production B04 6-Axis Captive Feeder Tunnel (locked by Chassis wall!)
 *   3. Piece 3 (`mk3TestMiniYoke`): Links real Right Stitch Cam to Test Dial [152, -24]
 *   4. PLUS 6 REAL REUSABLE v3.1 PRODUCTION PARTS on the same plate:
 *      - Right Stitch Cam, v3.1 Tension Dial, Plug L (side-printed D1), Right Front Handle-Pin (Bowtie Lock!),
 *        M06 Magnet Shuttle, and B04 6-Axis Captive Single Yarn Feeder!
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

TEST_X0          = 108.0;            // 74mm right-end slice (X = 108 .. 182)
TEST_X1          = CAM_PLATE_WIDTH;  // 182.0mm
TEST_DIAL_XY     = [152.0, DIAL_CY]; // [152.0, -24.0] over solid rear rail beam
TEST_CART_L_XY   = [124.0, CART_L_CY]; // [124.0, -78.5] clears Stitch Boss R2 (143,-77.5) & left edge (108)!
TEST_FEEDER_X    = 120.0;            // Exact shifted production Feeder tunnel X (clears Bowtie Tower X=146!)
FAIRING_APRON_Z0 = 5.0;
HANDLE_FRONT_TOP_Z = 45.0;

// ============================================================================
// 1. PIECE 1: 74x121mm FUNCTIONAL v3.1 CARRIAGE CHASSIS TEST COUPON
// ============================================================================
module mk3TestChassisCoupon() {
    difference() {
        intersection() {
            mk3CarriageChassis();
            translate([TEST_X0, -126.0, -2.0])
            cube([TEST_X1 - TEST_X0 + 2.0, 130.0, 30.0]);
        }

        // --- Test Feature A: Live Dial Pivot at [152, -24] (Exposed Rail-Ceiling Nut Trap + 3-pt XY Detent!) ---
        translate([TEST_DIAL_XY[0], TEST_DIAL_XY[1], 7.8])
        cylinder(h = MK3_DECK_Z1 - 7.8 + 1.0, d = M3_CLEAR, $fn = 28);
        translate([TEST_DIAL_XY[0], TEST_DIAL_XY[1], 8.4])
        m3RetentionPocket(style = nutStyle, depth = 3.8, rot = 30);

        translate([TEST_DIAL_XY[0], TEST_DIAL_XY[1], MK3_DECK_Z1 - DIAL_WELL_DEPTH])
        linear_extrude(DIAL_WELL_DEPTH + 0.5)
        difference() {
            circle(d = 23.6, $fn = 64);
            for (k = [0 : 2]) {
                rotate([0, 0, k * 120.0])
                union() {
                    hull() {
                        rotate([0, 0, -74.0]) translate([12.2, 0]) circle(d = 2.4, $fn = 16);
                        rotate([0, 0, -74.0]) translate([9.50, 0]) circle(d = 1.6, $fn = 16);
                    }
                    for (i = [0 : 15]) {
                        a0 = -74.0 + 69.0 * i / 16.0;
                        a1 = -74.0 + 69.0 * (i + 1) / 16.0;
                        hull() {
                            rotate([0, 0, a0]) translate([9.50, 0]) circle(d = 1.35, $fn = 14);
                            rotate([0, 0, a1]) translate([9.50, 0]) circle(d = 1.35, $fn = 14);
                        }
                    }
                    hull() {
                        rotate([0, 0, -5.0]) translate([9.50, 0]) circle(d = 1.35, $fn = 14);
                        translate([6.65, 0]) circle(r = 0.58, $fn = 18);
                    }
                }
            }
        }

        translate([TEST_DIAL_XY[0], TEST_DIAL_XY[1] - DIAL_OD / 2 - 2.0, MK3_DECK_Z1 - 0.7])
        linear_extrude(1.0)
        polygon([[-2.2, -2.4], [2.2, -2.4], [0, 1.6]]);

        // --- Test Feature B: Live D1@0.06 Quick-Swap Plug L Socket at [124.0, -78.5] ---
        _d1SocketCutout(
            TEST_CART_L_XY[0], TEST_CART_L_XY[1],
            CART_L_STEM_W, CART_L_STEM_D,
            CART_L_COLLAR_W, CART_L_COLLAR_D, CART_L_COLLAR_H,
            cr = 1.0
        );
    }
}

// ============================================================================
// 2. PIECE 2: COMPACT v3.1 SOLID DOUBLE-FEMALE BOWTIE + B04 CAPTIVE FEEDER COUPON
// ============================================================================
// Combines exact production Right Bowtie Tower (X=146) + exact shifted production Center
// B04 6-Axis Captive Feeder Tunnel (X=120) with ZERO feature overlap!
module mk3TestFairingFeederCoupon() {
    dxBow = FAIRING_DOVE_XS[1]; // 146.0mm
    union() {
        // (a) Exact Right Solid Double-Female Bowtie Tower (X = 131.5 .. 161.5, Y = -149 .. -121)
        intersection() {
            mk3YarnCarrierFairing();
            translate([131.5, -149.0, FAIRING_APRON_Z0 - 1.0])
            cube([30.0, 29.0, 22.0]);
        }

        // (b) Exact shifted Production B04 6-Axis Captive Feeder Tunnel (X = 106.0 .. 134.0, Y = -160 .. -121)
        translate([TEST_FEEDER_X - MK3_CX, 0, 0])
        intersection() {
            mk3YarnCarrierFairing();
            translate([MK3_CX - 14.0, -160.0, FAIRING_APRON_Z0 - 1.0])
            cube([28.0, 40.0, 12.0]);
        }
    }
}

// ============================================================================
// 3. PIECE 3: MINI TEST YOKE (C02 ZERO-TAPER PIN LINKING RIGHT STITCH CAM -> TEST DIAL!)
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
            translate([pinXY[0], pinXY[1], yokeZ0 + yokeH - 0.1]) {
                cylinder(h = pinH - 0.3, d = DIAL_PIN_D, $fn = 32);
                translate([0, 0, pinH - 0.4])
                cylinder(h = 0.5, d1 = DIAL_PIN_D, d2 = DIAL_PIN_D - 0.6, $fn = 32);
            }
        }

        for (b = [STITCH_BOSS_R1, STITCH_BOSS_R2]) {
            translate([b[0], b[1] + dy, yokeZ0 - 1])
            cylinder(h = yokeH + 2, d = M3_CLEAR, $fn = 24);
            translate([b[0], b[1] + dy, yokeZ0 + 1.5])
            m3RetentionPocket(style = nutStyle, depth = yokeH, rot = 0);
        }
        translate([pinXY[0], pinXY[1], yokeZ0 - 0.5])
        cylinder(h = yokeH + pinH + 1.0, d = M3_TAP, $fn = 24);
    }
}

// ============================================================================
// 4. PRINT-READY & ASSEMBLED EXPORT ROUTING (9 STREAMLINED v3.1 PARTS, Z0=0!)
// ============================================================================
if (partMode == "chassis_coupon") {
    translate([0, 0, MK3_DECK_Z1])
    rotate([180, 0, 0])
    translate([-(TEST_X0 + TEST_X1) / 2, CAM_PLATE_DEPTH / 2, 0])
    mk3TestChassisCoupon();
} else if (partMode == "fairing_coupon") {
    translate([-134.0, 140.0, -FAIRING_APRON_Z0])
    mk3TestFairingFeederCoupon();
} else if (partMode == "mini_yoke") {
    translate([-148.0, 58.0, -(MK3_DECK_Z1 + 0.25)])
    mk3TestMiniYoke(STITCH_STROKE);
} else if (partMode == "all_print") {
    // Compact ~174 x 172mm A1-Mini + P1S compatible 9-part v3.1 functional debug plate (>= 6mm gaps!)

    // 1. Test Chassis Coupon (74 x 121mm) -> X=[-86..-12], Y=[-36..+85]
    translate([-49, 24.5, MK3_DECK_Z1])
    rotate([180, 0, 0])
    translate([-(TEST_X0 + TEST_X1) / 2, CAM_PLATE_DEPTH / 2, 0])
    mk3TestChassisCoupon();

    // 2. Solid Double-Female Bowtie + B04 Feeder Coupon (56 x 39mm) -> X=[-4..+52], Y=[+46..+85]
    translate([24, 65.5, -FAIRING_APRON_Z0])
    translate([-134.0, 140.5, 0])
    mk3TestFairingFeederCoupon();

    // 3. Mini Test Yoke (24 x 53mm) -> X=[-4..+20], Y=[-18..+35]
    translate([8, 8.5, -(MK3_DECK_Z1 + 0.25)])
    translate([-148.0, 58.0, 0])
    mk3TestMiniYoke(STITCH_STROKE);

    // 4. REAL Production Right Stitch Cam (51 x 28mm) -> X=[+30..+81], Y=[+12..+40]
    translate([55.5, 26, -MK3_CAM_Z0])
    translate([-146.0, 73.0, 0])
    mk3StitchCam("right", STITCH_STROKE);

    // 5. REAL Production v3.1 Rib-Aligned Tension Dial (50 x 50mm) -> X=[+30..+80], Y=[-45..+5]
    translate([55, -20, MK3_DECK_Z1 + 5.95 + 10.2])
    rotate([180, 0, 0])
    translate([-DIAL_CX, -DIAL_CY, 0])
    mk3TensionDial(1);

    // 6. REAL Production D1 Side-Printed Plug S (Slip, 31 x 27mm, R2.4 rounded tip!) -> X=[+52..+83], Y=[-84..-57]
    translate([67.5, -70, 0])
    _plugSPrintOrient() mk3RaisingPlugS();

    // 7. REAL Production Right Front Handle-Pin (44 x 26mm, upside-down!) -> X=[-4..+40], Y=[-82..-56]
    translate([18, -69, HANDLE_FRONT_TOP_Z])
    rotate([180, 0, 0])
    translate([-FAIRING_DOVE_XS[1], -BOWTIE_SEAM_Y, 0])
    mk3CarriageHandleFrontSplitSide("right");

    // 8. REAL Production M06 True XY-Dovetail Magnet Shuttle (21 x 20mm) -> X=[-34..-13], Y=[-78..-58]
    translate([-23.5, -68, MAGNET_DOVE_D])
    rotate([90, 0, 0])
    translate([-MAGNET_DOCK_X, 0, -(MAGNET_Z0 + (MAGNET_Z1 - MAGNET_Z0) / 2)])
    mk3MagnetShuttle();

    // 9. REAL Production v3.1 B04 Captive Single Yarn Feeder (rotated 90° -> 41 x 23mm) -> X=[-84..-43], Y=[-78..-55]
    translate([-74, -67, 10.5])
    rotate([180, 0, 90])
    translate([-MK3_CX, -YARN_DEPOSIT_Y, 0])
    mk3YarnFeederInsert();
} else if (partMode == "assembled") {
    color("#334155") mk3TestChassisCoupon();
    color("#ef4444") mk3MagnetShuttle();
    color("#f97316") mk3StitchCam("right", dialToShift(5));
    color("#14b8a6") mk3TestMiniYoke(dialToShift(5));
    translate([TEST_DIAL_XY[0] - DIAL_CX, 0, 0])
    color("#f59e0b") mk3TensionDial(5);
    translate([TEST_CART_L_XY[0] - MK3_CX, 0, 0])
    color("#ec4899") mk3RaisingPlugS();
    color("#475569") mk3TestFairingFeederCoupon();
    color("#0ea5e9") mk3CarriageHandleFrontSplitSide("right");
    translate([TEST_FEEDER_X - MK3_CX, 0, 0])
    color("#fbbf24") mk3YarnFeederInsert();
}
