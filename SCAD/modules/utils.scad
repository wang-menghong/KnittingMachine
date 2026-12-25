/*
 * MkIII Utility Geometry Helpers (PLA 3D-Printing DFM — v1.2 Concave-Safe)
 */

include <params.scad>;

function flip(coords) = [CAM_PLATE_WIDTH - coords[0], coords[1], coords[2]];

// Bed X-bounds helper for any numNeedles & gauge
function bedWidth(n = numNeedles, g = gauge) = n * g;
function bedLeftX(g = gauge) = -g / 2;
function bedRightX(n = numNeedles, g = gauge) = (n - 1) * g + g / 2;
function bedCenterX(n = numNeedles, g = gauge) = (n - 1) * g / 2;

// Exact screw column X positions matching Scarlet's original needlebed_std
// On 25 needles @ 4.5mm: screwColLeftX = 11.25mm, screwColRightX = 96.75mm
function screwColLeftX(sp = screwPlacement, g = gauge) = (sp - 0.5) * g;
function screwColRightX(n = numNeedles, sp = screwPlacement, g = gauge) = (n - sp - 0.5) * g;

// 2D rounded rectangle centered at origin
module roundedRect2D(w, h, r = 2) {
    r_clamped = min(r, min(w, h) / 2 - 0.01);
    if (r_clamped <= 0) {
        square([w, h], center = true);
    } else {
        offset(r = r_clamped)
        square([w - 2 * r_clamped, h - 2 * r_clamped], center = true);
    }
}

// 3D box centered in XY, resting from z = 0 to z = h, with optional bottom/top 45-deg chamfers.
// Convex shape -> hull() is exact and produces razor-clean 45-deg bevels.
module chamferBox(w, d, h, r = 1.5, cBot = elephantChamfer, cTop = 0) {
    hull() {
        if (cBot > 0) {
            linear_extrude(0.01)
            offset(delta = -cBot)
            roundedRect2D(w, d, max(0.2, r));
            translate([0, 0, cBot])
            linear_extrude(0.01)
            roundedRect2D(w, d, r);
        } else {
            linear_extrude(0.01)
            roundedRect2D(w, d, r);
        }

        if (cTop > 0) {
            translate([0, 0, h - cTop])
            linear_extrude(0.01)
            roundedRect2D(w, d, r);
            translate([0, 0, h - 0.01])
            linear_extrude(0.01)
            offset(delta = -cTop)
            roundedRect2D(w, d, max(0.2, r));
        } else {
            translate([0, 0, h - 0.01])
            linear_extrude(0.01)
            roundedRect2D(w, d, r);
        }
    }
}

// Concave-safe 45-degree chamfered extrusion for ANY 2D polygon (including concave
// Bowtie / Hybrid keys!). Uses stacked offset steps instead of `hull()` so concave
// waists are NEVER bridged by unwanted thin membranes!
module chamferExtrude(h, cBot = elephantChamfer, cTop = 0, steps = 3) {
    eps = 0.01;
    // Bottom 45-deg elephant-foot chamfer (stacked inward-offset steps)
    if (cBot > 0) {
        dz = cBot / steps;
        for (i = [0 : steps - 1]) {
            d_in = cBot * (1 - (i + 0.5) / steps);
            translate([0, 0, i * dz])
            linear_extrude(dz + eps)
            offset(delta = -d_in)
            children();
        }
    }
    // Straight main body
    midH = h - cBot - cTop;
    if (midH > 0) {
        translate([0, 0, cBot])
        linear_extrude(midH + (cTop > 0 ? eps : 0))
        children();
    }
    // Top 45-deg chamfer
    if (cTop > 0) {
        dz = cTop / steps;
        for (i = [0 : steps - 1]) {
            d_in = cTop * ((i + 0.5) / steps);
            translate([0, 0, h - cTop + i * dz])
            linear_extrude(dz + (i < steps - 1 ? eps : 0))
            offset(delta = -d_in)
            children();
        }
    }
}