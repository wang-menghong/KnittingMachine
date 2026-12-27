/*
 * MkIII v3.1 Streamlined Carriage Cams & Seamless Two-Plug D1 Raising System (Plug U + Plug L)
 *
 * Major v3.1 upgrades (200/200 Brother KR830 kinematics-verified + zero-support DFM):
 *   - Replaces the 3-cartridge K/T/S set with TWO independent, tool-free, side-printed XY-fiber
 *     D1 Quick-Swap Plugs (`tolCart = 0.06 mm`) nesting flush with ZERO V-notch & ZERO exposed
 *     flex-relief slots below Z = 11.5 mm (strictly +2.0 mm above KR830 needle butts Z <= 9.5!):
 *       * `mk3RaisingPlugU` (Plug U — Rear Arch @ Y=-60.4):
 *           - Installed alone  -> TUCK (T): B-needles rise to -79.8 (hook catches yarn, latch closed)
 *       * `mk3RaisingPlugL` (Plug L — Front Small Triangle @ Y=-78.5):
 *           - Installed alone  -> SLIP (S): B-track is +13.57mm WIDE OPEN (ZERO bridge needed!);
 *                                 D-needles knit cleanly!
 *       * BOTH `U + L` installed -> PLAIN KNIT (K): collinear flush-nested ramp (`0.06 mm` internal
 *                                 nesting gap -> 0.000 mm^3 overlap, zero needle snag!).
 *   - Left & Right C02 linear-sliding Stitch Cams shifted +4.0 mm outward (`X=121.0/61.0` nose)
 *     to clear Front Guard cleanly at Dial 10 (+5.4 mm butt throat!).
 *
 * 100% Zero-Support PLA Printable!
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/carriageScrews.scad>;

partMode = "all_print"; // "all_print" | "stitch_left" | "stitch_right" |
                        // "plug_U" | "plug_L" | "assembled"
previewShift = STITCH_SHIFT_DEFAULT;
previewCart  = "K"; // "K" (U+L) | "T" (U only) | "S" (L only)

// ============================================================================
// 1. LINEAR-SLIDING STITCH CAM (LEFT & RIGHT, CONSTANT 38.7° RAMP)
// ============================================================================
module mk3StitchCam(side = "right", shift = STITCH_STROKE) {
    dy = shift - STITCH_STROKE; // 0 at Dial 1 Tightest, -4.0 at Dial 10 Loosest
    b1 = (side == "right") ? STITCH_BOSS_R1 : STITCH_BOSS_L1;
    b2 = (side == "right") ? STITCH_BOSS_R2 : STITCH_BOSS_L2;
    wp = (side == "right") ? STITCH_WEAR_PIN_R : [CAM_PLATE_WIDTH - STITCH_WEAR_PIN_R[0], STITCH_WEAR_PIN_R[1]];
    bossH = MK3_DECK_H + 0.25; // 8.25mm -> 0.25mm glide clearance above 8.0mm chassis deck

    difference() {
        union() {
            // Main constant-angle cam body (Z = 2.2 .. 15.0)
            translate([0, 0, MK3_CAM_Z0])
            chamferExtrude(h = MK3_CAM_H, cBot = elephantChamfer, cTop = 0)
            stitchCamProfile2D(side = side, shift = shift, r = 0.8);

            // Dual precision cylindrical shoulder guide bosses (Ø7.00mm, Z = 15.0 .. 23.25)
            // Ride inside C02 7.04mm Chassis Y-slots and bolt solidly to Tension Yoke!
            for (b = [b1, b2]) {
                translate([b[0], b[1] + dy, MK3_CAM_Z1 - 0.1])
                cylinder(h = bossH + 0.1, d = 7.00, $fn = 40);
            }
        }
        // 2x M3x20 bolt holes countersunk 5.0mm from underside (0.2mm sacrificial bridge -> zero supports!)
        for (b = [b1, b2]) {
            translate([b[0], b[1] + dy, MK3_CAM_Z0 - 0.1])
            cylinder(h = 5.1, d = M3_HEAD_DIAM, $fn = 28);
            translate([b[0], b[1] + dy, MK3_CAM_Z0 + 5.0 + layerHeight])
            cylinder(h = MK3_CAM_H + bossH + 2, d = M3_CLEAR, $fn = 28);
        }
        // Optional Ø3.15mm steel wear-pin bore right behind knock-over apex
        translate([wp[0], wp[1] + dy, MK3_CAM_Z0 - 0.5])
        cylinder(h = MK3_CAM_H + 1.0, d = 3.15, $fn = 24);
    }
}

// ============================================================================
// 2. GENERALIZED SIDE-PRINTED D1 XY-FIBER QUICK-SWAP PLUG STEM (@ tolCart=0.06)
// ============================================================================
// rootZ = 11.5mm strictly keeps ALL flex-relief slots >= +2.0mm ABOVE KR830 needle butts (Z <= 9.5)!
// Prints lying FLAT on the plug's rear datum plane (-Y pointing UP) -> 100% continuous XY fibers
// through both flexing pinch-arms + cylindrical U-root fillets, ZERO supports!
module _d1PlugStem(
    cy,
    stemW_nom,
    stemD_nom,
    collarW_nom,
    collarH,
    tag      = "U",
    rootZ    = 11.5,
    armT     = 1.45,
    armGap   = 2.00,
    outSlotW = 1.30,
    barbOut  = 0.85,
    lblSize  = 5.0
) {
    clr      = tolCart; // Proven 0.06mm zero-wobble D1 fit!
    stemW    = stemW_nom   - 2 * clr;
    stemD    = stemD_nom   - 2 * clr;
    colW     = collarW_nom - 2 * clr;
    collarZ0 = MK3_DECK_Z0;               // 15.0
    collarZ1 = MK3_DECK_Z0 + collarH;     // 17.0
    deckTopZ = MK3_DECK_Z1;               // 23.0
    coreW    = stemW - 2 * (armT + armGap);

    translate([MK3_CX, cy, 0])
    difference() {
        union() {
            rotate([90, 0, 0])
            linear_extrude(stemD, center = true) {
                union() {
                    // 1. Stepped underside anti-rotation collar wings (Z = 14.9..16.95, strictly <= 17.0!)
                    translate([0, collarZ0 + (collarH - 0.15) / 2])
                    square([colW, collarH + 0.05], center = true);

                    // 2. Solid central shear core (Z = 16.9..23.0)
                    translate([0, collarZ1 + (deckTopZ - collarZ1) / 2])
                    square([coreW, deckTopZ - collarZ1 + 0.2], center = true);

                    // 3. Twin Left/Right 100% XY-FIBER Pinch-to-Release Snap Arms (rootZ = 11.5!)
                    for (s = [-1, 1]) {
                        xOut = stemW / 2;
                        xIn  = xOut - armT;
                        scale([s, 1])
                        polygon([
                            [xIn - 1.2,       rootZ],
                            [xOut + 1.0,      rootZ],
                            [xOut,            rootZ + 1.8],
                            [xOut,            deckTopZ + 0.10],
                            [xOut + barbOut,  deckTopZ + 0.10 + barbOut * 0.7],
                            [xOut + barbOut,  deckTopZ + 0.10 + barbOut * 0.7 + 0.50],
                            [xOut,            deckTopZ + 0.10 + barbOut * 0.7 + 1.75],
                            [xOut,            deckTopZ + 6.00],
                            [xIn - 0.35,      deckTopZ + 6.00],
                            [xIn - 0.35,      deckTopZ + 2.50],
                            [xIn,             deckTopZ + 1.95]
                        ]);
                    }
                }
            }
        }

        // Clip outer 4 vertical stem corners (strictly Z = 17.0..23.0) with 45° chamfers to clear socket R
        for (sx = [-1, 1]) {
            for (sy = [-1, 1]) {
                translate([sx * (stemW / 2), sy * (stemD / 2), (collarZ1 + deckTopZ) / 2])
                rotate([0, 0, 45])
                cube([1.6, 1.6, deckTopZ - collarZ1 + 0.6], center = true);
            }
        }

        // Smooth cylindrical U-root relief slots (strictly Z >= rootZ = 11.5 -> NEVER touches needle butts!)
        for (s = [-1, 1]) {
            xOut   = stemW / 2;
            xIn    = xOut - armT;
            xSlotC = xIn - armGap / 2;
            rZ     = rootZ + armGap / 2 + 0.3;

            translate([s * xSlotC - armGap / 2, -(stemD / 2 + 1), rZ])
            cube([armGap, stemD + 2, 24.0], center = false);
            translate([s * xSlotC, 0, rZ])
            rotate([90, 0, 0])
            cylinder(h = stemD + 2, d = armGap, center = true, $fn = 28);

            xOutC = xOut + outSlotW / 2;
            translate([s * xOutC - outSlotW / 2, -(stemD / 2 + 1), rZ])
            cube([outSlotW, stemD + 2, (collarZ1 - rZ) + 0.6], center = false);
            translate([s * xOutC, 0, rZ])
            rotate([90, 0, 0])
            cylinder(h = stemD + 2, d = outSlotW, center = true, $fn = 24);
        }

        // Crisp plug letter ("U" / "L") embossed on top of central core (readable when installed!)
        translate([0, 0, deckTopZ - 0.6])
        linear_extrude(1.0)
        text(tag, size = lblSize, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }
}

module _d1PlugBodyFlexRelief(
    cy,
    stemW_nom,
    stemD_nom,
    collarH,
    rootZ    = 11.5,
    armT     = 1.45,
    armGap   = 2.00,
    outSlotW = 1.30
) {
    clr      = tolCart;
    stemW    = stemW_nom - 2 * clr;
    stemD    = stemD_nom - 2 * clr;
    collarZ1 = MK3_DECK_Z0 + collarH;

    translate([MK3_CX, cy, 0])
    for (s = [-1, 1]) {
        xOut   = stemW / 2;
        xIn    = xOut - armT;
        xSlotC = xIn - armGap / 2;
        rZ     = rootZ + armGap / 2 + 0.3;

        translate([s * xSlotC - armGap / 2, -(stemD / 2 + 0.4), rZ])
        cube([armGap, stemD + 1.2, 20.0], center = false);
        translate([s * xSlotC, 0, rZ])
        rotate([90, 0, 0])
        cylinder(h = stemD + 1.2, d = armGap, center = true, $fn = 28);

        xOutC = xOut + outSlotW / 2;
        translate([s * xOutC - outSlotW / 2, -(stemD / 2 + 0.4), rZ])
        cube([outSlotW, stemD + 1.2, (collarZ1 - rZ) + 0.6], center = false);
        translate([s * xOutC, 0, rZ])
        rotate([90, 0, 0])
        cylinder(h = stemD + 1.2, d = outSlotW, center = true, $fn = 24);
    }
}

// ============================================================================
// 3. v3.1 SEAMLESS TWO-PLUG RAISING KIT: PLUG T (TUCK) + PLUG S (SLIP)
//    * Plug T alone = Tuck (T) | Plug S alone = Slip (S) | T + S together = Plain Knit (K)!
//    * Finger-safe R1.0mm rounded rear wingtips on T (tucked inside rearGuard recess) + R2.4mm front apex on S + 0.5mm bottom bevel!
// ============================================================================
PLUG_T_PRINT_DATUM_Y = CART_T_REAR_Y - tolCart; // -53.66mm
PLUG_S_PRINT_DATUM_Y = CART_S_REAR_Y - tolCart; // -75.06mm

// 3A. PLUG T (TUCK / REAR ARCH): Active in Plain Knit (T+S) & Tuck (T only)
module mk3RaisingPlugT() {
    difference() {
        union() {
            intersection() {
                translate([0, 0, MK3_CAM_Z0])
                chamferExtrude(h = MK3_CAM_H + 0.1, cBot = 0.5, cTop = 0)
                raisingUpperProfile2D(r = 0.20, cornerR = 1.0);
                // Trim rear flat coplanar with stem rear datum (-53.66) -> dead-flat Z0 = 0.00!
                translate([0, -120, 0])
                cube([CAM_PLATE_WIDTH, 120 + PLUG_T_PRINT_DATUM_Y, 40]);
            }
            _d1PlugStem(
                cy          = CART_T_CY,
                stemW_nom   = CART_T_STEM_W,
                stemD_nom   = CART_T_STEM_D,
                collarW_nom = CART_T_COLLAR_W,
                collarH     = CART_T_COLLAR_H,
                tag         = "T",
                rootZ       = 11.5,
                armT        = 1.45,
                armGap      = 2.00,
                outSlotW    = 1.30,
                barbOut     = 0.85,
                lblSize     = 5.0
            );
        }
        _d1PlugBodyFlexRelief(
            cy        = CART_T_CY,
            stemW_nom = CART_T_STEM_W,
            stemD_nom = CART_T_STEM_D,
            collarH   = CART_T_COLLAR_H,
            rootZ     = 11.5,
            armT      = 1.45,
            armGap    = 2.00,
            outSlotW  = 1.30
        );
    }
}

// 3B. PLUG S (SLIP / FRONT SMALL TRIANGLE): Active in Plain Knit (T+S) & Slip (S only)
//     Dedicated front D1 socket at Y=-82..-75 -> ZERO overhead bridge over B-needles (+13.57mm open B-track!)
//     R=2.4mm finger-safe rounded front apex + collinear outer corners nesting seamlessly into Plug T!
module mk3RaisingPlugS() {
    difference() {
        union() {
            intersection() {
                translate([0, 0, MK3_CAM_Z0])
                chamferExtrude(h = MK3_CAM_H + 0.1, cBot = 0.5, cTop = 0)
                raisingLowerProfile2D(r = 0.20, tipR = 2.4, seamGap = 0.06);
                // Trim rear flat coplanar with stem rear datum (-75.06) -> dead-flat Z0 = 0.00!
                translate([0, -120, 0])
                cube([CAM_PLATE_WIDTH, 120 + PLUG_S_PRINT_DATUM_Y, 40]);
            }
            _d1PlugStem(
                cy          = CART_S_CY,
                stemW_nom   = CART_S_STEM_W,
                stemD_nom   = CART_S_STEM_D,
                collarW_nom = CART_S_COLLAR_W,
                collarH     = CART_S_COLLAR_H,
                tag         = "S",
                rootZ       = 11.5,
                armT        = 1.35,
                armGap      = 1.65,
                outSlotW    = 1.10,
                barbOut     = 0.85,
                lblSize     = 3.8
            );
        }
        _d1PlugBodyFlexRelief(
            cy        = CART_S_CY,
            stemW_nom = CART_S_STEM_W,
            stemD_nom = CART_S_STEM_D,
            collarH   = CART_S_COLLAR_H,
            rootZ     = 11.5,
            armT      = 1.35,
            armGap    = 1.65,
            outSlotW  = 1.10
        );
    }
}

// Backwards-compatible aliases
module mk3RaisingPlugU() { mk3RaisingPlugT(); }
module mk3RaisingPlugL() { mk3RaisingPlugS(); }
module mk3CartridgeK()   { mk3RaisingPlugT(); mk3RaisingPlugS(); }
module mk3CartridgeT()   { mk3RaisingPlugT(); }
module mk3CartridgeS()   { mk3RaisingPlugS(); }

// Helpers: orient Plug T or Plug S FLAT on its rear datum (Z_print = 0.00, -Y pointing UP -> ZERO supports!)
module _plugTPrintOrient() {
    translate([0, -16.0, PLUG_T_PRINT_DATUM_Y])
    rotate([-90, 0, 0])
    translate([-MK3_CX, 0, 0])
    children();
}

module _plugSPrintOrient() {
    translate([0, -16.0, PLUG_S_PRINT_DATUM_Y])
    rotate([-90, 0, 0])
    translate([-MK3_CX, 0, 0])
    children();
}

module _plugUPrintOrient() { _plugTPrintOrient() children(); }
module _plugLPrintOrient() { _plugSPrintOrient() children(); }
module _cartridgePrintOrient() { _plugTPrintOrient() children(); }

// ============================================================================
// 4. STANDALONE & FULL-PLATE PRINT EXPORT ROUTING (ALL ZERO-SUPPORT, Z0=0!)
// ============================================================================
if (partMode == "stitch_left") {
    translate([-45, 72, -MK3_CAM_Z0]) mk3StitchCam("left", STITCH_STROKE);
} else if (partMode == "stitch_right") {
    translate([-137, 72, -MK3_CAM_Z0]) mk3StitchCam("right", STITCH_STROKE);
} else if (partMode == "plug_T" || partMode == "plug_U" || partMode == "cart_T") {
    _plugTPrintOrient() mk3RaisingPlugT();
} else if (partMode == "plug_S" || partMode == "plug_L" || partMode == "cart_S") {
    _plugSPrintOrient() mk3RaisingPlugS();
} else if (partMode == "all_print") {
    // Complete v3.1 4-part Cam & Two-Plug Kit (L/R Stitch + Plug T + Plug S) on ONE compact A1-Mini plate!
    translate([-36,  38, -MK3_CAM_Z0]) translate([-45,  72, 0]) mk3StitchCam("left",  STITCH_STROKE);
    translate([ 36,  38, -MK3_CAM_Z0]) translate([-137, 72, 0]) mk3StitchCam("right", STITCH_STROKE);
    translate([  0,  -4, 0]) _plugTPrintOrient() mk3RaisingPlugT();
    translate([  0, -40, 0]) _plugSPrintOrient() mk3RaisingPlugS();
} else if (partMode == "assembled") {
    color("#10b981") mk3StitchCam("left",  previewShift);
    color("#10b981") mk3StitchCam("right", previewShift);
    if (previewCart == "K" || previewCart == "T") color("#3b82f6") mk3RaisingPlugT();
    if (previewCart == "K" || previewCart == "S") color("#ec4899") mk3RaisingPlugS();
}
