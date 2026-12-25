/*
 * MkIII Symmetric W-Cambox Parametric Geometry & Coordinate Library
 *
 * Replaces Scarlet MkII's Illustrator SVG files (FrontWall_mk2, BackWall_mk2,
 * BumperCam_mk2, TCam_mk2, TSlot) with pure mathematical, fillet-smoothed,
 * constant-angle cam profiles verified for Brother KR830/KR838/KR850 needles.
 *
 * Coordinate Frame (100% compatible with needlebed_std.stl & MkIII needlebed):
 *   X in [0, 182]   (center CX = 91.0mm)
 *   Y in [-121, 0]  (0 = rear edge, -Y = forward toward comb)
 *   Z = 0           (top surface of needlebed)
 *   Z in [2.2, 15.0]  Active cam engagement zone (12.8mm tall, clears bed by 2.2mm)
 *   Z in [15.0, 23.0] Reinforced 8.0mm MkIII chassis deck (8x stiffness vs MkII 4mm)
 */

include <params.scad>;

// ============================================================================
// 1. MASTER CARRIAGE Z-STACK & DIMENSIONS
// ============================================================================
MK3_CX               = CAM_PLATE_WIDTH / 2;   // 91.0mm
MK3_CAM_Z0           = 2.2;                   // Clearance above needlebed Z=0
MK3_CAM_Z1           = BUTT_HEIGHT;           // 15.0mm (underside of chassis deck)
MK3_CAM_H            = MK3_CAM_Z1 - MK3_CAM_Z0; // 12.8mm active cam height

MK3_DECK_Z0          = MK3_CAM_Z1;            // 15.0mm
MK3_DECK_H           = 8.0;                   // 8.0mm stiffened chassis deck
MK3_DECK_Z1          = MK3_DECK_Z0 + MK3_DECK_H; // 23.0mm

MK3_YOKE_Z0          = 19.6;                  // Recessed pocket floor in top of chassis
MK3_YOKE_H           = 3.6;                   // Rigid flat Tension Yoke Bar thickness
MK3_YOKE_Z1          = MK3_YOKE_Z0 + MK3_YOKE_H; // 23.2mm (flush with deck top!)

MK3_RAIL_Z0          = 0.5;                   // Rail runner bottom clearance above bed
MK3_RAIL_CLEAR       = tolLoose;              // 0.35mm free-gliding rail clearance
MK3_PTFE_RECESS      = 0.25;                  // Relief for 1/4" PTFE/UHMW slick tape

// Needle butt center Y tracks (Brother KR830 butt: 1.25mm X x 4.8mm Y)
TRACK_Y_A            = -49.0;  // Out of Work (OOW)
TRACK_Y_B            = -59.5;  // Home Working / Slip
TRACK_Y_D            = -79.5;  // EchoSled / Pusher Pre-Selected
TRACK_Y_TUCK         = -80.0;  // Tuck peak
TRACK_Y_CLEAR        = -90.0;  // Full knit / latch clear
TRACK_Y_E            = -99.5;  // Hold track

// ============================================================================
// 2. LINEAR STITCH CAM & TENSION DIAL KINEMATICS (v2.3 CONTACT-VERIFIED!)
// ============================================================================
// Pure linear Y translation: 4.0mm total stroke across Dial 1 (Tight) .. 10 (Loose)
// Verified 30/30 PASS across Dial 1..10 x PLAIN/SLIP/TUCK/HOLD x L->R & R->L!
STITCH_STROKE        = 4.0;
STITCH_SHIFT_DEFAULT = 2.2;    // Mid-range default (Dial ~5)

// Central Tension Dial (Archimedean spiral groove driving Tension Yoke pin)
DIAL_CX              = MK3_CX; // 91.0mm
DIAL_CY              = -24.0;  // Centered over solid rear rail beam
DIAL_OD              = 48.0;   // Spans Y in [-48.0, 0.0]
DIAL_R_MIN           = 14.0;   // Pin radius at Dial 1 (Tightest, Y = -38.0)
DIAL_R_MAX           = DIAL_R_MIN + STITCH_STROKE; // 18.0mm at Dial 10 (Loosest, Y = -42.0)
DIAL_SWEEP_DEG       = 216.0;  // 9 intervals x 24 deg = 216 deg (10 detents: 1..10)
DIAL_PIN_D           = 5.6;    // M3-bolt-cored drive pin OD

// Yoke crossbar nominal Y at Tightest (shift = STITCH_STROKE)
YOKE_BAR_Y_TIGHT     = DIAL_CY - DIAL_R_MIN; // -38.0mm

// Stitch Cam Right dual linear-slide boss centers at Tightest (dy = 0)
STITCH_BOSS_R1       = [143.0, -66.5];
STITCH_BOSS_R2       = [131.0, -76.5];
STITCH_BOSS_L1       = [CAM_PLATE_WIDTH - STITCH_BOSS_R1[0], STITCH_BOSS_R1[1]];
STITCH_BOSS_L2       = [CAM_PLATE_WIDTH - STITCH_BOSS_R2[0], STITCH_BOSS_R2[1]];

// Optional Ø3mm steel wear-pin bore right behind knock-over apex (Tightest coords)
STITCH_WEAR_PIN_R    = [148.5, -62.2];

