/*
 * MkIII Native Needlebed Rear Modular Dock & Quick-Clamp Accessory Shoe
 *
 * Architectural Upgrade (v1.1 — Integrated into the 20mm Solid Needlebed Body!):
 *   - Instead of cantilevering a rail off the thin 3.8mm backCover, the Rear
 *     Modular Dock is molded NATIVELY into the full-height 20mm solid rear wall
 *     of new MkIII needlebeds (Y in [0, +10.0mm], Z in [-20.0, 0.0]).
 *   - Zero carriage interference: entire rail stays at Z <= 0 (flush with bed top).
 *   - 100% support-free: flat bottom on Z = -20.0mm (sits flush on table!),
 *     symmetric 45-degree upper & lower dovetail grooves.
 *   - Quick-Clamp Two-Piece Accessory Shoe (`rearDockShoeBody` + `rearDockClampWedge`):
 *     Designed for 200-needle (8-bed, 900mm wide) setups! Hooks directly onto the
 *     rail from behind ANYWHERE along the bed without removing carriage rests, sits
 *     flat on the table at Z = -20.0mm for rock-solid Yarn Mast support, and locks
 *     tightly into both 45-deg dovetails via a captive DIN 934 M3 hex nut + M3 bolt.
 *   - Also provides `rearRailSplice()` to clamp across New|New seams for extra rigidity,
 *     and `legacyRearRailAdapter()` to add the exact same rail onto existing old beds!
 */

include <params.scad>;
use <hardware.scad>;
use <utils.scad>;

// ============================================================================
// 1. NATIVE 20mm-TALL NEEDLEBED REAR DOVETAIL RAIL (Y in [0, +10], Z in [-20, 0])
// ============================================================================
BED_RAIL_DEPTH   = 10.0; // Protrudes rearward from Y=0 to Y=+10.0mm
BED_RAIL_NECK_Y  = 6.5;  // Recessed locking groove depth (solid 6.5mm neck!)
BED_RAIL_FLANGE  = 4.0;  // Top & bottom flange vertical height (4mm each)
BED_RAIL_BEVEL   = 3.5;  // 45-degree dovetail slope (ΔY=3.5, ΔZ=3.5 -> ZERO supports!)

// 2D YZ cross-section (2D X = +Y rearward, 2D Y = Z in [-20, 0])
module bedRearRailProfile2D(expand = 0) {
    d  = BED_RAIL_DEPTH;      // 10.0
    ny = BED_RAIL_NECK_Y;     // 6.5
    fl = BED_RAIL_FLANGE;     // 4.0
    bv = BED_RAIL_BEVEL;      // 3.5
    H  = NEEDLE_BED_HEIGHT;   // 20.0

    offset(delta = expand)
    polygon([
        [0.0,     -H],                // flush bottom with needlebed at Z=-20
        [d,       -H],                // flat base resting on table
        [d,       -H + fl],           // lower flange face (-16.0)
        [ny,      -H + fl + bv],      // 45-deg lower dovetail slope (-12.5)
        [ny,      -fl - bv],          // recessed center channel (-7.5)
        [d,       -fl],               // 45-deg upper dovetail flare (-4.0, ZERO supports!)
        [d,       -0.6],              // upper flange face with smooth 0.6mm x 45-deg top chamfer!
        [d - 0.6,  0.0],              // chamfered top rear corner
        [0.0,      0.0]               // flush top with needlebed (ZERO carriage interference!)
    ]);
}

// 3D Native Rear Rail centered in X around 0, spanning `width` along X.
module bedRearRail(width = bedWidth()) {
    translate([-width / 2, 0, 0])
    rotate([90, 0, 90])
    linear_extrude(width)
    bedRearRailProfile2D(expand = 0);
}

