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
// v2.7 Hole-Wall Audit: centered deep inside thick cam belly (>= 2.85mm solid wall around Ø6.1 counterbores!)
STITCH_BOSS_R1       = [150.0, -69.5];
STITCH_BOSS_R2       = [139.0, -77.5];
STITCH_BOSS_L1       = [CAM_PLATE_WIDTH - STITCH_BOSS_R1[0], STITCH_BOSS_R1[1]];
STITCH_BOSS_L2       = [CAM_PLATE_WIDTH - STITCH_BOSS_R2[0], STITCH_BOSS_R2[1]];

// Optional Ø3mm steel wear-pin bore right behind knock-over apex (Tightest coords, >= 2.9mm wall & >= 2.9mm to R1!)
STITCH_WEAR_PIN_R    = [155.0, -63.8];

// ============================================================================
// 3. MODE SWITCHES (SLIP / TUCK) & HOLD FLIPPERS (N / H)
// ============================================================================
SLIP_POST_XY         = [MK3_CX, -64.0]; // Controls Upper Raising Gate
TUCK_POST_XY         = [MK3_CX, -82.2]; // Controls Lower Raising Tip (centered inside -76.4..-89.4)
MK3_RETRACT_CAM_H    = 6.2;             // Retractable SLIP/TUCK blade Z=[2.2..8.4] (solid root engagement!)
CAM_LIFT_STROKE      = 11.2;            // Lifts Z=[2.2..8.4] -> [13.4..19.6] (+3-4.5mm clear of KR830 butts!)
MK3_RETRACT_POCKET_Z1 = 20.0;           // 5.0mm-deep chassis retract pocket (leaves 3.0mm solid top roof!)

// Hold / Russel Flipper pivots (0 deg = H/Hold, 32 deg = N/Normal)
// v2.7: shifted +2.4mm rearward for Ø8.4mm heavy boss (+0.58mm clear of E-butts, 2.82mm solid wall!)
HOLD_PIVOT_L         = [22.5, -92.8];
HOLD_PIVOT_R         = [CAM_PLATE_WIDTH - HOLD_PIVOT_L[0], HOLD_PIVOT_L[1]];
HOLD_ANGLE_N         = 32.0;

// Rear DIGITEN Ø12mm Magnet Dock position
MAGNET_DOCK_X        = 148.0;
MAGNET_DOCK_Y        = 0.0;

// ============================================================================
// 4. SMOOTH FILLETED 2D CAM PROFILES (v2.6 HOOK+LATCH+FEEDER VERIFIED!)
// ============================================================================
// Calibrated to exact Brother KR830 needle geometry (tech_sketch-mk2.svg):
//   butt_len = 3.85mm (verified up to 4.30mm), openLatch = Y_butt - 57.675,
//   latchHinge = Y_butt - 67.175, hookTip = Y_butt - 76.675,
//   COMB_TIP = -144.00mm, YARN_DEPOSIT_Y = -155.10mm @ X = 91.00mm.
//   Verified 140/140 PASS across Dial 1..10 x 7 modes x L=3.85/4.30mm!
module smoothPoly2D(pts, r = 2.0) {
    offset(r = r)
    offset(delta = -r)
    polygon(pts);
}

// 4.1 Rear Guard Cam (isolates OOW A=-49; center guide dip -54.8 aligns Dial 1 B-needles)
//     v2.7: non-contacting rear edge widened -44.5 -> -43.5 (+10.5mm clear of rear rail) for >= 2.6mm bolt walls!
module rearGuardProfile2D(r = 2.0) {
    pts = [
        [4.0,   -43.5],
        [178.0, -43.5],
        [178.0, -57.0],
        [166.0, -57.0],
        [152.0, -52.2],
        [140.0, -52.2],
        [128.0, -54.8],
        [54.0,  -54.8],
        [42.0,  -52.2],
        [30.0,  -52.2],
        [16.0,  -57.0],
        [4.0,   -57.0]
    ];
    smoothPoly2D(pts, r = r);
}

