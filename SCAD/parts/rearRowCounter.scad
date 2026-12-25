/*
 * MkIII Phase 4 — Custom DIGITEN 5-Digit LCD Row Counter & M12 Sensor Mount (`rearRowCounter.scad`)
 *
 * Calibrated directly to the user's store-bought DIGITEN Magnetic Counter (photo-1.png):
 *   - LCD Display Bezel:   64.0 x 38.0mm
 *   - Panel Snap Cutout:   61.4 x 36.4mm (side metal retention clips snap right in -> ZERO screws!)
 *   - Body Depth:          38.0mm (41mm hood cavity + rear cable exit slot)
 *   - Proximity Sensor:    M12 (Ø12.5mm bore) x 57mm long (uses included twin M12 jam nuts!)
 *   - Trigger Alignment:   Sensor axis sits at EXACT Z = +15.0mm, pointing -Y straight at the
 *                          MkIII Carriage's rear Ø12mm Magnet Shuttle (Y = 0, Z = +15.0mm)!
 *                          Front collar face stops at Y = +10.0mm (ZERO carriage interference!);
 *                          thread sensor forward so nose sits 3-5mm behind magnet!
 *
 * Zero-Support 2-Piece Design (both parts print 100% flat at Z0 = 0.00!):
 *   1. `mk3_digiten_counter_base.stl`  : Slides onto Phase 4 54mm Mount Shoe, rests flat on table
 *                                        (Z = -20.0), holds the M12 sensor collar at Z = +15.0mm!
 *   2. `mk3_digiten_bezel_hood.stl`    : Prints flat on front bezel face (ZERO supports!), bolts
 *                                        onto Base at an ergonomic 25° viewing tilt (2x M3x12)!
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/rearDock.scad>;

partMode = "assembled"; // "base_print" | "hood_print" | "assembled"

// Exact DIGITEN 5-digit counter dimensions (from photo-1.png)
DIG_BEZEL_W  = 64.0;
DIG_BEZEL_H  = 38.0;
DIG_CUT_W    = 61.4; // 61mm nominal + 0.4mm crisp snap-in clearance
DIG_CUT_H    = 36.4; // 36mm nominal + 0.4mm crisp snap-in clearance
DIG_DEPTH    = 41.0; // 38mm body + 3mm rear cable bend clearance
DIG_TILT_DEG = 25.0; // Angled ergonomically upward toward knitter!

// M12 Sensor Axis aligned dead-on MkIII Carriage Magnet Shuttle (Z = +15.0mm!)
SENSOR_Z     = 15.0;
SENSOR_BORE  = 12.6; // Clean fit for standard M12x1.0 threaded body

// ============================================================================
// 1. COUNTER BASE + INTEGRAL M12 SENSOR COLLAR (PRINTS FLAT ON Z = -20.0!)
// ============================================================================
module rearCounterBase() {
    baseW  = 54.0;
    baseY0 = P4_MOUNT_Y0;       // +24.0
    baseY1 = P4_MOUNT_Y1 + 36.0;// +63.5 (broad flat anti-tip base on tabletop!)
    baseCY = (baseY0 + baseY1) / 2;

    difference() {
        union() {
            // (a) Broad tabletop-resting mount body (Z = -20.0 .. +4.0)
            translate([0, baseCY, -NEEDLE_BED_HEIGHT])
            chamferBox(w = baseW, d = baseY1 - baseY0, h = NEEDLE_BED_HEIGHT + 4.0, r = 3.0, cBot = elephantChamfer, cTop = 1.0);

            // (b) Vertical M12 Sensor Tower rising smoothly from Y = +28..+40 up to Z = +26mm!
            //     Front face at Y = +24.0? Even closer: rises at Y in [+12.0, +28.0] with a 45°
            //     front chamfer from Y=+24 at Z=+4 -> Y=+12 at Z=+16 -> 100% ZERO SUPPORTS!
            hull() {
                translate([0, P4_MOUNT_Y0 + 6.0, 2.0])
                chamferBox(w = 24.0, d = 12.0, h = 4.0, r = 2.0, cBot = 0, cTop = 0);
                translate([0, 17.5, SENSOR_Z - 9.0])
                chamferBox(w = 24.0, d = 15.0, h = 20.0, r = 3.0, cBot = 0, cTop = 1.0);
            }

            // (c) Elevated Rear Mounting Pedestal (Y in [+38, +62], Z in [+4, +33.0]) for 25°-tilted DIGITEN Hood!
            //     Sits cleanly ABOVE both the M12x57mm sensor tail (Z=15) AND the MkIII Carriage (Z=26)!
            translate([0, 50.0, 2.0])
            chamferBox(w = 54.0, d = 24.0, h = 31.0, r = 2.5, cBot = 0, cTop = 0.8);
        }

        // 1. Standardized Phase 4 female 45° dovetail receiver (Y = +24.0..+27.5)
        rearDockFemaleCutout(width = baseW);

        // 2. 2x M3x16 locking bolts into Shoe's captive hex nuts
        for (bx = P4_MOUNT_BOLT_XS) {
            translate([bx, baseCY, P4_MOUNT_BOLT_Z])
            teardropHoleY(d = M3_CLEAR, h = baseY1 - baseY0 + 6, center = true);
            translate([bx, P4_MOUNT_Y1 + 5.5, P4_MOUNT_BOLT_Z])
            rotate([-90, 0, 0])
            cylinder(h = baseY1 - P4_MOUNT_Y1, d = M3_HEAD_DIAM + 1.2, $fn = 24);
        }

        // 3. M12 Proximity Sensor Horizontal Bore at EXACT Z = +15.0mm (45° teardrop -> ZERO supports!)
        //    Thread DIGITEN's M12x57mm sensor forward until nose sits 3-5mm behind carriage magnet (Y=0)!
        translate([0, 18.0, SENSOR_Z])
        teardropHoleY(d = SENSOR_BORE, h = 26.0, center = true);

        // 3b. Open 45° Vaulted Pass-Through Tunnel through Rear Pedestal (Y = +35..+66)
        //     Gives full 22mm-wide x 25mm-tall clearance for the 57mm M12 sensor tail, rear M12 jam nut
        //     (AF 17mm), and cable bend — 45° vaulted roof prints 100% ZERO SUPPORTS!
        translate([0, 50.0, 0])
        rotate([90, 0, 0])
        linear_extrude(34.0, center = true)
        polygon([
            [-11.0,  3.5],
            [ 11.0,  3.5],
            [ 11.0, 21.0],
            [  2.0, 30.0],
            [ -2.0, 30.0],
            [-11.0, 21.0]
        ]);

        // 4. 2x M3 Mounting Bores + Side-Accessible Hex Nut Pockets in Twin Pedestal Pillars (X = ±18mm!)
        for (hx = [-18.0, 18.0]) {
            translate([hx, 50.0, 14.0])
            cylinder(h = 22.0, d = M3_CLEAR, $fn = 24);
            // Side-entry horizontal hex nut slot at Z = +24.5mm (open to outer X face -> super easy assembly!)
            translate([hx + (hx > 0 ? 4.0 : -4.0), 50.0, 24.5])
            cube([12.0, M3_NUT_AF + 0.35, M3_NUT_H + 0.45], center = true);
            translate([hx, 50.0, 24.5 - (M3_NUT_H + 0.45) / 2])
            m3RetentionPocket(style = nutStyle, depth = M3_NUT_H + 0.45, rot = 0);
        }

        // 5. Clean side wire-routing tie-down notch for the M12 sensor cable
        translate([22.0, 32.0, 1.0])
        cube([14.0, 5.0, 8.0], center = true);
    }
}

// ============================================================================
// 2. DIGITEN 5-DIGIT SNAP-IN BEZEL HOOD (PRINTS FLAT ON FRONT BEZEL -> ZERO SUPPORTS!)
// ============================================================================
// Local frame: Front bezel face lies on Z = 0 (facing -Z in print, tilted 25° toward knitter in assembly!)
module rearCounterBezelHood() {
    wall = 3.2;
    outW = DIG_BEZEL_W + 2 * wall; // 70.4mm
    outH = DIG_BEZEL_H + 2 * wall; // 44.4mm
    hoodD = DIG_DEPTH;             // 41.0mm

    difference() {
        union() {
            // (a) Main protective snap-in enclosure (X in [-35.2,+35.2], Y in [-22.2,+22.2], Z in [0, 41])
            translate([0, 0, 0])
            chamferBox(w = outW, d = outH, h = hoodD, r = 3.5, cBot = elephantChamfer, cTop = 1.2);

            // (b) Integral 25°-angled mounting foot on bottom side (+Y in local frame -> bottom in world!)
            //     Slopes cleanly from Z=6..22 -> 100% ZERO supports when printed flat on Z=0 bezel!
            hull() {
                translate([0, outH / 2 - 2.0, 14.0])
                cube([50.0, 4.0, 16.0], center = true);
                translate([0, outH / 2 + 5.0, 22.0])
                rotate([90 + DIG_TILT_DEG, 0, 0])
                cube([50.0, 16.0, 5.5], center = true);
            }
        }

        // 1. Exact DIGITEN Front Snap-In Panel Cutout (61.4 x 36.4mm through front 3.0mm wall!)
        translate([0, 0, -1.0])
        cube([DIG_CUT_W, DIG_CUT_H, 10.0], center = true);

        // 2. Spacious Inner Cavity behind front bezel (63.8 x 38.8mm -> room for clips + wiring!)
        translate([0, 0, 3.0 + hoodD / 2])
        cube([DIG_CUT_W + 2.4, DIG_CUT_H + 2.4, hoodD + 2.0], center = true);

        // 3. Rear Cable Exit Notch on bottom-back wall
        translate([0, 10.0, hoodD - 5.0])
        cube([20.0, 14.0, 14.0], center = true);

        // 4. 2x M3 Mounting Holes through the 25°-angled foot (matches Base Pedestal X = ±18mm!)
        for (hx = [-18.0, 18.0]) {
            translate([hx, outH / 2 + 5.0, 22.0])
            rotate([90 + DIG_TILT_DEG, 0, 0])
            cylinder(h = 18.0, d = M3_CLEAR, center = true, $fn = 24);
        }
    }
}

// Place Hood cleanly onto Elevated Base Pedestal (Z = +33.0mm -> 100% clear of M12 sensor & carriage!)
module rearCounterHoodPlaced() {
    translate([0, 50.0, 33.0 + 2.75])
    rotate([-(90 + DIG_TILT_DEG), 0, 0])
    translate([0, -(DIG_BEZEL_H + 6.4) / 2 - 5.0, -22.0])
    rearCounterBezelHood();
}

// ============================================================================
// 3. PRINT-READY EXPORT & ASSEMBLED ROUTING (ALL Z0 = 0.00, ZERO SUPPORTS!)
// ============================================================================
if (partMode == "base_print") {
    translate([0, -44.0, NEEDLE_BED_HEIGHT])
    rearCounterBase();
} else if (partMode == "hood_print") {
    // Front bezel lies dead-flat on Z = 0.00 -> ZERO supports!
    rearCounterBezelHood();
} else if (partMode == "assembled") {
    color("#475569") rearDockMountShoe(54);
    color("#f39c12") rearDockClampWedge(54);
    color("#0284c7") rearCounterBase();
    color("#0ea5e9") rearCounterHoodPlaced();
    // Visual M12x57mm magnetic sensor preview (aligned to Z=+15.0, nose at Y=+4.0!)
    color("#94a3b8")
    translate([0, 4.0, SENSOR_Z])
    rotate([-90, 0, 0])
    cylinder(h = 57.0, d = 12.0, $fn = 24);
    // Visual M12 sensor tip blue cap
    color("#2563eb")
    translate([0, 3.5, SENSOR_Z])
    rotate([-90, 0, 0])
    cylinder(h = 2.0, d = 10.5, $fn = 24);
}
