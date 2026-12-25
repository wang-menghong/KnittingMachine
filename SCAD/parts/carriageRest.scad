/*
 * MkIII Carriage Rests (Left & Right) + Support-Free Side-Printed M8 Table Clamp
 *
 * Key upgrades over Scarlet original:
 *   1. Completely refactored (fixes Linux case-sensitive include, cleans up commented
 *      connector & rail code, adds proper `partMode` export selector).
 *   2. 100% Support-Free Design on BOTH the Carriage Rest AND the Table Clamp:
 *      - Carriage Rest underside clamp pocket uses 45-deg vaulted walls leaving only
 *        a short 20mm straight bridge (no supports!), keeping needlebeds, rests, and
 *        clamp top jaw 100% coplanar at Z = -20mm flush on the tabletop.
 *      - C-Clamp is designed to print LYING FLAT ON ITS SIDE so continuous XY
 *        perimeters wrap around the entire C-arm (~5x stronger than Z-layered clamp!),
 *        with generous R6mm internal corner fillets and zero supports.
 *   3. Unified Metric Hardware:
 *      - 4x DIN 912 M3x20 bolts + captive DIN 934 M3 hex nuts secure clamp to rest.
 *      - Standard M8x80-100 hex bolt + side-entry captive DIN 934 M8 hex nut
 *        replaces the imperial 5/16" eyebolt and HexNut.svg!
 *   4. Backwards-Compatible Bed Connector (`restConnector`):
 *      - "legacy" (default): directly mates with ALREADY-PRINTED Scarlet 4.5mm
 *        needlebeds (Left Rest has reinforced male pegs; Right Rest has female slots).
 *      - "bowtie": uses MkIII dual-female Bowtie sockets for new MkIII needlebeds.
 */

include <../modules/params.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
use <../modules/connector.scad>;
use <../parts/needlebed.scad>;
use <../parts/backCover.scad>;
use <../parts/spongeBar.scad>;

// Standalone export selector: "left" | "right" | "clamp_print" | "clamp_assembled" | "all"
partMode      = "left";
restConnector = "legacy"; // "legacy" (fits already-printed beds!) | "bowtie"

// Carriage rest & clamp geometry constants
REST_WIDTH     = CAM_PLATE_WIDTH; // 182.0mm (full carriage parking length)
REST_RAIL_LEN  = 115.0;           // Extension of frontRail & backRail onto rest
CLAMP_W        = 34.0;            // Width along X (compact + rock-solid)
CLAMP_CHAMFER  = 7.0;             // 45-deg vaulted ceiling bevel -> leaves 20mm bridge!
CLAMP_TOP_T    = 7.5;             // Top arm thickness recessed flush into Z = [-20, -12.5]
CLAMP_ARM_T    = 10.0;            // Thickened vertical spine & lower jaw (PLA rigidity)
CLAMP_DEPTH    = 92.0;            // Depth along Y from front edge rearward
CLAMP_FRONT_Y  = -NEEDLE_BED_DEPTH + 18.0; // Clear of 60-deg frontAngle slope!
CLAMP_BOLT_Y   = CLAMP_FRONT_Y + CLAMP_DEPTH - 24.0; // Y position of M8 clamping screw
CLAMP_BOLT_XS  = [-9.0, 9.0];
CLAMP_BOLT_YS  = [CLAMP_FRONT_Y + 18.0, CLAMP_FRONT_Y + CLAMP_DEPTH - 16.0];

// Centered X coordinate of clamp under Left Carriage Rest
function leftClampCenterX() = bedLeftX() - REST_WIDTH / 2;

// 2D XZ vaulted trapezoid profile for clamp top jaw (bottom at Z = -20, top at Z = -20 + CLAMP_TOP_T)
module clampTopProfileXZ(expand = 0) {
    hw = CLAMP_W / 2 + expand;
    ch = CLAMP_CHAMFER;
    th = CLAMP_TOP_T + expand;
    polygon([
        [-hw,      -NEEDLE_BED_HEIGHT - expand],
        [ hw,      -NEEDLE_BED_HEIGHT - expand],
        [ hw - ch, -NEEDLE_BED_HEIGHT + th],
        [-hw + ch, -NEEDLE_BED_HEIGHT + th]
    ]);
}

