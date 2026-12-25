/*
 * MkIII Phase 3 v3.7 Complete Assembly & Verification Views (`phase3Assembly.scad`)
 * Split Zero-Support Two-Module Linked Straight Railway Switch + Full DFM/DFR Hardening!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../parts/patternRunner.scad>;
use <../parts/adjustablePusher.scad>;
use <../parts/phase3TestKit.scad>;

viewMode = "pr_underside_trig";

if (viewMode == "pr_dual_compare") {
    translate([-74, 0, 0]) {
        color("#334155") patternRunnerBody();
        color("#0284c7") patternCouplerArm(false);
        color("#ef4444") patternCamBar(8, false);
        color("#f97316") patternSwitchTongue(false);
        color("#f59e0b") prPreviewSpring(8, false);
        translate([0, -5, 42]) rotate([135, 0, 0]) translate([0, 65, -26])
        color("#0ea5e9") patternRunnerGripCover("spring");
    }
    translate([74, 0, 0]) {
        color("#334155") patternRunnerBody();
        color("#0284c7") patternCouplerArm(false);
        color("#ef4444") patternCamBar(8, false);
        color("#f97316") patternSwitchTongue(false);
        color("#10b981") prPreviewRubberBand(8, false);
        color("#0284c7") patternRunnerGripCover("band");
    }
} else if (viewMode == "pr_underside_idle") {
    color("#334155") patternRunnerBody();
    color("#0284c7") patternCouplerArm(false);
    color("#10b981") patternCamBar(8, false);
    color("#38bdf8") patternSwitchTongue(false);
} else if (viewMode == "pr_underside_trig") {
    color("#334155") patternRunnerBody();
    color("#0284c7") patternCouplerArm(true);
    color("#ef4444") patternCamBar(8, true);
    color("#f97316") patternSwitchTongue(true);
} else if (viewMode == "pr_underside_exploded") {
    // 3-Layer Underside Exploded View: Part 1A (Permanent Upper Coupler) + Part 1B (Swappable 8N Cam Bar) + Module 2 (Straight Tongue)!
    color("#334155") patternRunnerBody();
    translate([0, 0, -10]) color("#0284c7") patternCouplerArm(false);
    translate([0, 0, -24]) color("#ef4444") patternCamBar(8, false);
    translate([0, 0, -34]) color("#f97316") patternSwitchTongue(false);
} else if (viewMode == "test_kit_demo") {
    translate([-10, 0, 0]) {
        color("#334155") testPatternRunner4NChassis();
        color("#0284c7") patternCouplerArm(true);
        color("#ef4444") patternCamBar(4, true);
        color("#f97316") patternSwitchTongue(true);
        color("#f59e0b") prPreviewSpring(4, true);
        color("#10b981") prPreviewRubberBand(4, true);
        color("#0ea5e9") testPRReturnBridge();
    }
    translate([118, -65, 8]) {
        color("#334155") testFlexPusher3NSpine();
        pat3 = [true, false, true];
        for (i = [0 : 2]) {
            translate([(i + 0.5) * 4.5, 0, 0])
            color(pat3[i] ? "#f97316" : "#94a3b8")
            flexPusherTooth(active = pat3[i]);
        }
    }
} else if (viewMode == "test_kit_on_bed") {
    color("#cbd5e1") import("../../STL/needlebed_std.stl", convexity = 6);
    color("#94a3b8") import("../../STL/mk3_phase1/backCover_std_m3.stl", convexity = 4);
    color("#64748b") import("../../STL/mk3_phase1/spongeBar_std_m3.stl", convexity = 4);
    translate([8, 0, 0]) {
        color("#334155") testPatternRunner4NChassis();
        color("#0284c7") patternCouplerArm(true);
        color("#ef4444") patternCamBar(4, true);
        color("#f97316") patternSwitchTongue(true);
        color("#10b981") prPreviewRubberBand(4, true);
        color("#0ea5e9") testPRReturnBridge();
    }
    translate([-22.0, -52.6, 13.5]) {
        color("#334155") testFlexPusher3NSpine();
        for (i = [0 : 2]) {
            translate([(i + 0.5) * 4.5, 0, 0])
            color((i != 1) ? "#f97316" : "#94a3b8")
            flexPusherTooth(active = (i != 1));
        }
    }
}
