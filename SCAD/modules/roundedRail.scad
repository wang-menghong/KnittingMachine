/*
 * MkIII Smooth Carriage Guide Rail (v1.2 — Top 45-deg Anti-Catch Bevels)
 *
 * Adds smooth 0.8mm x 45-degree longitudinal top edge chamfers along the rail
 * crest plus symmetric rounded lead-in end caps so the carriage glides across
 * seams with lower friction and zero sharp 90-degree edges. 100% support-free!
 */

include <params.scad>;

module roundedRail(width, depth, height, leadIn = true, topBevel = 0.8) {
    $fn = 32;
    rad = depth / 2;
    bev = min(topBevel, depth / 4, height / 4);

    // 2D YZ beveled rail cross-section extruded along X
    module beveledRailBody(len) {
        rotate([90, 0, 90])
        linear_extrude(len, center = true)
        polygon([
            [-depth / 2,       -height / 2],
            [ depth / 2,       -height / 2],
            [ depth / 2,        height / 2 - bev],
            [ depth / 2 - bev,  height / 2],
            [-depth / 2 + bev,  height / 2],
            [-depth / 2,        height / 2 - bev]
        ]);
    }

    if (!leadIn || width <= depth * 1.5) {
        beveledRailBody(width);
    } else {
        translate([-width / 2, 0, 0])
        hull() {
            translate([width / 2, 0, 0])
            beveledRailBody(width - depth);

            // Left smooth rounded lead-in end
            translate([rad, 0, 0]) {
                translate([0, 0, height / 2 - rad])
                sphere(r = rad - bev * 0.25);
                translate([0, 0, -rad / 2])
                cylinder(h = height - rad, r = rad, center = true);
            }
            // Right smooth rounded lead-in end (symmetric!)
            translate([width - rad, 0, 0]) {
                translate([0, 0, height / 2 - rad])
                sphere(r = rad - bev * 0.25);
                translate([0, 0, -rad / 2])
                cylinder(h = height - rad, r = rad, center = true);
            }
        }
    }
}