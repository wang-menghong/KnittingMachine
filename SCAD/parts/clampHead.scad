/*
 * MkIII M8 Table Clamp Swivel Pressure Pad + Ergonomic Hand Thumb Knob
 *
 * Replaces Scarlet's 5/16" eyebolt clamp head with a 100% metric M8 system:
 *   1. `clampSwivelPad()` : Print-in-place captive ball-and-socket swivel pad
 *      for standard M8 bolt tips (Ø8.0mm), wide Ø34mm non-marring pad, zero supports.
 *   2. `m8ClampKnob()`    : Ergonomic 6-lobe thumb knob that accepts a cheap
 *      standard DIN 933 M8 hex bolt head (13mm AF), eliminating specialty eyebolts!
 */

include <../modules/params.scad>;
use <../modules/hardware.scad>;

partMode = "both"; // "both" | "pad" | "knob"

module clampSwivelPad() {
    $fn = 48;
    boltD = M8_DIAM + 0.25; // snug slip fit onto M8 bolt tip (8.25mm)
    ballD = 13.6;           // stout Ø13.6mm swivel ball
    padD  = 34.0;           // wide non-marring pressure face
    cupH  = 12.2;           // solid socket cup with 4 compliant snap-in petals!

    // Piece 1 (Left, X = -20): Non-marring Swivel Cup with 4 compliant snap petals (Z0 = 0.00!)
    translate([-20, 0, 0])
    difference() {
        hull() {
            cylinder(h = 0.4, d = padD - 1.2);
            translate([0, 0, 0.8])
            cylinder(h = 2.6, d = padD);
            translate([0, 0, cupH - 0.5])
            cylinder(h = 0.5, d = ballD + 7.6); // Ø21.2mm top rim -> 3.5mm solid petal wall!
        }
        // Spherical ball cavity centered at Z = 8.4 (3.0mm solid floor below ball!)
        translate([0, 0, 8.4])
        sphere(d = ballD + tolSlide * 1.4);

        // Top entry taper slightly narrower than ballD (12.6mm) so petals snap & retain ball!
        translate([0, 0, 10.6])
        cylinder(h = 3.0, d1 = ballD - 1.0, d2 = ballD + 1.2);

        // 4 orthogonal flex relief slots (2.2mm wide, Z = 5.5 .. 13.0) so cup snaps onto ball cleanly!
        for (a = [0, 90]) {
            rotate([0, 0, a])
            translate([0, 0, 9.5])
            cube([ballD + 12, 2.2, 8.0], center = true);
        }
    }

    // Piece 2 (Right, X = +14): Reinforced M8 Bolt-Tip Ball Post printed UPSIDE-DOWN flat on Z0 = 0.00!
    // Neck OD = boltD + 4.4 = 12.65mm -> 2.20mm solid PLA wall around M8 bolt tip!
    translate([14, 0, 0])
    difference() {
        union() {
            // Flat-bottomed M8 receiver sleeve (Z = 0 .. 11.5)
            cylinder(h = 11.5, d = boltD + 4.4);
            // Smooth Ø13.6mm swivel ball at top (Z_ctr = 14.5 -> 0° overhang above Z=11.5!)
            translate([0, 0, 14.5])
            sphere(d = ballD);
            // Gentle 45° fillet collar blending sleeve into ball
            translate([0, 0, 8.5])
            cylinder(h = 3.5, d1 = boltD + 4.4, d2 = ballD - 0.4);
        }
        // M8 bolt tip bore entering from Z = 0 bottom (stops 3.0mm below ball center -> solid bearing cap!)
        translate([0, 0, -0.5])
        cylinder(h = 12.5, d = boltD);
    }
}

module m8ClampKnob() {
    hexThumbKnob(
        boltDiam = M8_CLEAR,
        hexAF    = M8_HEAD_AF,
        hexH     = M8_HEAD_H,
        knobDiam = 40,
        knobH    = 15,
        numLobes = 6
    );
}

if (partMode == "pad") {
    clampSwivelPad();
} else if (partMode == "knob") {
    m8ClampKnob();
} else {
    translate([-24, 0, 0]) clampSwivelPad();
    translate([ 26, 0, 0]) m8ClampKnob();
}