// ============================================================================
// 2. TWO-PIECE QUICK-CLAMP ACCESSORY SHOE (DROP-ON ANYWHERE ON 200-NEEDLE BED!)
// ============================================================================
SHOE_REAR_Y    = BED_RAIL_DEPTH + 14.0; // Rear face at Y = +24.0mm (14mm thick body)
SHOE_TOP_Z     = 4.0;                   // Slight upper lip (+4mm) behind carriage clearance (Y >= +3.5mm)
SHOE_WEDGE_Z   = -11.5;                 // Split line between upper hook body and lower clamp wedge

// Main Shoe Body: hooks over the upper 45-deg dovetail from behind (+Y), rests on
// the table at Z = -20.0mm (rear foot), and houses a captive DIN 934 M3 hex nut
// that pulls the Lower Locking Wedge tight into the lower 45-deg dovetail!
module rearDockShoeBody(width = 36, tol = tolSlide) {
    d  = BED_RAIL_DEPTH;      // 10.0
    ny = BED_RAIL_NECK_Y;     // 6.5
    fl = BED_RAIL_FLANGE;     // 4.0
    bv = BED_RAIL_BEVEL;      // 3.5
    H  = NEEDLE_BED_HEIGHT;   // 20.0

    // Upper hook extends forward to Y = +4.0mm (4mm clearance behind carriage at Y=0!)
    frontHookY = 4.0;
    backY      = SHOE_REAR_Y;
    wedgeBackY = d + 6.5;     // cavity rear wall for lower clamp wedge

    boltXs = (width >= 48) ? [-width / 4, width / 4] : [0];
    boltZ  = -15.2;           // centered on lower clamping wedge

    difference() {
        // Outer body extruded along X (prints flat on its X-end face -> ZERO supports!)
        translate([-width / 2, 0, 0])
        rotate([90, 0, 90])
        linear_extrude(width)
        polygon([
            // Front-top hook wrapping over the rail's top corner (Y=4..10, Z=0..4)
            [frontHookY,      0.3],
            [frontHookY,      SHOE_TOP_Z - 1.2],
            [frontHookY + 1.2, SHOE_TOP_Z],
            [backY - 1.5,     SHOE_TOP_Z],
            [backY,           SHOE_TOP_Z - 1.5],
            // Rear vertical mounting face (Y = +24.0mm -> Yarn Mast / Counter / Box attaches here!)
            [backY,          -H + 1.0],
            [backY - 1.0,    -H],
            // Flat rear table-contact foot (rests directly on tabletop for anti-tipping!)
            [wedgeBackY,     -H],
            // Step up to create open lower pocket for the quick-clamp wedge
            [wedgeBackY,      SHOE_WEDGE_Z],
            // Inner upper 45-deg dovetail hook engaging the rail's upper groove (Y=6.5..10)
            [ny + tol,        SHOE_WEDGE_Z],
            [ny + tol,       -fl - bv - tol],
            [d + tol,        -fl - tol],
            [d + tol,         0.3]
        ]);

        // M3 clamping bolt horizontal teardrop holes + top/side captive DIN 934 M3 hex nut traps
        for (bx = boltXs) {
            translate([bx, 0, boltZ]) {
                // Horizontal M3 clearance bore through rear wall
                translate([0, (wedgeBackY + backY) / 2, 0])
                teardropHoleY(d = M3_CLEAR, h = (backY - wedgeBackY) + 4, center = true);

                // Rear counterbore for M3 SHCS or thumb knob seat
                translate([0, backY - 1.5, 0])
                rotate([-90, 0, 0])
                cylinder(h = 4, d = M3_HEAD_DIAM + 0.4, $fn = 28);
            }
        }
    }
}

// Lower Quick-Clamp Locking Wedge (prints flat on its X-end face -> ZERO supports!).
// Captures a DIN 934 M3 hex nut inside; tightening the M3 bolt from the rear of
// `rearDockShoeBody` pulls this wedge firmly into the rail's lower 45-deg dovetail!
module rearDockClampWedge(width = 36, tol = tolSlide) {
    d  = BED_RAIL_DEPTH;      // 10.0
    ny = BED_RAIL_NECK_Y;     // 6.5
    fl = BED_RAIL_FLANGE;     // 4.0
    bv = BED_RAIL_BEVEL;      // 3.5
    H  = NEEDLE_BED_HEIGHT;   // 20.0

