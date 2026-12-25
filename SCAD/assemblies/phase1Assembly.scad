/*
 * MkIII Phase 1 Hybrid Assembly Verification (4-Old + 4-New 200-Needle Architecture)
 *
 * Demonstrates a representative 3-bed segment of the full 200-needle (4 Old + 4 New) setup:
 *   [Old Scarlet Bed] <--(Old|New)--> [New MkIII Bed #1] <--(New|New)--> [New MkIII Bed #2]
 *
 * Color Legend:
 *   - Coral/Terracotta : Existing printed Scarlet 4.5mm needlebed (left, 100% untouched!)
 *   - Light Steel Gray : New MkIII 4.5mm needlebeds (center & right) WITH NATIVE 20mm
 *                        Rear Dovetail Rail + Dual-Female Bowtie Sockets + Bottom M3 Nuts!
 *   - Orange           : Flat-printed MkIII Bowtie H-Keys (New|New) & Hybrid Adapter Key
 *   - Blue             : Clean Cross-Seam Bridging BackCovers (brick-laid across ALL seams!)
 *   - Green            : Upgraded M3 Sponge Bars
 *   - Purple           : Legacy Under-Bed M3 Rescue Joiner Bar (under Old|New seam)
 *   - Crimson + Gold   : Two-Piece Drop-On Quick-Clamp Accessory Shoe (clamped directly onto
 *                        the native 20mm Rear Dovetail Rail, flush on table at Z = -20mm!)
 *   - Slate            : Support-Free Carriage Rests + Side-Printed M8 Table Clamps
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/connector.scad>;
use <../modules/rearDock.scad>;
use <../parts/needlebed.scad>;
use <../parts/connectorKey.scad>;
use <../parts/backCover.scad>;
use <../parts/spongeBar.scad>;
use <../parts/carriageRest.scad>;

W = bedWidth(); // 112.50mm

// Bed 1 (LEFT): Simulated ALREADY-PRINTED Scarlet legacy bed (no native rear rail, legacy T-connectors)
color("#e17055")
needleBedFull(numNeedles, lConn = "legacy_female", rConn = "legacy_male", nativeDock = false, bottomNuts = false);

// Bed 2 (CENTER): New MkIII Transition Bed (`legacy_female` left mates Old Bed, `bowtie` right + NATIVE 20mm rear rail!)
color("#cfd8dc")
translate([W, 0, 0])
needleBedFull(numNeedles, lConn = "legacy_female", rConn = "bowtie", nativeDock = true, bottomNuts = true);

// Bed 3 (RIGHT): Standard New MkIII Bed (`bowtie` both sides + NATIVE 20mm rear rail!)
color("#b0bec5")
translate([W * 2, 0, 0])
needleBedFull(numNeedles, lConn = "bowtie", rConn = "bowtie", nativeDock = true, bottomNuts = true);

// Bowtie H-Keys at New|New seam (X = bedRightX() + W) & New|Rest seam (X = bedRightX() + 2*W)
color("#e67e22") {
    for (sx = [bedRightX() + W, bedRightX() + W * 2]) {
        for (cy = [-connectorOffset, -(NEEDLE_BED_DEPTH - connectorOffset)]) {
            translate([sx, cy, -NEEDLE_BED_HEIGHT])
            bowtieKey();
        }
    }
    // Hybrid Adapter Keys connecting Bowtie Left Carriage Rest directly into Old Bed's intact left female T-slots!
    for (cy = [-connectorOffset, -(NEEDLE_BED_DEPTH - connectorOffset)]) {
        translate([bedLeftX(), cy, -NEEDLE_BED_HEIGHT])
        hybridBowtieToLegacyKey();
    }
}

// Brick-laid Clean M3 BackCovers spanning across BOTH Old|New AND New|New seams!
color("#2980b9") {
    backCoverMk3(mode = "end_left");
    translate([bedRightX(), 0, 0])     backCoverMk3(mode = "bridge");
    translate([bedRightX() + W, 0, 0]) backCoverMk3(mode = "bridge");
    translate([W * 2, 0, 0])           backCoverMk3(mode = "end_right");
}

// Upgraded M3 Sponge Bars
color("#27ae60") {
    for (k = [0 : 2]) {
        translate([W * k, 0, 0])
        spongeBarMk3(mode = "standard");
    }
}

// Legacy Under-Bed M3 Joiner Bar under the Old|New seam (rescues broken T-pegs!)
color("#8e44ad")
translate([bedRightX(), 0, -NEEDLE_BED_HEIGHT - 6.0])
legacyJoinerBar();

// Two-Piece Drop-On Quick-Clamp Accessory Shoe mounted on New Bed #1's native 20mm Rear Rail
translate([W + bedCenterX(), 0, 0]) {
    color("#c0392b") rearDockShoeBody(width = 36);
    color("#f39c12") rearDockClampWedge(width = 36);
}

// Double-M3 Rear Seam Splice Clamp locking the New|New seam flush at the rear!
translate([bedRightX() + W, 0, 0]) {
    color("#16a085") rearRailSplice();
    color("#f1c40f") rearRailSpliceWedge();
}

// Left & Right Carriage Rests (BOTH Bowtie! Left connects to Old Bed via Hybrid Keys!)
color("#7f8c8d") {
    carriageRestLeft(conn = "bowtie");
    translate([W * 2, 0, 0])
    carriageRestRight(conn = "bowtie");
}

// Side-Printed M8 Table Clamps
color("#34495e") {
    tableClampAssembled();
    translate([bedCenterX() * 2 + W * 2, 0, 0])
    mirror([1, 0, 0])
    tableClampAssembled();
}
