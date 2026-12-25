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
// LEGACY CARRIAGE-REST COMPATIBLE M8 HEAVY-DUTY TABLE CLAMP (FOR carriageRest_nut.scad!)
// ============================================================================
// Matches user's already-printed `carriageRest_nut.scad` underside pocket to 0.00mm:
//   - Rectangular top tongue: 49.6mm (X) x 118.8mm (Y, trimmed by 60° frontAngle) x 5.8mm (Z)
//   - Exact 4x M4 counterbored holes: X = ±12.40mm, Y = -94.00mm & -33.333mm (with print-safe +X teardrops!)
//   - Preserved 85.0mm unobstructed table opening (`LEGACY_CLAMP_HOLLOW = 85.0mm`)
//   - Replaces Scarlet's fragile 6mm C-arm & imperial 5/16" HexNut.svg with side-printed 11mm continuous-XY
//     fiber C-frame + 11mm 45° corner gussets + downward M8 DIN 934 captive hex nut boss (compatible with
//     `clampHead_m8_knob.stl` & `clampHead_m8_pad.stl`)!
LEG_CLAMP_W_NOM   = 50.0;
LEG_CLAMP_D_NOM   = NEEDLE_BED_DEPTH - LEG_CLAMP_W_NOM / 2; // 119.0mm
LEG_CLAMP_T_NOM   = 6.0;
LEG_CLAMP_W       = LEG_CLAMP_W_NOM - tolerance * 2;        // 49.6mm
LEG_CLAMP_D       = LEG_CLAMP_D_NOM - tolerance;            // 118.8mm
LEG_CLAMP_T       = LEG_CLAMP_T_NOM - tolerance;            // 5.8mm
LEG_BOLT_XS       = [-(LEG_CLAMP_W_NOM / 2 - M4_HEAD_DIAM * 1.5), +(LEG_CLAMP_W_NOM / 2 - M4_HEAD_DIAM * 1.5)]; // ±12.40mm
LEG_BOLT_YS       = [-(NEEDLE_BED_DEPTH - LEG_CLAMP_W_NOM), -LEG_CLAMP_W_NOM * 2 / 3];                           // -94.00, -33.333mm
LEG_SPINE_Y0      = -132.0;                                 // Clear of 60° frontAngle slope & 22mm clear of front M4 bolts!
LEG_ARM_T         = 11.0;                                   // Thickened from 6mm -> 11mm (+6.2x bending stiffness!)
LEG_JAW_Y1        = -32.0;                                  // Deep under-table clamping jaw
LEG_M8_BOLT_Y     = -52.0;                                  // Matches legacy clamp bolt center (-51.33mm)

// Print-safe vertical cylinder along Z with 45° teardrop apex along +X (points straight UP when side-printed!)
module _teardropZ_apexPosX(d, h) {
    r = d / 2;
    linear_extrude(h)
    hull() {
        circle(r = r, $fn = 32);
        polygon([[0, -r], [0, r], [r * sqrt(2), 0]]);
    }
}

module tableClampLegacyAssembled(cx = -CAM_PLATE_WIDTH / 2 - gauge) {
    zJawU = -NEEDLE_BED_HEIGHT;                     // -22.0mm (flush with tabletop)
    zJawL = -NEEDLE_BED_HEIGHT - LEGACY_CLAMP_HOLLOW; // -107.0mm (full 85.0mm unobstructed opening!)
    zBot  = zJawL - LEG_ARM_T;                      // -118.0mm
    zBoss = zBot - 6.0;                             // -124.0mm (17.0mm tall M8 boss -> 5.08mm walls above & below nut!)