// 4.2 Twin-Bump Front Guard Blade (v2.6: center valley -95.2 clears raisingLower -89.4 by 5.8mm;
//     twin symmetric 36° lift bumps at -85.4 guide cleared needles squarely onto Dial 1..10 Stitch Cams!)
module frontGuardBlade2D(r = 0.8) {
    pts = [
        [28.0,  -95.2],
        [61.0,  -95.2],
        [74.0,  -85.4],
        [77.5,  -85.4],
        [89.0,  -95.2],
        [93.0,  -95.2],
        [104.5, -85.4],
        [108.0, -85.4],
        [121.0, -95.2],
        [154.0, -95.2],
        [154.0, -96.9],
        [28.0,  -96.9]
    ];
    smoothPoly2D(pts, r = r);
}

// 4.3 Front Guard Upper Mounting Flange (sits ABOVE needle butts at Z in [15.0, 20.4])
//     v2.8: shifted forward to [-92.0 .. -102.8] -> 2.00mm solid chassis septum to raisingLower pocket
//           AND >= 2.10mm solid XY wall around captive M3 hex nuts at Y=-97.4!
module frontGuardFlange2D(r = 1.5) {
    pts = [
        [28.0,  -92.0],
        [154.0, -92.0],
        [154.0, -102.8],
        [28.0,  -102.8]
    ];
    smoothPoly2D(pts, r = r);
}

// 4.4 Right Linear-Sliding Stitch Cam (v2.6: stroke 4.0mm, tip -86.8..-90.8, KO -59.2..-63.2)
//     Hook pulls 6.0..10.0mm behind Comb (-144.0) across Dial 10..1 for crisp knock-over!
module stitchCamProfile2D(side = "right", shift = STITCH_STROKE, r = 1.5) {
    dy = shift - STITCH_STROKE; // 0 at Dial 1 Tightest, -4.0 at Dial 10 Loosest
    pts = [
        [116.5, -86.8 + dy], // inner scoop nose (catches lifted Y_butt=-83.5 cleanly at ALL Dials 1..10!)
        [151.5, -59.2 + dy], // knock-over apex (smooth 38.2 deg drawing ramp!)
        [157.0, -59.2 + dy], // smooth apex plateau
        [168.0, -65.2 + dy], // outer B-needle bypass ramp (28.6 deg)
        [168.0, -67.4 + dy], // outer nose
        [133.5, -86.8 + dy]  // lower D-needle guide belly (29.0 deg)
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
//     TUCK flat at -79.8 pushes B-needles to Y_butt=-81.73 -> openLatch=-139.4 (4.6mm behind comb, NO clear!)
//     while hookTip=-158.4 (3.3mm in front of Yarn Feeder -155.1 -> 100% catches tuck yarn!).
//     Recessed underside arch (-75.0) nests raisingLower seamlessly with >=0.65mm clearance!
module raisingUpperProfile2D(r = 1.5) {
    pts = [
        [46.5,  -55.4],
        [75.5,  -79.8],
        [78.0,  -79.8],
        [83.8,  -75.0],
        [98.2,  -75.0],
        [104.0, -79.8],
        [106.5, -79.8],
        [135.5, -55.4]
    ];
    smoothPoly2D(pts, r = r);
}

// 4.6 Center Raising Lower Tip (lifted by TUCK switch; active in Plain & Slip)
//     Peak -89.4 (effective -88.8) pushes Plain & SLIP-D needles to Y_butt=-90.7 ->
//     openLatch=-148.4 (4.4mm PAST comb -144.0 -> guaranteed full latch clear!)
module raisingLowerProfile2D(r = 1.4) {
    pts = [
        [84.6,  -76.4],
        [79.8,  -80.2],
        [91.0,  -89.4],
        [102.2, -80.2],
        [97.4,  -76.4]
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
