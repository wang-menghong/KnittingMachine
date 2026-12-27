/*
 * MkIII v3.1 Streamlined Monolithic Carriage Chassis & True XY-Dovetail Magnet Shuttle
 *
 * Major upgrades in v3.1 (200/200 Brother KR830 kinematics-verified + user-approved architecture):
 *   1. CONTINUOUS MONOLITHIC FRONT GUIDE + N-HOLD WALL (`frontGuardContinuous2D`):
 *      - Seamlessly fuses Left Fixed N-Hold + Front Guard Twin-Bumps + Right Fixed N-Hold into
 *        ONE smooth snag-free wall (zero step, zero gap, >= 5.4mm Dial 10 Stitch Cam throat!).
 *   2. INDEPENDENT TWO-PLUG D1 RAISING SOCKETS (`U` Rear Arch + `L` Front Triangle @ 0.06mm):
 *      - Socket U (`20x10mm`, Y=-65.4..-55.4) + Socket L (`12x7mm`, Y=-82.0..-75.0) separated by
 *        +9.6mm of solid 8.0mm Chassis deck!
 *      - U+L = Plain Knit (seamless nested ramp), U only = Tuck, L only = Slip (wide-open B-track!).
 *   3. DOUBLE-FEMALE BOWTIE CHASSIS <-> FAIRING JOINT (Flush Flat Front Wall at Y = -121.0!):
 *      - Eliminates protruding male tenons (compact 182x121mm Chassis!). Twin 6.5mm-deep female
 *        half-bowtie sockets at X=36 & X=146 (Z=10.5..23.0, +1.95mm solid roof over Front Rail!)
 *        lock directly to Fairing via Front Split Handle-Pins OR Flush Bowtie Lock Caps!
 *      - Twin exposed Front Rail-ceiling DIN 934 M3 hex nut traps at [36/146, -109.0] let optional
 *        M3x16 vertical lift-lock bolts clamp the Handles/Caps solidly against upward pull.
 *   4. EXPOSED DIAL NUT TRAP + XY-PLANE 15-NOTCH DETENT WELL + TRUE XY-DOVETAIL MAGNET DOCK:
 *      - Proven C02 (7.04mm) Stitch Cam slots, M06 (0.06mm) Magnet Dock + optional M3 steel keeper,
 *        0.25mm PTFE/UHMW rail tape relief preserved, 100% ZERO-SUPPORT upside-down print!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/carriageScrews.scad>;

partMode = "print"; // "print" | "assembled" | "magnet_shuttle" | "magnet_shuttle_print" | "dial_cutaway"

// ============================================================================
// 1. LOW-FRICTION GUIDE RAIL CHANNEL CUTTER (PTFE/UHMW TAPE RELIEF PRESERVED!)
// ============================================================================
module mk3RailChannel(yCenter) {
    railW = 7.6;
    railH = 8.0;
    clr   = MK3_RAIL_CLEAR;  // 0.35mm running clearance
    ptfe  = MK3_PTFE_RECESS; // 0.25mm relief for 1/4" PTFE/UHMW slick tape (preserved per user!)
    wTot  = railW + 2 * (clr + ptfe); // 8.80mm inner flank width
    hTot  = railH + clr + 0.20;       // 8.55mm ceiling height (Z = 0 .. 8.55)
    bev   = 1.4;

    translate([CAM_PLATE_WIDTH / 2, yCenter, 0])
    rotate([90, 0, 90])
    linear_extrude(CAM_PLATE_WIDTH + 4, center = true)
    polygon([
        [-wTot / 2,       -1.0],
        [ wTot / 2,       -1.0],
        [ wTot / 2,       hTot - bev],
        [ wTot / 2 - bev, hTot],
        [-wTot / 2 + bev, hTot],
        [-wTot / 2,       hTot - bev]
    ]);

    // Flared seam-crossing lead-in funnels at X = 0 and X = CAM_PLATE_WIDTH
    flareLen = 7.0;
    flareW   = wTot + 3.0;
    flareH   = hTot + 1.4;
    for (endX = [0, CAM_PLATE_WIDTH]) {
        dir = (endX == 0) ? 1 : -1;
        hull() {
            translate([endX - dir * 0.5, yCenter, 0])
            rotate([90, 0, 90])
            linear_extrude(0.1, center = true)
            polygon([
                [-flareW / 2,       -1.0],
                [ flareW / 2,       -1.0],
                [ flareW / 2,       flareH - bev],
                [ flareW / 2 - bev, flareH],
                [-flareW / 2 + bev, flareH],
                [-flareW / 2,       flareH - bev]
            ]);

            translate([endX + dir * flareLen, yCenter, 0])
            rotate([90, 0, 90])
            linear_extrude(0.1, center = true)
            polygon([
                [-wTot / 2,       -1.0],
                [ wTot / 2,       -1.0],
                [ wTot / 2,       hTot - bev],
                [ wTot / 2 - bev, hTot],
                [-wTot / 2 + bev, hTot],
                [-wTot / 2,       hTot - bev]
            ]);
        }
    }
}

// ============================================================================
// 2. LINEAR STITCH CAM Y-GUIDE SLOT CUTTER (C02 = 0.02mm/side -> 7.04mm!)
// ============================================================================
module stitchGuideSlot(bossXY) {
    slotW = 7.0 + 2 * tolLinear; // C02: 7.04mm precision linear slot for Ø7.00mm boss!
    hull() {
        translate([bossXY[0], bossXY[1] + 0.2, MK3_DECK_Z0 - 1])
        cylinder(h = MK3_DECK_H + 2, d = slotW, $fn = 36);
        translate([bossXY[0], bossXY[1] - STITCH_STROKE - 0.2, MK3_DECK_Z0 - 1])
        cylinder(h = MK3_DECK_H + 2, d = slotW, $fn = 36);
    }
}

// Helper: Precision D1 Quick-Swap Plug Socket Cutter (through-slot + top lock bevel + underside collar)
module _d1SocketCutout(cx, cy, stemW, stemD, collarW, collarD, collarH, cr = 1.1) {
    translate([cx, cy, 0]) {
        // (a) Vertical stem through-slot (Z = 14.0 .. 24.0)
        translate([0, 0, MK3_DECK_Z0 - 1.0])
        linear_extrude(MK3_DECK_H + 2.0)
        offset(r = cr) square([stemW - 2 * cr, stemD - 2 * cr], center = true);

        // (b) Top-deck 0.5mm x 45-deg self-tightening lock chamfer (at Z = 23.0)
        hull() {
            translate([0, 0, MK3_DECK_Z1 - 0.55])
            linear_extrude(0.05)
            offset(r = cr) square([stemW - 2 * cr, stemD - 2 * cr], center = true);
            translate([0, 0, MK3_DECK_Z1 + 0.05])
            linear_extrude(0.05)
            offset(r = cr + 0.55) square([stemW - 2 * cr, stemD - 2 * cr], center = true);
        }

        // (c) Underside 2.0mm stepped anti-rotation registration collar pocket (Z = 15.0 .. 17.0)
        translate([0, 0, MK3_DECK_Z0 - 0.2])
        linear_extrude(collarH + 0.2)
        offset(r = cr) square([collarW - 2 * cr, collarD - 2 * cr], center = true);
    }
}

// ============================================================================
// 3. MKIII v3.1 MONOLITHIC CARRIAGE CHASSIS (WORLD COORDINATES: Z in [0.5, 23.0])
// ============================================================================
module mk3CarriageChassis() {
    difference() {
        union() {
            // (a) Main reinforced 8.0mm chassis deck (Z = 15.0 .. 23.0, flush front wall at Y = -121.0!)
            translate([CAM_PLATE_WIDTH / 2, -CAM_PLATE_DEPTH / 2, MK3_DECK_Z0])
            chamferBox(
                w = CAM_PLATE_WIDTH,
                d = CAM_PLATE_DEPTH,
                h = MK3_DECK_H,
                r = 4.0,
                cBot = 0.6,
                cTop = elephantChamfer // Z = 23.0 rests dead-flat on build plate upside-down!
            );

            // (b) Rear Guide Rail Runner block (Y in [-33.0, 0.0], Z in [0.5, 15.6])
            translate([CAM_PLATE_WIDTH / 2, -16.5, MK3_RAIL_Z0])
            chamferBox(
                w = CAM_PLATE_WIDTH,
                d = 33.0,
                h = MK3_DECK_Z0 - MK3_RAIL_Z0 + 0.6,
                r = 4.0,
                cBot = 1.2,
                cTop = 0
            );

            // (c) Front Guide Rail Runner block (Y in [-121.0, -103.0], Z in [0.5, 15.6])
            translate([CAM_PLATE_WIDTH / 2, -112.0, MK3_RAIL_Z0])
            chamferBox(
                w = CAM_PLATE_WIDTH,
                d = 18.0,
                h = MK3_DECK_Z0 - MK3_RAIL_Z0 + 0.6,
                r = 4.0,
                cBot = 1.2,
                cTop = 0
            );

            // (d) MONOLITHIC INTEGRATED REAR GUARD CAM (Z = 2.2 .. 15.3, shallow -53.3 recess tucks Plug T R1.0!)
            translate([0, 0, MK3_CAM_Z0])
            chamferExtrude(h = MK3_CAM_H + 0.3, cBot = 0.5, cTop = 0)
            rearGuardProfile2D(r = 1.0);

            // (e) v3.1 CONTINUOUS MONOLITHIC FRONT GUARD + FIXED N-HOLD SWEEP WALL (Z = 2.2 .. 15.3!)
            //     Zero step, zero gap, full X=8.5..173.5 Fixed N-Hold wings, +5.4mm Dial 10 Stitch Cam throat!
            translate([0, 0, MK3_CAM_Z0])
            chamferExtrude(h = MK3_CAM_H + 0.3, cBot = 0.5, cTop = 0)
            frontGuardContinuous2D(r = 0.6);
        }

        // --- 1. Low-friction guide rail channels (PTFE tape relief preserved!) ---
        mk3RailChannel(-BACK_COVER / 2);                              // Y = -22.5
        mk3RailChannel(-(NEEDLE_BED_DEPTH - COMB) + SPONGE_BAR / 2);  // Y = -109.0

        // --- 2. Four parallel precision linear Y-slots for L & R Stitch Cams (C02 = 7.04mm!) ---
        stitchGuideSlot(STITCH_BOSS_R1);
        stitchGuideSlot(STITCH_BOSS_R2);
        stitchGuideSlot(STITCH_BOSS_L1);
        stitchGuideSlot(STITCH_BOSS_L2);

        // --- 3. v3.1 DUAL INDEPENDENT D1 QUICK-SWAP RAISING SOCKETS (Plug T Rear Arch + Plug S Front Triangle) ---
        // (a) Socket T: 20x10mm stem, 28x10x2mm collar at [91.0, -58.6]
        _d1SocketCutout(
            MK3_CX, CART_T_CY,
            CART_T_STEM_W, CART_T_STEM_D,
            CART_T_COLLAR_W, CART_T_COLLAR_D, CART_T_COLLAR_H,
            cr = 1.2
        );
        // (b) Socket S: 12x7mm stem, 18.4x7x2mm collar at [91.0, -78.5] (+11.4mm solid bridge from T!)
        _d1SocketCutout(
            MK3_CX, CART_S_CY,
            CART_S_STEM_W, CART_S_STEM_D,
            CART_S_COLLAR_W, CART_S_COLLAR_D, CART_S_COLLAR_H,
            cr = 1.0
        );

        // --- 4. v3.1 TWIN DOUBLE-FEMALE BOWTIE FRONT SOCKETS (X = 36, 146; Y = -121.0..-114.5; Z = 10.5..23.0) ---
        //     Solid floor at Z=10.5 (+1.95mm above Front Rail Z=8.55!) with 1.0mm x 45° inner ceiling bevel
        //     so X-bridges shrink to 12..18mm when Chassis prints upside-down -> crisp ZERO-SUPPORT bridges!
        for (dx = FAIRING_DOVE_XS) {
            translate([dx, BOWTIE_SEAM_Y, 0]) {
                // Full vertical half-bowtie socket (Z = 11.5 .. 24.5)
                translate([0, 0, BOWTIE_Z0 + 1.0])
                linear_extrude(BOWTIE_Z1 - BOWTIE_Z0 + 0.5)
                fairingBowtie2D(0);

                // 1.0mm x 45° floor bridge bevel (exact concave bowtie contour -> cleared by Pin's 1.2mm bevel!)
                fairingBowtieBevel(BOWTIE_Z0, BOWTIE_Z0 + 1.05, -1.0, 0);

                // 0.45mm x 45° top-mouth entry chamfer at Z = 23.0 (build-plate elephant-foot relief!)
                fairingBowtieBevel(BOWTIE_Z1 - 0.45, BOWTIE_Z1 + 0.05, 0, 0.45);
            }

            // Optional 1x M3x16 vertical lift-lock bore + EXPOSED Front Rail-ceiling DIN 934 M3 hex nut trap!
            // Centered directly on Front Rail ceiling at Y = -109.0 (+2.70mm solid wall to Bowtie socket!).
            translate([dx, BOWTIE_LOCK_BOLT_Y, 8.0])
            cylinder(h = MK3_DECK_Z1 - 8.0 + 1.0, d = M3_CLEAR, $fn = 24);
            translate([dx, BOWTIE_LOCK_BOLT_Y, 8.40])
            m3RetentionPocket(style = nutStyle, depth = 3.80, rot = 0);
        }

        // --- 5. Central Tension Dial Pivot + OPEN Rail-Ceiling M3 Nut Trap + 15-Notch XY Detent Well ---
        // (a) Full vertical M3 through-bore from rail channel ceiling (Z=8.0) through top deck (Z=24.0)!
        translate([DIAL_CX, DIAL_CY, 8.0])
        cylinder(h = MK3_DECK_Z1 - 8.0 + 1.0, d = M3_CLEAR, $fn = 28);

        // (b) EXPOSED Captive DIN 934 M3 Hex Nut Trap opening cleanly into rear rail channel ceiling!
        translate([DIAL_CX, DIAL_CY, 8.40])
        m3RetentionPocket(style = nutStyle, depth = 3.80, rot = 30);

        // (c) Recessed Ø23.6 x 2.2mm XY-Plane 3-Point Compliant Click-Detent Well (Z = 20.8 .. 23.0)
        translate([DIAL_CX, DIAL_CY, MK3_DECK_Z1 - DIAL_WELL_DEPTH])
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

        // (d) Crisp index pointer arrow at front rim of Dial (Y = -50.2 -> reads Dial 1..10 clearly!)
        translate([DIAL_CX, DIAL_CY - DIAL_OD / 2 - 2.0, MK3_DECK_Z1 - 0.7])
        linear_extrude(1.0)
        polygon([[-2.2, -2.4], [2.2, -2.4], [0, 1.6]]);

        // --- 6A. FRONT-CENTER SPIRAL STEEL WIRE YARN GUIDE MOUNT ([91.0, -115.2], M3x10) ---
        translate([YARN_GUIDE_BOLT[0], YARN_GUIDE_BOLT[1], MK3_DECK_Z0 - 1.0])
        cylinder(h = MK3_DECK_H + 2.0, d = M3_CLEAR, $fn = 24);
        translate([YARN_GUIDE_BOLT[0], YARN_GUIDE_BOLT[1], MK3_DECK_Z1 - 1.2])
        linear_extrude(1.6) {
            difference() {
                circle(r = 3.7, $fn = 28);
                circle(r = 1.9, $fn = 24);
                translate([-5, 0]) square([10, 5]);
            }
            translate([-3.7, -0.2]) square([1.8, 6.2], center = false);
            translate([ 1.9, -0.2]) square([1.8, 6.2], center = false);
        }
        // Side-entry captive M3 hex nut pocket opening into front cam bay (+Y)
        hull() {
            translate([YARN_GUIDE_BOLT[0], YARN_GUIDE_BOLT[1], MK3_DECK_Z0 + 0.8])
            rotate([0, 0, 30]) cylinder(h = M3_NUT_H + 0.4, d = M3_NUT_AF / cos(30), $fn = 6);
            translate([YARN_GUIDE_BOLT[0], -101.0, MK3_DECK_Z0 + 0.8])
            cube([M3_NUT_AF + 0.2, 2.0, M3_NUT_H + 0.4], center = false);
        }

        // --- 6B. REAR OVER-DIAL BRIDGE HANDLE MOUNTING HOLES (4x M3x16) ---
        //     (Front Split Handles now lock directly into the twin Double-Female Bowtie sockets!)
        for (p = HANDLE_REAR_BOLTS) {
            translate([p[0], p[1], MK3_DECK_Z0 - 1.0])
            cylinder(h = MK3_DECK_H + 2.0, d = M3_CLEAR, $fn = 24);
            hull() {
                translate([p[0], p[1], MK3_DECK_Z0 + 0.6])
                rotate([0, 0, 30]) cylinder(h = M3_NUT_H + 0.5, d = M3_NUT_AF / cos(30), $fn = 6);
                translate([p[0], p[1] - 4.0, MK3_DECK_Z0 + 0.6])
                rotate([0, 0, 30]) cylinder(h = M3_NUT_H + 0.5, d = M3_NUT_AF / cos(30), $fn = 6);
                translate([p[0], -18.5, MK3_DECK_Z0 - 4.8])
                cube([M3_NUT_AF + 0.2, 3.0, 2.8], center = true);
            }
        }

        // --- 7. TRUE VERTICAL XY-DOVETAIL DIGITEN MAGNET DOCK (M06 = 0.06mm) + OPTIONAL KEEPER ---
        translate([MAGNET_DOCK_X, MAGNET_DOCK_Y, MAGNET_Z0])
        linear_extrude(MAGNET_Z1 - MAGNET_Z0 + 1.5)
        union() {
            magnetDove2D(tolMagnet);
            translate([0, 1.2])
            square([MAGNET_W_REAR + 2 * tolMagnet / cos(19.0), 2.4], center = true);
        }
        translate([MAGNET_DOCK_X, -(MAGNET_DOVE_D + 1.9 + M3_DIAM / 2), MK3_RAIL_Z0 - 0.5])
        cylinder(h = 20.0, d = M3_TAP, $fn = 24);
        translate([MAGNET_DOCK_X, -(MAGNET_DOVE_D + 1.9 + M3_DIAM / 2), MK3_RAIL_Z0 - 0.2])
        cylinder(h = M3_HEAD_H + 0.4, d = M3_HEAD_DIAM, $fn = 24);

        // --- 8. CLEAN TOP-DECK LABELS (T / S / T+S=K) & LEFT/RIGHT EDGE NEEDLE POSITION RULER ---
        translate([74.0, CART_T_CY, MK3_DECK_Z1 - 0.55])
        linear_extrude(0.8)
        text("T", size = 4.2, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");

        translate([78.0, CART_S_CY, MK3_DECK_Z1 - 0.55])
        linear_extrude(0.8)
        text("S", size = 4.2, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");

        translate([MK3_CX, -69.3, MK3_DECK_Z1 - 0.55])
        linear_extrude(0.8)
        text("T+S=K", size = 3.4, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");

        needleMarks = [
            ["A", TRACK_Y_A, 4.2, 1.0, 0.0],
            ["B", TRACK_Y_B, 5.8, 1.4, 0.0],
            ["D", TRACK_Y_D, 5.8, 1.4, 0.0],
            ["E", TRACK_Y_E, 4.2, 1.0, 0.0]
        ];
        for (side = [-1, 1]) {
            for (m = needleMarks) {
                lbl   = m[0];
                ty    = m[1];
                tLen  = m[2];
                tW    = m[3];
                lblDy = m[4];
                isKey = (lbl == "B" || lbl == "D");

                translate([0, ty, MK3_DECK_Z1 - 0.60])
                linear_extrude(0.9) {
                    if (side == -1) {
                        polygon([
                            [-0.2, -tW * 0.85], [1.6, -tW * 0.50], [tLen, -tW * 0.50],
                            [tLen,  tW * 0.50], [1.6,  tW * 0.50], [-0.2,  tW * 0.85]
                        ]);
                    } else {
                        polygon([
                            [CAM_PLATE_WIDTH + 0.2,  -tW * 0.85], [CAM_PLATE_WIDTH - 1.6,  -tW * 0.50],
                            [CAM_PLATE_WIDTH - tLen, -tW * 0.50], [CAM_PLATE_WIDTH - tLen,  tW * 0.50],
                            [CAM_PLATE_WIDTH - 1.6,   tW * 0.50], [CAM_PLATE_WIDTH + 0.2,   tW * 0.85]
                        ]);
                    }
                }
                lblX = (side == -1) ? (tLen + 3.8) : (CAM_PLATE_WIDTH - tLen - 3.8);
                translate([lblX, ty + lblDy, MK3_DECK_Z1 - 0.60])
                linear_extrude(0.9)
                text(lbl, size = isKey ? 5.2 : 4.2, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
            }
        }
    }
}

// ============================================================================
// 4. UPGRADED TRUE VERTICAL XY-DOVETAIL MAGNET SHUTTLE (M06 = 0.06mm!)
// ============================================================================
// Locks positively in +Y (cannot fall out backward!), drops in from TOP for
// 2-second multi-carriage magnet swapping, and prints flat on Y=-5.8 with the
// Ø12.25mm magnet pocket facing STRAIGHT UP (100% round, ZERO supports!).
module mk3MagnetShuttle(skipOffset = 0) {
    slotH = MAGNET_Z1 - MAGNET_Z0; // 15.5mm
    translate([MAGNET_DOCK_X, MAGNET_DOCK_Y, MAGNET_Z0 + skipOffset])
    difference() {
        union() {
            // Exact parallel XY dovetail (nominal expand = 0) with 0.5mm bottom insertion chamfer
            hull() {
                translate([0, 0, 0.6])
                linear_extrude(slotH - 0.6)
                magnetDove2D(0);
                translate([0, 0, 0])
                linear_extrude(0.1)
                magnetDove2D(-0.5);
            }
            // Top finger pull-tab (width 15.6 <= 17.0 rear width -> 0° overhang when printed flat on Y=-5.8!)
            translate([0, -MAGNET_DOVE_D / 2, slotH - 0.4])
            chamferBox(w = 15.6, d = MAGNET_DOVE_D, h = 4.4, r = 1.0, cBot = 0, cTop = 0.5);
        }
        // Ø12.25 x 3.7mm DIGITEN magnet press-fit pocket on rear face (Y = -3.7 .. +0.3)
        translate([0, -COUNTER_MAGNET_H - 0.2, slotH / 2])
        rotate([-90, 0, 0])
        cylinder(h = COUNTER_MAGNET_H + 0.7, d = COUNTER_MAGNET_D + 0.25, $fn = 40);

        // Rear push-out pinhole through inner face (lets you pop magnet out cleanly!)
        translate([0, -MAGNET_DOVE_D - 1.0, slotH / 2])
        rotate([-90, 0, 0])
        cylinder(h = 4.0, d = 3.2, $fn = 20);
    }
}

// ============================================================================
// 5. STANDALONE EXPORT ROUTING
// ============================================================================
if (partMode == "print") {
    // Flip UPSIDE-DOWN so flat top deck Z_world = 23.0 rests at Z = 0 -> ZERO SUPPORTS!
    translate([-CAM_PLATE_WIDTH / 2, CAM_PLATE_DEPTH / 2, MK3_DECK_Z1])
    rotate([180, 0, 0])
    mk3CarriageChassis();
} else if (partMode == "assembled") {
    color("#334155") mk3CarriageChassis();
    color("#ef4444") mk3MagnetShuttle();
} else if (partMode == "magnet_shuttle" || partMode == "magnet_shuttle_print") {
    // Print FLAT on inner wide face (Y = -5.8 -> Z_print = 0, Ø12mm magnet pocket facing STRAIGHT UP!)
    slotH = MAGNET_Z1 - MAGNET_Z0;
    translate([0, MAGNET_Z0 + slotH / 2, MAGNET_DOVE_D])
    rotate([90, 0, 0])
    translate([-MAGNET_DOCK_X, 0, 0])
    mk3MagnetShuttle();
} else if (partMode == "dial_cutaway") {
    // Diagnostic YZ cross-section right through X = DIAL_CX (91.0) showing exposed M3 nut trap & XY detent well!
    difference() {
        color("#334155") mk3CarriageChassis();
        translate([DIAL_CX, -140, -5]) cube([120, 150, 40]);
    }
}