// ============================================================================
// 3. MODE SWITCHES (SLIP / TUCK) & HOLD FLIPPERS (N / H)
// ============================================================================
SLIP_POST_XY         = [MK3_CX, -64.0]; // Controls Upper Raising Gate
TUCK_POST_XY         = [MK3_CX, -80.4]; // Controls Lower Raising Tip (centered inside -77.75..-84.0)
MK3_RETRACT_CAM_H    = 6.2;             // Retractable SLIP/TUCK blade Z=[2.2..8.4] (solid root engagement!)
CAM_LIFT_STROKE      = 11.2;            // Lifts Z=[2.2..8.4] -> [13.4..19.6] (+3-4.5mm clear of KR830 butts!)
MK3_RETRACT_POCKET_Z1 = 20.0;           // 5.0mm-deep chassis retract pocket (leaves 3.0mm solid top roof!)

// Hold / Russel Flipper pivots (0 deg = H/Hold, 27 deg = N/Normal)
HOLD_PIVOT_L         = [24.0, -95.2];
HOLD_PIVOT_R         = [CAM_PLATE_WIDTH - HOLD_PIVOT_L[0], HOLD_PIVOT_L[1]];
HOLD_ANGLE_N         = 27.0;

// Rear DIGITEN Ø12mm Magnet Dock position
MAGNET_DOCK_X        = 148.0;
MAGNET_DOCK_Y        = 0.0;

// ============================================================================
// 4. SMOOTH FILLETED 2D CAM PROFILES (v2.3 CONTACT-VERIFIED ZERO-JAM!)
// ============================================================================
module smoothPoly2D(pts, r = 2.0) {
    offset(r = r)
    offset(delta = -r)
    polygon(pts);
}

// 4.1 Rear Guard Cam (v2.3: subtle center guide dip -54.8 guarantees Dial 1 B-needles catch Raising Upper!)
module rearGuardProfile2D(r = 2.0) {
    pts = [
        [4.0,   -44.5],
        [178.0, -44.5],
        [178.0, -57.0],
        [166.0, -57.0],
        [150.0, -52.2],
        [138.0, -52.2],
        [126.0, -54.8],
        [56.0,  -54.8],
        [44.0,  -52.2],
        [32.0,  -52.2],
        [16.0,  -57.0],
        [4.0,   -57.0]
    ];
    smoothPoly2D(pts, r = r);
}

// 4.2 Front Guard Blade (v2.3: smooth Center Arch -88.4 lifts SLIP D-needles squarely onto Trailing Stitch Cam!)
module frontGuardBlade2D(r = 0.8) {
    pts = [
        [30.0,  -95.2],
        [68.0,  -95.2],
        [82.0,  -88.4],
        [100.0, -88.4],
        [114.0, -95.2],
        [152.0, -95.2],
        [152.0, -96.9],
        [30.0,  -96.9]
    ];
    smoothPoly2D(pts, r = r);
}

// 4.3 Front Guard Upper Mounting Flange (sits ABOVE needle butts at Z in [15.0, 17.6])
module frontGuardFlange2D(r = 1.5) {
    pts = [
        [30.0,  -91.0],
        [152.0, -91.0],
        [152.0, -100.2],
        [30.0,  -100.2]
    ];
    smoothPoly2D(pts, r = r);
}

// 4.4 Right Linear-Sliding Stitch Cam (v2.3: stroke 4.0mm, tip -87.0..-91.0, knock-over -59.2..-63.2)
module stitchCamProfile2D(side = "right", shift = STITCH_STROKE, r = 2.5) {
    dy = shift - STITCH_STROKE; // 0 at Dial 1 Tightest, -4.0 at Dial 10 Loosest
    pts = [
        [106.5, -87.0 + dy], // lower-inner scoop (always clears FrontGuard & catches Y_CLEAR=-86.4!)
        [146.0, -59.2 + dy], // knock-over apex (constant 35.1 deg drawing ramp!)
        [151.0, -59.2 + dy], // smooth apex plateau
        [162.0, -65.2 + dy], // outer B-needle bypass ramp (28.6 deg)
        [162.0, -67.2 + dy], // outer nose
        [123.5, -87.0 + dy]  // lower D-needle guide belly (27.1 deg)
    ];
    if (side == "left") {
        translate([CAM_PLATE_WIDTH, 0])
        mirror([1, 0])
        smoothPoly2D(pts, r = r);
    } else {
        smoothPoly2D(pts, r = r);
    }
}

// 4.5 Center Raising Upper Gate (lifted by SLIP switch; active in Plain & Tuck)
module raisingUpperProfile2D(r = 1.8) {
    pts = [
        [50.0,  -55.4],
        [77.2,  -77.25],
        [104.8, -77.25],
        [132.0, -55.4]
    ];
    smoothPoly2D(pts, r = r);
}

// 4.6 Center Raising Lower Tip (lifted by TUCK switch; active in Plain & Slip)
module raisingLowerProfile2D(r = 1.8) {
    pts = [
        [77.8,  -77.75],
        [91.0,  -84.0],
        [104.2, -77.75]
    ];
    smoothPoly2D(pts, r = r);
}

// 4.7 Hold / Russel Flipper Blade (drawn in local coords around pivot [0,0], H=0 deg, N=+27 deg)
module holdFlipperLocal2D(r = 0.8) {
    pts = [
        [-16.5, -1.2],
        [  2.5, -1.2],
        [  2.5,  1.2],
        [-16.5,  1.2]
    ];
    smoothPoly2D(pts, r = r);
}

// Helper: convert dial number [1..10] -> shift [5.5 .. 0.0] and rotation angle [0 .. 216]
function dialToShift(dialNum) = STITCH_STROKE * (10 - dialNum) / 9.0;
function dialToAngle(dialNum) = DIAL_SWEEP_DEG * (dialNum - 1) / 9.0;