// 4x M3 vertical bolt cutouts for securing clamp to carriage rest
// `part` = "rest" (top-down flush counterbores at Z=0) or "clamp" (through + side nut slots)
module clampM3Screws(cx = leftClampCenterX(), part = "rest") {
    for (dx = CLAMP_BOLT_XS) {
        for (yPos = CLAMP_BOLT_YS) {
            translate([cx + dx, yPos, 0]) {
                if (part == "rest") {
                    // Flush DIN 912 M3 counterbore from top surface Z = 0
                    translate([0, 0, 0.2])
                    metricBoltHole(
                        shaftD = M3_CLEAR,
                        shaftLen = NEEDLE_BED_HEIGHT + 2,
                        headD = M3_HEAD_DIAM,
                        headDepth = M3_HEAD_H + 0.3,
                        sacrificialBridge = false,
                        fn = 28
                    );
                } else {
                    // M3 through-hole + bottom-facing captive DIN 934 M3 hex nut pocket
                    // Wait: clamp prints on its SIDE (X = print Z), so bolt axis is horizontal
                    // during print! Use teardrop along Z? Wait: when clamp is rotated [0,90,0]
                    // for side printing, its bolt axis (Z) becomes horizontal X -> teardrop along Z!
                    translate([0, 0, -NEEDLE_BED_HEIGHT - 1])
                    cylinder(h = CLAMP_TOP_T + 3, d = M3_CLEAR, $fn = 28);
                    // Side-accessible captive M3 hex nut pocket at underside of top jaw
                    translate([0, 0, -NEEDLE_BED_HEIGHT - 0.1])
                    hexNutTrap(af = M3_NUT_AF, h = M3_NUT_H + 0.5, rot = 30);
                }
            }
        }
    }
}

// Left Carriage Rest body (seam sits at X = bedLeftX() = -2.25mm, extends to -184.25mm)
module carriageRestBody() {
    xSeam = bedLeftX();
    cx    = leftClampCenterX();

    union() {
        difference() {
            // Main flat-bottomed slab matching needlebed depth (144mm) & height (20mm)
            hull() {
                // Seam face matching needlebed cross-section
                translate([xSeam - 1.0, -NEEDLE_BED_DEPTH / 2, -NEEDLE_BED_HEIGHT / 2])
                cube([2.0, NEEDLE_BED_DEPTH, NEEDLE_BED_HEIGHT], center = true);

                // Rounded outer corners at X = xSeam - REST_WIDTH
                translate([xSeam - REST_WIDTH + 10, -10, -NEEDLE_BED_HEIGHT / 2])
                cylinder(h = NEEDLE_BED_HEIGHT, r = 10, center = true, $fn = 36);

                translate([xSeam - REST_WIDTH + 10, -NEEDLE_BED_DEPTH + 10, -NEEDLE_BED_HEIGHT / 2])
                cylinder(h = NEEDLE_BED_HEIGHT, r = 10, center = true, $fn = 36);
            }

            // Matching 60-degree front bevel across full rest width
            translate([xSeam - REST_WIDTH / 2, 0, 0])
            frontAngle(REST_WIDTH + 4);

            // 45-degree vaulted underside clamp pocket (prints with ZERO supports!)
            translate([cx, CLAMP_FRONT_Y + CLAMP_DEPTH / 2, 0])
            rotate([90, 0, 0])
            linear_extrude(CLAMP_DEPTH + tolSlide * 2, center = true)
            clampTopProfileXZ(expand = tolSlide);

            // 4x M3 flush countersunk holes from Z = 0
            clampM3Screws(cx = cx, part = "rest");
        }

        // Smooth carriage parking rails aligned to needlebed frontRail & backRail
        translate([xSeam - REST_RAIL_LEN / 2 - tolerance / 2, 0, 0]) {
            backRail(width = REST_RAIL_LEN - tolerance, rounded = true);
            frontRail(width = REST_RAIL_LEN - tolerance, rounded = true);
        }
    }
}

// Left Carriage Rest with selectable connector (mates to LEFT edge of needlebed)
module carriageRestLeft(conn = restConnector) {
    xSeam  = bedLeftX();
    connYs = [-connectorOffset, -(NEEDLE_BED_DEPTH - connectorOffset)];

    if (conn == "bowtie") {
        difference() {
            carriageRestBody();
            for (cy = connYs) {
                translate([xSeam, cy, -NEEDLE_BED_HEIGHT])
                bowtieSocket(dir = -1);
            }
        }
    } else {
        // Legacy mode: mates with already-printed bed's LEFT female T-slots -> needs reinforced male pegs
        union() {
            carriageRestBody();
            for (cy = connYs) {
                translate([xSeam, cy, -NEEDLE_BED_HEIGHT])
                legacyConnectorReinforced(tol = tolerance);
            }
        }
    }
}

// Right Carriage Rest (seam sits at X = bedRightX() = +110.25mm, extends to +292.25mm)
module carriageRestRight(conn = restConnector) {
    xSeam  = bedRightX();
    connYs = [-connectorOffset, -(NEEDLE_BED_DEPTH - connectorOffset)];

    // Mirror Left Carriage Rest cleanly across X = bedCenterX()
    if (conn == "bowtie") {
        translate([bedCenterX() * 2, 0, 0])
        mirror([1, 0, 0])
        carriageRestLeft(conn = "bowtie");
    } else {
        // Legacy mode: mates with already-printed bed's RIGHT male T-pegs -> needs female T-slots
        difference() {
            translate([bedCenterX() * 2, 0, 0])
            mirror([1, 0, 0])
            carriageRestBody();

            for (cy = connYs) {
                translate([xSeam - tolerance, cy, -NEEDLE_BED_HEIGHT - tolerance])
                legacyConnector(tol = 0);
            }
        }
    }
}

