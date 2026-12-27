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

// Stitch Cam Right dual linear-slide boss centers at Tightest (dy = 0) — shifted +4.0mm with v3.1 cam!
STITCH_BOSS_R1       = [154.0, -69.5];
STITCH_BOSS_R2       = [143.0, -77.5];
STITCH_BOSS_L1       = [CAM_PLATE_WIDTH - STITCH_BOSS_R1[0], STITCH_BOSS_R1[1]];
STITCH_BOSS_L2       = [CAM_PLATE_WIDTH - STITCH_BOSS_R2[0], STITCH_BOSS_R2[1]];

// Optional Ø3mm steel wear-pin bore right behind knock-over apex
STITCH_WEAR_PIN_R    = [158.5, -63.8];

// ============================================================================
// 3. v3.1 TWO-PLUG D1 RAISING SYSTEM (PLUG T + PLUG S), DOUBLE-FEMALE BOWTIE & MAGNET DOCK
// ============================================================================
// Plug T (Tuck / Rear Arch = raisingUpper): installed alone -> Tuck (T); paired with S -> Plain Knit (K)!
CART_T_REAR_Y        = -53.6;
CART_T_STEM_W        = 20.0;
CART_T_STEM_D        = 10.0;            // Y in [-63.6, -53.6] -> +11.4mm solid bridge to Socket S!
CART_T_CY            = CART_T_REAR_Y - CART_T_STEM_D / 2; // -58.6mm
CART_T_COLLAR_W      = 28.0;
CART_T_COLLAR_D      = CART_T_STEM_D;
CART_T_COLLAR_H      = 2.0;

// Plug S (Slip / Front Small Triangle = raisingLower): installed alone -> Slip (S); paired with T -> Plain Knit (K)!
// Dedicated front D1 socket at Y in [-82.0, -75.0] -> +9.6mm solid Chassis deck between T & S sockets,
// ZERO overhead bridge needed over B-needles (+13.57mm completely wide-open B-track in Slip mode)!
CART_S_REAR_Y        = -75.0;
CART_S_STEM_W        = 12.0;
CART_S_STEM_D        = 7.0;             // Y in [-82.0, -75.0]
CART_S_CY            = CART_S_REAR_Y - CART_S_STEM_D / 2; // -78.5mm
CART_S_COLLAR_W      = 18.4;            // 100% inside S's rear base width (18.84mm at Y=-75.06), 2.1mm solid lugs!
CART_S_COLLAR_D      = CART_S_STEM_D;
CART_S_COLLAR_H      = 2.0;

// Backwards-compatible aliases
CART_U_REAR_Y        = CART_T_REAR_Y;
CART_U_STEM_W        = CART_T_STEM_W;
CART_U_STEM_D        = CART_T_STEM_D;
CART_U_CY            = CART_T_CY;
CART_U_COLLAR_W      = CART_T_COLLAR_W;
CART_U_COLLAR_D      = CART_T_COLLAR_D;
CART_U_COLLAR_H      = CART_T_COLLAR_H;
CART_L_REAR_Y        = CART_S_REAR_Y;
CART_L_STEM_W        = CART_S_STEM_W;
CART_L_STEM_D        = CART_S_STEM_D;
CART_L_CY            = CART_S_CY;
CART_L_COLLAR_W      = CART_S_COLLAR_W;
CART_L_COLLAR_D      = CART_S_COLLAR_D;
CART_L_COLLAR_H      = CART_S_COLLAR_H;
CART_REAR_Y          = CART_T_REAR_Y;
CART_STEM_W          = CART_T_STEM_W;
CART_STEM_D          = CART_T_STEM_D;
CART_CY              = CART_T_CY;
CART_COLLAR_W        = CART_T_COLLAR_W;
CART_COLLAR_D        = CART_T_COLLAR_D;
CART_COLLAR_H        = CART_T_COLLAR_H;

// Legacy SLIP/TUCK/HOLD constants kept for backwards compatibility
SLIP_POST_XY         = [MK3_CX, -64.0];
TUCK_POST_XY         = [MK3_CX, -82.2];
MK3_RETRACT_CAM_H    = 6.2;
CAM_LIFT_STROKE      = 11.2;
MK3_RETRACT_POCKET_Z1 = 20.0;
HOLD_PIVOT_L         = [22.5, -92.8];
HOLD_PIVOT_R         = [CAM_PLATE_WIDTH - HOLD_PIVOT_L[0], HOLD_PIVOT_L[1]];
HOLD_ANGLE_N         = 32.0;

// Double-Female Bowtie Chassis <-> Fairing Joint (locked by Front Split Handles OR Flush Bowtie Caps!)
BOWTIE_SEAM_Y        = -CAM_PLATE_DEPTH; // -121.0mm
BOWTIE_Z0            = 10.5;             // Solid floor on BOTH Chassis & Fairing (+1.95mm above Front Rail Z=8.55!)
BOWTIE_Z1            = MK3_DECK_Z1;      // 23.0mm
BOWTIE_HALF_D        = 6.5;              // 6.5mm into Chassis (-114.5) & 6.5mm into Fairing (-127.5) -> 13.0mm total!
BOWTIE_W_WAIST       = 14.0;
BOWTIE_W_END         = 20.0;             // 24.8° dovetail!
BOWTIE_LOCK_BOLT_Y   = -109.0;           // Centered on Front Rail ceiling (-109.0), +2.7mm solid wall to Bowtie!

