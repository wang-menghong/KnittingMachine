/*
 * MkIII v3.1 Complete Streamlined Carriage Assembly & Diagnostic Verification (`carriageMk3Assembly.scad`)
 *
 * View modes (`viewMode`):
 *   - "full"             : Complete assembled MkIII v3.1 carriage (default: Front Split Handle-Pins!)
 *   - "full_rear_handle" : Full v3.1 assembly with Rear Over-Dial Bridge Handle + Flush Bowtie Lock Caps
 *   - "full_front_split" : Full v3.1 assembly with Front Split Integral Bowtie Handle-Pins
 *   - "underside"        : Cambox underside view (Continuous Front Guard + Rear Guard + L/R Stitch Cams + U+L Plugs)
 *   - "exploded"         : Vertical exploded view showing all v3.1 streamlined modules
 *   - "dovetail_exploded": Double-Female Bowtie Chassis <-> Fairing + Handle-Pins + B04 Feeder exploded view
 *   - "tension_system"   : Isolated Tension Yoke + Rib-Aligned Spiral Dial + Left/Right Stitch Cams
 *   - "feeder_stripper"  : Isolated Fairing + Captive Single/Dual Yarn Feeder + Reinforced Stripper Plates
 *   - "bowtie_cutaway"   : Diagnostic YZ cross-section right through X = 36mm Bowtie Handle-Pin + Front Rail M3 nut trap!
 *   - "dial_cutaway"     : Diagnostic YZ cross-section through Dial rail-ceiling M3 nut trap + XY spring detent well
 *   - "feeder_cutaway"   : Diagnostic YZ cross-section through 6-axis captive Yarn Feeder inside Fairing + Chassis wall
 *   - "on_bed"           : MkIII v3.1 Carriage seated directly on 3x 20-needle beds
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../parts/carriageChassis.scad>;
use <../parts/carriageCams.scad>;
use <../parts/tensionDial.scad>;
use <../parts/yarnCarrierCover.scad>;
use <../parts/yarnFeeder.scad>;
use <../parts/stripperPlate.scad>;

viewMode      = "full";
dialSetting   = 5;             // [1 (Tight) .. 10 (Loose)]
cartridgeMode = "K";           // "K" (U+L Plain Knit) | "T" (U only Tuck) | "S" (L only Slip)
feederMode    = "single";      // "single" | "dual"
handleStyle   = "front_split"; // "front_split" (Handle-Pins!) | "rear" (Rear Arch + Bowtie Caps) | "none"

module mk3ActiveRaisingPlugs(mode = "K", explode = 0) {
    if (mode == "K" || mode == "T") {
        translate([0, 0, -explode * 0.65])
        color("#3b82f6") mk3RaisingPlugT();
    }
    if (mode == "K" || mode == "S") {
        translate([0, 0, -explode * 0.95])
        color("#ec4899") mk3RaisingPlugS();
    }
}

module mk3ActiveFeeder(mode = "single") {
    if (mode == "dual") {
        color("#f43f5e") mk3YarnFeederDualColor();
    } else {
        color("#fbbf24") mk3YarnFeederInsert();
    }
}

module mk3CompleteCarriage(
    dialNum        = 5,
    cartMode       = "K",
    fMode          = "single",
    explode        = 0,
    includeFairing = true,
    hStyle         = "front_split",
    showWire       = true
) {
    shift = dialToShift(dialNum);

    // 1. Monolithic Reinforced v3.1 Chassis (Continuous Front Guard + Dual U/L Sockets + Double-Female Bowtie!)
    color("#334155") mk3CarriageChassis();

    // 2. True Vertical XY-Dovetail Magnet Shuttle (M06, drops straight down into rear dock!)
    translate([0, 0, explode * 0.7])
    color("#ef4444") mk3MagnetShuttle();

    // 3. Left & Right C02 Linear-Sliding Stitch Cams
    translate([0, 0, -explode * 1.1]) {
        color("#f97316") mk3StitchCam("left", shift);
        color("#f97316") mk3StitchCam("right", shift);
    }

    // 4. Seamless Two-Plug D1 Raising System (Plug U Rear Arch + Plug L Front Small Triangle!)
    mk3ActiveRaisingPlugs(cartMode, explode);

    // 5. Synchronized C02 Tension Yoke & Rib-Aligned 15-Notch Archimedean-Spiral Dial
    translate([0, 0, explode * 0.65])
    color("#14b8a6") mk3TensionYoke(shift);

    translate([0, 0, explode * 1.35])
    color("#f59e0b") mk3TensionDial(dialNum);

    // 6. Front-Center Spiral Steel Wire Yarn Guide
    if (showWire) {
        translate([0, 0, explode * 0.45])
        mk3PreviewSpiralWireGuide();
    }

    // 7. Handle & Bowtie Lock Choice:
    //    - "front_split" (Recommended): Front Split Handles ARE the vertical Bowtie Locking Pins!
    //    - "rear": Rear Over-Dial Bridge Handle + low-profile Flush Bowtie Lock Caps!
    if (hStyle == "front_split") {
        translate([0, 0, explode * 1.45])
        color("#0ea5e9") mk3CarriageHandleFrontSplit();
    } else if (hStyle == "rear") {
        translate([0, 0, explode * 1.80])
        color("#0ea5e9") mk3CarriageHandleRear();
        if (includeFairing) {
            translate([0, 0, explode * 1.15])
            color("#38bdf8") mk3BowtieLockCaps();
        }
    }

    // 8. Solid Double-Female Bowtie Fairing + B04 6-Axis Captive Rear-Loading Feeder + Replaceable Strippers
    if (includeFairing) {
        // Fairing slides straight forward/back into flush seam at Y = -121.0, locked from above by Bowtie Pins!
        translate([0, -explode * 0.55, 0])
        color("#475569") mk3YarnCarrierFairing();

        // Feeder loads from the REAR (+Y) into Fairing's captive tunnel BEFORE mating Fairing to Chassis!
        translate([0, -explode * 0.10, -explode * 0.55])
        mk3ActiveFeeder(fMode);

        translate([0, -explode * 0.65, -explode * 1.15]) {
            color("#0284c7") mk3StripperHalf("left");
            color("#0284c7") mk3StripperHalf("right");
        }
    }
}

if (viewMode == "full") {
    mk3CompleteCarriage(dialSetting, cartridgeMode, feederMode, 0, true, handleStyle, true);
} else if (viewMode == "full_front_split") {
    mk3CompleteCarriage(dialSetting, cartridgeMode, feederMode, 0, true, "front_split", true);
} else if (viewMode == "full_rear_handle") {
    mk3CompleteCarriage(dialSetting, cartridgeMode, feederMode, 0, true, "rear", true);
} else if (viewMode == "underside") {
    mk3CompleteCarriage(dialSetting, cartridgeMode, feederMode, 0, true, "front_split", false);
} else if (viewMode == "dovetail_exploded") {
    color("#334155") mk3CarriageChassis();
    mk3PreviewSpiralWireGuide();
    translate([0, -18, 0]) color("#475569") mk3YarnCarrierFairing();
    translate([0,   0, 0]) mk3ActiveFeeder(feederMode);
    translate([0,   0, 26]) color("#0ea5e9") mk3CarriageHandleFrontSplit();
    translate([0, -22, -18]) {
        color("#0284c7") mk3StripperHalf("left");
        color("#0284c7") mk3StripperHalf("right");
    }
} else if (viewMode == "exploded") {
    mk3CompleteCarriage(dialSetting, cartridgeMode, feederMode, 22, true, handleStyle, true);
} else if (viewMode == "tension_system") {
    shift = dialToShift(dialSetting);
    color("#f97316") mk3StitchCam("left", shift);
    color("#f97316") mk3StitchCam("right", shift);
    color("#14b8a6") mk3TensionYoke(shift);
    color("#f59e0b") mk3TensionDial(dialSetting);
} else if (viewMode == "feeder_stripper") {
    color("#475569") mk3YarnCarrierFairing();
    mk3ActiveFeeder(feederMode);
    color("#0284c7") mk3StripperHalf("left");
    color("#0284c7") mk3StripperHalf("right");
} else if (viewMode == "bowtie_cutaway") {
    // YZ Cutaway right through X = 36.0mm: exposes Double-Female Bowtie Pin + Front Rail-Ceiling M3 Nut Trap!
    difference() {
        union() {
            color("#334155") mk3CarriageChassis();
            color("#475569") mk3YarnCarrierFairing();
            color("#0ea5e9") mk3CarriageHandleFrontSplit();
        }
        translate([-50, -200, -10]) cube([FAIRING_DOVE_XS[0] + 50, 220, 80]);
    }
} else if (viewMode == "dial_cutaway") {
    shift = dialToShift(dialSetting);
    difference() {
        union() {
            color("#334155") mk3CarriageChassis();
            color("#14b8a6") mk3TensionYoke(shift);
            color("#f59e0b") mk3TensionDial(dialSetting);
        }
        translate([-50, -160, -10]) cube([DIAL_CX + 50, 200, 80]);
    }
} else if (viewMode == "feeder_cutaway") {
    difference() {
        union() {
            color("#334155") mk3CarriageChassis();
            color("#475569") mk3YarnCarrierFairing();
            mk3ActiveFeeder(feederMode);
        }
        translate([-50, -200, -10]) cube([MK3_CX + 50, 220, 80]);
    }
} else if (viewMode == "on_bed") {
    bw = numNeedles * gauge; // 90.0mm (20N)
    translate([-15, 0, 0]) {
        for (i = [0 : 2]) {
            translate([i * bw, 0, 0]) {
                color("#e2e8f0") import("../../STL/needle_bed/needlebed_mk3_bowtie.stl", convexity = 6);
                color("#94a3b8") import("../../STL/needle_bed/backCover_std_m3.stl", convexity = 4);
                color("#64748b") import("../../STL/needle_bed/spongeBar_std_m3.stl", convexity = 4);
            }
        }
    }
    mk3CompleteCarriage(dialSetting, cartridgeMode, feederMode, 0, true, handleStyle, true);
}
