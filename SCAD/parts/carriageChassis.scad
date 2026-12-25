/*
 * MkIII Reinforced Carriage Chassis & DIGITEN Counter Magnet Shuttle
 *
 * Major upgrades over Scarlet MkII (`backPlate.scad`):
 *   1. Rigid 8.0mm box-frame deck (8x bending stiffness vs. MkII's 4mm plate)
 *   2. Zero SVG dependencies — precision Y-slots for linear-sliding Stitch Cams,
 *      rectangular anti-rotation chimneys for SLIP & TUCK cam lift gates, and
 *      M3-bolted pockets for replaceable Rear & Front Guard cams
 *   3. Low-friction guide rail channels with flared seam-crossing lead-ins and
 *      0.25mm PTFE/UHMW slick-tape relief pads
 *   4. Built-in 10-click Tension Dial detent ring on the glass-smooth top deck
 *   5. Integrated rear DIGITEN Ø12mm Magnet Dock (slide COUNT / SKIP shutter)
 *   6. 100% support-free PLA printing: print UPSIDE-DOWN (Z_world = 23.0 flat
 *      on the build plate -> zero warp, open rail grooves, mirror-smooth Yoke surface!)
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/carriageScrews.scad>;

partMode = "print"; // "print" | "assembled" | "magnet_shuttle" | "magnet_shuttle_print"

// ============================================================================
// 1. LOW-FRICTION GUIDE RAIL CHANNEL CUTTER (WITH PTFE RELIEF & FLARED LEAD-IN)
// ============================================================================
module mk3RailChannel(yCenter) {
    railW = 7.6;  // Matches roundedRail in backCover / spongeBar / needlebed_std
    railH = 8.0;
    clr   = MK3_RAIL_CLEAR; // 0.35mm running clearance
    ptfe  = MK3_PTFE_RECESS; // 0.25mm relief for optional 1/4" PTFE/UHMW tape
    wTot  = railW + 2 * (clr + ptfe); // 8.80mm inner flank width
    hTot  = railH + clr + 0.20;       // 8.55mm ceiling height (Z = 0 .. 8.55)
    bev   = 1.4; // 45-deg roof bevel so ceiling bridges cleanly upside-down!

    // Main longitudinal rail groove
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

    // Flared lead-in funnels at X = 0 and X = CAM_PLATE_WIDTH (zero seam catch!)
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
// 2. LINEAR STITCH CAM Y-GUIDE SLOT CUTTER
// ============================================================================
module stitchGuideSlot(bossXY) {
    slotW   = 7.0 + 2 * tolSlide; // 7.50mm wide slot for 7.0mm Stitch Cam shoulder boss
    slotLen = STITCH_STROKE + 0.5; // 6.0mm travel (dy from 0 down to -5.5)
    // Boss sits at bossXY at Tightest (dy=0) and bossXY-[0,5.5] at Loosest
    hull() {
        translate([bossXY[0], bossXY[1] + 0.2, MK3_DECK_Z0 - 1])
        cylinder(h = MK3_DECK_H + 2, d = slotW, $fn = 24);
        translate([bossXY[0], bossXY[1] - STITCH_STROKE - 0.2, MK3_DECK_Z0 - 1])
        cylinder(h = MK3_DECK_H + 2, d = slotW, $fn = 24);
    }
}

// ============================================================================
// 3. MKIII CARRIAGE CHASSIS (WORLD COORDINATES: Z in [0.5, 23.0])
// ============================================================================
module mk3CarriageChassis() {
    difference() {
        union() {
            // (a) Main reinforced 8.0mm chassis deck (Z = 15.0 .. 23.0)
            //     With clean 45-deg top & bottom chamfers and R4.0 outer corners
            translate([CAM_PLATE_WIDTH / 2, -CAM_PLATE_DEPTH / 2, MK3_DECK_Z0])
            chamferBox(
                w = CAM_PLATE_WIDTH,
                d = CAM_PLATE_DEPTH,
                h = MK3_DECK_H,
                r = 4.0,
                cBot = 0.6,
                cTop = elephantChamfer // Z=23.0 touches build plate upside-down!
            );

            // (b) Rear Guide Rail Runner block (Y in [-33.0, 0.0], Z in [0.5, 15.6])
            //     Rounded external ends so carriage glides cleanly without sharp corners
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
            //     Clears Hold E-needles & Hold Flipper swing cleanly!
            translate([CAM_PLATE_WIDTH / 2, -112.0, MK3_RAIL_Z0])
            chamferBox(
                w = CAM_PLATE_WIDTH,
                d = 18.0,
                h = MK3_DECK_Z0 - MK3_RAIL_Z0 + 0.6,
                r = 4.0,
                cBot = 1.2,
                cTop = 0
            );

            // (d) MKIII v2.4 TWIN HEAVY-DUTY FRONT DOVETAIL TENONS (ZERO-HARDWARE FAIRING LOCK!)
            //     Protrudes forward from Y = -121.0 to Y = -132.0 across Z = 10.5 .. 23.0 (12.5mm engagement!)
            //     Prints UPSIDE-DOWN starting DEAD FLAT at Z_world = 23.0 -> LITERAL 0.0° OVERHANG!
            for (dx = FAIRING_DOVE_XS) {
                translate([dx, 0, 0])
                difference() {
                    // Extruded male dovetail trapezoid with 45-deg bottom lead-in chamfer (Z = 10.5..11.5)
                    hull() {
                        translate([0, 0, FAIRING_DOVE_Z0 + 1.0])
                        linear_extrude(FAIRING_DOVE_Z1 - FAIRING_DOVE_Z0 - 1.0)
                        polygon([
                            [-FAIRING_DOVE_W_ROOT / 2, FAIRING_DOVE_Y0 + 1.0],
                            [ FAIRING_DOVE_W_ROOT / 2, FAIRING_DOVE_Y0 + 1.0],
                            [ FAIRING_DOVE_W_TIP  / 2, FAIRING_DOVE_Y0 - FAIRING_DOVE_DEPTH],
                            [-FAIRING_DOVE_W_TIP  / 2, FAIRING_DOVE_Y0 - FAIRING_DOVE_DEPTH]
                        ]);
                        // 1.0mm x 45-deg chamfer at bottom edge (Z = 10.5) for effortless upward Fairing slide-in!
                        translate([0, 0, FAIRING_DOVE_Z0])
                        linear_extrude(0.1)
                        polygon([
                            [-(FAIRING_DOVE_W_ROOT / 2 - 0.8), FAIRING_DOVE_Y0 + 1.0],
                            [ (FAIRING_DOVE_W_ROOT / 2 - 0.8), FAIRING_DOVE_Y0 + 1.0],
                            [ (FAIRING_DOVE_W_TIP  / 2 - 0.9), FAIRING_DOVE_Y0 - FAIRING_DOVE_DEPTH + 0.9],
                            [-(FAIRING_DOVE_W_TIP  / 2 - 0.9), FAIRING_DOVE_Y0 - FAIRING_DOVE_DEPTH + 0.9]
                        ]);
                    }
                    // Horizontal 45-deg Snap-Detent V-Groove at Z = FAIRING_SNAP_Z (16.5mm) on front face!
                    // Catches Fairing's integral compliant PLA snap tongue against downward gravity drop!
                    translate([0, FAIRING_DOVE_Y0 - FAIRING_DOVE_DEPTH, FAIRING_SNAP_Z])
                    rotate([0, 90, 0])
                    linear_extrude(FAIRING_DOVE_W_TIP + 2, center = true)
                    polygon([[-1.3, -0.3], [1.3, -0.3], [0, 1.1]]);
                }
            }
        }

        // --- 1. Low-friction guide rail channels (backRail @ -22.5, frontRail @ -109.0) ---
        mk3RailChannel(-BACK_COVER / 2);                    // Y = -22.5
        mk3RailChannel(-(NEEDLE_BED_DEPTH - COMB) + SPONGE_BAR / 2); // Y = -109.0

        // --- 2. Four parallel linear Y-slots for Left & Right Stitch Cams ---
        stitchGuideSlot(STITCH_BOSS_R1);
        stitchGuideSlot(STITCH_BOSS_R2);
        stitchGuideSlot(STITCH_BOSS_L1);
        stitchGuideSlot(STITCH_BOSS_L2);

        // --- 3. Retractable SLIP & TUCK Cam Underside Pockets (Z=15..20) + Double-Flat Anti-Rotation Roof Bores ---
        //     Opens straight UP when printed upside-down -> 0.0° overhang! Leaves solid 3.0mm top roof (Z=20..23)!
        //     Allows 6.2mm cam blades (Z=2.2..8.4) to retract +11.2mm to Z=13.4..19.6 (+3-4.5mm clear of KR830 butts!)
        translate([0, 0, MK3_DECK_Z0 - 0.1])
        linear_extrude(MK3_RETRACT_POCKET_Z1 - MK3_DECK_Z0 + 0.1) {
            offset(delta = tolLoose) raisingUpperProfile2D(r = 1.5);
            offset(delta = tolLoose) raisingLowerProfile2D(r = 1.4);
        }

        // Double-flat anti-rotation key bores (Ø7.3mm clipped to 5.7mm in Y -> fits Ø6.8x5.2mm key stem cleanly!)
        for (p = [SLIP_POST_XY, TUCK_POST_XY]) {
            translate([p[0], p[1], MK3_DECK_Z0 - 1])
            linear_extrude(MK3_DECK_H + 2)
            intersection() {
                circle(d = 6.8 + 2 * tolSlide, $fn = 28);
                square([8.0, 5.2 + 2 * tolSlide], center = true);
            }
        }

        // --- 4. Front Guard T-flange + twin-bump mounting pocket (Z = 15.0 .. 18.3, above needle butts!) ---
        translate([0, 0, MK3_DECK_Z0 - 0.1])
        linear_extrude(3.4)
        offset(delta = tolSlide) {
            frontGuardFlange2D(r = 1.5);
            frontGuardBlade2D(r = 0.8);
        }

        // Front Guard 3x M3 bolts (countersunk from top deck Z=23.0; 0.2mm bridge for upside-down print)
        for (p = FRONT_GUARD_BOLTS) {
            translate([p[0], p[1], MK3_DECK_Z1 - M3_HEAD_H - 0.2])
            cylinder(h = M3_HEAD_H + 1.0, d = M3_HEAD_DIAM, $fn = 28);
            translate([p[0], p[1], MK3_DECK_Z0 - 1])
            cylinder(h = MK3_DECK_H - M3_HEAD_H - layerHeight + 0.8, d = M3_CLEAR, $fn = 28);
        }

        // --- 5. Rear Guard Cam 3x M3 bolts + 2 alignment dowel sockets ---
        // Bolts enter upward from Rear Guard underside into top hex nut pockets at Z=23.0
        for (p = REAR_GUARD_BOLTS) {
            translate([p[0], p[1], MK3_DECK_Z1 - M3_NUT_H - 0.4])
            m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 1.0, rot = 0);
            translate([p[0], p[1], MK3_DECK_Z0 - 1])
            cylinder(h = MK3_DECK_H - M3_NUT_H - layerHeight + 0.6, d = M3_CLEAR, $fn = 28);
        }
        // Alignment dowel sockets (4.0mm + tolSlide) on Z=15.0 underside
        for (dx = [52.0, 130.0]) {
            translate([dx, -48.5, MK3_DECK_Z0 - 0.1])
            cylinder(h = 2.2, d = 4.0 + 2 * tolSlide, $fn = 24);
        }

        // --- 6. Central Tension Dial M3 pivot bore + captive hex nut pocket + 10 detent dimples ---
        translate([DIAL_CX, DIAL_CY, MK3_DECK_Z0 - 1])
        cylinder(h = MK3_DECK_H + 2, d = M3_CLEAR, $fn = 28);
        // Captive hex nut trap on underside (opens UPWARD when printed upside-down -> ZERO supports!)
        translate([DIAL_CX, DIAL_CY, MK3_DECK_Z0 - 0.1])
        m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 0.8, rot = 30);

        // 10 tactile click detent dimples on top deck Z=23.0 (R = 5.8mm under hub, 100% clear of Yoke!)
        for (i = [0 : 9]) {
            ang = -90 + i * (DIAL_SWEEP_DEG / 9.0);
            translate([DIAL_CX + 5.8 * cos(ang), DIAL_CY + 5.8 * sin(ang), MK3_DECK_Z1 - 0.65])
            cylinder(h = 1.0, d1 = 1.2, d2 = 2.2, $fn = 16);
        }
        // Index notch arrow at rear edge of dial (Y = -48.0 -> Dial pointer reads clearly!)
        translate([DIAL_CX, DIAL_CY - DIAL_OD / 2 - 2.2, MK3_DECK_Z1 - 0.7])
        linear_extrude(1.0)
        polygon([[-2.2, -2.5], [2.2, -2.5], [0, 1.5]]);

        // --- 7. Left & Right Hold (N / H) Flipper pivot bores + top detent pockets ---
        for (side = [-1, 1]) {
            p = (side == -1) ? HOLD_PIVOT_L : HOLD_PIVOT_R;
            translate([p[0], p[1], MK3_DECK_Z0 - 1])
            cylinder(h = MK3_DECK_H + 2, d = M3_CLEAR + 0.15, $fn = 28);

            // Detent dimples on top deck for H (0 deg) and N (27 deg) lever snaps
            for (ang = [0, HOLD_ANGLE_N]) {
                a = (side == -1) ? (180 + ang) : (-ang);
                translate([p[0] + 11.0 * cos(a), p[1] + 11.0 * sin(a), MK3_DECK_Z1 - 0.7])
                cylinder(h = 1.2, d1 = 1.4, d2 = 2.8, $fn = 16);
            }
        }

        // --- 8A. FRONT-CENTER SPIRAL STEEL WIRE YARN GUIDE MOUNT ([91.0, -115.2], M3x10 + ANTI-ROTATION GROOVE!) ---
        //     Captive side-entry DIN 934 M3 hex nut slot opens out front wall Y=-121.0 (locked in by Fairing!)
        translate([YARN_GUIDE_BOLT[0], YARN_GUIDE_BOLT[1], 13.0])
        cylinder(h = MK3_DECK_Z1 - 12.0, d = M3_CLEAR, $fn = 28);
        translate([YARN_GUIDE_BOLT[0], YARN_GUIDE_BOLT[1], 17.6])
        rotate([0, 0, -90])
        sideEntryNutSlot(af = M3_NUT_AF, h = M3_NUT_H + 0.15, slotLen = 11.0, rot = 30);

        // Anti-rotation recessed 1.8mm wire-tail locking channel on top deck (Z = 21.8 .. 23.1)
        // v2.6: Horseshoe wraps FRONT (-Y) of M3 screw and exits REARWARD (+Y, toward Tension Dial!)
        // so the spiral guide rises cleanly toward the Tension Dial with its open mouth facing +Y!
        translate([YARN_GUIDE_BOLT[0], YARN_GUIDE_BOLT[1], MK3_DECK_Z1 - 1.2])
        linear_extrude(1.6) {
            difference() {
                circle(r = 3.7, $fn = 28);
                circle(r = 1.9, $fn = 24);
                translate([-5, 0]) square([10, 5]);
            }
            // Twin straight REARWARD (+Y) exit grooves (supports left-hand OR right-hand wound spiral wires!)
            translate([-3.7, -0.2]) square([1.8, 6.2], center = false);
            translate([ 1.9, -0.2]) square([1.8, 6.2], center = false);
        }

        // --- 8B. OPTION B: FRONT SPLIT TWIN-WING HANDLE MOUNTS (4x M3x16 + FRONT SIDE-ENTRY NUT SLOTS!) ---
        //     100% accessible from front wall Y=-121.0; completely clear of dovetails at X=36 & X=146!
        for (p = HANDLE_FRONT_BOLTS) {
            translate([p[0], p[1], 13.0])
            cylinder(h = MK3_DECK_Z1 - 12.0, d = M3_CLEAR, $fn = 28);
            translate([p[0], p[1], 17.6])
            rotate([0, 0, -90])
            sideEntryNutSlot(af = M3_NUT_AF, h = M3_NUT_H + 0.15, slotLen = 11.0, rot = 30);
        }

        // --- 8C. OPTION A: REAR OVER-DIAL BRIDGE HANDLE MOUNTS (4x M3x16 + BOTTOM-ACCESS 45° HEX CHIMNEYS!) ---
        //     Sits at Y=-12.5 (+5.6mm clear of rear rail, +1.7mm clear of Magnet Dock!).
        //     Bottom access bore Z=0.4..11.5 -> captive hex seat Z=11.5..14.5 -> 45° cone Z=14.5..16.2 -> ZERO overhangs!
        for (p = HANDLE_REAR_BOLTS) {
            translate([p[0], p[1], 13.5])
            cylinder(h = MK3_DECK_Z1 - 12.5, d = M3_CLEAR, $fn = 28);
            // 45° self-supporting conical roof (prints UP cleanly when Chassis inverted!)
            translate([p[0], p[1], 14.4])
            cylinder(h = 1.8, d1 = 6.35, d2 = M3_CLEAR, $fn = 24);
            // Captive DIN 934 M3 hex nut seat (Z = 11.2 .. 14.5)
            translate([p[0], p[1], 11.2])
            m3RetentionPocket(style = nutStyle, depth = 3.4, rot = 0);
            // Open underside nut-insertion chimney (Z = 0.4 .. 11.3, 45° flare to Ø7.2mm!)
            translate([p[0], p[1], 0.4])
            cylinder(h = 10.9, d1 = 7.2, d2 = 6.35, $fn = 24);
        }

        // --- 9. Rear DIGITEN Ø12mm Magnet Dock (dovetail receiver slot on rear wall Y = 0) ---
        // Magnet centerline at X = MAGNET_DOCK_X (148), Z = 15.0 (clears backRail Z<=8.55!)
        translate([MAGNET_DOCK_X, 0.1, 15.0])
        rotate([90, 0, 0])
        linear_extrude(5.6)
        polygon([
            [-9.5, -7.5],
            [ 9.5, -7.5],
            [ 7.5,  8.5],
            [-7.5,  8.5]
        ]);
        // M3 retention/slide-stop hole behind magnet dock (accessible from rear)
        translate([MAGNET_DOCK_X, -9.0, 15.0])
        rotate([-90, 0, 0])
        cylinder(h = 10.0, d = M3_TAP, $fn = 24);

        // --- 10. Clean engraved top-deck indicator labels (0.6mm deep on Z=23.0, zero overhang!) ---
        translate([SLIP_POST_XY[0] - 24, SLIP_POST_XY[1] - 2.0, MK3_DECK_Z1 - 0.55])
        linear_extrude(0.8)
        text("SLIP", size = 4.2, halign = "center", font = "Liberation Sans:style=Bold");

        translate([TUCK_POST_XY[0] + 24, TUCK_POST_XY[1] - 2.0, MK3_DECK_Z1 - 0.55])
        linear_extrude(0.8)
        text("TUCK", size = 4.2, halign = "center", font = "Liberation Sans:style=Bold");

        // --- 11. LEFT & RIGHT EDGE NEEDLE POSITION RULER (A / B / D / E on Z = 23.0!) ---
        //     Exact butt center alignment lines so knitter can read needle positions on BOTH sides:
        //       A = -49.0 (OOW), B = -59.5 (Work/Home), D = -79.5 (Pre-Select), E = -99.5 (Hold)
        //     B & D receive bold emphasized pointer ticks for instant visual alignment!
        needleMarks = [
            ["A", TRACK_Y_A, 4.2, 1.0,  0.0],
            ["B", TRACK_Y_B, 5.8, 1.4,  0.0],
            ["D", TRACK_Y_D, 5.8, 1.4,  0.0],
            ["E", TRACK_Y_E, 4.2, 1.0, -3.5] // E letter shifted -3.5mm forward to clear Hold lever at H (-95.2)!
        ];
        for (side = [-1, 1]) {
            for (m = needleMarks) {
                lbl   = m[0];
                ty    = m[1];
                tLen  = m[2];
                tW    = m[3];
                lblDy = m[4];
                isKey = (lbl == "B" || lbl == "D");

                // Crisp edge pointer bar + triangular V-pointer right at outer deck edge (X=0 / X=182)
                translate([0, ty, MK3_DECK_Z1 - 0.60])
                linear_extrude(0.9) {
                    if (side == -1) {
                        // Left edge (X = -0.2 .. tLen)
                        polygon([
                            [-0.2, -tW * 0.85],
                            [ 1.6, -tW * 0.50],
                            [tLen, -tW * 0.50],
                            [tLen,  tW * 0.50],
                            [ 1.6,  tW * 0.50],
                            [-0.2,  tW * 0.85]
                        ]);
                    } else {
                        // Right edge (X = CAM_PLATE_WIDTH - tLen .. CAM_PLATE_WIDTH + 0.2)
                        polygon([
                            [CAM_PLATE_WIDTH + 0.2,  -tW * 0.85],
                            [CAM_PLATE_WIDTH - 1.6,  -tW * 0.50],
                            [CAM_PLATE_WIDTH - tLen, -tW * 0.50],
                            [CAM_PLATE_WIDTH - tLen,  tW * 0.50],
                            [CAM_PLATE_WIDTH - 1.6,   tW * 0.50],
                            [CAM_PLATE_WIDTH + 0.2,   tW * 0.85]
                        ]);
                    }
                }

                // Bold engraved position letter right beside pointer tick (100% clear of bolts & Yoke!)
                lblX = (side == -1) ? (tLen + 3.8) : (CAM_PLATE_WIDTH - tLen - 3.8);
                translate([lblX, ty + lblDy, MK3_DECK_Z1 - 0.60])
                linear_extrude(0.9)
                text(
                    lbl,
                    size   = isKey ? 5.2 : 4.2,
                    halign = "center",
                    valign = "center",
                    font   = "Liberation Sans:style=Bold"
                );
            }
        }
    }
}

// ============================================================================
// 4. REAR DIGITEN Ø12mm MAGNET SHUTTLE (SLIDE IN = COUNT / SLIDE UP = SKIP)
// ============================================================================
// Holds DIGITEN's included Ø12.0 x 3.5mm neodymium magnet flush at Y = 0
module mk3MagnetShuttle(skipOffset = 0) {
    clr = tolSlide;
    translate([MAGNET_DOCK_X, 0, 15.0 + skipOffset])
    difference() {
        union() {
            // Dovetail plug mating into chassis rear wall (Y in [-5.2, 0.0])
            rotate([90, 0, 0])
            linear_extrude(5.2)
            polygon([
                [-(9.5 - clr), -7.2],
                [ (9.5 - clr), -7.2],
                [ (7.5 - clr),  8.0],
                [-(7.5 - clr),  8.0]
            ]);
            // Grip tab at top (Z = 8.0 .. 11.5) for effortless finger slide COUNT <-> SKIP
            translate([0, -2.6, 9.6])
            chamferBox(w = 14.0, d = 5.2, h = 3.2, r = 1.0, cBot = 0, cTop = 0.5);
        }
        // Ø12.0mm magnet press-fit pocket on rear face (Y = -3.7 .. +0.2)
        translate([0, -COUNTER_MAGNET_H - 0.2, 0])
        rotate([-90, 0, 0])
        cylinder(h = COUNTER_MAGNET_H + 0.5, d = COUNTER_MAGNET_D + 0.25, $fn = 36);

        // Rear push-out pinhole (lets you swap magnet easily!)
        translate([0, -6.0, 0])
        rotate([-90, 0, 0])
        cylinder(h = 4.0, d = 3.2, $fn = 20);
    }
}

// ============================================================================
// 5. STANDALONE EXPORT ROUTING
// ============================================================================
if (partMode == "print") {
    // Flip UPSIDE-DOWN so flat top deck Z_world=23.0 rests at Z=0 -> ZERO SUPPORTS!
    translate([-CAM_PLATE_WIDTH / 2, CAM_PLATE_DEPTH / 2, MK3_DECK_Z1])
    rotate([180, 0, 0])
    mk3CarriageChassis();
} else if (partMode == "assembled") {
    color("#334155") mk3CarriageChassis();
    color("#ef4444") mk3MagnetShuttle();
} else if (partMode == "magnet_shuttle" || partMode == "magnet_shuttle_print") {
    // Print flat on rear-inner face (Y=-5.2 rotates to Z=0.00, magnet pocket facing UP -> ZERO supports!)
    rotate([-90, 0, 0])
    translate([-MAGNET_DOCK_X, 0, -15.0])
    mk3MagnetShuttle();
}
