/*
 * Phase 3 v3.7.1 Ultra-Compact Rail-Free Mechanism Verification Kit (`phase3TestKit.scad`)
 *
 * Designed specifically for ultra-fast, low-filament real-needle testing (~65% LESS PLA!):
 *   1. `flex_3n_kit_print` (`mk3_test_flexpusher_3n_kit.stl`, ~4g PLA): 3N Zero-Hardware FlexPusher.
 *   2. `pr_4n_open_print` (`mk3_test_patternrunner_4n_open.stl`, ~14g PLA, ONLY 110 x 45 x 22mm!):
 *        RAIL-FREE compact cam-core puck! Removes BOTH chunky front/rear guide rail runners (110mm -> 45mm!)
 *        and adds two slim 2.2mm bed-glide skids along the outer rear (-46.5) & front (-87.5) edges so you
 *        rest it flat on your existing 4.5mm needle bed by hand and test the EXACT pushing/switching mechanism!
 *        100% reuses real production `coupler_arm.stl` + `cam_bar_4n/6n/8n.stl` + `switch_tongue.stl`!
 *   3. `pr_bridge_print` (`mk3_test_pr_return_bridge.stl`, ~2g PLA, ONLY 18 x 45mm!):
 *        Ultra-compact dual-mode return bridge testing BOTH Pen Spring (U-cradle) & Rubber Band (Ø6mm post)!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
use <./patternRunner.scad>;
use <./adjustablePusher.scad>;

partMode = "assembled_kit";

PR_CAM_Z0        = 2.2;
PR_LEV_Z0        = 2.4;
PR_LEV_Z1        = 11.4;
PR_CPL_Z0        = 11.4;
PR_CPL_Z1        = 16.2;
PR_CPL_H         = PR_CPL_Z1 - PR_CPL_Z0;
PR_CEIL_Z        = 16.6;
PR_DECK_Z0       = 15.0;
PR_DECK_Z1       = 22.0;

PR_P1            = [44.0, -68.0];
PR_P2            = [93.2, -67.4]; // Synced 1:1 with production patternRunner.scad v3.8/v3.9!
PR_TAIL_X        = 14.0;
PR_SPRING_X      = 14.0;
PR_SPRING_STOP_Y = -87.5;
PR_SPRING_PIN_Z  = 13.8;
PR_BAND_POST_X   = 14.0;
PR_BAND_POST_Y   = -53.5;

FP_PITCH         = gauge;
FP_TOOTH_T       = 2.00;
FP_SLOT_W        = 2.40;
FP_END_WALL      = 5.0;
FP_Z_BOT         = -6.8;

// ULTRA-COMPACT RAIL-FREE CAM CORE ENVELOPE: 118.5 x 49.6 mm (~62% LESS FILAMENT than 112 x 110 mm!)
// Sits 100% cleanly on flat needlebed between Back Cover (Y=-45.0) and Sponge Bar (Y=-103.0)!
TK_X0            = -3.0;             // v3.9: +1.5mm wider left spine -> >=3.2mm hex nut wall!
TK_X1            = 115.5;
TK_LEN           = TK_X1 - TK_X0;    // 118.5 mm
TK_CX            = (TK_X0 + TK_X1) / 2; // 56.25 mm
TK_Y_REAR        = -45.2;            // +0.2 mm clear of Back Cover (-45.0)
TK_Y_FRONT       = -94.8;            // +8.2 mm clear of Sponge Bar (-103.0), fully encloses Spring Stop!
TK_DEPTH         = TK_Y_REAR - TK_Y_FRONT; // ONLY 49.6 mm!! (was 110.0 mm!)
TK_CY            = (TK_Y_REAR + TK_Y_FRONT) / 2; // -70.0 mm
TK_BRIDGE_BOLTS  = [[3.5, -51.5], [3.5, -88.5]]; // >=3.0mm wall on X & Y around hex traps & counterbores!

// ============================================================================
// 1. COMPACT 3-NEEDLE ZERO-HARDWARE FLEXPUSHER TEST COUPON
// ============================================================================
module testFlexPusher3NSpine() {
    n = 3;
    workW = n * FP_PITCH;
    totW  = workW + 2 * FP_END_WALL;
    cx    = workW / 2;

    union() {
        difference() {
            translate([cx, 6.0, FP_Z_BOT])
            chamferBox(w = totW, d = 28.0, h = 15.3, r = 2.5, cBot = elephantChamfer, cTop = 0.8);

            for (i = [0 : n - 1]) {
                tx = (i + 0.5) * FP_PITCH;
                translate([tx, -1.5, 2.2])
                cube([FP_SLOT_W, 17.5, 17.0], center = true);
                translate([tx - FP_SLOT_W / 2, -8.5, FP_Z_BOT - 0.5])
                cube([FP_SLOT_W, 22.5, 3.6]);
                translate([tx, 10.0, -3.4])
                rotate([90, 0, 0])
                linear_extrude(8.5, center = true)
                polygon([[-FP_SLOT_W/2, 0], [FP_SLOT_W/2, 0], [0, FP_SLOT_W/2]]);
            }

            for (i = [0 : n - 1]) {
                tx = (i + 0.5) * FP_PITCH;
                translate([tx, 13.0, 8.5 - 0.55])
                linear_extrude(0.8)
                text(str(i + 1), size = 3.2, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
            }
            translate([cx, 17.6, 8.5 - 0.55])
            linear_extrude(0.8)
            text("3N TEST", size = 3.0, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
        }

        for (i = [0 : n - 1]) {
            fpSlotInternals((i + 0.5) * FP_PITCH);
        }
    }
}

// ============================================================================
// 2. ULTRA-COMPACT RAIL-FREE v3.7.1 MECHANISM TEST PUCK (117 x 49.6 mm, ~16g PLA!)
// ============================================================================
module testPatternRunner4NChassis() {
    difference() {
        union() {
            // (a) Slim 49.6mm-Deep Open-View Deck (Z = 15.0 .. 22.0, NO heavy front/rear rail runners!)
            translate([TK_CX, TK_CY, PR_DECK_Z0])
            chamferBox(w = TK_LEN, d = TK_DEPTH, h = PR_DECK_Z1 - PR_DECK_Z0, r = 3.5, cBot = 0.6, cTop = elephantChamfer);

            // (b) Needle-Beetle-Style Rear Guard (100% identical to production!) + 2.2mm Bed-Glide Skid Pad (Z=0..2.2!)
            translate([0, 0, PR_CAM_Z0])
            linear_extrude(PR_DECK_Z0 - PR_CAM_Z0 + 0.3)
            polygon([
                [ 21.5, -45.8],
                [114.5, -45.8],
                [114.5, -55.8],
                [106.5, -55.8],
                [104.5, -50.2],
                [ 82.0, -50.2],
                [ 74.0, -55.8],
                [ 21.5, -55.8]
            ]);
            // Rear Bed-Glide Skid (Z = 0.0 .. 2.4 at Y = -47.4, completely behind B-needles & bypass!)
            translate([68.0, -47.4, 0.0])
            chamferBox(w = 91.0, d = 3.2, h = PR_CAM_Z0 + 0.4, r = 1.0, cBot = 0.4, cTop = 0);

            // (c) Rigid Front Guard Wall (-80.1 mm) + 2.2mm Front Bed-Glide Skid Pad (Z=0..2.2!)
            translate([0, 0, PR_CAM_Z0])
            linear_extrude(PR_DECK_Z0 - PR_CAM_Z0 + 0.3)
            polygon([
                [ 36.0, -82.6],
                [ 50.0, -82.6],
                [ 54.0, -80.1],
                [110.0, -80.1],
                [114.5, -82.2],
                [114.5, -90.0],
                [ 36.0, -90.0]
            ]);
            // Front Bed-Glide Skid (Z = 0.0 .. 2.4 at Y = -88.2, 7.8mm in front of D-needles!)
            translate([75.0, -88.2, 0.0])
            chamferBox(w = 76.0, d = 3.6, h = PR_CAM_Z0 + 0.4, r = 1.0, cBot = 0.4, cTop = 0);

            // (d) Fixed Left Exit D-Align Ramp (100% identical to production v3.7.1 — ZERO middle splitter!)
            translate([0, 0, PR_CAM_Z0])
            linear_extrude(PR_DECK_Z0 - PR_CAM_Z0 + 0.3)
            polygon([
                [22.0, -74.5],
                [44.0, -74.5],
                [47.5, -75.0],
                [40.0, -77.1],
                [22.0, -77.1]
            ]);

            // (e) Integral Low-Friction Pivot Thrust Boss Pads (P1 & P2)
            translate([PR_P1[0], PR_P1[1], PR_CPL_Z1 + 0.05])
            cylinder(h = 1.0, d = 8.4, $fn = 24);
            translate([PR_P2[0], PR_P2[1], PR_LEV_Z1 + 0.05])
            cylinder(h = PR_CEIL_Z - PR_LEV_Z1 + 0.5, d = 6.2, $fn = 24);
        }

        // 1. Swept Upper Coupler Arch, K1 Relief & Return Bay Recess (Z = 11.0 .. 16.6)
        prSweptUpperCouplerPocket(clear = 0.75);

        // 2. Clean Straight Through-Slot for Return Bay (X = 8.4..19.6, Y = -92.5..-48.5)
        //    Clears Tail (14,-68), Pen Spring Stop (14,-89.6), AND Ø9.0mm Band Post Fillet (14,-53.5) with >= 0.5mm!
        translate([PR_TAIL_X, -70.5, PR_CPL_Z0 - 0.2])
        chamferBox(w = 11.2, d = 44.0, h = PR_DECK_Z1 - PR_CPL_Z0 + 1.5, r = 2.0, cBot = 0, cTop = 0);

        // 3. Live-Inspection Viewing Window directly over Straight Switch Tongue & U-Fork Coupler!
        translate([104.5, -60.5, PR_DECK_Z0 - 1])
        chamferBox(w = 13.0, d = 12.0, h = PR_DECK_Z1 - PR_DECK_Z0 + 2, r = 2.5, cBot = 0, cTop = 0);

        // 4. TWO Underside M3x16 Pivot Bores + 45° Self-Supporting Top-Deck Hex Traps (P1 & P2!)
        for (pv = [PR_P1, PR_P2]) {
            translate([pv[0], pv[1], PR_LEV_Z1 - 0.5])
            cylinder(h = PR_DECK_Z1 - PR_LEV_Z1 + 1.5, d = M3_CLEAR, $fn = 24);
            translate([pv[0], pv[1], PR_DECK_Z1 - M3_NUT_H - 0.5])
            m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 1.0, rot = 0);
            translate([pv[0], pv[1], PR_DECK_Z1 - M3_NUT_H - 2.0])
            cylinder(h = 1.6, d1 = M3_CLEAR, d2 = 6.35, $fn = 24);
        }

        // 5. 2x M3x16 Mounting Bores + Open-Bottom Underside Hex Nut Traps for Mini Return Bridge
        for (p = TK_BRIDGE_BOLTS) {
            translate([p[0], p[1], PR_DECK_Z0 - 1])
            cylinder(h = PR_DECK_Z1 - PR_DECK_Z0 + 2, d = M3_CLEAR, $fn = 24);
            translate([p[0], p[1], PR_DECK_Z0 - 0.1])
            m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 0.6, rot = 0);
        }

        // Crisp embossed label
        translate([68.0, -70.0, PR_DECK_Z1 - 0.55])
        linear_extrude(0.8)
        text("v3.8 MINI", size = 3.8, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }
}

// ============================================================================
// 3. ULTRA-COMPACT 49.6mm DUAL-MODE RETURN BRIDGE (~2.5g PLA, ZERO OVERHANG!)
// ============================================================================
module testPRReturnBridge() {
    baseZ = PR_DECK_Z1;  // 22.0 mm
    topZ  = baseZ + 5.5; // 27.5 mm ultra-slim bridge

    difference() {
        // Spans X = -3.0 .. 21.5 (w = 24.5, cx = 9.25) -> >= 3.2mm walls around both M3 counterbores!
        translate([9.25, TK_CY, baseZ])
        chamferBox(w = 24.5, d = TK_DEPTH, h = 5.5, r = 2.5, cBot = 0.4, cTop = 0.7);

        for (p = TK_BRIDGE_BOLTS) {
            translate([p[0], p[1], baseZ - 1])
            cylinder(h = 9.0, d = M3_CLEAR, $fn = 24);
            translate([p[0], p[1], 0])
            prSelfSupportingCounterbore(M3_HEAD_DIAM + 0.4, M3_CLEAR, topZ - M3_HEAD_H - 0.1, topZ + 1.0, taperDir = -1);
        }

        // Top 3s Quick-Swap Window right over Tail (14,-68)
        translate([PR_BAND_POST_X, -66.0, baseZ - 1.0])
        chamferBox(w = 9.0, d = 13.0, h = 8.0, r = 2.2, cBot = 0, cTop = 0);
    }

    // (a) ZERO-OVERHANG PEN-SPRING STOP BLOCK + 45° ROOT GUSSET + CAPTIVE 5.2mm U-CRADLE!
    difference() {
        union() {
            translate([PR_SPRING_X, PR_SPRING_STOP_Y - 2.1, PR_CPL_Z0 + 0.4])
            chamferBox(w = 9.0, d = 4.6, h = baseZ - PR_CPL_Z0 + 0.6, r = 1.0, cBot = 0.3, cTop = 0);
            hull() {
                translate([PR_SPRING_X, PR_SPRING_STOP_Y - 2.1, baseZ - 0.1])
                cube([10.6, 6.2, 0.5], center = true);
                translate([PR_SPRING_X, PR_SPRING_STOP_Y - 2.1, baseZ - 2.0])
                cube([9.0, 4.6, 0.4], center = true);
            }
        }
        translate([PR_SPRING_X, PR_SPRING_STOP_Y + 2.4, PR_CPL_Z0])
        cylinder(h = PR_CPL_H + 1.2, d = 5.2, $fn = 22);
    }

    // (b) HEAVY-DUTY Ø6.0mm RUBBER-BAND REAR ANCHOR POST + Ø9.0mm 45° ROOT FILLET!
    translate([PR_BAND_POST_X, PR_BAND_POST_Y, PR_CPL_Z0 + 0.4])
    union() {
        cylinder(h = 1.4, d1 = 7.4, d2 = 6.0, $fn = 24);
        translate([0, 0, 1.3]) cylinder(h = baseZ - PR_CPL_Z0 - 0.5, d = 6.0, $fn = 24);
        translate([0, 0, baseZ - PR_CPL_Z0 - 2.4])
        cylinder(h = 2.2, d1 = 6.0, d2 = 9.0, $fn = 24);
    }
}

// ============================================================================
// 4. PRINT-READY & ASSEMBLED EXPORT ROUTING (ALL Z0 = 0.00, ZERO SUPPORTS!)
// ============================================================================
if (partMode == "flex_3n_kit_print") {
    translate([-22, -6, -FP_Z_BOT]) testFlexPusher3NSpine();
    for (i = [0 : 2]) {
        // 22.0mm spacing (> 18.8mm tooth width -> 3.2mm crisp air gap between teeth!)
        translate([16 + i * 22, 4, FP_TOOTH_T / 2])
        rotate([0, 90, 0])
        flexPusherTooth(active = true);
    }
} else if (partMode == "pr_4n_open_print") {
    translate([-TK_CX, -TK_CY, PR_DECK_Z1])
    rotate([180, 0, 0])
    testPatternRunner4NChassis();
} else if (partMode == "pr_bridge_print") {
    translate([-9.25, -TK_CY, PR_DECK_Z1 + 5.5])
    rotate([180, 0, 0])
    testPRReturnBridge();
} else if (partMode == "assembled_fp_test") {
    color("#334155") testFlexPusher3NSpine();
    pat3 = [true, false, true];
    for (i = [0 : 2]) {
        translate([(i + 0.5) * FP_PITCH, 0, 0])
        color(pat3[i] ? "#f97316" : "#94a3b8")
        flexPusherTooth(active = pat3[i]);
    }
} else if (partMode == "assembled_pr_test") {
    color("#334155") testPatternRunner4NChassis();
    color("#0284c7") patternCouplerArm(true);
    color("#ef4444") patternCamBar(4, true);
    color("#f97316") patternSwitchTongue(true);
    color("#f59e0b") prPreviewSpring(4, true);
    color("#10b981") prPreviewRubberBand(4, true);
    color("#0ea5e9") testPRReturnBridge();
} else if (partMode == "assembled_kit") {
    translate([0, 0, 0]) {
        color("#334155") testPatternRunner4NChassis();
        color("#0284c7") patternCouplerArm(true);
        color("#ef4444") patternCamBar(4, true);
        color("#f97316") patternSwitchTongue(true);
        color("#f59e0b") prPreviewSpring(4, true);
        color("#10b981") prPreviewRubberBand(4, true);
        color("#0ea5e9") testPRReturnBridge();
    }
    translate([124.0, -67.0, 7.0]) {
        color("#334155") testFlexPusher3NSpine();
        pat3 = [true, false, true];
        for (i = [0 : 2]) {
            translate([(i + 0.5) * FP_PITCH, 0, 0])
            color(pat3[i] ? "#f97316" : "#94a3b8")
            flexPusherTooth(active = pat3[i]);
        }
    }
}
