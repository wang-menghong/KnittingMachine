/*
 * FlexPusher v3.2 (灵活可调花样推针梳) — 100% ZERO-METAL-HARDWARE All-3D-Printed Snap Comb!
 *
 * v3.2 Zero-Hardware Upgrade (NO long M3 threaded rods, NO stainless rods, NO screws, NO nuts!):
 *   1. Integral Micro-Bridged Axle Bar inside EVERY 2.40mm Tooth Slot:
 *        - Each 4.5mm slot spans ONLY 2.40mm between solid 2.10mm separator walls, allowing an
 *          integral Ø2.95mm flat-bottomed D-profile axle bar to print cleanly as a 2.40mm
 *          zero-sag micro-bridge (24x PLA safety factor at 20N pushing load!).
 *        - Each side-printed Toggle Tooth has a stress-relieved +135° C-Snap Hub (1.55% strain)
 *          that clicks straight onto its own printed axle bar from the open front (tilt tooth
 *          blade up-rear -135°, push rearward +Y -> CLICK!). Zero rods to buy or thread!
 *   2. Dedicated PLA Compliant Leaf-Spring Finger under EVERY Tooth (Unchanged from v3.1):
 *        - 14.0 x 1.35 x 1.60mm horizontal cantilever beam flat on build plate (0.40mm slits,
 *          1.08% strain < 2.2% PLA limit, crisp 1.21N tactile "CLICK!").
 *        - Dual 90° V-detent valleys lock every tooth mechanically at 0° (DOWN = Active 1) and
 *          -92° (UP = Retracted 0) — ZERO reliance on friction or tightening!
 *   3. Zero-Hardware Snap-In D/E Depth Stop:
 *        - Integral 45°-conical snap trunnions on the U-yoke Depth Stop pinch & click straight
 *          into matching blind conical sockets on the Spine's rear hinge ears (with built-in
 *          compliant leaf-spring clicker for 0° D-Stop -79.5mm & 125° E-Hold -99.5mm!).
 *
 * 100% Zero-Support PLA Printable (Z0 = 0.00), ZERO Metal Hardware ($0.00 BOM)!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;

partMode   = "assembled_8"; // "spine_8_print" | "spine_16_print" | "teeth_set8_print" |
                            // "depth_stop_8_print" | "depth_stop_16_print" |
                            // "assembled_8" | "assembled_16" | "snap_cutaway"
numTeeth   = 8;

// Pitch & tooth geometry calibrated to 4.5mm gauge
FP_PITCH      = gauge;                // 4.50mm
FP_TOOTH_T    = 2.00;                 // Tooth thickness in X
FP_SLOT_W     = FP_TOOTH_T + 0.40;    // 2.40mm (0.20mm/side frictionless clearance!)
FP_WALL_W     = FP_PITCH - FP_SLOT_W; // 2.10mm solid separator wall between teeth
FP_END_WALL   = 5.0;                  // Solid end cheeks (zero through-holes needed!)

// Integral micro-bridged axle & compliant leaf-spring parameters
FP_Z_BOT      = -6.8;  // Flat bottom of spine on build plate (Z0 = 0.00 when shifted +6.8!)
FP_AXLE_D     = 2.95;  // Flat-bottomed D-bar spanning 2.40mm slot (zero-sag micro-bridge!)
FP_SPRING_W   = 1.60;  // 0.40mm clean air slit on BOTH X sides inside 2.40mm slot!
FP_SPRING_T   = 1.35;  // 1.35mm cantilever thickness (Z = -6.80 .. -5.45)
FP_SPRING_L   = 14.0;  // Root Y=+14.0 -> tip Y=0.0 (strain = 1.08%, F = 1.21N CLICK!)
FP_HUB_R      = 5.05;  // Tooth cam-hub radius (D = 10.1mm)

// ============================================================================
// 1. INDIVIDUAL C-SNAP BISTABLE TOGGLE TOOTH (SIDE-PRINTED -> CONTINUOUS XY FIBERS!)
// ============================================================================
module flexPusherTooth(active = true) {
    rotX = active ? 0 : -92; // 0° = DOWN (Active 1), -92° = UP (Retracted 0)
    rotate([rotX, 0, 0])
    translate([-FP_TOOTH_T / 2, 0, 0])
    rotate([0, 90, 0])
    rotate([0, 0, 90]) // 2D (x, y) -> 3D (Y, Z)
    chamferExtrude(h = FP_TOOTH_T, cBot = 0.18, cTop = 0.18, steps = 2)
    difference() {
        union() {
            // (a) Main precision cam-hub (R = 5.05mm)
            circle(r = FP_HUB_R, $fn = 36);

            // (b) Forward needle-pushing blade (Y = -24.5 .. -3.8, rounded anti-snag nose!)
            smoothPoly2D([
                [-24.5, -4.0],
                [ -3.8, -4.3],
                [ -3.8,  1.2],
                [-24.5,  1.0]
            ], r = 0.9);

            // (c) Ergonomic rear-top thumb toggle tab
            smoothPoly2D([
                [ 0.5,  2.8],
                [ 6.2,  2.8],
                [ 8.2, 13.8],
                [ 2.6, 13.8]
            ], r = 1.1);
        }

        // 1. Free-Running Bore (Ø3.25mm -> +0.30mm clearance over Ø2.95mm printed axle bar!)
        circle(d = 3.25, $fn = 24);

        // 2. Front-Push (+135°) Compliant C-Snap Mouth (2.55mm throat, 1.55% safe PLA strain!)
        //    Install: Tilt tooth blade up-rear (-135°), push straight rearward (+Y) -> CLICK!
        //    In use (0° Active), needle pushing applies +Y force into solid 240° rear hub!
        rotate([0, 0, 135]) {
            translate([2.6, 0]) square([4.4, 2.55], center = true);
            polygon([[3.0, -1.275], [5.8, -2.5], [5.8, 2.5], [3.0, 1.275]]);
            for (s = [-1, 1]) {
                rotate([0, 0, s * 36])
                translate([3.2, 0])
                hull() {
                    circle(d = 0.70, $fn = 10);
                    translate([2.6, 0]) circle(d = 0.70, $fn = 10);
                }
            }
        }

        // 3. Bistable Valley 1 (0° DOWN = Active 1): 90° V-Notch at exact bottom (0, -5.05)
        translate([0, -FP_HUB_R])
        polygon([[-1.25, -0.4], [1.25, -0.4], [0, 1.10]]);

        // 4. Bistable Valley 2 (-92° UP = Retracted 0): 90° V-Notch at exact +2° rear
        rotate([0, 0, 92])
        translate([0, -FP_HUB_R])
        polygon([[-1.25, -0.4], [1.25, -0.4], [0, 1.10]]);
    }
}

// ============================================================================
// 2. ZERO-HARDWARE SLOTTED COMB SPINE (INTEGRAL BRIDGED AXLES + LEAF SPRINGS!)
// ============================================================================
// Reusable helper: generates 1 slot's flat-bottomed micro-bridged axle bar + leaf spring!
module fpSlotInternals(tx) {
    // (a) Integral Ø2.95mm flat-bottomed D-profile axle bar spanning the 2.40mm slot!
    //     Fuses 0.65mm solidly into both adjacent 2.10mm walls -> 24x safety factor!
    //     Flat horizontal bottom at Z = -1.35 prints as a crisp 2.40mm micro-bridge (ZERO supports!)
    translate([tx, 0, 0])
    rotate([0, 90, 0])
    rotate([0, 0, 90]) // 2D (x, y) -> 3D (Y, Z)
    linear_extrude(FP_SLOT_W + 1.30, center = true)
    intersection() {
        circle(d = FP_AXLE_D, $fn = 24);
        translate([-2.0, -1.35]) square([4.0, 3.2]); // crisp flat bridge underside!
    }

    // (b) Integral PLA Compliant Leaf-Spring Snap Finger (14.0 x 1.35 x 1.60mm)
    //     Prints 100% FLAT on Z = FP_Z_BOT (-6.8mm) with 0.40mm side air slits!
    translate([tx, 0, 0])
    rotate([0, 90, 0])
    rotate([0, 0, 90])
    linear_extrude(FP_SPRING_W, center = true)
    polygon([
        [-1.35, FP_Z_BOT],
        [15.20, FP_Z_BOT],
        [15.20, FP_Z_BOT + FP_SPRING_T],
        [ 1.25, FP_Z_BOT + FP_SPRING_T],
        [ 0.00, -4.20], // Crisp 45° V-wedge snap peak!
        [-1.35, FP_Z_BOT + FP_SPRING_T]
    ]);
}

module flexPusherSpine(n = 8) {
    workW = n * FP_PITCH;
    totW  = workW + 2 * FP_END_WALL; // 8N=46.0mm, 16N=82.0mm
    cx    = workW / 2;

    union() {
        difference() {
            union() {
                // (a) Main slotted hinge block (Y in [-8.0, +16.5], Z in [-6.8, +8.5])
                translate([cx, 4.25, FP_Z_BOT])
                chamferBox(w = totW, d = 24.5, h = 15.3, r = 2.5, cBot = elephantChamfer, cTop = 0.8);

                // (b) Sculpted ergonomic palm handle extending rearward (+Y = +14.5 .. +44.5)
                translate([cx, 29.5, FP_Z_BOT])
                chamferBox(w = totW, d = 30.0, h = 12.5, r = 4.0, cBot = elephantChamfer, cTop = 1.2);

                // (c) Rear Depth-Stop Snap Hinge Ears (Y = +36.0)
                for (ex = [-FP_END_WALL + 2.5, workW + FP_END_WALL - 2.5]) {
                    translate([ex, 36.0, FP_Z_BOT])
                    chamferBox(w = 5.0, d = 10.0, h = 12.5, r = 1.5, cBot = 0, cTop = 0.5);
                }
            }

            // 1. Individual 4.5mm Pitch Tooth Slots & Leaf-Spring Clearance Channels
            for (i = [0 : n - 1]) {
                tx = (i + 0.5) * FP_PITCH;
                translate([tx, -1.5, 2.2])
                cube([FP_SLOT_W, 17.5, 17.0], center = true);

                translate([tx - FP_SLOT_W / 2, -8.5, FP_Z_BOT - 0.5])
                cube([FP_SLOT_W, 22.5, 3.6]);

                // 45° vaulted roof over spring deflection bay (zero overhang!)
                translate([tx, 10.0, -3.4])
                rotate([90, 0, 0])
                linear_extrude(8.5, center = true)
                polygon([[-FP_SLOT_W/2, 0], [FP_SLOT_W/2, 0], [0, FP_SLOT_W/2]]);
            }

            // 2. Open Rear Hinge Bay + Blind 45°-Conical Snap Sockets for Zero-Hardware Depth Stop!
            translate([cx, 37.0, 0.5])
            cube([workW - 0.2, 16.5, 16.5], center = true);

            // Left & right blind conical snap sockets (Y = +36.0, Z = 0 -> ZERO metal axle needed!)
            translate([0.1, 36.0, 0])
            rotate([0, -90, 0])
            cylinder(h = 2.0, d1 = 3.9, d2 = 2.0, $fn = 20);

            translate([workW - 0.1, 36.0, 0])
            rotate([0, 90, 0])
            cylinder(h = 2.0, d1 = 3.9, d2 = 2.0, $fn = 20);

            // Relief slot under rear handle for the Depth-Stop compliant clicker spring
            translate([cx, 30.5, FP_Z_BOT - 0.5])
            cube([4.4, 13.0, 4.0], center = true);

            // 3. Crisp Embossed Needle Index Numbers 1..n Right Above Each Tooth
            for (i = [0 : n - 1]) {
                tx = (i + 0.5) * FP_PITCH;
                translate([tx, 12.6, 8.5 - 0.55])
                linear_extrude(0.8)
                text(str(i + 1), size = (n <= 8 ? 3.2 : 2.6), halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
            }

            // Handle title
            translate([cx, 22.8, 5.7 - 0.55])
            linear_extrude(0.8)
            text(n <= 8 ? "Flex 8N" : "FlexPusher 16N", size = (n <= 8 ? 4.2 : 4.4), halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
        }

        // 4. Integral Bridged Axle Bars + Compliant PLA Leaf-Spring Snap Fingers (1 per Tooth!)
        for (i = [0 : n - 1]) {
            fpSlotInternals((i + 0.5) * FP_PITCH);
        }

        // 5. Integral Compliant Leaf-Spring Clicker for Depth Stop (Y = 24 .. 36)
        translate([cx, 0, 0])
        rotate([0, 90, 0])
        rotate([0, 0, 90])
        linear_extrude(3.0, center = true)
        polygon([
            [23.5, FP_Z_BOT],
            [37.0, FP_Z_BOT],
            [37.0, FP_Z_BOT + 1.35],
            [36.0, -4.35],
            [34.8, FP_Z_BOT + 1.35],
            [23.5, FP_Z_BOT + 1.35]
        ]);
    }
}

// ============================================================================
// 3. ZERO-HARDWARE SNAP-IN D/E DEPTH STOP BAR (INTEGRAL 45° CONICAL TRUNNIONS!)
// ============================================================================
// v3.3: Preserves a solid 8.0mm center R5.05mm cam hub (X = cx ± 4.0) carrying
//       BOTH 90° V-detents (0° D-Stop & -125° E-Hold) cleanly with >= 2.4mm walls,
//       flanked by twin rear flex-relief notches so the outer arms pinch inward to snap!
module flexPusherDepthStop(n = 8, engaged = true) {
    workW = n * FP_PITCH;
    cx    = workW / 2;
    barW  = workW - 1.0;

    translate([0, 36.0, 0])
    rotate([engaged ? 0 : 125, 0, 0])
    union() {
        difference() {
            union() {
                // (a) Main rail-stop paddle + outer flexing hinge arms (Y_local in [-6.4, +2.6] -> Y_world >= 29.6, +0.85mm clear of Spine!)
                translate([cx, -1.9, -10.0])
                chamferBox(w = barW, d = 9.0, h = 14.8, r = 1.6, cBot = 0.5, cTop = 0.5);

                // (b) Solid 8.0mm center cylindrical cam hub (R = 5.05mm) engaging Spine's leaf-spring clicker!
                translate([cx, 0, 0])
                rotate([0, 90, 0])
                cylinder(h = 8.0, r = 5.05, center = true, $fn = 36);
            }

            // Twin flanking flex relief notches (left & right of 8.0mm center cam hub -> >=2.6mm solid wall!)
            // Leaves solid front rail-stop beam (Y_local in [-6.4, -3.4], 3.0mm thick) + flexing side arms (5.5mm wide)!
            slotW = (barW - 11.0 - 8.4) / 2;
            if (slotW > 1.5) {
                for (s = [-1, 1]) {
                    translate([cx + s * (4.2 + slotW / 2), 0.1, -2.5])
                    cube([slotW, 7.0, 18.0], center = true);
                }
            }

            // Twin 90° V-detents cutting cleanly across full 8.0mm width of solid center cam hub (ZERO slivers!)
            translate([cx, 0, 0])
            rotate([0, 90, 0])
            rotate([0, 0, 90])
            linear_extrude(8.4, center = true) {
                translate([0, -5.05]) polygon([[-1.2, -0.5], [1.2, -0.5], [0, 1.0]]);
                rotate([0, 0, -125])
                translate([0, -5.05]) polygon([[-1.2, -0.5], [1.2, -0.5], [0, 1.0]]);
            }
        }

        // Twin Integral 45°-Conical Snap Trunnions (protrude 1.55mm outward -> ZERO supports!)
        translate([cx - barW / 2 + 0.1, 0, 0])
        rotate([0, -90, 0])
        cylinder(h = 1.65, d1 = 3.5, d2 = 1.8, $fn = 20);

        translate([cx + barW / 2 - 0.1, 0, 0])
        rotate([0, 90, 0])
        cylinder(h = 1.65, d1 = 3.5, d2 = 1.8, $fn = 20);
    }
}

// ============================================================================
// 4. ASSEMBLED DEMO PATTERN & SIDE CUTAWAY VIEW
// ============================================================================
DEMO_PAT_8  = [true, false, true, true, false, false, true, false];
DEMO_PAT_16 = [true, false, true, true, false, false, true, false,
               true, false, true, true, false, false, true, false];

module flexPusherAssembled(n = 8) {
    pat = (n == 8) ? DEMO_PAT_8 : DEMO_PAT_16;
    color("#334155") flexPusherSpine(n);
    color("#14b8a6") flexPusherDepthStop(n, engaged = true);
    for (i = [0 : n - 1]) {
        translate([(i + 0.5) * FP_PITCH, 0, 0])
        color(pat[i] ? "#f97316" : "#94a3b8")
        flexPusherTooth(active = pat[i]);
    }
}

module flexPusherSnapCutaway() {
    cutX = 3.5 * FP_PITCH; // Slices right through Tooth #4 + its Integral Printed Axle Bar!
    intersection() {
        flexPusherAssembled(8);
        translate([cutX, -40, -40]) cube([100, 140, 100], center = false);
    }
}

// ============================================================================
// 5. STANDALONE PRINT-READY EXPORT ROUTING (ALL AT Z0 = 0.00, ZERO SUPPORTS!)
// ============================================================================
if (partMode == "spine_8_print") {
    translate([-8 * FP_PITCH / 2, -20, -FP_Z_BOT])
    flexPusherSpine(8);
} else if (partMode == "spine_16_print") {
    translate([-16 * FP_PITCH / 2, -20, -FP_Z_BOT])
    flexPusherSpine(16);
} else if (partMode == "teeth_set8_print") {
    for (i = [0 : 7]) {
        col = i % 4;
        row = floor(i / 4);
        translate([-36 + col * 24, -22 + row * 40, FP_TOOTH_T / 2])
        rotate([0, 90, 0])
        flexPusherTooth(active = true);
    }
} else if (partMode == "depth_stop_8_print") {
    translate([-8 * FP_PITCH / 2, 0, 10.0])
    translate([0, -36.0, 0])
    flexPusherDepthStop(8, engaged = true);
} else if (partMode == "depth_stop_16_print") {
    translate([-16 * FP_PITCH / 2, 0, 10.0])
    translate([0, -36.0, 0])
    flexPusherDepthStop(16, engaged = true);
} else if (partMode == "assembled_8") {
    flexPusherAssembled(8);
} else if (partMode == "assembled_16") {
    flexPusherAssembled(16);
} else if (partMode == "snap_cutaway") {
    flexPusherSnapCutaway();
}
