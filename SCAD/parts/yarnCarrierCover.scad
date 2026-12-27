/*
 * MkIII v3.1 Double-Female Bowtie Yarn Carrier Fairing, Handle-Pin Locks & Flush Bowtie Caps
 *
 * Major upgrades in v3.1 (user-approved Double-Female Bowtie + Handle-as-Pin architecture!):
 *   1. DOUBLE-FEMALE BOWTIE FAIRING <-> CHASSIS JOINT (ZERO protruding tenons, 2x stiffer!):
 *        - Fairing's twin rear towers at X = 36 & X = 146 are now 100% SOLID ENCLOSED female
 *          half-bowtie sockets (`Y = -121.0 .. -127.5`, `Z = 10.5 .. 23.0`, `5.5 mm` solid floor,
 *          `>= 4.5 mm` surrounding walls — NO split-collar kerfs needed!).
 *   2. OPTION A (`mk3CarriageHandleFrontSplit`): FRONT SPLIT HANDLES AS INTEGRAL BOWTIE PINS!
 *        - Each front handle drops straight down from above with an integral `12.35 mm`-tall
 *          vertical Bowtie Locking Pin (`tolFeeder = 0.04 mm` calibrated snug slip fit + `1.2 mm`
 *          lead-in bevel) locking Chassis & Fairing together simultaneously!
 *        - Includes 1x optional vertical `M3x16` lift-lock bolt at `[36/146, -109.0]` engaging
 *          Chassis's exposed Front Rail-ceiling M3 hex nut trap so lifting the carriage by the
 *          handles NEVER pulls them out!
 *        - Prints UPSIDE-DOWN flat on the `42x13.5 mm` ergonomic grip top (`<= 41°` rear skirt
 *          loft -> 100% ZERO SUPPORTS!).
 *   3. OPTION B (`mk3CarriageHandleRear` + `mk3BowtieLockCaps`):
 *        - Rear Over-Dial Bridge Handle users lock Fairing <-> Chassis with the sleek low-profile
 *          `mk3BowtieLockCaps` pair (identical `12.35 mm` Bowtie Pin + `2.6 mm` flush cap plate +
 *          optional `M3x16` rear lock ear, 100% zero-support upside-down print!).
 *   4. PROVEN B04 6-AXIS CAPTIVE FEEDER TUNNEL & SPIRAL STEEL WIRE GUIDE CLEARANCE PRESERVED!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/carriageScrews.scad>;

partMode = "all_print"; // "fairing_print" | "handle_rear_print" | "handle_front_split_print" |
                        // "bowtie_caps_print" | "handle_print" (alias -> rear) | "all_print" | "assembled"

FAIRING_APRON_Z0 = 5.0;  // 5.0mm above comb top (Z=0), flat on print bed!
FAIRING_APRON_H  = 5.5;  // Rigid 5.5mm monolithic front apron (Z = 5.0 .. 10.5)
FAIRING_FRONT_Y  = -(NEEDLE_BED_DEPTH + NEEDLE_EXTENSION + 6.0); // -184.5mm
FAIRING_REAR_Y   = BOWTIE_SEAM_Y; // -121.0mm (flush seam with Chassis front wall!)

// ============================================================================
// 1. MKIII v3.1 SOLID DOUBLE-FEMALE BOWTIE FAIRING + 6-AXIS CAPTIVE FEEDER TUNNEL
// ============================================================================
module mk3YarnCarrierFairing() {
    difference() {
        union() {
            // (a) Monolithic Horizontal Front Apron spanning Y in [-184.5, -121.0], Z in [5.0, 10.5]
            translate([CAM_PLATE_WIDTH / 2, (FAIRING_FRONT_Y + FAIRING_REAR_Y) / 2, FAIRING_APRON_Z0])
            chamferBox(
                w = CAM_PLATE_WIDTH,
                d = FAIRING_REAR_Y - FAIRING_FRONT_Y, // 63.5mm
                h = FAIRING_APRON_H,
                r = 3.5,
                cBot = elephantChamfer,
                cTop = 0.6
            );

            // (b) Twin SOLID Heavy-Duty Bowtie Receiver Towers at X = 36 & X = 146 (Z = 5.0 .. 23.0)
            //     100% solid enclosed walls (>= 4.5mm side, 5.0mm front, 5.5mm floor — ZERO kerfs!)
            for (dx = FAIRING_DOVE_XS) {
                hull() {
                    translate([dx, -126.75, FAIRING_APRON_Z0])
                    chamferBox(w = 29.0, d = 11.5, h = BOWTIE_Z1 - FAIRING_APRON_Z0, r = 2.5, cBot = 0, cTop = 0.6);
                    translate([dx, -140.5, FAIRING_APRON_Z0])
                    chamferBox(w = 29.0, d = 9.0, h = FAIRING_APRON_H, r = 2.5, cBot = 0, cTop = 0.5);
                }
            }

            // (c) Sculpted 45-deg Center Yarn-Guide Saddle (X = 48..134, Z = 5..20)
            hull() {
                translate([MK3_CX, -123.0, FAIRING_APRON_Z0])
                chamferBox(w = 100.0, d = 4.0, h = 15.0, r = 1.5, cBot = 0, cTop = 0.6);
                translate([MK3_CX, -130.5, FAIRING_APRON_Z0])
                chamferBox(w = 100.0, d = 5.0, h = FAIRING_APRON_H, r = 1.5, cBot = 0, cTop = 0.4);
            }

            // (d) Solid Top Retaining Roof over the 6-Axis Captive Feeder Tunnel (Z = 5.0 .. 14.2, Y = -149.8 .. -121.0)
            translate([MK3_CX, (-149.8 + FAIRING_REAR_Y) / 2, FAIRING_APRON_Z0])
            chamferBox(w = 30.0, d = FAIRING_REAR_Y - (-149.8), h = 9.2, r = 2.2, cBot = 0, cTop = 0.8);

            // (e) Outer Left & Right 45-deg Stiffening Wing Ramps (X = 0..27 and X = 155..182)
            for (wx = [13.5, CAM_PLATE_WIDTH - 13.5]) {
                hull() {
                    translate([wx, -123.5, FAIRING_APRON_Z0])
                    chamferBox(w = 27.0, d = 5.0, h = BOWTIE_Z1 - FAIRING_APRON_Z0, r = 2.5, cBot = 0, cTop = 0.6);
                    translate([wx, -135.0, FAIRING_APRON_Z0])
                    chamferBox(w = 27.0, d = 6.0, h = FAIRING_APRON_H, r = 2.5, cBot = 0, cTop = 0.5);
                }
            }
        }

        // --- 1. v3.1 TWIN SOLID DOUBLE-FEMALE BOWTIE HALF-SOCKETS (Y = -121.0..-127.5, Z = 10.5..23.0) ---
        for (dx = FAIRING_DOVE_XS) {
            translate([dx, BOWTIE_SEAM_Y, 0]) {
                // Nominal female half-bowtie mortise (mated to B04-shrunk Pin -> 0.04mm/side snug fit!)
                translate([0, 0, BOWTIE_Z0])
                linear_extrude(BOWTIE_Z1 - BOWTIE_Z0 + 2.0)
                fairingBowtie2D(0);

                // 0.45mm x 45-deg top-mouth lead-in chamfer at Z = 23.0
                fairingBowtieBevel(BOWTIE_Z1 - 0.45, BOWTIE_Z1 + 0.05, 0, 0.45);
            }
        }

        // --- 2. Wide Central Yarn-Visibility Window (Y <= -150.5) ---
        hull() {
            translate([MK3_CX, -168.5, FAIRING_APRON_Z0 - 2])
            cylinder(h = 26, r = 18.0, $fn = 48);
            translate([MK3_CX, FAIRING_FRONT_Y - 4.0, FAIRING_APRON_Z0 - 2])
            cylinder(h = 26, r = 34.0, $fn = 48);
        }

        // --- 3. 6-AXIS CAPTIVE REAR-LOADING B04 (0.04mm) 45-DEG FEEDER TUNNEL ---
        translate([MK3_CX, FAIRING_REAR_Y + 1.0, FEEDER_DOVE_Z0])
        rotate([90, 0, 0])
        linear_extrude((FAIRING_REAR_Y + 1.0) - FEEDER_STOP_Y)
        union() {
            feederDoveXZ2D(expandX = tolFeeder, extBot = 0.4, extTop = 0.15);
            // 45-deg internal ceiling bevel (narrows bridge span -> crisp 0-support bridge!)
            polygon([
                [-(FEEDER_W_TOP / 2 + tolFeeder),       FEEDER_DOVE_H + 0.12],
                [ (FEEDER_W_TOP / 2 + tolFeeder),       FEEDER_DOVE_H + 0.12],
                [ (FEEDER_W_TOP / 2 + tolFeeder - 1.6), FEEDER_DOVE_H + 1.72],
                [-(FEEDER_W_TOP / 2 + tolFeeder - 1.6), FEEDER_DOVE_H + 1.72]
            ]);
        }

        // Front funnel pass-through neck slot (Y = -152.0 .. -148.0, width 15.45mm)
        translate([MK3_CX, -150.0, FEEDER_DOVE_Z0 - 0.5])
        chamferBox(w = FEEDER_W_BOT + 0.25, d = 4.6, h = 10.5, r = 0.8, cBot = 0, cTop = 0);

        // --- 4. 4x M3x12 Mounting Bolts for Replaceable Stripper Plate Halves ---
        for (p = STRIPPER_BOLTS) {
            translate([p[0], p[1], FAIRING_APRON_Z0 - 2])
            cylinder(h = FAIRING_APRON_H + 4, d = M3_CLEAR, $fn = 28);
            translate([p[0], p[1], FAIRING_APRON_Z0 + FAIRING_APRON_H - M3_HEAD_H - 0.1])
            cylinder(h = M3_HEAD_H + 1.0, d = M3_HEAD_DIAM, $fn = 28);
        }
    }
}

// ============================================================================
// 2A. SHARED INTEGRAL VERTICAL BOWTIE LOCKING PIN (B04 = 0.04mm/side SNUG FIT!)
// ============================================================================
// Clears Chassis's 1.0mm upside-down floor bevel (Z=10.5..11.5) & Fairing's solid Z=10.5 floor
// by +0.15mm vertically and +0.20mm radially via a 1.2mm x 45° concave-preserving bottom bevel!
module _verticalBowtiePin(dx, topZ = MK3_DECK_Z1 + 0.20) {
    pinZ0 = BOWTIE_Z0 + 0.15; // 10.65mm
    pinZ1 = pinZ0 + 1.20;     // 11.85mm
    translate([dx, BOWTIE_SEAM_Y, 0]) {
        fairingBowtieBevel(pinZ0, pinZ1 + 0.02, -tolFeeder - 1.20, -tolFeeder);
        translate([0, 0, pinZ1])
        linear_extrude(topZ - pinZ1)
        fairingBowtie2D(-tolFeeder);
    }
}

// ============================================================================
// 2B. OPTION A (RECOMMENDED): FRONT SPLIT HANDLES AS INTEGRAL BOWTIE LOCK PINS
// ============================================================================
// Drops straight down from above to lock Chassis <-> Fairing simultaneously!
// Prints UPSIDE-DOWN flat on Z_world = 45.0mm grip top (all flares <= 41° -> ZERO SUPPORTS!).
// Includes 1x optional M3x16 vertical lift-lock bolt at [36/146, -109.0] into Front Rail nut trap.
HANDLE_FRONT_TOP_Z = 45.0;

module mk3CarriageHandleFrontSplitSide(side = "left") {
    dx    = FAIRING_DOVE_XS[0]; // 36.0mm (mirrored to 146.0mm for right!)
    baseZ = MK3_DECK_Z1 + 0.02; // 23.02mm (+0.02mm clean seating clearance -> 0.000 mm^3 overlap!)
    seatZ = 25.6;               // M3x16 head seat -> bolt ends Z=9.6 (100% nut, +1.05mm above rail!)
    topZ  = HANDLE_FRONT_TOP_Z; // 45.0mm

    module saddleFootprint2D() {
        union() {
            // Wide seam-bridging saddle over Bowtie joint (X = 14..58, Y = -129.0..-113.0)
            translate([dx, BOWTIE_SEAM_Y])
            roundedRect2D(44.0, 16.0, r = 4.0);
            // Rear M3x16 lift-lock ear centered directly over Front Rail nut trap [36, -109.0]
            hull() {
                translate([dx, BOWTIE_SEAM_Y + 4.0]) circle(d = 14.0, $fn = 28);
                translate([dx, BOWTIE_LOCK_BOLT_Y])  circle(d = 11.6, $fn = 28);
            }
        }
    }

    module gripTop2D(shrink = 0) {
        translate([dx, -121.25])
        roundedRect2D(42.0 - 2 * shrink, 13.5 - 2 * shrink, r = max(1.0, 5.0 - shrink));
    }

    module leftHandlePin() {
        difference() {
            union() {
                // 1. Integral 12.35mm-tall Vertical Bowtie Locking Pin (Z = 10.65 .. 23.20)
                _verticalBowtiePin(dx, topZ = baseZ + 0.30);

                // 2. Solid Seam-Bridging Saddle Base (Z = 23.02 .. 27.5)
                translate([0, 0, baseZ])
                linear_extrude(27.5 - baseZ)
                saddleFootprint2D();

                // 3. Smooth 41°-Max Zero-Support Loft from Saddle (Z=27.5) to Ergonomic Grip (Z=40.5)
                hull() {
                    translate([0, 0, 27.4])
                    linear_extrude(0.15) saddleFootprint2D();
                    translate([0, 0, 40.5])
                    linear_extrude(0.15) gripTop2D(0);
                }

                // 4. Ergonomic Palm Grip Crest (Z = 40.5 .. 45.0, elephant-foot bevel at Z=45.0!)
                hull() {
                    translate([0, 0, 40.5])
                    linear_extrude(topZ - 40.5 - 0.6) gripTop2D(0);
                    translate([0, 0, topZ - 0.05])
                    linear_extrude(0.05) gripTop2D(0.5);
                }
            }

            // Optional vertical M3x16 lift-lock bore + wrench-access tunnel at [dx, -109.0]
            // (0.20mm sacrificial bridge at Z = 25.4..25.6 -> 100% ZERO supports upside-down!)
            translate([dx, BOWTIE_LOCK_BOLT_Y, seatZ])
            cylinder(h = topZ - seatZ + 2.0, d = M3_HEAD_DIAM + 0.6, $fn = 28);
            translate([dx, BOWTIE_LOCK_BOLT_Y, baseZ - 1.0])
            cylinder(h = (seatZ - layerHeight) - (baseZ - 1.0), d = M3_CLEAR, $fn = 24);
        }
    }

    if (side == "left") {
        leftHandlePin();
    } else {
        translate([CAM_PLATE_WIDTH, 0, 0])
        mirror([1, 0, 0])
        leftHandlePin();
    }
}

module mk3CarriageHandleFrontSplit() {
    mk3CarriageHandleFrontSplitSide("left");
    mk3CarriageHandleFrontSplitSide("right");
}

// ============================================================================
// 2C. FLUSH BOWTIE LOCK CAPS PAIR (FOR REAR OVER-DIAL BRIDGE HANDLE USERS!)
// ============================================================================
// Sleek 2.6mm low-profile flush keys locking Fairing <-> Chassis when using the Rear Arch Handle!
BOWTIE_CAP_TOP_Z = MK3_DECK_Z1 + 2.62; // 25.62mm

module mk3BowtieLockCapSide(side = "left") {
    dx    = FAIRING_DOVE_XS[0]; // 36.0mm (mirrored to 146.0mm for right!)
    baseZ = MK3_DECK_Z1 + 0.02; // 23.02mm
    topZ  = BOWTIE_CAP_TOP_Z;   // 25.62mm

    module capPlate2D(shrink = 0) {
        offset(delta = -shrink)
        union() {
            translate([dx, BOWTIE_SEAM_Y])
            roundedRect2D(24.0, 15.0, r = 3.0);
            hull() {
                translate([dx, BOWTIE_SEAM_Y + 3.5]) circle(d = 12.6, $fn = 28);
                translate([dx, BOWTIE_LOCK_BOLT_Y])  circle(d = 11.6, $fn = 28);
            }
        }
    }

    module leftCap() {
        difference() {
            union() {
                _verticalBowtiePin(dx, topZ = baseZ + 0.30);
                hull() {
                    translate([0, 0, baseZ])
                    linear_extrude(topZ - baseZ - 0.45) capPlate2D(0);
                    translate([0, 0, topZ - 0.05])
                    linear_extrude(0.05) capPlate2D(0.45);
                }
            }
            // Optional M3x16 vertical lift-lock bore (head seats flush on topZ=25.62 -> ends Z=9.62!)
            translate([dx, BOWTIE_LOCK_BOLT_Y, baseZ - 1.0])
            cylinder(h = topZ - baseZ + 2.0, d = M3_CLEAR, $fn = 24);
        }
    }

    if (side == "left") {
        leftCap();
    } else {
        translate([CAM_PLATE_WIDTH, 0, 0])
        mirror([1, 0, 0])
        leftCap();
    }
}

module mk3BowtieLockCaps() {
    mk3BowtieLockCapSide("left");
    mk3BowtieLockCapSide("right");
}

// ============================================================================
// 2D. OPTION B: REAR OVER-DIAL BRIDGE HANDLE (4x M3x16, PAIR WITH BOWTIE CAPS!)
// ============================================================================
module mk3CarriageHandleRear() {
    baseZ  = MK3_DECK_Z1; // 23.0mm
    archY  = -12.5;
    depthY = 12.0;        // Spans Y in [-18.5, -6.5] (+1.3mm clear of Magnet Shuttle!)
    topZ   = 59.5;        // Inner ceiling Z = 47.5mm (+8.35mm clear above Ø48mm Dial top 39.15mm!)

    translate([0, archY, 0])
    difference() {
        translate([0, depthY / 2, 0])
        rotate([90, 0, 0])
        chamferExtrude(h = depthY, cBot = 1.0, cTop = 1.0, steps = 2)
        union() {
            offset(r = 2.0) offset(delta = -2.0)
            polygon([[7.0, baseZ], [56.0, baseZ], [56.0, baseZ + 6.5], [7.0, baseZ + 6.5]]);
            offset(r = 2.0) offset(delta = -2.0)
            polygon([[126.0, baseZ], [175.0, baseZ], [175.0, baseZ + 6.5], [126.0, baseZ + 6.5]]);

            difference() {
                offset(r = 3.5) offset(delta = -3.5)
                polygon([
                    [ 24.0, baseZ],
                    [158.0, baseZ],
                    [156.0, baseZ + 12.0],
                    [146.0, topZ],
                    [ 36.0, topZ],
                    [ 26.0, baseZ + 12.0]
                ]);
                offset(r = 4.5) offset(delta = -4.5)
                polygon([
                    [ 55.0, baseZ - 3.0],
                    [127.0, baseZ - 3.0],
                    [134.0, topZ - 12.0],
                    [ 48.0, topZ - 12.0]
                ]);
                for (bx = [46.0, 136.0]) {
                    offset(r = 2.5) offset(delta = -2.5)
                    polygon([
                        [bx - 6.0, baseZ + 6.0],
                        [bx + 6.0, baseZ + 6.0],
                        [bx + 6.0, baseZ + 22.0],
                        [bx - 6.0, baseZ + 22.0]
                    ]);
                }
            }
        }

        for (p = HANDLE_REAR_BOLTS) {
            translate([p[0], 0, baseZ - 1.0])
            cylinder(h = 10.0, d = M3_CLEAR, $fn = 20);
        }
    }
}

module mk3CarriageHandle() {
    mk3CarriageHandleRear();
}

// ============================================================================
// 3. VISUAL PREVIEW HELPER ONLY: SPIRAL STEEL WIRE YARN GUIDE (NOT AN STL!)
// ============================================================================
module mk3PreviewSpiralWireGuide() {
    color("#94a3b8")
    translate([YARN_GUIDE_BOLT[0], YARN_GUIDE_BOLT[1], MK3_DECK_Z1])
    cylinder(h = 3.0, d = 5.5, $fn = 20);

    color("#cbd5e1")
    union() {
        hull() {
            translate([YARN_GUIDE_BOLT[0] - 2.8, YARN_GUIDE_BOLT[1] - 0.8, MK3_DECK_Z1 + 0.5]) sphere(d = 1.2, $fn = 10);
            translate([YARN_GUIDE_BOLT[0] - 2.8, YARN_GUIDE_BOLT[1] + 5.2, MK3_DECK_Z1 + 0.8]) sphere(d = 1.2, $fn = 10);
        }
        hull() {
            translate([YARN_GUIDE_BOLT[0] - 2.8, YARN_GUIDE_BOLT[1] + 5.2, MK3_DECK_Z1 + 0.8]) sphere(d = 1.2, $fn = 10);
            translate([YARN_GUIDE_BOLT[0] + 4.2, YARN_GUIDE_BOLT[1] + 9.0, MK3_DECK_Z1 + 11.5]) sphere(d = 1.2, $fn = 10);
        }
        nPts = 42;
        for (i = [0 : nPts - 1]) {
            t0 = i / nPts;
            t1 = (i + 1) / nPts;
            a0 = t0 * 360 * 2.8;
            a1 = t1 * 360 * 2.8;
            r0 = 4.2 + t0 * 5.0;
            r1 = 4.2 + t1 * 5.0;
            p0 = [
                YARN_GUIDE_BOLT[0] + r0 * cos(a0),
                YARN_GUIDE_BOLT[1] + 9.0 + t0 * 8.5 + r0 * sin(a0) * 0.50,
                MK3_DECK_Z1 + 11.5 + t0 * 22.0 - r0 * sin(a0) * 0.32
            ];
            p1 = [
                YARN_GUIDE_BOLT[0] + r1 * cos(a1),
                YARN_GUIDE_BOLT[1] + 9.0 + t1 * 8.5 + r1 * sin(a1) * 0.50,
                MK3_DECK_Z1 + 11.5 + t1 * 22.0 - r1 * sin(a1) * 0.32
            ];
            hull() {
                translate(p0) sphere(d = 1.2, $fn = 10);
                translate(p1) sphere(d = 1.2, $fn = 10);
            }
        }
    }
}

// ============================================================================
// 4. STANDALONE PRINT-READY EXPORT ROUTING (ALL Z0 = 0.00, 100% ZERO SUPPORTS!)
// ============================================================================
if (partMode == "fairing_print") {
    // Print upright with flat Z=5.0 front apron on build plate -> 0° overhangs!
    translate([-MK3_CX, 152.75, -FAIRING_APRON_Z0])
    mk3YarnCarrierFairing();
} else if (partMode == "handle_rear_print" || partMode == "handle_print") {
    // Lay flat on Y=-6.5 face at Z=0 -> continuous XY fibers, ZERO supports!
    translate([-MK3_CX, -41.0, 12.0 / 2])
    rotate([-90, 0, 0])
    translate([0, 12.5, 0])
    mk3CarriageHandleRear();
} else if (partMode == "handle_front_split_print") {
    // Print BOTH Handle-Pins UPSIDE-DOWN flat on Z_world = 45.0mm grip top -> <= 41° flares, ZERO supports!
    translate([-28.0, 0, HANDLE_FRONT_TOP_Z])
    rotate([180, 0, 0])
    translate([-FAIRING_DOVE_XS[0], -BOWTIE_SEAM_Y, 0])
    mk3CarriageHandleFrontSplitSide("left");

    translate([ 28.0, 0, HANDLE_FRONT_TOP_Z])
    rotate([180, 0, 0])
    translate([-FAIRING_DOVE_XS[1], -BOWTIE_SEAM_Y, 0])
    mk3CarriageHandleFrontSplitSide("right");
} else if (partMode == "bowtie_caps_print") {
    // Print BOTH Flush Bowtie Lock Caps UPSIDE-DOWN flat on Z_world = 25.62mm -> 0° overhang, ZERO supports!
    translate([-18.0, 0, BOWTIE_CAP_TOP_Z])
    rotate([180, 0, 0])
    translate([-FAIRING_DOVE_XS[0], -BOWTIE_SEAM_Y, 0])
    mk3BowtieLockCapSide("left");

    translate([ 18.0, 0, BOWTIE_CAP_TOP_Z])
    rotate([180, 0, 0])
    translate([-FAIRING_DOVE_XS[1], -BOWTIE_SEAM_Y, 0])
    mk3BowtieLockCapSide("right");
} else if (partMode == "all_print") {
    translate([-MK3_CX, 150.0, -FAIRING_APRON_Z0])
    mk3YarnCarrierFairing();

    translate([-28.0, -56.0, HANDLE_FRONT_TOP_Z])
    rotate([180, 0, 0])
    translate([-FAIRING_DOVE_XS[0], -BOWTIE_SEAM_Y, 0])
    mk3CarriageHandleFrontSplitSide("left");

    translate([ 28.0, -56.0, HANDLE_FRONT_TOP_Z])
    rotate([180, 0, 0])
    translate([-FAIRING_DOVE_XS[1], -BOWTIE_SEAM_Y, 0])
    mk3CarriageHandleFrontSplitSide("right");
} else if (partMode == "assembled") {
    color("#475569") mk3YarnCarrierFairing();
    color("#0ea5e9") mk3CarriageHandleFrontSplit();
    mk3PreviewSpiralWireGuide();
}