/*
 * MkIII Quick-Clamp Rear Accessory Shoe, Rear Seam Splice & Legacy Bed Rail Adapter
 *
 * All parts print 100% FLAT with ZERO SUPPORTS:
 *   - "shoe_print"   : 2-piece Drop-On Quick-Clamp Accessory Shoe (Body + M3 Wedge)
 *                      oriented flat on their X-end faces at Z = 0, ready to slice!
 *                      Clamps directly onto the 20mm native rear rail of new MkIII
 *                      needlebeds from behind ANYWHERE along a 200-needle machine!
 *   - "splice_print" : 54mm-wide Double-M3 Rear Seam Splice Clamp (locks New|New
 *                      bed seams dead-flush across the native 20mm rear rail!)
 *   - "legacy_rail"  : Bolt-on 20mm Rear Dovetail Rail Adapter for your 4 already-
 *                      printed Scarlet legacy beds (same dovetail profile as new beds!)
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/rearDock.scad>;

partMode  = "shoe_print"; // "shoe_print" | "splice_print" | "legacy_rail" | "shoe_assembled"
shoeWidth = 36;

// Orient any X-extruded shoe piece flat on its X-end face at Z = 0 (ZERO supports!)
module printFlatOnXEnd(w) {
    translate([0, 0, w / 2])
    rotate([0, 90, 0])
    children();
}

if (partMode == "shoe_print") {
    // Body (X in [-20, +4]) + Lower Clamping Wedge (X in [+8.3, +16.3]) -> 4.3mm clean gap!
    translate([0, 0, 0])
    printFlatOnXEnd(shoeWidth)
    rearDockShoeBody(width = shoeWidth);

    translate([28, 0, 0])
    printFlatOnXEnd(shoeWidth - 0.6)
    rearDockClampWedge(width = shoeWidth);
} else if (partMode == "splice_print") {
    translate([0, 0, 0])
    printFlatOnXEnd(54)
    rearRailSplice();

    translate([28, 0, 0])
    printFlatOnXEnd(54 - 0.6)
    rearRailSpliceWedge();
} else if (partMode == "legacy_rail") {
    // Print UPSIDE DOWN (flat top face Z = 0 on build plate -> 100% support-free!)
    rotate([180, 0, 0])
    translate([-bedCenterX(), 0, 0])
    legacyRearRailAdapter();
} else if (partMode == "shoe_assembled") {
    rearDockShoeAssembled(width = shoeWidth);
}