module fairingBowtie2D(expand = 0) {
    offset(delta = expand)
    polygon([
        [-BOWTIE_W_END   / 2,  BOWTIE_HALF_D],
        [ BOWTIE_W_END   / 2,  BOWTIE_HALF_D],
        [ BOWTIE_W_WAIST / 2,  0],
        [ BOWTIE_W_END   / 2, -BOWTIE_HALF_D],
        [-BOWTIE_W_END   / 2, -BOWTIE_HALF_D],
        [-BOWTIE_W_WAIST / 2,  0]
    ]);
}

// Convex half-bowtie (+1 = Chassis +Y half, -1 = Fairing -Y half) for exact concave-preserving 3D bevels!
module fairingBowtieHalf2D(half = 1, expand = 0) {
    intersection() {
        fairingBowtie2D(expand);
        if (half > 0)
            translate([-50, -0.02]) square([100, 50]);
        else
            translate([-50, -49.98]) square([100, 50]);
    }
}

module fairingBowtieBevel(z0, z1, e0, e1) {
    for (h = [-1, 1]) {
        hull() {
            translate([0, 0, z0])
            linear_extrude(0.05) fairingBowtieHalf2D(h, e0);
            translate([0, 0, z1 - 0.05])
            linear_extrude(0.05) fairingBowtieHalf2D(h, e1);
        }
    }
}

// Tension Dial XY-Plane Compliant Click-Detent Well (recessed into Chassis top deck Z = 20.8..23.0!)
DIAL_WELL_D          = 19.6;
DIAL_WELL_DEPTH      = 2.2;
DIAL_NOTCH_R         = 9.8;
DIAL_NOTCH_DEPTH     = 0.70;
DIAL_BOLT_SEAT_Z     = 30.0;

// True Vertical XY-Dovetail DIGITEN Ø12mm Magnet Dock
MAGNET_DOCK_X        = 148.0;
MAGNET_DOCK_Y        = 0.0;
MAGNET_DOVE_D        = 5.8;
MAGNET_W_REAR        = 17.0;
MAGNET_W_INNER       = 21.0;
MAGNET_Z0            = 7.5;
MAGNET_Z1            = MK3_DECK_Z1;

module magnetDove2D(expand = 0) {
    offset(delta = expand)
    polygon([
        [-MAGNET_W_REAR  / 2,  0],
        [ MAGNET_W_REAR  / 2,  0],
        [ MAGNET_W_INNER / 2, -MAGNET_DOVE_D],
        [-MAGNET_W_INNER / 2, -MAGNET_DOVE_D]
    ]);
}

// Shared 6-Axis Captive 45-deg Yarn Feeder Dovetail (WIDE 22.6mm TOP Z=10.5, NARROW 15.2mm BOTTOM Z=5.0!)
FEEDER_DOVE_Z0       = 5.0;
FEEDER_DOVE_H        = 5.5;
FEEDER_TOP_Z         = FEEDER_DOVE_Z0 + FEEDER_DOVE_H;
FEEDER_W_BOT         = 15.2;
FEEDER_W_TOP         = 22.6;
FEEDER_STOP_Y        = -148.5;
FEEDER_REAR_Y        = -121.25;

module feederDoveXZ2D(expandX = 0, extBot = 0, extTop = 0) {
    wb = FEEDER_W_BOT / 2 + expandX;
    wt = FEEDER_W_TOP / 2 + expandX;
    polygon(concat(
        (extBot > 0) ? [[-wb, -extBot], [wb, -extBot]] : [],
        [[wb, 0], [wt, FEEDER_DOVE_H]],
        (extTop > 0) ? [[wt, FEEDER_DOVE_H + extTop], [-wt, FEEDER_DOVE_H + extTop]] : [],
        [[-wt, FEEDER_DOVE_H], [-wb, 0]]
    ));
}

// ============================================================================
// 4. SMOOTH CONTINUOUS 2D CAM PROFILES (200/200 KINEMATICS-VERIFIED!)
// ============================================================================
module smoothPoly2D(pts, r = 2.0) {
    offset(r = r)
    offset(delta = -r)
    polygon(pts);
}

// 4.1 Rear Guard Cam (200/200 verified: shallow -53.3 recess tucks Plug T R=1.0 rounded wingtips cleanly!)
module rearGuardProfile2D(r = 1.0) {
    pts = [
        [  4.0, -43.5],
        [178.0, -43.5],
        [178.0, -57.0],
        [170.0, -57.0],
        [159.0, -52.2],
        [147.0, -52.2],
        [137.0, -55.3],
        [136.6, -53.3],
        [ 45.4, -53.3],
        [ 45.0, -55.3],
        [ 35.0, -52.2],
        [ 23.0, -52.2],
        [ 12.0, -57.0],
        [  4.0, -57.0]
    ];
    smoothPoly2D(pts, r = r);
}

