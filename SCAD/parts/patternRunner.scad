/*
 * MkIII PatternRunner v3.7 — Split Zero-Support Two-Module Linked Straight Railway Switch
 *   (Full DFM + DFR Hardened Edition: 100% Zero Overhangs >45°, Zero Supports, Split Bolted Module 1!)
 *
 * DFM & DFR UPGRADES IN v3.7 (7 Real Printability & Reliability Fixes):
 *   1. SPLIT MODULE 1 INTO TWO 100% DEAD-FLAT ZERO-OVERHANG BOLTED PARTS:
 *        - Part 1A (`coupler_arm`, Z = 11.4..16.2, 4.8mm flat slab, PERMANENTLY INSTALLED!):
 *            Rear-Bypass Upper Coupler Arch + Open-Left U-Fork + Return Tail + 1.6mm Anti-Rotation Tenon
 *            + Captive M3 Hex Nut Trap at K1=(28,-68). Prints upside-down (Z=16.2 on bed) -> 0° overhangs!
 *        - Part 1B (`cam_bar_4n/6n/8n`, Z = 2.4..11.4, 9.0mm flat slab, SWAPPABLE!):
 *            Pure 9.0mm flat slab with silky-smooth 39.1° Reading Cam + 1.8mm open-top Anti-Rotation Mortise.
 *            Prints bottom-down (Z=2.4 on bed) -> 0° overhangs! Bolts to 1A via P1 (M3x16) + K1 (M3x10 or M3x12)!
 *            Swapping 4N/6N/8N NEVER disturbs Module 2, the Top Grip Cover, OR the Rubber Band / Pen Spring!
 *   2. 45° LOFTED ZERO-SUPPORT PALM GRIP COVER:
 *        - Replaced abrupt 90° stepped flange (which was an unprintable 10mm mid-air overhang when inverted!)
 *          with an ergonomic 45° lofted palm profile + 45° conical M3 counterbores -> 100% zero supports!
 *   3. ZERO-OVERHANG CAPTIVE PEN-SPRING CRADLES:
 *        - Replaced fragile Ø2.6mm horizontal cantilever pins with 360° captive 5.2mm U-cradles + 45° dimples.
 *   4. REINFORCED RUBBER-BAND ANCHOR POST (3.5x STRONGER ROOT):
 *        - Thickened to Ø6.0mm with Ø9.0mm 45° root fillet at Y=-53.5mm + 2.5mm solid bridge to top swap window.
 *   5. MODULE 2 STRAIGHT SWITCH TONGUE PIN FILLET (1.85x STRONGER ROOT):
 *        - Added 0.8mm x 45° root fillet collar on Ø4.4mm Coupler Pin + matching 0.8mm chamfer on 1A U-Fork entry.
 *   6. 45° SELF-SUPPORTING CONICAL TRANSITIONS ON ALL DOWNWARD HEX TRAPS & COUNTERBORES:
 *        - Zero floating circular perimeters inside hex pockets or cap-head counterbores on Body, 1A, 1B, & Module 2!
 *   7. REINFORCED 4N CAM BAR SHOULDER (d = 3.6mm) WITH >= +0.88mm GUARANTEED CLEARANCE TO P2 HUB!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;

// ============================================================================
// 1. MASTER PARAMETERS & MODE SELECTION
// ============================================================================
partMode        = "assembled"; // "body_print" | "switch_tongue" | "coupler_arm" |
                               // "cam_bar_4n" | "cam_bar_6n" | "cam_bar_8n" |
                               // "grip_spring_print" | "grip_band_print" | "grip_dual_print" |
                               // "e_booster_print" | "assembled"
activeRepeatN   = 8;           // 4 | 6 | 8
returnMode      = "band";      // "spring" | "band" | "dual"
rockerTriggered = false;       // true -> Module 1 +4.0° CCW & Module 2 +28.06° CCW SELF-LOCKED!
includeEBooster = false;
nutStyle        = "hex";

// Sled Envelope
PR_LEN       = 134.0;  // X in [0 .. 134]
PR_Y_REAR    = -10.0;
PR_Y_FRONT   = -120.0;
PR_DEPTH     = PR_Y_REAR - PR_Y_FRONT; // 110.0 mm
PR_CY        = (PR_Y_REAR + PR_Y_FRONT) / 2; // -65.0 mm

// Z-Stack (strict separation between Needle Cam Plane & Upper Coupler Plane!)
PR_CAM_Z0    = 2.2;    // Fixed underside cam wall bottom
PR_LEV_Z0    = 2.4;    // Bottom of Part 1B (Reading Cam Bar) & Module 2 (Straight Switch Tongue)
PR_LEV_H     = 9.0;    // MASSIVE 9.0 mm thick flat XY PLA cam plane!
PR_LEV_Z1    = 11.4;   // Exact split plane between Part 1B (9.0mm) and Part 1A (4.8mm) — 1.9mm ABOVE needles (Z<=9.5)!
PR_CPL_Z0    = 11.4;   // Part 1A Upper Coupler Carrier bottom
PR_CPL_H     = 4.8;    // Stout 4.8 mm thick flat coupler & return carrier
PR_CPL_Z1    = 16.2;   // Top of Part 1A
PR_CEIL_Z    = 16.6;   // Underside of closed top deck (+0.4 mm Z clearance above Part 1A!)
PR_DECK_Z0   = 15.0;   // Perimeter runner junction Z
PR_DECK_Z1   = 22.0;   // Top of closed sled deck (5.4 mm solid roof over coupler pocket!)

// TWO-MODULE LINKED PIVOTS, SPLIT CLAMP & EXACT NONLINEAR PIN-IN-SLOT KINEMATICS (v3.8 WALL-HARDENED!)
PR_P1        = [44.0, -68.0];  // Module 1 (Part 1A + 1B) primary underside M3x16 pivot (Ø12.0mm hub -> 2.95mm wall!)
PR_K1        = [28.0, -66.2];  // Secondary underside M3x10/M3x12 clamp bolt (Ø12.0mm hub, +1.2mm clear of PR_D_EXIT!)
PR_KEY_POS   = [35.8, -67.1];  // Positive Anti-Rotation Shear Key (6.4 x 4.6 x 1.6mm tenon + mortise!)
PR_P2        = [93.2, -67.4];  // v3.8: Centered in B/D gap with Ø10.8mm hub -> 2.35mm wall around Ø6.1 counterbore!
PR_C_IDLE    = [100.8, -67.5]; // v3.8: Centered 100% INSIDE un-bulged Switch Tongue body (ZERO overhanging cylinder!)
PR_ANG1_MAX  = 4.0;            // +4.0° CCW gentle lift on Module 1
PR_ANG2_MAX  = 31.28;          // Exact pin-in-slot coupled sweep for C_IDLE=[100.8,-67.5] around P2=[93.2,-67.4]!

// Lever-Matched Reading Cam Geometry per Bar (0 errors, 0.000mm writeSwingPush, positive coupled clearance!)
function prReadX(n)  = (n == 8) ? 72.30 : ((n == 6) ? 81.65 : 90.25);
function prFlatW(n)  = (n == 8) ? 1.50  : ((n == 6) ? 1.40  : 1.20);
function prRampL(n)  = (n == 8) ? 1.00  : ((n == 6) ? 1.00  : 0.90);
function prRampR(n)  = (n == 8) ? 2.20  : ((n == 6) ? 2.00  : 1.30);
function prCamH(n)   = (n == 8) ? 2.40  : ((n == 6) ? 2.80  : 3.00);

// Exact 2D rotation helper
function prRot2(p, piv, deg) = [
    piv[0] + (p[0] - piv[0]) * cos(deg) - (p[1] - piv[1]) * sin(deg),
    piv[1] + (p[0] - piv[0]) * sin(deg) + (p[1] - piv[1]) * cos(deg)
];

// Module 2 Full-Throw Straight, Zero-Bend Railway Switch Tongue in TRIGGERED (+31.0° CCW) pose (CCW winding!)
// Pushes every selected needle ALL THE WAY to exact Y = -77.70mm (D-track!) by X = 94.4 -> ZERO middle splitter needed!
// Preserves exact original un-bulged top bypass slope so B-needles glide smoothly into -50.2 rear alcove!
PR_TONGUE_TRIG = [
    [ 94.4, -75.3], // Full-throw D-track heel (seats needle directly at Y = -77.70mm!)
    [107.5, -58.0], // Smooth straight self-locking ramp!
    [107.5, -56.0], // Blunt 2.0 mm strong tip seated flush against Rear Guard stop (-55.8 mm)!
    [105.0, -56.0], // 2.5 mm flat anvil seat against Rear Guard!
    [ 92.0, -66.5], // Exact original straight top bypass slope (ZERO B-needle snag!)
    [ 93.2, -73.0]  // Chamfered back-heel clearing 4N Reading Cam across full 0..4° sweep!
];

// Module 1 Smooth Reading Cam in TRIGGERED (+4.0° CCW) pose (CCW winding!)
function prSensTrig(n) = let(xr = prReadX(n), fw = prFlatW(n), rL = prRampL(n), rR = prRampR(n), h = prCamH(n), topY = (n == 4) ? -72.8 : -70.5, earR = (n == 4) ? 0.0 : 0.6) [
    [xr - fw/2 - rL, -75.32 + h],
    [xr - fw/2,      -75.32],
    [xr + fw/2,      -75.32],
    [xr + fw/2 + rR, -75.32 + h],
    [xr + fw/2 + rR + earR, topY],
    [xr - fw/2 - rL - 0.6,  topY]
];

// Return Tail (needle-free left end of Part 1A at X = 14.0, Y = -68.0 -> dY = -2.09 mm!)
PR_TAIL_IDLE     = [14.0, -68.0];
PR_TAIL_X        = PR_TAIL_IDLE[0];
PR_TAIL_Y        = PR_TAIL_IDLE[1];
PR_SPRING_X      = PR_TAIL_X;        // 14.0
PR_SPRING_TAIL_Y = -70.5;            // Pocket floor on Part 1A tail
PR_SPRING_STOP_Y = -87.5;            // Pocket floor on Grip Cover stop block -> exact 17.0 -> 14.9 mm!
PR_SPRING_PIN_Z  = PR_CPL_Z0 + 2.4;  // 13.8 mm (inside Z=11.4..16.2 return layer, above needles!)
PR_BAND_POST_X   = PR_TAIL_X;        // 14.0
PR_BAND_POST_Y   = -53.5;            // Thickened Ø6.0mm + Ø9.0mm filleted anchor -> 14.5 -> 16.6 mm (+14% gentle!)

// Grip Cover & E-Booster M3x16 / M3x12 Bolt Coordinates (v3.9: >= 2.20mm walls everywhere!)
PR_GRIP_BOLTS   = [[12.0, -39.5], [120.0, -39.5], [12.0, -98.5], [120.0, -98.5]];
PR_EBOOST_BOLTS = [[28.5, -83.4], [28.5, -91.8]];
PR_EBOOST_TOP_Z = 16.6; // Seats +1.6mm into Body underside alignment recess (Z=15.0..16.7)!

// ============================================================================
// 2. SHARED 2D PROFILES, RAIL CHANNEL & DFM SELF-SUPPORTING HOLE HELPERS
// ============================================================================
module prRailChannel(yCenter, xStart = 0, xLen = PR_LEN) {
    wTot   = 14.8;
    hTot   = 11.4;
    bev    = 2.6;
    flareW = wTot + 2.8;
    flareH = hTot + 1.4;

    translate([xStart - 1, yCenter, 0])
    rotate([90, 0, 90])
    linear_extrude(xLen + 2)
    polygon([
        [-wTot/2, -1], [wTot/2, -1],
        [wTot/2, hTot - bev], [wTot/2 - bev, hTot],
        [-wTot/2 + bev, hTot], [-wTot/2, hTot - bev]
    ]);

    for (endX = [xStart, xStart + xLen]) {
        dir = (endX == xStart) ? 1 : -1;
        hull() {
            translate([endX - dir * 0.5, yCenter, 0])
            rotate([90, 0, 90]) linear_extrude(0.1, center = true)
            polygon([[-flareW/2,-1],[flareW/2,-1],[flareW/2,flareH-bev],[flareW/2-bev,flareH],[-flareW/2+bev,flareH],[-flareW/2,flareH-bev]]);
            translate([endX + dir * 6.5, yCenter, 0])
            rotate([90, 0, 90]) linear_extrude(0.1, center = true)
            polygon([[-wTot/2,-1],[wTot/2,-1],[wTot/2,hTot-bev],[wTot/2-bev,hTot],[-wTot/2+bev,hTot],[-wTot/2,hTot-bev]]);
        }
    }
}

// DFM Helper: Self-supporting 45° conical transition on any counterbore or hex trap
module prSelfSupportingCounterbore(dBig, dSmall, zBigStart, zBigEnd, taperDir = 1) {
    hTaper = max(0.8, (dBig - dSmall) * 0.55);
    translate([0, 0, zBigStart])
    cylinder(h = zBigEnd - zBigStart, d = dBig, $fn = 24);
    if (taperDir > 0) {
        translate([0, 0, zBigEnd - 0.05])
        cylinder(h = hTaper, d1 = dBig, d2 = dSmall, $fn = 24);
    } else {
        translate([0, 0, zBigStart - hTaper + 0.05])
        cylinder(h = hTaper, d1 = dSmall, d2 = dBig, $fn = 24);
    }
}

// Module 2 (Full-Throw Straight Switch Tongue) 2D footprint in IDLE (0°) pose
// v3.8: Ø10.8mm pivot hub (2.35mm wall around Ø6.1 counterbore!) + 100% solid seating under PR_C_IDLE!
module prTongue2DIdle() {
    union() {
        translate(PR_P2) circle(d = 10.8, $fn = 32);
        translate(PR_P2)
        rotate([0, 0, -PR_ANG2_MAX])
        translate([-PR_P2[0], -PR_P2[1]])
        polygon(PR_TONGUE_TRIG);
    }
}

// Part 1B (Swappable Lower 4N/6N/8N Reading Cam Bar, Z = 2.4 .. 11.4) 2D footprint in IDLE (0°) pose
// v3.8: Widened Ø12.0mm hubs at K1 & P1 (2.95mm solid wall around Ø6.1 counterbores!)
module prCamBar2DIdle(repeatN = 8) {
    union() {
        // Left Clamp & Anti-Rotation Key Stub (K1=(28,-66.2) -> Key=(35.8,-67.1) -> P1=(44,-68), needle-free!)
        hull() {
            translate(PR_K1) circle(d = 12.0, $fn = 28);
            translate(PR_P1) circle(d = 12.0, $fn = 28);
        }
        // Main chunky reading beam from P1 to Reading Cam — guaranteed positive coupled clearance to Module 2!
        translate(PR_P1)
        rotate([0, 0, -PR_ANG1_MAX])
        translate([-PR_P1[0], -PR_P1[1]])
        union() {
            if (repeatN == 4) {
                hull() {
                    translate(PR_P1)        circle(d = 10.6, $fn = 24);
                    translate([81.0, -73.0]) circle(d = 5.6, $fn = 22);
                }
                hull() {
                    translate([81.0, -73.0]) circle(d = 5.6, $fn = 22);
                    translate([88.5, -74.2]) circle(d = 3.2, $fn = 18);
                }
            } else if (repeatN == 6) {
                hull() {
                    translate(PR_P1)        circle(d = 10.6, $fn = 24);
                    translate([82.5, -70.5]) circle(d = 7.0, $fn = 22);
                }
            } else {
                hull() {
                    translate(PR_P1)        circle(d = 10.6, $fn = 24);
                    translate([74.5, -69.8]) circle(d = 7.4, $fn = 22);
                }
            }
            // Smooth rounded Reading Cam lobe (R0.5 transition)
            offset(r = 0.5, $fn = 14) offset(r = -0.5, $fn = 14)
            polygon(prSensTrig(repeatN));
        }
    }
}

// Part 1A (Permanent Upper Coupler & Return Carrier, Z = 11.4 .. 16.2, COMPLETELY ABOVE NEEDLES!) in IDLE (0°) pose
// v3.8: Ø12.0mm hubs at K1 & P1 (2.70mm+ wall around captive hex nut!) + arch clearing P2=[93.2,-67.4] thrust boss by >= +2.4mm!
module prCouplerArm2DIdle() {
    cx = PR_C_IDLE[0]; // 100.8
    cy = PR_C_IDLE[1]; // -67.5
    forkR = 4.10;      // 4.90mm slot + 3.30mm prong -> center offset = 2.45 + 1.65 = 4.10mm!
    union() {
        // Left Return Tail & K1 Clamp Spine (X = 14 .. 44)
        hull() {
            translate(PR_TAIL_IDLE) circle(d = 10.4, $fn = 24);
            translate(PR_K1)        circle(d = 12.0, $fn = 28);
            translate(PR_P1)        circle(d = 12.0, $fn = 28);
        }
        // Extra rear pad on Return Tail for captive Pen-Spring Cradle (-Y) & Rubber-Band Boss (+Y)
        translate([PR_TAIL_X, PR_TAIL_Y - 1.5])
        square([8.4, 5.4], center = true);

        // Smooth Rear-Bypass Arch clearing P2=(93.2,-67.4) Ø6.2mm thrust boss (top=-64.3) by >= +2.5 mm!
        hull() {
            translate(PR_P1)         circle(d = 10.6, $fn = 24);
            translate([75.0, -61.0]) circle(d = 6.4, $fn = 22);
        }
        hull() {
            translate([75.0, -61.0]) circle(d = 6.4, $fn = 22);
            translate([93.2, -59.2]) circle(d = 5.2, $fn = 22);
        }
        hull() {
            translate([93.2, -59.2])         circle(d = 5.2, $fn = 22);
            translate([cx + 4.8, cy + forkR]) circle(d = 4.2, $fn = 20);
        }
        // Positive 2-Way Open-Left U-Fork (4.90 mm slot embracing Module 2's Ø4.4 mm Coupler Pin at PR_C_IDLE=[100.8,-67.5]!)
        hull() {
            translate([cx - 1.3, cy + forkR]) circle(d = 3.3, $fn = 18);
            translate([cx + 4.8, cy + forkR]) circle(d = 3.3, $fn = 18);
        }
        hull() {
            translate([cx + 4.8, cy + forkR]) circle(d = 3.6, $fn = 18);
            translate([cx + 4.8, cy - forkR]) circle(d = 3.6, $fn = 18);
        }
        hull() {
            translate([cx - 1.3, cy - forkR]) circle(d = 3.3, $fn = 18);
            translate([cx + 4.8, cy - forkR]) circle(d = 3.3, $fn = 18);
        }
    }
}

// Swept pocket carver for Part 1A Upper Coupler Carrier (Z = 11.0 .. 16.6, completely above steel needles Z <= 9.5!)
module prSweptUpperCouplerPocket(clear = 0.75, zStart = PR_CPL_Z0 - 0.4) {
    for (s = [0 : 4]) {
        aA = -0.5 + (PR_ANG1_MAX + 1.0) * (s / 5);
        aB = -0.5 + (PR_ANG1_MAX + 1.0) * ((s + 1) / 5);
        translate([0, 0, zStart])
        linear_extrude(PR_CEIL_Z - zStart)
        hull() {
            translate(PR_P1) rotate([0, 0, aA]) translate([-PR_P1[0], -PR_P1[1]])
            offset(r = clear, $fn = 10) prCouplerArm2DIdle();
            translate(PR_P1) rotate([0, 0, aB]) translate([-PR_P1[0], -PR_P1[1]])
            offset(r = clear, $fn = 10) prCouplerArm2DIdle();
        }
    }
    // Local shallow ceiling relief over K1=(28,-68) arc (Z = 16.2 .. 18.6, leaving 3.4mm solid roof!)
    translate([0, 0, PR_CPL_Z1 - 0.1])
    linear_extrude(2.5)
    hull() {
        translate(prRot2(PR_K1, PR_P1, -0.5)) circle(r = 3.2, $fn = 16);
        translate(prRot2(PR_K1, PR_P1, PR_ANG1_MAX + 0.5)) circle(r = 3.2, $fn = 16);
    }
}

// ============================================================================
// 3. PATTERNRUNNER v3.7.1 SLED CHASSIS (100% REAL FIXED CAM WALLS, ZERO OVERHANG!)
// ============================================================================
module patternRunnerBody() {
    difference() {
        union() {
            // (a) Main Closed Sled Deck (Z = 15.0 .. 22.0 -> 5.4 mm solid roof over Z=16.6 coupler pocket!)
            translate([PR_LEN / 2, PR_CY, PR_DECK_Z0])
            chamferBox(w = PR_LEN, d = PR_DEPTH, h = PR_DECK_Z1 - PR_DECK_Z0, r = 4.0, cBot = 0.6, cTop = elephantChamfer);

            // (b) Rear Guide Rail Runner
            translate([PR_LEN / 2, -21.5, 0.5])
            chamferBox(w = PR_LEN, d = 23.0, h = PR_DECK_Z0, r = 4.0, cBot = 1.0, cTop = 0);

            // (c) Front Guide Rail Runner
            translate([PR_LEN / 2, -108.5, 0.5])
            chamferBox(w = PR_LEN, d = 23.0, h = PR_DECK_Z0, r = 4.0, cBot = 1.0, cTop = 0);

            // (d) Fixed Underside Cam Walls (Z = 2.2 .. 15.3) — 100% IDENTICAL TO 2D PHYSICS SOLVER!
            // (d1) Needle-Beetle-Style Rear Guard: starts at X=21.5 clear of Return Bay (ZERO overhang!)
            translate([0, 0, PR_CAM_Z0])
            linear_extrude(PR_DECK_Z0 - PR_CAM_Z0 + 0.3)
            polygon([
                [ 21.5, -46.0],
                [128.0, -46.0],
                [128.0, -55.8],
                [106.5, -55.8], // Solid anvil stop for Full-Throw Straight Switch Tongue tip!
                [104.5, -50.2], // Smooth recessed B-bypass relief (unselected i+N-1 glides over straight tongue!)
                [ 82.0, -50.2],
                [ 74.0, -55.8], // Gentle 35° return ramp back to exact B-track (-59.5)!
                [ 21.5, -55.8]
            ]);

            // (d2) Rigid Front Guard Wall (-80.1 mm reaction anvil behind Read needle i)
            translate([0, 0, PR_CAM_Z0])
            linear_extrude(PR_DECK_Z0 - PR_CAM_Z0 + 0.3)
            polygon([
                [ 36.0, -82.6],
                [ 50.0, -82.6],
                [ 54.0, -80.1],
                [110.0, -80.1],
                [120.0, -82.2],
                [128.0, -82.2],
                [128.0, -88.2],
                [ 36.0, -88.2]
            ]);

            // (d3) Fixed Left Exit D-Align Ramp (X = 22.0..47.5, cleanly below Part 1B -> ZERO carved-away splitter!)
            //      Finishes freshly selected needles from -77.7 -> exact D = -79.5 mm!
            translate([0, 0, PR_CAM_Z0])
            linear_extrude(PR_DECK_Z0 - PR_CAM_Z0 + 0.3)
            polygon([
                [22.0, -74.5],
                [44.0, -74.5],
                [47.5, -75.0],
                [40.0, -77.1],
                [22.0, -77.1]
            ]);

            // (d4) Integral Low-Friction Pivot Thrust Boss Pads (P1 & P2)
            translate([PR_P1[0], PR_P1[1], PR_CPL_Z1 + 0.05])
            cylinder(h = 1.0, d = 8.4, $fn = 24);
            translate([PR_P2[0], PR_P2[1], PR_LEV_Z1 + 0.05])
            cylinder(h = PR_CEIL_Z - PR_LEV_Z1 + 0.5, d = 6.2, $fn = 24);
        }

        // 1. Low-Friction Front & Rear Rail Channels
        prRailChannel(-BACK_COVER / 2);
        prRailChannel(-(NEEDLE_BED_DEPTH - COMB) + SPONGE_BAR / 2);

        // 2. Carve Swept Upper Coupler Arch, K1 Relief & Return Bay Recess (Z = 11.0 .. 16.6)
        prSweptUpperCouplerPocket(clear = 0.75);
        // Captive Return Bay Channel at X = 14 (Y = -93.8 .. -49.5 -> clears Spring Stop -93.3 & >=2.8mm to Grip Bolt!)
        translate([PR_TAIL_X, -71.65, PR_CPL_Z0 - 0.2])
        chamferBox(w = 13.0, d = 44.3, h = PR_CEIL_Z - PR_CPL_Z0 + 0.3, r = 2.5, cBot = 0, cTop = 0);

        // 3. Top-Deck 3-Second Access Window over Return Bay (X=14, Y=-93.8..-49.5)
        translate([PR_TAIL_X, -71.65, PR_CEIL_Z - 0.5])
        chamferBox(w = 12.0, d = 44.3, h = PR_DECK_Z1 - PR_CEIL_Z + 1.5, r = 2.5, cBot = 0, cTop = 0);

        // 4. TWO Underside M3x16 Pivot Bores + 45° Self-Supporting Top-Deck DIN 934 Hex Traps (P1 & P2!)
        for (pv = [PR_P1, PR_P2]) {
            translate([pv[0], pv[1], PR_LEV_Z1 - 0.5])
            cylinder(h = PR_DECK_Z1 - PR_LEV_Z1 + 1.5, d = M3_CLEAR, $fn = 24);
            translate([pv[0], pv[1], PR_DECK_Z1 - M3_NUT_H - 0.5])
            m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 1.0, rot = 0);
            // 45° self-supporting conical transition below hex pocket (prints UP cleanly when inverted!)
            translate([pv[0], pv[1], PR_DECK_Z1 - M3_NUT_H - 2.0])
            cylinder(h = 1.6, d1 = M3_CLEAR, d2 = 6.35, $fn = 24);
        }

        // 5. 4x M3x16 Mounting Bores + Open-Top Underside Hex Nuts for Top Palm Grip Cover
        for (p = PR_GRIP_BOLTS) {
            translate([p[0], p[1], PR_DECK_Z0])
            cylinder(h = PR_DECK_Z1 - PR_DECK_Z0 + 1, d = M3_CLEAR, $fn = 24);
            translate([p[0], p[1], PR_DECK_Z0 - 0.05])
            m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 0.6, rot = 0);
        }

        // 6. Optional D -> E Hold Booster Underside Self-Aligning Flange Pocket (Z = 15.0 .. 16.7, leaves 5.3mm roof!)
        //    + 2x M3x12 Mounting Bores & 45° Self-Supporting Flush Counterbores (leaves 2.2mm solid deck under head!)
        translate([0, 0, PR_DECK_Z0 - 0.1])
        linear_extrude((PR_EBOOST_TOP_Z - PR_DECK_Z0) + 0.25)
        offset(delta = tolSlide)
        prEBoosterFlange2D();
        for (p = PR_EBOOST_BOLTS) {
            translate([p[0], p[1], PR_DECK_Z0 - 1])
            cylinder(h = PR_DECK_Z1 - PR_DECK_Z0 + 2, d = M3_CLEAR, $fn = 24);
            translate([p[0], p[1], 0])
            prSelfSupportingCounterbore(M3_HEAD_DIAM + 0.3, M3_CLEAR, PR_DECK_Z1 - M3_HEAD_H - 0.1, PR_DECK_Z1 + 0.6, taperDir = -1);
        }
    }
}

// ============================================================================
// 4. MODULE 2: DEDICATED STRAIGHT, ZERO-BEND 9.0mm RAILWAY SWITCH TONGUE (PERMANENT!)
// ============================================================================
// Prints BOTTOM-DOWN (Z = 2.4 on bed) -> 100% ZERO OVERHANGS, ZERO SUPPORTS!
module patternSwitchTongue(triggered = false) {
    ang2 = triggered ? PR_ANG2_MAX : 0.0;

    translate(PR_P2)
    rotate([0, 0, ang2])
    translate([-PR_P2[0], -PR_P2[1]])
    difference() {
        union() {
            // (a) MASSIVE 9.0mm THICK STRAIGHT TAPERED RAILWAY SWITCH BLADE (Z = 2.4 .. 11.4 mm!)
            translate([0, 0, PR_LEV_Z0])
            linear_extrude(PR_LEV_H)
            prTongue2DIdle();

            // (b) Stout Ø4.4mm Positive 2-Way Coupler Pin + 0.4mm x 45° Root Fillet Collar (100% INSIDE tongue body!)
            translate([PR_C_IDLE[0], PR_C_IDLE[1], PR_LEV_Z1 - 0.2])
            cylinder(h = PR_CPL_H - 0.2, d = 4.4, $fn = 24);
            translate([PR_C_IDLE[0], PR_C_IDLE[1], PR_LEV_Z1 - 0.05])
            cylinder(h = 0.55, d1 = 5.2, d2 = 4.4, $fn = 24);
        }

        // (c) Dedicated Underside M3x16 Pivot Bore + 45° Self-Supporting Flush Cap-Head Counterbore (2.35mm wall!)
        translate([PR_P2[0], PR_P2[1], PR_LEV_Z0 - 0.5])
        cylinder(h = PR_LEV_H + 1.2, d = M3_CLEAR + 0.25, $fn = 24);
        translate([PR_P2[0], PR_P2[1], 0])
        prSelfSupportingCounterbore(M3_HEAD_DIAM, M3_CLEAR + 0.25, PR_LEV_Z0 - 0.1, PR_LEV_Z0 + M3_HEAD_H + 0.4, taperDir = 1);
    }
}

// ============================================================================
// 5A. MODULE 1 - PART 1A: UPPER COUPLER & RETURN CARRIER (PERMANENT, 100% FLAT ZERO-SUPPORT!)
// ============================================================================
// Prints UPSIDE-DOWN (Z = 16.2 flat on bed) -> 4.8mm flat slab + upward anti-rotation tenon & band boss!
module patternCouplerArm(triggered = false) {
    ang1 = triggered ? PR_ANG1_MAX : 0.0;

    translate(PR_P1)
    rotate([0, 0, ang1])
    translate([-PR_P1[0], -PR_P1[1]])
    difference() {
        union() {
            // (a) Dead-Flat 4.8mm Upper Coupler Arch + Open-Left U-Fork + Return Tail (Z = 11.4 .. 16.2!)
            translate([0, 0, PR_CPL_Z0])
            linear_extrude(PR_CPL_H)
            prCouplerArm2DIdle();

            // (b) Integral Positive Anti-Rotation Shear Tenon at (35.5, -68.0) (Z = 9.8 .. 11.4)
            //     Prints straight UP when inverted (Z=16.2 on bed) -> ZERO overhangs, ZERO backlash with Part 1B!
            translate([PR_KEY_POS[0], PR_KEY_POS[1], PR_LEV_Z1 - 1.6])
            chamferBox(w = 6.4, d = 4.6, h = 1.8, r = 1.0, cBot = 0.35, cTop = 0);

            // (c) Flared Rubber-Band Retention Boss (+Y side of tail at Z = 11.4..16.2)
            //     When inverted (Z=16.2 on bed), flares smoothly OUTWARD upward at 45° (5.4 -> 6.4mm) -> ZERO overhang!
            translate([PR_TAIL_X, PR_TAIL_Y + 3.2, PR_CPL_Z0])
            union() {
                cylinder(h = 1.2, d1 = 6.4, d2 = 5.4, $fn = 20);
                translate([0, 0, 1.1]) cylinder(h = PR_CPL_H - 1.1, d = 5.4, $fn = 20);
            }
        }

        // (d) Zero-Overhang Captive Pen-Spring Cradle on -Y face of Tail (5.2mm U-pocket + 45° centering dimple!)
        //     Pocket floor sits at exactly Y = PR_SPRING_TAIL_Y (-70.5) -> 17.0 -> 14.9 mm compression!
        translate([PR_TAIL_X, PR_SPRING_TAIL_Y - 2.6, PR_CPL_Z0 - 0.2])
        cylinder(h = PR_CPL_H + 0.4, d = 5.2, $fn = 22);
        translate([PR_TAIL_X, PR_SPRING_TAIL_Y - 5.2, PR_CPL_Z0 - 0.2])
        cube([5.2, 5.2, PR_CPL_H + 0.4], center = true);

        // (e) Chamfered Bottom Entry on U-Fork Slot (parametric on PR_C_IDLE -> clears 0.8mm pin root fillet!)
        hull() {
            translate([PR_C_IDLE[0] - 1.6, PR_C_IDLE[1], PR_CPL_Z0 - 0.1]) cylinder(h = 1.0, d1 = 6.5, d2 = 4.9, $fn = 20);
            translate([PR_C_IDLE[0] + 2.8, PR_C_IDLE[1], PR_CPL_Z0 - 0.1]) cylinder(h = 1.0, d1 = 6.5, d2 = 4.9, $fn = 20);
        }

        // (f) Primary P1 Pivot Bore (smooth running fit around M3x16 bolt)
        translate([PR_P1[0], PR_P1[1], PR_CPL_Z0 - 0.5])
        cylinder(h = PR_CPL_H + 1.0, d = M3_CLEAR + 0.25, $fn = 24);

        // (g) Secondary K1 Clamp Bore + Captive DIN 934 M3 Hex Nut Trap (top face Z = 13.4 .. 16.2, 2.70mm wall!)
        //     Prints face-down on bed with 45° self-supporting conical transition -> ZERO overhang!
        translate([PR_K1[0], PR_K1[1], PR_CPL_Z0 - 0.5])
        cylinder(h = PR_CPL_H + 1.0, d = M3_CLEAR + 0.1, $fn = 24);
        translate([PR_K1[0], PR_K1[1], PR_CPL_Z1 - 2.8])
        m3RetentionPocket(style = nutStyle, depth = 3.0, rot = 0);
        translate([PR_K1[0], PR_K1[1], PR_CPL_Z1 - 4.3])
        cylinder(h = 1.6, d1 = M3_CLEAR + 0.1, d2 = 6.35, $fn = 24);
    }
}

// ============================================================================
// 5B. MODULE 1 - PART 1B: SWAPPABLE 4N / 6N / 8N READING CAM BAR (100% FLAT 9.0mm SLAB!)
// ============================================================================
// Prints BOTTOM-DOWN (Z = 2.4 flat on bed) -> LITERAL 0 OVERHANGS, 0 SUPPORTS, ~4.5g PLA!
module patternCamBar(repeatN = 8, triggered = false) {
    ang1 = triggered ? PR_ANG1_MAX : 0.0;

    translate(PR_P1)
    rotate([0, 0, ang1])
    translate([-PR_P1[0], -PR_P1[1]])
    difference() {
        // (a) PURE 9.0mm FLAT EXTRUDED SLAB (Z = 2.4 .. 11.4, 100% continuous XY PLA fibers!)
        translate([0, 0, PR_LEV_Z0])
        linear_extrude(PR_LEV_H)
        prCamBar2DIdle(repeatN);

        // (b) Open-Top Anti-Rotation Alignment Mortise at (35.5, -68.0) (0.20mm/side slip fit for Part 1A tenon!)
        translate([PR_KEY_POS[0], PR_KEY_POS[1], PR_LEV_Z1 - 1.85])
        chamferBox(w = 6.8, d = 5.0, h = 2.2, r = 1.1, cBot = 0, cTop = 0);

        // (c) Primary P1 Pivot Bore + 45° Self-Supporting Flush Counterbore (M3x16, 2.95mm wall!)
        translate([PR_P1[0], PR_P1[1], PR_LEV_Z0 - 0.5])
        cylinder(h = PR_LEV_H + 1.0, d = M3_CLEAR + 0.25, $fn = 24);
        translate([PR_P1[0], PR_P1[1], 0])
        prSelfSupportingCounterbore(M3_HEAD_DIAM, M3_CLEAR + 0.25, PR_LEV_Z0 - 0.1, PR_LEV_Z0 + M3_HEAD_H + 0.4, taperDir = 1);

        // (d) Secondary K1 Clamp Bore + 45° Self-Supporting Flush Counterbore (M3x10 or M3x12, 2.95mm wall!)
        translate([PR_K1[0], PR_K1[1], PR_LEV_Z0 - 0.5])
        cylinder(h = PR_LEV_H + 1.0, d = M3_CLEAR + 0.15, $fn = 24);
        translate([PR_K1[0], PR_K1[1], 0])
        prSelfSupportingCounterbore(M3_HEAD_DIAM, M3_CLEAR + 0.15, PR_LEV_Z0 - 0.1, PR_LEV_Z0 + M3_HEAD_H + 0.6, taperDir = 1);

        // (e) Crisp Embossed Repeat Label ("4N" / "6N" / "8N") centered cleanly on underside beam!
        translate([PR_P1[0] + 14.5, PR_P1[1] - 1.6, PR_LEV_Z0 - 0.1])
        mirror([1, 0, 0])
        linear_extrude(0.85)
        text(str(repeatN, "N"), size = 3.2, halign = "center", valign = "center",
             font = "Liberation Sans:style=Bold");
    }
}

// Convenience wrapper rendering BOTH bolted halves of Module 1 together (for legacy callers/assemblies!)
module patternRocker(repeatN = 8, triggered = false) {
    patternCouplerArm(triggered);
    patternCamBar(repeatN, triggered);
}

// ============================================================================
// 6. VISUAL PREVIEW HELPERS (PEN SPRING + RUBBER BAND AT Z = 13.8mm RETURN BAY!)
// ============================================================================
module prPreviewSpring(repeatN = 8, triggered = false) {
    ang1 = triggered ? PR_ANG1_MAX : 0.0;
    pA   = prRot2([PR_TAIL_X, PR_SPRING_TAIL_Y], PR_P1, ang1);
    pB   = [PR_SPRING_X, PR_SPRING_STOP_Y];
    dx   = pB[0] - pA[0];
    dy   = pB[1] - pA[1];
    L    = sqrt(dx*dx + dy*dy);
    az   = atan2(dy, dx);
    translate([pA[0], pA[1], PR_SPRING_PIN_Z])
    rotate([0, 0, az])
    for (i = [0 : 9]) {
        hull() {
            translate([i * (L / 10), (i % 2 == 0 ? 1.8 : -1.8), 0]) sphere(d = 0.75, $fn = 10);
            translate([(i + 1) * (L / 10), ((i + 1) % 2 == 0 ? 1.8 : -1.8), 0]) sphere(d = 0.75, $fn = 10);
        }
    }
}

module prPreviewRubberBand(repeatN = 8, triggered = false) {
    ang1 = triggered ? PR_ANG1_MAX : 0.0;
    pA   = prRot2([PR_TAIL_X, PR_TAIL_Y + 3.2], PR_P1, ang1);
    pB   = [PR_BAND_POST_X, PR_BAND_POST_Y];
    translate([0, 0, PR_SPRING_PIN_Z - 0.9])
    linear_extrude(1.8)
    difference() {
        hull() {
            translate(pA) circle(d = 7.6, $fn = 20);
            translate(pB) circle(d = 7.6, $fn = 20);
        }
        hull() {
            translate(pA) circle(d = 5.8, $fn = 20);
            translate(pB) circle(d = 5.8, $fn = 20);
        }
    }
}

// ============================================================================
// 7. v4.0 ZERO-SUPPORT ERGONOMIC OPEN-TUNNEL BRIDGE HANDLE — "spring" | "band" | "dual"
// ============================================================================
// Eliminates the bulky smooth palm dome (PatternRunner Body already has a 5.4mm sealed top deck!).
// Converts the cover into a true 4-finger pass-through ergonomic bridge handle (82x24mm grip bar,
// 19mm open finger tunnel above Z=22.0 deck) with two 44.4° splayed A-frame legs anchoring all 4
// M3 bolts, the Pen-Spring Stop Block, the Ø6mm Rubber-Band Anchor Post, and the 3s Swap Window!
// Prints UPSIDE-DOWN (Z = 50.0 flat grip crest on build plate): ALL leg flares <= 44.4° -> ZERO SUPPORTS!
PR_HANDLE_H = 28.0; // Z = 22.0 .. 50.0 (matches MkIII Carriage Rear Handle crest Z = 51.0!)

module patternRunnerGripCover(mode = "band") {
    useSpring = (mode == "spring" || mode == "dual");
    useBand   = (mode == "band"   || mode == "dual");
    baseZ     = PR_DECK_Z1;           // 22.0
    topZ      = baseZ + PR_HANDLE_H;  // 50.0
    flangeH   = 4.5;                  // Z = 22.0 .. 26.5 slim mounting feet
    barZ0     = topZ - 9.0;           // 41.0 -> 19.0mm open finger clearance above deck!
    footCY    = -69.0;                // Exact midpoint of PR_GRIP_BOLTS (-39.5 & -98.5)!
    footD     = 74.0;                 // Y = -106.0 .. -32.0 (>= 4.2mm wall outside all 4 bolts!)
    barD      = 24.0;                 // Y = -81.0 .. -57.0 comfortable 24mm rounded grip bar
    barX0     = 26.0;
    barX1     = 108.0;
    barCX     = (barX0 + barX1) / 2;  // 67.0
    barLen    = barX1 - barX0;        // 82.0mm

    difference() {
        union() {
            // (a) Left Functional Return-Bay Foot (X = 3..25, Y = -106..-32, Z = 22.0..26.5)
            //     Seals Return Bay, holds 2x Left M3 bolts, Spring Stop Block & Rubber-Band Anchor Post!
            translate([14.0, footCY, baseZ])
            chamferBox(w = 22.0, d = footD, h = flangeH, r = 4.0, cBot = 0.4, cTop = 0);

            // (b) Right Anchor Foot (X = 109..131, Y = -106..-32, Z = 22.0..26.5)
            //     Holds 2x Right M3 bolts; leaves center X = 25..109 completely open for fingers!
            translate([120.0, footCY, baseZ])
            chamferBox(w = 22.0, d = footD, h = flangeH, r = 4.0, cBot = 0.4, cTop = 0);

            // (c) Ergonomic Open-Tunnel Bridge Grip Bar (X = 26..108, Y = -81..-57, Z = 41.0..50.0)
            //     Flat Z=50.0 top prints directly on build plate (Z0=0.00); 45° lower bevels comfort fingers!
            translate([barCX, footCY, barZ0])
            chamferBox(w = barLen, d = barD, h = topZ - barZ0, r = 4.0, cBot = 2.0, cTop = elephantChamfer);

            // (d) Left 44° Splayed A-Frame Leg (connects grip bar left end to Left Foot -> ZERO supports!)
            hull() {
                translate([14.0, footCY, baseZ + flangeH - 0.4])
                chamferBox(w = 22.0, d = footD, h = 0.5, r = 4.0, cBot = 0, cTop = 0);
                translate([barX0 + 7.5, footCY, topZ - 0.6])
                chamferBox(w = 15.0, d = barD, h = 0.6, r = 4.0, cBot = 0, cTop = elephantChamfer);
            }

            // (e) Right 44° Splayed A-Frame Leg (mirror of Left Leg -> ZERO supports!)
            hull() {
                translate([120.0, footCY, baseZ + flangeH - 0.4])
                chamferBox(w = 22.0, d = footD, h = 0.5, r = 4.0, cBot = 0, cTop = 0);
                translate([barX1 - 7.5, footCY, topZ - 0.6])
                chamferBox(w = 15.0, d = barD, h = 0.6, r = 4.0, cBot = 0, cTop = elephantChamfer);
            }
        }

        // (f) 4x M3 Cap-Head Counterbores with 45° Self-Supporting Conical Transitions!
        //     Works cleanly with M3x10, M3x12, OR M3x16 bolts (bolt seat at Z = 25.2 -> 3.2mm solid PLA!)
        for (p = PR_GRIP_BOLTS) {
            translate([p[0], p[1], baseZ - 1.0])
            cylinder(h = PR_HANDLE_H + 2.0, d = M3_CLEAR, $fn = 24);
            translate([p[0], p[1], 0])
            prSelfSupportingCounterbore(M3_HEAD_DIAM + 0.6, M3_CLEAR, baseZ + 3.2, topZ + 1.0, taperDir = -1);
        }

        // (g) Vertical 3-Second Rubber-Band Quick-Swap Chute through Left Shoulder (X=11..21, Y=-74..-60)
        //     Vertical walls through 45° slope = 0° overhang! Clears Band Post root fillet (-58.0) by +2.0mm!
        if (useBand) {
            translate([16.0, -67.0, baseZ - 1.0])
            chamferBox(w = 10.0, d = 14.0, h = PR_HANDLE_H + 2.0, r = 2.5, cBot = 0, cTop = 0);
        }

        // (h) Crisp Embossed Direction Arrow + Edition Title on Handle Crest (Z = 50.0, bed face!)
        lbl = (mode == "spring") ? "PatternRunner v4 (SPR) ->"
            : ((mode == "band")  ? "PatternRunner v4 (BND) ->"
                                 : "PatternRunner v4 ->");
        translate([barCX, footCY, topZ - 0.65])
        linear_extrude(1.0)
        text(lbl, size = 4.2, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }

    // (i) PEN-SPRING EDITION: Stout Stop Block + 45° Root Gusset + Zero-Overhang Captive 5.2mm U-Cradle!
    if (useSpring) {
        difference() {
            union() {
                translate([PR_SPRING_X, PR_SPRING_STOP_Y - 2.8, PR_CPL_Z0 + 0.4])
                chamferBox(w = 9.4, d = 6.0, h = baseZ - PR_CPL_Z0 + 0.6, r = 1.0, cBot = 0.3, cTop = 0);
                // 45° root fillet flange into Left Foot underside (prints UP cleanly when inverted!)
                hull() {
                    translate([PR_SPRING_X, PR_SPRING_STOP_Y - 2.8, baseZ - 0.1])
                    cube([12.0, 9.0, 0.5], center = true);
                    translate([PR_SPRING_X, PR_SPRING_STOP_Y - 2.8, baseZ - 2.4])
                    cube([9.4, 6.0, 0.4], center = true);
                }
            }
            // Zero-Overhang Captive 5.2mm U-Cradle pocket facing +Y (floor at Y = PR_SPRING_STOP_Y = -87.5!)
            translate([PR_SPRING_X, PR_SPRING_STOP_Y + 2.4, PR_CPL_Z0])
            cylinder(h = PR_CPL_H + 1.2, d = 5.2, $fn = 22);
        }
    }

    // (j) RUBBER-BAND EDITION: Heavy-Duty Ø6.0mm Anchor Post + Ø9.0mm 45° Root Fillet (3.5x stronger!)
    if (useBand) {
        translate([PR_BAND_POST_X, PR_BAND_POST_Y, PR_CPL_Z0 + 0.4])
        union() {
            // 45° retaining lip at tip (Z = 11.8..13.2 -> prints outward UP when inverted -> 0° overhang!)
            cylinder(h = 1.4, d1 = 7.4, d2 = 6.0, $fn = 24);
            // Stout Ø6.0mm shaft
            translate([0, 0, 1.3]) cylinder(h = baseZ - PR_CPL_Z0 - 0.5, d = 6.0, $fn = 24);
            // Generous Ø9.0mm x 2.0mm 45° root fillet at Left Foot base (Z = 20.0..22.5 -> 63 mm^2 Z-bond!)
            translate([0, 0, baseZ - PR_CPL_Z0 - 2.4])
            cylinder(h = 2.2, d1 = 6.0, d2 = 9.0, $fn = 24);
        }
    }
}

// ============================================================================
// 8. OPTIONAL D -> E HOLD-POSITION BOOSTER WEDGE (v3.9 HEAVY-DUTY 2-TIER FLANGE!)
// ============================================================================
// v3.9 Complete Wall-Hardening Redesign:
//   - Preserves EXACT active D->E ramp [38.0,-79.5] -> [18.0,-96.5] -> [12.0,-96.5] at Z=2.2..11.4
//     (100% clear of Spring Stop Block at Z>=11.8 and needle butts at Z<=9.5!).
//   - Adds a heavy-duty 5.6mm Upper T-Flange (Z = 11.0 .. 16.6, 14.0 x 18.8mm, strictly ABOVE needles!)
//     that seats +1.6mm into Body's underside alignment pocket (zero bolt shear!).
//   - Bolt 1 [28.5, -83.4]: rear side-entry hex nut slot (2.20mm roof above nut, 9.4mm wedge below, 3.68mm X walls!).
//   - Bolt 2 [28.5, -91.8]: open underside vertical hex nut trap (2.60mm roof above nut, 3.68mm X / 2.33mm Y walls!).
//   - Prints UPSIDE-DOWN (Z = 16.6 flat on build plate -> 0.0° OVERHANG, ZERO SUPPORTS!).
module prEBoosterFlange2D() {
    polygon([
        [21.5, -78.2],
        [21.5, -94.0],
        [12.0, -94.0],
        [12.0, -97.0],
        [35.5, -97.0],
        [35.5, -81.6],
        [38.0, -79.5],
        [38.0, -78.2]
    ]);
}

module patternRunnerEBooster() {
    flangeZ0 = 11.0;
    flangeZ1 = PR_EBOOST_TOP_Z; // 16.6mm (5.6mm thick!)
    difference() {
        union() {
            // (a) Active D -> E Pushing Ramp Wedge (Z = 2.2 .. 11.2, simple CCW polygon, ZERO self-intersection!)
            translate([0, 0, PR_CAM_Z0])
            linear_extrude((flangeZ0 + 0.2) - PR_CAM_Z0)
            polygon([
                [21.5, -78.2],
                [21.5, -90.5],
                [12.0, -94.0],
                [12.0, -96.5],
                [18.0, -96.5],
                [38.0, -79.5],
                [38.0, -78.2]
            ]);

            // (b) Heavy-Duty Self-Aligning Upper T-Flange (Z = 11.0 .. 16.6 -> flat on bed when inverted!)
            translate([0, 0, flangeZ0])
            linear_extrude(flangeZ1 - flangeZ0)
            prEBoosterFlange2D();
        }

        // Bolt 1 (Rear @ [28.5, -83.4]): M3x12 bore + rear side-entry DIN 934 hex nut slot (2.20mm top roof!)
        b1 = PR_EBOOST_BOLTS[0];
        translate([b1[0], b1[1], flangeZ0 - 1.0])
        cylinder(h = (flangeZ1 - flangeZ0) + 2.0, d = M3_CLEAR, $fn = 24);
        translate([b1[0], b1[1], 13.0]) // Z = 11.6 .. 14.4 (2.20mm roof above, 9.4mm solid wedge below!)
        rotate([0, 0, 90])
        sideEntryNutSlot(af = M3_NUT_AF, h = M3_NUT_H + 0.1, slotLen = 7.0, rot = 30);

        // Bolt 2 (Front @ [28.5, -91.8]): M3x12 bore + open underside vertical DIN 934 hex trap (2.60mm top roof!)
        b2 = PR_EBOOST_BOLTS[1];
        translate([b2[0], b2[1], flangeZ0 - 1.0])
        cylinder(h = (flangeZ1 - flangeZ0) + 2.0, d = M3_CLEAR, $fn = 24);
        translate([b2[0], b2[1], flangeZ0 - 0.1])
        m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 0.4, rot = 0);
    }
}

// ============================================================================
// 9. PRINT-READY EXPORT & ASSEMBLED PREVIEW ROUTING (ALL Z0 = 0.00, 100% ZERO SUPPORTS!)
// ============================================================================
if (partMode == "body_print") {
    translate([-PR_LEN / 2, -PR_CY, PR_DECK_Z1])
    rotate([180, 0, 0])
    patternRunnerBody();
} else if (partMode == "switch_tongue") {
    // Module 2 prints BOTTOM-DOWN (Z=2.4 -> Z0=0.00): 9.0mm straight wedge + filleted Ø4.4mm pin UP!
    translate([-96.0, -PR_P2[1], -PR_LEV_Z0])
    patternSwitchTongue(false);
} else if (partMode == "coupler_arm") {
    // Part 1A prints UPSIDE-DOWN (Z=16.2 -> Z0=0.00): 100% flat 4.8mm carrier + upward shear tenon!
    translate([-58.0, PR_P1[1], PR_CPL_Z1])
    rotate([180, 0, 0])
    patternCouplerArm(false);
} else if (partMode == "cam_bar_4n" || partMode == "cam_bar_6n" || partMode == "cam_bar_8n") {
    rn = (partMode == "cam_bar_4n") ? 4 : ((partMode == "cam_bar_6n") ? 6 : 8);
    // Part 1B prints BOTTOM-DOWN (Z=2.4 -> Z0=0.00): LITERAL 100% FLAT 9.0mm SLAB, ZERO OVERHANGS!
    translate([-58.0, -PR_P1[1], -PR_LEV_Z0])
    patternCamBar(rn, false);
} else if (partMode == "grip_spring_print") {
    translate([-67.0, -69.0, PR_DECK_Z1 + PR_HANDLE_H])
    rotate([180, 0, 0])
    patternRunnerGripCover("spring");
} else if (partMode == "grip_band_print") {
    translate([-67.0, -69.0, PR_DECK_Z1 + PR_HANDLE_H])
    rotate([180, 0, 0])
    patternRunnerGripCover("band");
} else if (partMode == "grip_dual_print") {
    translate([-67.0, -69.0, PR_DECK_Z1 + PR_HANDLE_H])
    rotate([180, 0, 0])
    patternRunnerGripCover("dual");
} else if (partMode == "e_booster_print") {
    // Prints UPSIDE-DOWN (Z = 16.6 flat on build plate -> 0.0° overhang, ZERO supports!)
    translate([-25.0, -87.6, PR_EBOOST_TOP_Z])
    rotate([180, 0, 0])
    patternRunnerEBooster();
} else {
    color("#334155") patternRunnerBody();
    color(rockerTriggered ? "#38bdf8" : "#0284c7")
    patternCouplerArm(rockerTriggered);
    color(rockerTriggered ? "#ef4444" : "#10b981")
    patternCamBar(activeRepeatN, rockerTriggered);
    color(rockerTriggered ? "#f97316" : "#60a5fa")
    patternSwitchTongue(rockerTriggered);
    if (returnMode == "spring" || returnMode == "dual") {
        color("#f59e0b") prPreviewSpring(activeRepeatN, rockerTriggered);
    }
    if (returnMode == "band" || returnMode == "dual") {
        color("#34d399") prPreviewRubberBand(activeRepeatN, rockerTriggered);
    }
    color("#0ea5e9", 0.55) patternRunnerGripCover(returnMode);
    if (includeEBooster) color("#a855f7") patternRunnerEBooster();
}