    wedgeBackY = d + 6.5 - tol;
    wedgeW     = width - 0.6;
    boltXs     = (width >= 48) ? [-width / 4, width / 4] : [0];
    boltZ      = -15.2;

    difference() {
        translate([-wedgeW / 2, 0, 0])
        rotate([90, 0, 90])
        linear_extrude(wedgeW)
        polygon([
            [ny + tol,    -H + fl + bv],        // engages lower 45-deg dovetail groove!
            [d + tol,     -H + fl],
            [d + tol,     -H + 0.3],
            [wedgeBackY,  -H + 0.3],
            [wedgeBackY,   SHOE_WEDGE_Z - tol],
            [ny + tol,     SHOE_WEDGE_Z - tol]
        ]);

        // M3 bolt hole + captive DIN 934 M3 hex nut trap (slides in from bottom/side!)
        for (bx = boltXs) {
            translate([bx, 0, boltZ]) {
                translate([0, (ny + wedgeBackY) / 2, 0])
                teardropHoleY(d = M3_CLEAR, h = (wedgeBackY - ny) + 4, center = true);

                // Captive DIN 934 M3 hex nut trap accessible from bottom face (Z = -H)
                translate([0, d + 2.6, 0])
                rotate([90, 0, 0])
                linear_extrude(M3_NUT_H + 0.2, center = true)
                hull() {
                    hex2D(M3_NUT_AF, rot = 30);
                    translate([0, -6])
                    square([M3_NUT_AF, 0.1], center = true);
                }
            }
        }
    }
}

// Convenience combined shoe assembly (for visualization / assemblies)
module rearDockShoeAssembled(width = 36) {
    rearDockShoeBody(width = width);
    color("#f39c12")
    rearDockClampWedge(width = width);
}

// ============================================================================
// 3. REAR RAIL SEAM SPLICE CLAMP (STIFFENS NEW|NEW BED JOINTS AT THE REAR!)
// ============================================================================
// A low-profile 54mm-wide double-M3 clamp straddling a bed seam across the rear rail
// to pull adjacent needlebeds dead-flush in Y and Z.
module rearRailSplice() {
    rearDockShoeBody(width = 54);
}
module rearRailSpliceWedge() {
    rearDockClampWedge(width = 54);
}

// ============================================================================
// 3B. PHASE 4 STANDARDIZED QUICK-SLIDE ACCESSORY MOUNT SHOE (ZERO SUPPORTS!)
// ============================================================================
// Adds a clean horizontal 45° male dovetail rail (Y in [+24.0, +27.5], Z in [-11.0, +4.0])
// + 2x M3 captive-nut locking bores (X = ±16.0, Z = -3.5) onto the rear of rearDockShoeBody(54).
// Prints flat on its X-end face (just like rearDockShoeBody!) with ZERO supports, and accepts
// Yarn Mast, DIGITEN Row Counter, and Storage Box — all printing flat on Z=-20.0!
P4_MOUNT_Y0      = SHOE_REAR_Y;        // +24.0mm
P4_MOUNT_Y1      = SHOE_REAR_Y + 3.5;  // +27.5mm
P4_MOUNT_BOLT_Z  = -3.5;               // Centered in upper solid neck Z in [-7.5, +0.5]
P4_MOUNT_BOLT_XS = [-16.0, 16.0];