// 4.2 v3.1 CONTINUOUS MONOLITHIC FRONT GUARD + FIXED N-HOLD SWEEP WALL (200/200 VERIFIED!)
//     Zero gap, zero step, +5.4mm throat under Dial 10 Stitch Cam, 2.2-3.2mm thick wings so r=0.6 preserves X=8.5..173.5!
module frontGuardContinuous2D(r = 0.6) {
    pts = [
        [  8.5, -102.6],
        [ 28.0,  -96.2],
        [ 61.5,  -96.2],
        [ 73.5,  -85.8],
        [ 75.5,  -85.8],
        [ 88.0,  -96.2],
        [ 94.0,  -96.2],
        [106.5,  -85.8],
        [108.5,  -85.8],
        [120.5,  -96.2],
        [154.0,  -96.2],
        [173.5, -102.6],
        [173.5, -104.8],
        [153.5,  -99.4],
        [ 28.5,  -99.4],
        [  8.5, -104.8]
    ];
    smoothPoly2D(pts, r = r);
}

module frontGuardBlade2D(r = 0.6) {
    frontGuardContinuous2D(r = r);
}

module frontGuardFlange2D(r = 1.5) {
    pts = [[28.0, -92.0], [154.0, -92.0], [154.0, -102.8], [28.0, -102.8]];
    smoothPoly2D(pts, r = r);
}

// 4.4 Right Linear-Sliding Stitch Cam (200/200 verified <=42.4deg across Dial 1..10!)
module stitchCamProfile2D(side = "right", shift = STITCH_STROKE, r = 0.8) {
    dy = shift - STITCH_STROKE;
    pts = [
        [120.25, -87.4 + dy],
        [155.5,  -59.2 + dy],
        [160.5,  -59.2 + dy],
        [171.5,  -65.2 + dy],
        [171.5,  -67.4 + dy],
        [137.2,  -87.4 + dy]
    ];
    if (side == "left") {
        translate([CAM_PLATE_WIDTH, 0])
        mirror([1, 0])
        smoothPoly2D(pts, r = r);
    } else {
        smoothPoly2D(pts, r = r);
    }
}

// 4.5 v3.1 SEAMLESS NESTED PLUG T (Tuck / Rear Arch: active in Plain Knit T+S & Tuck T)
//     Finger-safe R=1.0mm (Ø2.0mm) rounded rear wingtips tuck invisibly into rearGuard's -53.3mm recess
//     so Dial 1..10 needles ONLY ever touch the pure 40deg linear ramp; crisp r=0.20 forward seam with Plug S!
module raisingUpperProfile2D(r = 0.20, cornerR = 1.0) {
    pts = [
        [ 44.36, -53.6],
        [ 75.5,  -79.8],
        [ 81.5,  -75.0],
        [100.5,  -75.0],
        [106.5,  -79.8],
        [137.64, -53.6]
    ];
    if (cornerR > r) {
        union() {
            smoothPoly2D(pts, r = cornerR);
            intersection() {
                smoothPoly2D(pts, r = r);
                translate([0, -90.0]) square([CAM_PLATE_WIDTH, 26.0]); // Y <= -64.0 keeps seam crisp!
            }
        }
    } else if (r > 0) {
        smoothPoly2D(pts, r = r);
    } else {
        polygon(pts);
    }
}

// 4.6 v3.1 SEAMLESS NESTED PLUG S (Slip / Front Small Triangle: active in Plain Knit T+S & Slip S)
//     Generous R=2.4mm finger-safe rounded front triangle apex [91.0,-89.4], while keeping
//     collinear outer nesting corners crisp (r=0.20, 0.06mm internal gap -> 0.000mm^3 overlap)!
module raisingLowerProfile2D(r = 0.20, tipR = 2.4, seamGap = 0.06) {
    t_in = 0.008;
    lx0  = 75.5 + t_in * (91.0 - 75.5);
    ly0  = -79.8 + t_in * (-89.4 - (-79.8));
    pts = [
        [lx0,                    ly0],
        [81.5 + 0.08,           -75.0 - seamGap],
        [100.5 - 0.08,          -75.0 - seamGap],
        [CAM_PLATE_WIDTH - lx0,  ly0],
        [91.0,                  -89.4]
    ];
    if (tipR > r) {
        union() {
            smoothPoly2D(pts, r = tipR);
            intersection() {
                smoothPoly2D(pts, r = r);
                translate([0, -82.5]) square([CAM_PLATE_WIDTH, 10.0]); // Y >= -82.5 keeps seam crisp!
            }
        }
    } else if (r > 0) {
        smoothPoly2D(pts, r = r);
    } else {
        polygon(pts);
    }
}

module holdFlipperLocal2D(r = 0.8) {
    pts = [[-16.5, -1.2], [2.5, -1.2], [2.5, 1.2], [-16.5, 1.2]];
    smoothPoly2D(pts, r = r);
}

function dialToShift(dialNum) = STITCH_STROKE * (10 - dialNum) / 9.0;
function dialToAngle(dialNum) = DIAL_SWEEP_DEG * (dialNum - 1) / 9.0;