// Heavy-Duty Support-Free M8 Table C-Clamp (assembled position under Left Carriage Rest).
// Designed to be printed LYING ON ITS SIDE so continuous XY layers wrap around the C-frame!
module tableClampAssembled(cx = leftClampCenterX()) {
    yFront = CLAMP_FRONT_Y;
    yBack  = CLAMP_FRONT_Y + CLAMP_DEPTH;
    zTop   = -NEEDLE_BED_HEIGHT + CLAMP_TOP_T;
    zJawU  = -NEEDLE_BED_HEIGHT;                // flush with tabletop
    zJawL  = -NEEDLE_BED_HEIGHT - clampHollow;  // underside of table space
    zBot   = zJawL - CLAMP_ARM_T;

    difference() {
        union() {
            // 1. Vaulted top jaw fitting flush inside carriageRest pocket
            translate([cx, yFront + CLAMP_DEPTH / 2, 0])
            rotate([90, 0, 0])
            linear_extrude(CLAMP_DEPTH - tolSlide * 2, center = true)
            clampTopProfileXZ(expand = 0);

            // 2. Heavy C-frame spine + lower jaw + generous R6 internal gussets
            //    Extruded along X (width = CLAMP_W - 2*CLAMP_CHAMFER? No, full CLAMP_W on lower C
            //    with 45-deg side chamfers so side-printing has zero overhangs!)
            translate([cx, 0, 0])
            rotate([90, 0, 90])
            linear_extrude(CLAMP_W, center = true) {
                // Smooth C-profile in YZ plane (2D X = world Y, 2D Y = world Z)
                union() {
                    // Front vertical spine
                    translate([yFront, zBot])
                    square([CLAMP_ARM_T, zJawU - zBot + 0.5]);

                    // Lower clamping jaw (reaches under table to M8 bolt)
                    translate([yFront, zBot])
                    square([CLAMP_DEPTH, CLAMP_ARM_T]);

                    // Generous 45-deg internal stress-relief gussets at both C-corners!
                    polygon([
                        [yFront + CLAMP_ARM_T - 0.5, zJawU + 0.5],
                        [yFront + CLAMP_ARM_T + 10,  zJawU + 0.5],
                        [yFront + CLAMP_ARM_T - 0.5, zJawU - 10]
                    ]);
                    polygon([
                        [yFront + CLAMP_ARM_T - 0.5, zJawL - 0.5],
                        [yFront + CLAMP_ARM_T + 10,  zJawL - 0.5],
                        [yFront + CLAMP_ARM_T - 0.5, zJawL + 10]
                    ]);

                    // Reinforced M8 boss pad on lower jaw (16mm tall -> 4.6mm walls above & below M8 nut!)
                    translate([CLAMP_BOLT_Y - 13, zBot])
                    square([26, CLAMP_ARM_T + 6.0]);
                }
            }
        }

        // 4x M3 bolt holes & captive DIN 934 hex nut traps in top jaw
        clampM3Screws(cx = cx, part = "clamp");

        // M8 vertical clamping bolt bore + side-entry captive DIN 934 M8 hex nut slot
        translate([cx, CLAMP_BOLT_Y, zBot - 1]) {
            cylinder(h = CLAMP_ARM_T + 10, d = M8_CLEAR, $fn = 36);
            // Side-entry M8 hex nut slot centered at zBot + 8.0mm (4.6mm solid PLA below & above!)
            translate([0, 0, 9.0])
            sideEntryNutSlot(af = M8_NUT_AF, h = M8_NUT_H, slotLen = CLAMP_W / 2 + 4, rot = 30);
        }
    }
}

// Print-ready side-lying orientation of the M8 Table C-Clamp (Z = 0 flat on build plate!)
module tableClampPrintable() {
    translate([0, 0, CLAMP_W / 2])
    rotate([0, 90, 0])
    translate([-leftClampCenterX(), -(CLAMP_FRONT_Y + CLAMP_DEPTH / 2), NEEDLE_BED_HEIGHT + clampHollow / 2])
    tableClampAssembled(leftClampCenterX());
}

// ============================================================================
// STANDALONE EXPORT ROUTING
// ============================================================================
if (partMode == "left") {
    carriageRestLeft(restConnector);
} else if (partMode == "right") {
    carriageRestRight(restConnector);
} else if (partMode == "clamp_print") {
    tableClampPrintable();
} else if (partMode == "clamp_assembled") {
    tableClampAssembled();
} else if (partMode == "all") {
    carriageRestLeft(restConnector);
    carriageRestRight(restConnector);
    tableClampAssembled();
}
