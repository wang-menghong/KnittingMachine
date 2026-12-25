/*
 * MkIII Complete Carriage Assembly & Clearance Verification (`carriageMk3Assembly.scad`)
 *
 * View modes (`viewMode`):
 *   - "full"             : Complete assembled MkIII carriage (all cams, dial, levers, fairing, handle, feeder, stripper)
 *   - "underside"        : Cambox underside view (W-Cambox + linear Stitch Cams + Hold/Slip/Tuck gates)
 *   - "exploded"         : Vertical exploded view showing Chassis, Modular Cams, Tension Yoke, Spiral Dial, Fairing & Handle
 *   - "on_bed"           : MkIII Carriage seated directly on 2x 25-needle beds (verifying rail, butt & comb clearances!)
 *   - "tension_system"   : Isolated Tension Yoke + Central Archimedean Spiral Dial + Left/Right Stitch Cams
 *   - "feeder_stripper"  : Isolated Yarn Carrier Fairing + Quick-Swap Yarn Feeder + Reinforced Stripper Plate
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../parts/carriageChassis.scad>;
use <../parts/carriageCams.scad>;
use <../parts/tensionDial.scad>;
use <../parts/yarnCarrierCover.scad>;
use <../parts/yarnFeeder.scad>;
use <../parts/stripperPlate.scad>;
use <../parts/needlebed.scad>;
use <../parts/backCover.scad>;
use <../parts/spongeBar.scad>;

viewMode    = "full";
dialSetting = 5;       // [1 (Tight) .. 10 (Loose)]
slipActive  = false;   // true = lifts Upper Raising Gate +13.5mm
tuckActive  = false;   // true = lifts Lower Raising Tip +13.5mm
holdMode    = "H";     // "H" (0 deg) or "N" (27 deg)
handleStyle = "rear";  // "rear" | "front_split" | "none"

module mk3CompleteCarriage(
    dialNum = 5,
    slipOn = false,
    tuckOn = false,
    holdPos = "H",
    explode = 0,
    includeFairing = true,
    hStyle = "rear",
    showWire = true
) {
    shift    = dialToShift(dialNum);
    slipLift = slipOn ? CAM_LIFT_STROKE : 0;
    tuckLift = tuckOn ? CAM_LIFT_STROKE : 0;
    holdAng  = (holdPos == "N") ? HOLD_ANGLE_N : 0;

    // 1. Main Reinforced 8mm Chassis + Rear DIGITEN Magnet Shuttle + Twin Front Dovetails
    color("#334155") mk3CarriageChassis();
    translate([0, explode * 0.5, 0])
    color("#ef4444") mk3MagnetShuttle();

    // 2. Fixed Modular Cams (Rear Guard & Front Guard)
    translate([0, 0, -explode * 0.9]) {
        color("#64748b") mk3RearGuardCam();
        color("#475569") mk3FrontGuardCam();
    }

    // 3. Left & Right Linear-Sliding Stitch Cams
    translate([0, 0, -explode * 1.4]) {
        color("#f97316") mk3StitchCam("left", shift);
        color("#f97316") mk3StitchCam("right", shift);
    }

    // 4. Split Center Raising Cam (Upper SLIP Gate & Lower TUCK Tip) + Top 90-deg Lift Levers & Caps
    translate([0, 0, -explode * 1.1]) {
        color("#3b82f6") mk3RaisingUpperGate(slipLift);
        color("#1d4ed8") mk3RaisingLowerTip(tuckLift);
    }
    translate([0, 0, explode * 0.8]) {
        translate([SLIP_POST_XY[0], SLIP_POST_XY[1], MK3_DECK_Z1])
        color("#2563eb") mk3LiftCamLever("S", -1, slipOn ? -90 : 0);

        translate([SLIP_POST_XY[0], SLIP_POST_XY[1], MK3_DECK_Z1 + 0.6 + slipLift])
        color("#93c5fd") mk3LiftCap();

        translate([TUCK_POST_XY[0], TUCK_POST_XY[1], MK3_DECK_Z1])
        color("#1e40af") mk3LiftCamLever("T", 1, tuckOn ? -90 : 0);

        translate([TUCK_POST_XY[0], TUCK_POST_XY[1], MK3_DECK_Z1 + 0.6 + tuckLift])
        color("#60a5fa") mk3LiftCap();
    }

    // 5. Left & Right Hold (N / H) Flippers & Top Thumb Levers
    translate([0, 0, -explode * 0.9]) {
        color("#a855f7") mk3HoldFlipper("left", holdAng);
        color("#a855f7") mk3HoldFlipper("right", holdAng);
    }
    translate([0, 0, explode * 0.6]) {
        color("#9333ea") mk3HoldLever("left", holdAng);
        color("#9333ea") mk3HoldLever("right", holdAng);
    }

    // 6. Synchronized U-Shaped Tension Yoke & Central Archimedean-Spiral Dial
    translate([0, 0, explode * 0.7])
    color("#14b8a6") mk3TensionYoke(shift);

    translate([0, 0, explode * 1.5])
    color("#f59e0b") mk3TensionDial(dialNum);

    // 7A. Front-Center Spiral Steel Wire Yarn Guide (mounted directly on Chassis crest!)
    if (showWire) {
        translate([0, 0, explode * 0.5])
        mk3PreviewSpiralWireGuide();
    }

    // 7B. Dual-Choice Ergonomic Handle (Rear Over-Dial Bridge OR Front Split Twin-Wings)
    if (hStyle == "rear") {
        translate([0, 0, explode * 1.8])
        color("#0ea5e9") mk3CarriageHandleRear();
    } else if (hStyle == "front_split") {
        translate([0, 0, explode * 1.6])
        color("#0ea5e9") mk3CarriageHandleFrontSplit();
    }

    // 7C. Hardware-Free Twin-Dovetail Fairing + Snap-Lock Feeder Insert + Replaceable Stripper Plates
    if (includeFairing) {
        // Fairing slides straight DOWN off Chassis dovetails in exploded view!
        translate([0, 0, -explode * 0.7])
        color("#475569") mk3YarnCarrierFairing();

        translate([0, -explode * 0.9, -explode * 0.7])
        color("#fbbf24") mk3YarnFeederInsert();

        translate([0, -explode * 0.3, -explode * 1.4]) {
            color("#0284c7") mk3StripperHalf("left");
            color("#0284c7") mk3StripperHalf("right");
        }
    }
}

if (viewMode == "full") {
    mk3CompleteCarriage(dialSetting, slipActive, tuckActive, holdMode, 0, true, handleStyle, true);
} else if (viewMode == "full_front_split") {
    mk3CompleteCarriage(dialSetting, slipActive, tuckActive, holdMode, 0, true, "front_split", true);
} else if (viewMode == "underside") {
    mk3CompleteCarriage(dialSetting, slipActive, tuckActive, holdMode, 0, true, "none", false);
} else if (viewMode == "dovetail_exploded") {
    // Dedicated view showing zero-hardware Twin Dovetails + Snap-Latch Feeder Insert!
    color("#334155") mk3CarriageChassis();
    mk3PreviewSpiralWireGuide();
    translate([0, 0, -24]) color("#475569") mk3YarnCarrierFairing();
    translate([0, -22, -24]) color("#fbbf24") mk3YarnFeederInsert();
    translate([0, -4, -38]) {
        color("#0284c7") mk3StripperHalf("left");
        color("#0284c7") mk3StripperHalf("right");
    }
} else if (viewMode == "exploded") {
    mk3CompleteCarriage(dialSetting, false, false, "N", 24, true, handleStyle, true);
} else if (viewMode == "tension_system") {
    shift = dialToShift(dialSetting);
    color("#f97316") mk3StitchCam("left", shift);
    color("#f97316") mk3StitchCam("right", shift);
    color("#14b8a6") mk3TensionYoke(shift);
    color("#f59e0b") mk3TensionDial(dialSetting);
} else if (viewMode == "feeder_stripper") {
    color("#475569") mk3YarnCarrierFairing();
    color("#fbbf24") mk3YarnFeederInsert();
    color("#0284c7") mk3StripperHalf("left");
    color("#0284c7") mk3StripperHalf("right");
} else if (viewMode == "on_bed") {
    bw = numNeedles * gauge; // 112.5mm
    translate([-22, 0, 0]) {
        color("#cbd5e1") import("../../STL/needlebed_std.stl", convexity = 6);
        color("#94a3b8") import("../../STL/mk3_phase1/backCover_std_m3.stl", convexity = 4);
        color("#64748b") import("../../STL/mk3_phase1/spongeBar_std_m3.stl", convexity = 4);
        translate([bw, 0, 0]) {
            color("#e2e8f0") import("../../STL/mk3_phase1/needlebed_mk3_bowtie.stl", convexity = 6);
            color("#94a3b8") import("../../STL/mk3_phase1/backCover_std_m3.stl", convexity = 4);
            color("#64748b") import("../../STL/mk3_phase1/spongeBar_std_m3.stl", convexity = 4);
        }
    }
    mk3CompleteCarriage(dialSetting, slipActive, tuckActive, holdMode, 0, true, handleStyle, true);
}
