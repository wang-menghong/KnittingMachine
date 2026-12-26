/*
 * MkIII Unified Metric (M3) Carriage Fastener Pattern
 *
 * Replaces all imperial #4-40 and #6-32 screws from Scarlet's carriage with
 * standard DIN 912 M3 socket head cap screws + DIN 934 M3 captive hex nuts.
 * Keeps `carriageScrews()` compatibility helper for legacy assembly checks.
 */

include <params.scad>;
include <camCurves.scad>;
use <hardware.scad>;

// ============================================================================
// 1. FIXED CAM MOUNTING BOLT POSITIONS (X, Y)
// ============================================================================
// Rear Guard Cam: 3x M3x16 bolts (v2.7: centered in thick pads -> >= 2.60mm solid walls!)
REAR_GUARD_BOLTS = [
    [12.0,  -50.25],
    [MK3_CX,-49.15],
    [170.0, -50.25]
];

// Front Guard Flange: 3x M3x10 bolts (seated into Z=15.0..20.4 upper flange above butts, >=2.1mm hex walls!)
FRONT_GUARD_BOLTS = [
    [42.0,  -97.4],
    [MK3_CX,-97.4],
    [140.0, -97.4]
];

// ============================================================================
// 2. MKIII v2.4 HARDWARE-FREE DOVETAIL, SPIRAL WIRE GUIDE & DUAL HANDLE MOUNTS
// ============================================================================
// Twin Heavy-Duty Fairing <-> Chassis Dovetails (ZERO M3 hardware! 110mm wide stance)
FAIRING_DOVE_XS    = [36.0, 146.0];
FAIRING_DOVE_Y0    = -121.0;        // Chassis front wall
FAIRING_DOVE_DEPTH = 11.0;          // Protrudes to Y = -132.0
FAIRING_DOVE_W_ROOT = 15.0;         // Width at Y = -121.0
FAIRING_DOVE_W_TIP  = 21.0;         // Width at Y = -132.0 (15.3-deg dovetail flare/side)
FAIRING_DOVE_Z0    = 10.5;          // Flush with Fairing apron top (hard upward knitting stop!)
FAIRING_DOVE_Z1    = MK3_DECK_Z1;   // 23.0mm (prints dead-flat on bed when Chassis inverted!)
FAIRING_SNAP_Z     = 16.5;          // Integral 45-deg snap-detent notch height

// Shared exact 2D dovetail trapezoid (true perpendicular offset -> 100% identical parallel flanks!)
module fairingDovetailProfile2D(expand = 0) {
    offset(delta = expand)
    polygon([
        [-FAIRING_DOVE_W_ROOT / 2, FAIRING_DOVE_Y0],
        [ FAIRING_DOVE_W_ROOT / 2, FAIRING_DOVE_Y0],
        [ FAIRING_DOVE_W_TIP  / 2, FAIRING_DOVE_Y0 - FAIRING_DOVE_DEPTH],
        [-FAIRING_DOVE_W_TIP  / 2, FAIRING_DOVE_Y0 - FAIRING_DOVE_DEPTH]
    ]);
}

// Front-Center Spiral Steel Wire Yarn Guide Clamp (1x M3x10 + anti-rotation wire groove!)
// v2.7: shifted inward to Y=-115.2 (5.8mm from front wall -> 2.75mm head wall!)
YARN_GUIDE_BOLT    = [MK3_CX, -115.2];

// Option A: Rear Over-Dial Bridge Handle (4x M3x16, strictly Y <= -6.5 clear of Magnet & DIGITEN!)
HANDLE_REAR_BOLTS  = [
    [16.0,  -12.5],
    [46.0,  -12.5],
    [136.0, -12.5],
    [166.0, -12.5]
];

// Option B: Front Split Twin-Wing Handles (4x M3x16, 54mm center gap clear of Spiral Wire Guide!)
// v2.7: shifted inward to Y=-115.0 (6.0mm from front wall -> 2.95mm wall!)
HANDLE_FRONT_BOLTS = [
    [14.0,  -115.0],
    [56.0,  -115.0],
    [126.0, -115.0],
    [168.0, -115.0]
];

// Legacy aliases kept for backward compatibility with older scripts
FAIRING_FRONT_BOLTS = HANDLE_FRONT_BOLTS;
DECK_REAR_BOLTS     = [HANDLE_REAR_BOLTS[0], HANDLE_REAR_BOLTS[3]];
FEEDER_PLATE_BOLTS  = [[16.0, -140.5], [52.0, -140.5], [130.0, -140.5], [166.0, -140.5]];
FEEDER_INSERT_BOLT  = [MK3_CX, -140.5];

// Stripper Plate (Left & Right halves) -> Fairing front lip: 4x M3x12 bolts (kept replaceable!)
// v2.7: shifted +2.0mm rearward to -179.0 (5.5mm from Fairing -184.5 -> 2.45mm head wall!)
STRIPPER_BOLT_Y = -(NEEDLE_BED_DEPTH + NEEDLE_EXTENSION + 0.5); // -179.0mm
STRIPPER_BOLTS = [
    [16.0,  STRIPPER_BOLT_Y],
    [48.0,  STRIPPER_BOLT_Y],
    [134.0, STRIPPER_BOLT_Y],
    [166.0, STRIPPER_BOLT_Y]
];

// ============================================================================
// 3. REUSABLE M3 CUTOUT MODULES
// ============================================================================
module m3BoltArray(pts, z0, h, d = M3_CLEAR) {
    for (p = pts) {
        translate([p[0], p[1], z0])
        cylinder(h = h, d = d, $fn = 28);
    }
}

module m3HexNutArray(pts, z0, depth = M3_NUT_H + 0.4, rot = 0) {
    for (p = pts) {
        translate([p[0], p[1], z0])
        m3RetentionPocket(style = nutStyle, depth = depth, rot = rot);
    }
}

module m3HeadCounterboreArray(pts, z0, depth = M3_HEAD_H + 0.3, bridge = false) {
    for (p = pts) {
        translate([p[0], p[1], z0])
        cylinder(h = depth, d = M3_HEAD_DIAM, $fn = 28);
    }
}

module carriageScrews() {
    m3BoltArray(HANDLE_FRONT_BOLTS, MK3_DECK_Z0 - 1, MK3_DECK_H + 8);
    m3BoltArray(HANDLE_REAR_BOLTS, MK3_DECK_Z0 - 1, MK3_DECK_H + 8);
    m3BoltArray([YARN_GUIDE_BOLT], MK3_DECK_Z0 - 1, MK3_DECK_H + 8);
    m3BoltArray(STRIPPER_BOLTS, -8, 22);
}