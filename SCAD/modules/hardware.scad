/*
 * MkIII Unified Metric Hardware Module Library (M3 & M8)
 *
 * Features PLA DFM optimizations:
 *   - DIN 934 Hex nut captive pockets (default) + optional heat-set insert bore
 *   - 0.2mm single-layer sacrificial bridges inside downward-facing counterbores
 *     so vertical bolt holes print cleanly with ZERO supports
 *   - 45-degree teardrop profiles for horizontal bolt holes (ZERO supports)
 *   - Printable ergonomic M3 & M8 knurled thumb knobs
 */

include <params.scad>;

// Flat-to-flat hexagon diameter -> circumdiameter for cylinder($fn=6)
function hexCircumDiam(af) = af / cos(30);

// 2D hexagon centered at origin, flats along Y (or rotated by `rot`)
module hex2D(af, rot = 0) {
    rotate([0, 0, rot])
    circle(d = hexCircumDiam(af), $fn = 6);
}

// 3D hex nut pocket extruded along +Z from z=0 to z=h
module hexNutTrap(af = M3_NUT_AF, h = M3_NUT_H, rot = 0) {
    linear_extrude(h)
    hex2D(af, rot);
}

// Side-entry captive hex nut slot (nut slides in from +X direction)
// Useful when printing clamps/brackets on their side with zero supports.
module sideEntryNutSlot(af = M8_NUT_AF, h = M8_NUT_H, slotLen = 20, rot = 30) {
    linear_extrude(h, center = true) {
        hull() {
            hex2D(af, rot);
            translate([slotLen, 0])
            square([0.1, af], center = true);
        }
    }
}

// Vertical M3/M8 bolt cutout with optional counterbore and 1-layer sacrificial bridge.
// Axis is along Z; head sits at top (z = 0 going down to -headDepth) unless flipped.
// Set `sacrificialBridge = true` when the counterbore faces DOWN during printing!
module metricBoltHole(
    shaftD = M3_CLEAR,
    shaftLen = 20,
    headD = M3_HEAD_DIAM,
    headDepth = M3_HEAD_H,
    sacrificialBridge = false,
    fn = 30
) {
    // Counterbore from z = -headDepth to z = +0.5
    if (headDepth > 0) {
        translate([0, 0, -headDepth])
        cylinder(h = headDepth + 0.5, d = headD, $fn = fn);
    }
    // Shaft starts below counterbore; leave 1-layer membrane if requested
    bridgeGap = (sacrificialBridge && headDepth > 0) ? layerHeight : 0;
    translate([0, 0, -shaftLen])
    cylinder(h = shaftLen - headDepth - bridgeGap + 0.01, d = shaftD, $fn = fn);
}

// Nut-side or insert-side retention hole along Z (opening at z = 0, extending into +Z)
module m3RetentionPocket(style = nutStyle, depth = M3_NUT_H, rot = 0) {
    if (style == "heatset") {
        cylinder(h = max(depth, M3_HEATSET_H), d = M3_HEATSET_D, $fn = 30);
    } else {
        hexNutTrap(af = M3_NUT_AF, h = depth, rot = rot);
    }
}

// Horizontal support-free teardrop hole along X axis (apex points toward +Z)
module teardropHoleX(d = M3_CLEAR, h = 20, center = true) {
    r = d / 2;
    rotate([0, 90, 0])
    rotate([0, 0, -90]) // align 2D +Y with 3D +Z
    linear_extrude(h, center = center) {
        union() {
            circle(r = r, $fn = 30);
            polygon([
                [-r * cos(45), r * sin(45)],
                [ r * cos(45), r * sin(45)],
                [ 0,           r / sin(45)]
            ]);
        }
    }
}

// Horizontal support-free teardrop hole along Y axis (apex points toward +Z)
module teardropHoleY(d = M3_CLEAR, h = 20, center = true) {
    rotate([0, 0, 90])
    teardropHoleX(d = d, h = h, center = center);
}

// Printable ergonomic fluted thumb knob for standard hex-head M3 or M8 bolt
module hexThumbKnob(
    boltDiam = M8_CLEAR,
    hexAF = M8_HEAD_AF,
    hexH = M8_HEAD_H,
    knobDiam = 36,
    knobH = 14,
    numLobes = 6
) {
    difference() {
        union() {
            // Core body with bottom & top chamfers
            hull() {
                cylinder(h = 0.01, d = knobDiam - 2, $fn = 48);
                translate([0, 0, 1.5])
                cylinder(h = knobH - 3.0, d = knobDiam, $fn = 48);
                translate([0, 0, knobH - 0.01])
                cylinder(h = 0.01, d = knobDiam - 2, $fn = 48);
            }
            // Grip lobes
            for (i = [0 : numLobes - 1]) {
                rotate([0, 0, i * 360 / numLobes])
                translate([knobDiam / 2 - 1.2, 0, 0])
                hull() {
                    cylinder(h = 0.01, d = knobDiam * 0.22 - 1.5, $fn = 24);
                    translate([0, 0, 1.5])
                    cylinder(h = knobH - 3.0, d = knobDiam * 0.22, $fn = 24);
                    translate([0, 0, knobH - 0.01])
                    cylinder(h = 0.01, d = knobDiam * 0.22 - 1.5, $fn = 24);
                }
            }
        }
        // Through shaft hole
        translate([0, 0, -1])
        cylinder(h = knobH + 2, d = boltDiam, $fn = 32);

        // Captive hex head socket (recessed from top, leave sturdy floor)
        translate([0, 0, knobH - hexH - 1.0])
        hexNutTrap(af = hexAF, h = hexH + 2.0);
    }
}
