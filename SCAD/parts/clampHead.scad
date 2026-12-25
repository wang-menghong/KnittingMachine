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
    $fn = 50;
    boltD = M8_DIAM + 0.25; // snug slip fit onto M8 bolt tip (8.25mm)
    ballD = boltD + 4.0;    // 12.25mm ball
    padD  = 34.0;           // wide non-marring pressure face
    padH  = 11.5;

    // Orient flat on pad base at Z = 0 so it prints cleanly with ZERO supports!
    // Outer socket cup
    difference() {
        union() {
            // Flat base ring with elephant-foot chamfer
            hull() {
                cylinder(h = 0.01, d = padD - 1.2);
                translate([0, 0, 0.8])
                cylinder(h = 2.2, d = padD);
                translate([0, 0, padH])
                cylinder(h = 0.01, d = ballD + 6.5);
            }
        }
        // Captive spherical socket cavity
        translate([0, 0, padH - ballD / 2 + 2.2])
        sphere(d = ballD + tolSlide * 2.5);

        // Top opening cone so the ball tilts ±15 deg freely
        translate([0, 0, padH - 3.5])
        cylinder(h = 5.0, d1 = ballD - 1.5, d2 = ballD + 4.0);
    }

    // Captive inner ball (print-in-place inside socket!)
    translate([0, 0, padH - ballD / 2 + 2.2])
    difference() {
        union() {
            sphere(d = ballD);
            // Neck extending upward to receive M8 bolt tip cleanly
            cylinder(h = ballD / 2 + 4.5, d = boltD + 3.2);
        }
        // M8 bolt tip bore (starts 2.5mm above ball bottom for solid bearing floor)
        translate([0, 0, -ballD / 2 + 2.8])
        cylinder(h = ballD + 6, d = boltD);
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