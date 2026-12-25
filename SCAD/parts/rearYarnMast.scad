/*
 * MkIII Phase 4 — Modular Rear Yarn Mast & Dual-Color Tensioner (`rearYarnMast.scad`)
 *
 * Mounts onto the Phase 4 Universal Rear Dock Shoe (`rearDockMountShoe(54)`) anywhere along
 * your 200-needle bed, resting its broad flat base directly on the tabletop (Z = -20.0mm)
 * so tall 450mm yarn masts have ZERO wobble and ZERO torque on the needlebed!
 *
 * US-Accessible Hardware (Home Depot / Lowe's / Ace Hardware / Amazon US):
 *   - Vertical Mast Rod: Standard 5/16" (8.0mm) wooden dowel / aluminum rod fits directly;
 *     included snap-in adapter sleeve adapts 1/4" (6.35mm) dowel/rod effortlessly!
 *   - Take-Up Spring Arm: Standard K&S 0.047" (1.2mm) music wire (OR included 100% 3D-printed
 *     flexible S-curve PLA backup take-up arm!).
 *   - Dual-Color Tensioner: 2x M3x25 bolts + 2x ballpoint-pen springs + 2x bent paperclip /
 *     Ø1.2mm stainless wire wear pins (yarn glides on smooth steel, NEVER saws into PLA!).
 *
 * 100% Zero-Support PLA Printable (Z0 = 0.00)!
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/rearDock.scad>;

partMode = "assembled"; // "mount_shoe_print" | "mast_base_print" | "mast_head_print" |
                        // "tension_kit_print" | "pla_arm_print" | "assembled"

MAST_ROD_D     = 8.20;  // Accepts 5/16" (7.94mm) / 8mm rod directly (+0.2mm slide fit)
MAST_QUARTER_D = 6.55;  // Adapter sleeve bore for 1/4" (6.35mm) Home Depot dowel/rod
MAST_CENTER_Y  = P4_MOUNT_Y1 + 18.5; // Y = +46.0mm (well behind carriage!)

// ============================================================================
// 1. HEAVY-DUTY TABLE-RESTING YARN MAST BASE (Z = -20.0 .. +34.0mm, ZERO SUPPORTS!)
// ============================================================================
module rearYarnMastBase() {
    baseW = 54.0;
    baseY0 = P4_MOUNT_Y0;          // +24.0
    baseY1 = MAST_CENTER_Y + 14.0; // +60.0 (36mm deep anti-tip foot resting on tabletop!)
    baseCY = (baseY0 + baseY1) / 2;

    difference() {
        union() {
            // (a) Broad tabletop-resting anchor block (Z = -20.0 .. +8.0mm -> solid 4.0mm bridge over dovetail!)
            translate([0, baseCY, -NEEDLE_BED_HEIGHT])
            chamferBox(w = baseW, d = baseY1 - baseY0, h = NEEDLE_BED_HEIGHT + 8.0, r = 3.0, cBot = elephantChamfer, cTop = 1.0);

            // (b) Reinforced vertical mast socket boss (Z = -20.0 .. +34.0mm, 54mm rod engagement!)
            translate([0, MAST_CENTER_Y, -NEEDLE_BED_HEIGHT])
            cylinder(h = 54.0, d1 = 22.0, d2 = 17.5, $fn = 36);

            // (c) Rear pinch-clamp ear on mast tower for M3x16 locking screw
            translate([0, MAST_CENTER_Y + 9.5, 16.0])
            chamferBox(w = 11.0, d = 9.0, h = 16.0, r = 1.5, cBot = 0.6, cTop = 0.6);

            // (d) Built-in lower anti-tangle yarn guide eye on side (+X)
            translate([baseW / 2 + 4.5, MAST_CENTER_Y, -2.0])
            chamferBox(w = 11.0, d = 10.0, h = 6.0, r = 2.5, cBot = 0.5, cTop = 0.5);
        }

        // 1. Standardized Phase 4 female 45° dovetail slide-in receiver (Y = +24.0..+27.5)
        rearDockFemaleCutout(width = baseW);

        // 2. 2x M3x16 locking bolts passing cleanly from rear through Shoe's captive hex nuts!
        for (bx = P4_MOUNT_BOLT_XS) {
            translate([bx, baseCY, P4_MOUNT_BOLT_Z])
            teardropHoleY(d = M3_CLEAR, h = baseY1 - baseY0 + 6, center = true);
            // Deep countersink from rear face so standard M3x16 reaches Shoe's hex nut!
            translate([bx, P4_MOUNT_Y1 + 5.5, P4_MOUNT_BOLT_Z])
            rotate([-90, 0, 0])
            cylinder(h = baseY1 - P4_MOUNT_Y1, d = M3_HEAD_DIAM + 1.2, $fn = 24);
        }

        // 3. Vertical 5/16" (8mm) Mast Rod Bore (bottoms out at Z = -16.0mm, 4mm solid floor!)
        translate([0, MAST_CENTER_Y, -NEEDLE_BED_HEIGHT + 4.0])
        cylinder(h = 56.0, d = MAST_ROD_D, $fn = 32);

        // Split pinch-clamp relief slot on rear of tower (Z = +6 .. +36)
        translate([0, MAST_CENTER_Y + 7.5, 22.0])
        cube([1.8, 16.0, 32.0], center = true);

        // Horizontal M3x16 pinch bolt + hex nut trap across clamp ear
        translate([0, MAST_CENTER_Y + 11.2, 24.0])
        teardropHoleX(d = M3_CLEAR, h = 16.0, center = true);
        translate([3.2, MAST_CENTER_Y + 11.2, 24.0])
        rotate([0, 90, 0])
        m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 1.5, rot = 0);

        // Lower yarn guide hole (smooth Ø6.5mm vertical pass-through + 2.0mm quick-thread slit!)
        translate([baseW / 2 + 5.0, MAST_CENTER_Y, -3.0])
        cylinder(h = 10.0, d = 6.5, $fn = 24);
        translate([baseW / 2 + 8.0, MAST_CENTER_Y, 1.0])
        rotate([0, 0, 25])
        cube([6.0, 1.8, 10.0], center = true);
    }
}

// ============================================================================
// 2. DUAL-COLOR TOP YARN MAST HEAD (2x TENSIONERS + TAKE-UP WIRE SOCKETS!)
// ============================================================================
// Prints FLAT ON ITS BOTTOM FACE (Z_local = 0) with ZERO supports!
module rearYarnMastHead() {
    headW = 84.0; // v4.1: widened 76 -> 84mm so Take-Up Arm sockets (±34.5) clear wire wear pins (±28.0) by 3.5mm!
    headD = 26.0;
    headH = 22.0;

    difference() {
        union() {
            // (a) Central rod clamp hub (Ø19mm x 22mm tall)
            cylinder(h = headH, d = 19.0, $fn = 36);

            // (b) Symmetric Dual-Color Wing Bar (X in [-42, +42], Y in [-8, +8], Z in [0, 14])
            translate([0, 0, 0])
            chamferBox(w = headW, d = 16.0, h = 14.0, r = 3.5, cBot = elephantChamfer, cTop = 0.8);

            // (c) Twin raised Take-Up Arm Sockets at X = ±34.5mm (well clear of wear-pin bores at ±28.0!)
            for (sx = [-34.5, 34.5]) {
                translate([sx, -5.0, 10.0])
                chamferBox(w = 12.0, d = 12.0, h = 14.0, r = 2.0, cBot = 0, cTop = 0.6);
            }

            // (d) Rear clamp ear for locking head onto mast rod
            translate([0, 10.5, 0])
            chamferBox(w = 11.0, d = 10.0, h = headH, r = 1.5, cBot = elephantChamfer, cTop = 0.6);
        }

        // 1. Vertical Mast Rod Socket (Ø8.20mm through-bore so head slides to any height!)
        translate([0, 0, -1])
        cylinder(h = headH + 2, d = MAST_ROD_D, $fn = 32);

        // Rear pinch slot + M3 clamp bolt + hex nut
        translate([0, 8.5, headH / 2]) cube([1.8, 16.0, headH + 2], center = true);
        translate([0, 12.0, headH / 2]) teardropHoleX(d = M3_CLEAR, h = 16.0, center = true);
        translate([3.2, 12.0, headH / 2]) rotate([0, 90, 0]) m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 1.5, rot = 0);

        // 2. Dual-Color Tensioner Axle Bores (X = ±22mm, pointing -Y toward knitter!)
        //    Each takes 1x M3x25 bolt + 2x friction discs + 1x pen spring + 1x knurled thumb nut!
        for (sx = [-22.0, 22.0]) {
            translate([sx, 0, 7.0])
            teardropHoleY(d = M3_CLEAR, h = 22.0, center = true);
            // Captive M3 hex nut on rear (+Y) face of wing!
            translate([sx, 8.0 - M3_NUT_H - 0.3, 7.0])
            rotate([-90, 0, 0])
            m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 1.0, rot = 0);

            // Vertical Ø1.5mm stainless wire / paperclip wear-guide pin holes flanking tension discs!
            // Yarn slides against smooth steel wire (ZERO yarn grooving in PLA!)
            for (dx = [-6.0, 6.0]) {
                translate([sx + dx, -4.5, -1])
                cylinder(h = 16.0, d = 1.55, $fn = 14);
            }
        }

        // 3. Twin Take-Up Arm Sockets (accepts BOTH 1.2mm K&S music wire AND 3D-printed PLA arm!)
        for (sx = [-34.5, 34.5]) {
            // Vertical 1.5mm hole for K&S 0.047" music wire
            translate([sx, -5.0, 6.0])
            cylinder(h = 20.0, d = 1.55, $fn = 14);
            // Rectangular 4.4 x 2.8mm socket for snap-in 3D-printed PLA backup take-up arm!
            translate([sx, -5.0, 18.0])
            cube([4.4, 2.8, 14.0], center = true);
        }
    }
}

// ============================================================================
// 3. TENSION DISCS, KNURLED THUMB KNOBS, WIRE EYELETS & 1/4" ROD SLEEVE!
// ============================================================================
module tensionDisc() {
    difference() {
        union() {
            cylinder(h = 1.8, d = 18.0, $fn = 36);
            translate([0, 0, 1.8]) cylinder(h = 1.0, d1 = 18.0, d2 = 14.5, $fn = 36);
        }
        translate([0, 0, -1]) cylinder(h = 5.0, d = M3_CLEAR + 0.15, $fn = 24);
    }
}

module tensionThumbKnob() {
    difference() {
        union() {
            cylinder(h = 7.0, d = 14.0, $fn = 24);
            for (a = [0 : 30 : 330]) {
                rotate([0, 0, a]) translate([7.0, 0, 0]) cylinder(h = 7.0, d = 2.2, $fn = 10);
            }
        }
        translate([0, 0, -1]) cylinder(h = 9.0, d = M3_CLEAR, $fn = 24);
        translate([0, 0, 3.6]) m3RetentionPocket(style = nutStyle, depth = 4.0, rot = 0);
    }
}

module mastQuarterInchSleeve() {
    // Adapts standard US 1/4" (6.35mm) Home Depot dowel to the 8.2mm mast socket!
    difference() {
        cylinder(h = 34.0, d = 8.0, $fn = 32);
        translate([0, 0, -1]) cylinder(h = 36.0, d = MAST_QUARTER_D, $fn = 28);
        translate([0, 4.0, 17.0]) cube([1.4, 6.0, 36.0], center = true); // split flex seam!
    }
}

module wireTipEyelet() {
    // Clips onto the tip of 1.2mm K&S music wire for snag-free yarn feeding!
    difference() {
        hull() {
            cylinder(h = 4.0, d = 6.0, $fn = 20);
            translate([10.0, 0, 0]) cylinder(h = 4.0, d = 10.0, $fn = 24);
        }
        translate([0, 0, -1]) cylinder(h = 6.0, d = 1.45, $fn = 14);
        translate([10.0, 0, -1]) cylinder(h = 6.0, d = 5.5, $fn = 24);
        translate([14.0, 1.0, 2.0]) rotate([0, 0, 20]) cube([4.0, 1.5, 6.0], center = true);
    }
}

// ============================================================================
// 4. BACKUP 100% 3D-PRINTED FLEXIBLE PLA TAKE-UP SPRING ARM (FLAT-PRINTED!)
// ============================================================================
module plaTakeUpSpringArm() {
    // Prints FLAT ON BED (Z0 = 0.00 -> continuous XY fibers along serpentine spring!)
    // Plugs straight into the 4.4 x 2.8mm socket on rearYarnMastHead!
    armT = 2.5;
    difference() {
        linear_extrude(armT) {
            // Rectangular plug stem (4.0 x 12.0mm)
            translate([0, 6.0]) square([4.0, 12.0], center = true);
            // Tapered compliant curved spring whip (135mm long, gently arches upward!)
            hull() { translate([0, 10.5]) circle(d = 4.0, $fn = 20); translate([-10, 42]) circle(d = 3.2, $fn = 20); }
            hull() { translate([-10, 42]) circle(d = 3.3, $fn = 20); translate([6, 82]) circle(d = 2.7, $fn = 20); }
            hull() { translate([6, 82]) circle(d = 2.8, $fn = 20); translate([-4, 128]) circle(d = 2.8, $fn = 20); }
            // Smooth top yarn eyelet ring (overlaps whip tip solidly!)
            translate([-4, 132]) circle(d = 11.4, $fn = 28);
        }
        // Smooth Ø6.0mm eyelet bore + clean through-slit (breaches both inner & outer walls!)
        translate([-4, 132, -1]) cylinder(h = armT + 2, d = 6.0, $fn = 28);
        translate([-8.2, 133.2, -1]) rotate([0, 0, -15])
            linear_extrude(armT + 2) square([6.5, 1.8], center = true);
    }
}

// ============================================================================
// 5. PRINT-READY EXPORT & ASSEMBLED ROUTING (ALL Z0 = 0.00, ZERO SUPPORTS!)
// ============================================================================
if (partMode == "mount_shoe_print") {
    // Prints flat on X-end face -> ZERO supports! (Includes matching 54mm clamp wedge!)
    translate([0, 0, 27.0]) rotate([0, 90, 0]) rearDockMountShoe(54);
    translate([28, 0, 26.7]) rotate([0, 90, 0]) rearDockClampWedge(54);
} else if (partMode == "mast_base_print") {
    translate([0, -MAST_CENTER_Y + 8, NEEDLE_BED_HEIGHT])
    rearYarnMastBase();
} else if (partMode == "mast_head_print") {
    rearYarnMastHead();
} else if (partMode == "tension_kit_print") {
    // 4x Tension Discs + 2x Knurled Knobs + 2x Wire Eyelets + 1x 1/4" Rod Sleeve (all Z0 = 0.00!)
    for (i = [0 : 3]) translate([-33 + i * 22, 16, 0]) tensionDisc();
    for (i = [0 : 1]) translate([-26 + i * 22, -10, 0]) tensionThumbKnob();
    for (i = [0 : 1]) translate([ 14 + i * 22, -10, 0]) wireTipEyelet();
    translate([0, -32, 0]) mastQuarterInchSleeve();
} else if (partMode == "pla_arm_print") {
    translate([0, -68, 0]) plaTakeUpSpringArm();
} else if (partMode == "assembled") {
    color("#475569") rearDockMountShoe(54);
    color("#f39c12") rearDockClampWedge(54);
    color("#0284c7") rearYarnMastBase();
    // Preview mast rod (Ø8mm x 210mm tall visual)
    color("#cbd5e1") translate([0, MAST_CENTER_Y, -16]) cylinder(h = 210, d = 8.0, $fn = 24);
    translate([0, MAST_CENTER_Y, 172]) {
        color("#0ea5e9") rearYarnMastHead();
        for (sx = [-22, 22]) {
            translate([sx, -10, 7]) rotate([90, 0, 0]) color("#f97316") tensionDisc();
            translate([sx, -13, 7]) rotate([-90, 0, 0]) color("#f97316") tensionDisc();
            translate([sx, -22, 7]) rotate([-90, 0, 0]) color("#334155") tensionThumbKnob();
        }
        translate([-28, -5, 18]) rotate([90, 0, 0]) color("#14b8a6") plaTakeUpSpringArm();
        translate([ 28, -5, 18]) rotate([90, 0, 0]) color("#14b8a6") plaTakeUpSpringArm();
    }
}
