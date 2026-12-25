/*
 * MkIII Phase 4 Complete Rear Modular Accessories & Full-Machine Clearance Assembly
 * (`phase4Assembly.scad`)
 *
 * View modes (`viewMode`):
 *   - "full_rear_dock"  : 2 joined beds (Legacy Scarlet Left + MkIII Bowtie Right) with ALL 3
 *                         rear modules mounted on the native 20mm rail (Yarn Mast, DIGITEN
 *                         Row Counter + M12 sensor, and Storage Tool Caddy) + MkIII Carriage
 *                         passing dead-on in front of the M12 sensor (verifying Z=15.0 & Y>=+3.5)!
 *   - "mast_detail"     : Closeup of Yarn Mast Base, 54mm Quick-Slide Mount Shoe, Dual-Color
 *                         Spring-Disc Tensioner Head, and Backup PLA Take-Up Arms
 *   - "counter_align"   : Side/Isometric clearance check of DIGITEN 5-Digit Mount + M12 Sensor
 *                         aligned dead-on with MkIII Carriage's rear Ø12mm Magnet Shuttle!
 *   - "storage_detail"  : Closeup of 112mm Rear Storage Box & Tool Caddy populated with FlexPusher 8N
 *                         & PatternRunner Rockers!
 *   - "bonus_tools"     : Modular 25N Cast-On Comb, Edge Claw Weight Hangers & Carriage End-Stoppers
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
include <../modules/rearDock.scad>;
use <../parts/rearYarnMast.scad>;
use <../parts/rearRowCounter.scad>;
use <../parts/rearStorageBox.scad>;
use <../parts/castOnTools.scad>;
use <../parts/carriageChassis.scad>;
use <../parts/yarnCarrierCover.scad>;
use <../parts/tensionDial.scad>;

viewMode      = "full_rear_dock";
MAST_CENTER_Y = P4_MOUNT_Y1 + 18.5; // +46.0mm
SENSOR_Z      = 15.0;               // Exact MkIII Carriage Magnet Shuttle Z!

if (viewMode == "full_rear_dock") {
    bw = numNeedles * gauge; // 112.5mm
    // 2 joined 25-needle beds (MkIII Bowtie Left + MkIII Bowtie Right -> continuous 225mm native rear rail!)
    translate([0, 0, 0]) {
        color("#e2e8f0") import("../../STL/mk3_phase1/needlebed_mk3_bowtie.stl", convexity = 6);
        color("#94a3b8") import("../../STL/mk3_phase1/backCover_std_m3.stl", convexity = 4);
        color("#64748b") import("../../STL/mk3_phase1/spongeBar_std_m3.stl", convexity = 4);
    }
    translate([bw, 0, 0]) {
        color("#e2e8f0") import("../../STL/mk3_phase1/needlebed_mk3_bowtie.stl", convexity = 6);
        color("#94a3b8") import("../../STL/mk3_phase1/backCover_std_m3.stl", convexity = 4);
        color("#64748b") import("../../STL/mk3_phase1/spongeBar_std_m3.stl", convexity = 4);
    }

    // 1. Rear Yarn Mast mounted on Left Bed (X = 36mm)
    translate([36, 0, 0]) {
        color("#475569") rearDockMountShoe(54);
        color("#f39c12") rearDockClampWedge(54);
        color("#0284c7") rearYarnMastBase();
        color("#cbd5e1") translate([0, MAST_CENTER_Y, -16]) cylinder(h = 195, d = 8.0, $fn = 20);
        translate([0, MAST_CENTER_Y, 160]) {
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

    // 2. DIGITEN Row Counter + M12 Sensor mounted at X = 112mm (dead-aligned with MkIII Carriage magnet!)
    translate([112, 0, 0]) {
        color("#475569") rearDockMountShoe(54);
        color("#f39c12") rearDockClampWedge(54);
        color("#0284c7") rearCounterBase();
        color("#38bdf8") rearCounterHoodPlaced();
        color("#94a3b8") translate([0, 4.0, SENSOR_Z]) rotate([-90, 0, 0]) cylinder(h = 57.0, d = 12.0, $fn = 20);
        color("#2563eb") translate([0, 3.5, SENSOR_Z]) rotate([-90, 0, 0]) cylinder(h = 2.0, d = 10.5, $fn = 20);
    }

    // 3. Rear Storage Box & Tool Caddy mounted on Right Bed (X = 206mm -> clean gap from DIGITEN hood!)
    translate([206, 0, 0]) {
        color("#475569") rearDockMountShoe(54);
        color("#f39c12") rearDockClampWedge(54);
        color("#14b8a6") rearStorageBox();
    }

    // 4. MkIII Carriage gliding right past the DIGITEN M12 Sensor (Magnet @ X = -36 + 148 = 112mm -> EXACT MATCH!)
    translate([112 - MAGNET_DOCK_X, 0, 0]) {
        color("#334155") mk3CarriageChassis();
        color("#ef4444") mk3MagnetShuttle();
        color("#0284c7") mk3YarnCarrierFairing();
        color("#f97316") mk3TensionDial(dialNum = 5);
    }
} else if (viewMode == "mast_detail") {
    color("#475569") rearDockMountShoe(54);
    color("#f39c12") rearDockClampWedge(54);
    color("#0284c7") rearYarnMastBase();
    color("#cbd5e1") translate([0, MAST_CENTER_Y, -16]) cylinder(h = 180, d = 8.0, $fn = 24);
    translate([0, MAST_CENTER_Y, 145]) {
        color("#0ea5e9") rearYarnMastHead();
        for (sx = [-22, 22]) {
            translate([sx, -10, 7]) rotate([90, 0, 0]) color("#f97316") tensionDisc();
            translate([sx, -13, 7]) rotate([-90, 0, 0]) color("#f97316") tensionDisc();
            translate([sx, -22, 7]) rotate([-90, 0, 0]) color("#334155") tensionThumbKnob();
        }
        translate([-28, -5, 18]) rotate([90, 0, 0]) color("#14b8a6") plaTakeUpSpringArm();
        translate([ 28, -5, 18]) rotate([90, 0, 0]) color("#14b8a6") plaTakeUpSpringArm();
    }
} else if (viewMode == "counter_align") {
    // Closeup verifying ZERO carriage collision + exact Z=15.0 M12 sensor-to-magnet alignment!
    color("#e2e8f0") import("../../STL/mk3_phase1/needlebed_mk3_bowtie.stl", convexity = 6);
    color("#94a3b8") import("../../STL/mk3_phase1/backCover_std_m3.stl", convexity = 4);
    translate([56, 0, 0]) {
        color("#475569") rearDockMountShoe(54);
        color("#f39c12") rearDockClampWedge(54);
        color("#0284c7") rearCounterBase();
        color("#38bdf8") rearCounterHoodPlaced();
        color("#94a3b8") translate([0, 4.0, SENSOR_Z]) rotate([-90, 0, 0]) cylinder(h = 57.0, d = 12.0, $fn = 24);
        color("#2563eb") translate([0, 3.5, SENSOR_Z]) rotate([-90, 0, 0]) cylinder(h = 2.0, d = 10.5, $fn = 24);
    }
    translate([56 - MAGNET_DOCK_X, 0, 0]) {
        color("#334155") mk3CarriageChassis();
        color("#ef4444") mk3MagnetShuttle();
    }
} else if (viewMode == "storage_detail") {
    color("#475569") rearDockMountShoe(54);
    color("#f39c12") rearDockClampWedge(54);
    color("#14b8a6") rearStorageBox();
} else if (viewMode == "bonus_tools") {
    translate([-56, 22, 0]) color("#0ea5e9") castOnComb25N();
    translate([-36, -34, 0]) color("#f97316") clawWeightHanger();
    translate([  0, -34, 0]) color("#f97316") clawWeightHanger();
    translate([ 42, -34, 0]) color("#ef4444") carriageEndStop();
}