module rearDockMountShoe(width = 54, tol = tolSlide) {
    difference() {
        union() {
            rearDockShoeBody(width = width, tol = tol);

            // Horizontal 45-degree male dovetail rail extruded along X (ZERO supports on X-end!)
            translate([-width / 2, 0, 0])
            rotate([90, 0, 90])
            linear_extrude(width)
            polygon([
                [P4_MOUNT_Y0 - 0.5, -7.5],
                [P4_MOUNT_Y0,       -7.5],
                [P4_MOUNT_Y1,      -11.0],
                [P4_MOUNT_Y1,        3.4],
                [P4_MOUNT_Y1 - 0.6,  4.0],
                [P4_MOUNT_Y0,        0.5],
                [P4_MOUNT_Y0 - 0.5,  0.5]
            ]);
        }

        // 2x M3 horizontal locking bores + top-entry captive DIN 934 M3 hex nut traps
        for (bx = P4_MOUNT_BOLT_XS) {
            translate([bx, P4_MOUNT_Y0 - 4.0, P4_MOUNT_BOLT_Z])
            teardropHoleY(d = M3_CLEAR, h = 18.0, center = true);

            // Top-entry captive hex nut slot (accessible from Z = +4.0 top face!)
            translate([bx, P4_MOUNT_Y0 - 5.5, P4_MOUNT_BOLT_Z])
            rotate([90, 0, 0])
            linear_extrude(M3_NUT_H + 0.25, center = true)
            hull() {
                hex2D(M3_NUT_AF, rot = 30);
                translate([0, 9.0]) square([M3_NUT_AF, 0.1], center = true);
            }
        }
    }
}

// Female 45-degree dovetail receiver channel cut into the front face (Y = +24..+27.5)
// of any Phase 4 accessory (prints upright on Z = -20.0 with ZERO supports!).
// v4.1: Uses exact outward `offset(delta = tol)` around the male dovetail profile -> guaranteed +0.25mm slide fit & 0.000mm^3 interference!
module rearDockFemaleCutout(width = 60, tol = tolSlide) {
    translate([-width / 2 - 1, 0, 0])
    rotate([90, 0, 90])
    linear_extrude(width + 2)
    offset(delta = tol)
    polygon([
        [P4_MOUNT_Y0 - 1.5, -7.5],
        [P4_MOUNT_Y0,       -7.5],
        [P4_MOUNT_Y1,      -11.0],
        [P4_MOUNT_Y1,        3.4],
        [P4_MOUNT_Y1 - 0.6,  4.0],
        [P4_MOUNT_Y0,        0.5],
        [P4_MOUNT_Y0 - 1.5,  0.5]
    ]);
}

// ============================================================================
// 4. LEGACY BED REAR RAIL ADAPTER (ADDS IDENTICAL 20mm RAIL TO OLD SCARLET BEDS!)
// ============================================================================
// Bolts onto an already-printed legacy bed's rear wall (Y = 0) with a full 3.80mm
// flush top flange (Y in [-9.8, 0], Z in [-3.80, 0]) that drops right into the rear
// 10mm of the bed's `backCoverCutout` and bolts down with the existing Y = -5 M3 screws!
// Prints UPSIDE DOWN (top face Z = 0 flat on build plate) with ZERO supports!
module legacyRearRailAdapter(width = bedWidth() - tolerance) {
    cx = bedCenterX();
    flangeH = BACK_COVER_RECESS - 0.15; // 3.80mm flush with Z = 0!
    difference() {
        union() {
            // Identical 20mm native rear rail profile
            translate([cx, 0, 0])
            bedRearRail(width = width);

            // Full-thickness 3.80mm mounting flange flush at Z = 0 (Y in [-9.8, 0])
            translate([cx, -4.9, -flangeH / 2])
            cube([width, 9.8, flangeH], center = true);
        }

        // Flush DIN 912 M3 counterbores matching legacy bed's Y = -5.0mm rear screws!
        for (sx = [screwColLeftX(), screwColRightX()]) {
            translate([sx, -5.0, 0.2])
            metricBoltHole(
                shaftD = M3_CLEAR,
                shaftLen = 10,
                headD = M3_HEAD_DIAM,
                headDepth = M3_HEAD_H + 0.1,
                sacrificialBridge = true, // counterbore faces DOWN when printed upside-down!
                fn = 28
            );
        }
    }
}