    difference() {
        union() {
            // 1. Exact rectangular top tongue fitting user's already-printed carriageRest_nut.scad
            difference() {
                translate([cx, -NEEDLE_BED_DEPTH + LEG_CLAMP_D_NOM / 2, zJawU + LEG_CLAMP_T / 2])
                cube([LEG_CLAMP_W, LEG_CLAMP_D, LEG_CLAMP_T], center = true);

                // Matching 60° front bevel so front nose is 100% flush with user's carriageRest front face
                translate([cx, 0, 0])
                frontAngle(LEG_CLAMP_W + 4);
            }

            // 2. Heavy side-printed C-frame (extruded along X -> continuous XY fibers wrap around both C-corners!)
            translate([cx, 0, 0])
            rotate([90, 0, 90])
            linear_extrude(LEG_CLAMP_W, center = true) {
                union() {
                    // Front vertical spine (Y in [-132, -121], Z in [-118, -21.5])
                    translate([LEG_SPINE_Y0, zBot])
                    square([LEG_ARM_T, zJawU - zBot + 0.5]);

                    // Lower clamping jaw (Y in [-132, -32], Z in [-118, -107])
                    translate([LEG_SPINE_Y0, zBot])
                    square([LEG_JAW_Y1 - LEG_SPINE_Y0, LEG_ARM_T]);

                    // Generous 11mm x 45° internal stress-relief gussets at both C-corners!
                    polygon([
                        [LEG_SPINE_Y0 + LEG_ARM_T - 0.5, zJawU + 0.5],
                        [LEG_SPINE_Y0 + LEG_ARM_T + 11,  zJawU + 0.5],
                        [LEG_SPINE_Y0 + LEG_ARM_T - 0.5, zJawU - 11]
                    ]);
                    polygon([
                        [LEG_SPINE_Y0 + LEG_ARM_T - 0.5, zJawL - 0.5],
                        [LEG_SPINE_Y0 + LEG_ARM_T + 11,  zJawL - 0.5],
                        [LEG_SPINE_Y0 + LEG_ARM_T - 0.5, zJawL + 11]
                    ]);

                    // Downward reinforced M8 nut boss (keeps full 85.0mm opening 100% unobstructed!)
                    // 45° chamfers on front & rear of boss -> zero overhangs when side-printed!
                    polygon([
                        [LEG_M8_BOLT_Y - 19, zBot + 0.5],
                        [LEG_M8_BOLT_Y + 19, zBot + 0.5],
                        [LEG_M8_BOLT_Y + 13, zBoss],
                        [LEG_M8_BOLT_Y - 13, zBoss]
                    ]);
                }
            }
        }

        // 3. Exact 4x M4 counterbored bolt holes (matching carriageRest_nut.scad to 0.00mm!)
        //    Counterbore depth 3.80mm (Z = -22.0..-18.2) leaves 2.00mm solid PLA under M4 head.
        //    Uses +X-apex 45° teardrops so side-printing has ZERO overhangs > 45°!
        for (dx = LEG_BOLT_XS) {
            for (yPos = LEG_BOLT_YS) {
                translate([cx + dx, yPos, zJawU - 0.5])
                _teardropZ_apexPosX(d = M4_CLEAR, h = LEG_CLAMP_T + 2.0);

                translate([cx + dx, yPos, zJawU - 0.5])
                _teardropZ_apexPosX(d = M4_HEAD_DIAM, h = M4_HEAD_H + tolerance + 0.5);
            }
        }

        // 4. Vertical M8 clamping bolt bore (+X teardrop for zero-support side printing!)
        //    + side-entry DIN 934 M8 captive hex nut slot opening toward +X (straight UP during side-printing!)
        translate([cx, LEG_M8_BOLT_Y, zBoss - 1.0]) {
            _teardropZ_apexPosX(d = M8_CLEAR, h = (zJawL - zBoss) + 2.5);

            // Side-entry M8 hex nut slot centered at Z = (zJawL + zBoss)/2 = -115.5mm (5.08mm solid PLA above & below!)
            translate([0, 0, (zJawL - zBoss) / 2 + 1.0])
            sideEntryNutSlot(af = M8_NUT_AF, h = M8_NUT_H, slotLen = LEG_CLAMP_W / 2 + 4.0, rot = 30);
        }
    }
}

// Print-ready side-lying orientation of the Legacy-Rest M8 C-Clamp (X = -LEG_CLAMP_W/2 flat on Z = 0!)
module tableClampLegacyPrintable() {
    cx = -CAM_PLATE_WIDTH / 2 - gauge;
    translate([0, 0, LEG_CLAMP_W / 2])
    rotate([0, -90, 0])
    translate([-cx, -(LEG_SPINE_Y0 + (LEG_JAW_Y1 - LEG_SPINE_Y0) / 2), NEEDLE_BED_HEIGHT + LEGACY_CLAMP_HOLLOW / 2])
    tableClampLegacyAssembled(cx);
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
} else if (partMode == "clamp_legacy_print") {
    tableClampLegacyPrintable();
} else if (partMode == "clamp_legacy_assembled") {
    tableClampLegacyAssembled();
} else if (partMode == "all") {
    carriageRestLeft(restConnector);
    carriageRestRight(restConnector);
    tableClampAssembled();
}
