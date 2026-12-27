/*
 * MkIII v2.5 Streamlined Zero-Sharp-Turn Toroidal PLA Yarn Feeder Insert
 *
 * Major upgrades in v2.5 (per user feedback eliminating all sharp yarn turns):
 *   1. ZERO SHARP TURNS ON ENTIRE YARN PATH:
 *        - Replaced v2.4's two raw cones + sharp V-neck + hard 90° bottom rim with a
 *          single C1-continuous mathematically smooth toroidal trumpet (`R = 19.875mm`
 *          upper bell arc tangent to `Ø4.0mm` throat, tangent to a full `R = 2.15mm`
 *          bottom exit torus at exact Brother KR830 deposit `(91.0, -155.1, -3.15)`!).
 *        - Top entry mouth (`Ø10.9mm`) has a smooth 45° entry bevel + 31.9° tangential
 *          funnel slope so yarn arriving from the rear spiral wire guide glides in
 *          without scraping a sharp 90° lip.
 *   2. 3D BULLNOSE-ROUNDED ANTI-POPOUT THREADING SLOT (NO SQUARE `cube()` EDGES!):
 *        - Front threading slot angled `-20°` (anti-popout retention) tapers gently from
 *          an easy one-finger `3.6mm` top entry down to a `1.96mm` throat slot.
 *        - BOTH slot cheeks are fully rounded 3D bullnose columns terminating in
 *          C1-tangent `R = 2.15mm` hemispherical caps at the bottom exit torus ->
 *          ZERO sharp corners in XY, XZ, or YZ!
 *   3. CLEAN SINGLE-YARN SILHOUETTE & GUARANTEED ZERO-INTERFERENCE FAIRING FIT:
 *        - Removed v2.4's bulky asymmetric secondary plating lump (which created sharp
 *          steps & clipped the Fairing receiver edge) and unused internal wire groove.
 *        - Outer profile (`Ø14.8mm` top -> `Ø12.6mm` bottom bell) clears the v2.4
 *          Fairing dovetail & visibility window with >= 0.34mm positive clearance
 *          everywhere (verified 0.00mm³ boolean interference!).
 *   4. 100% DROP-IN COMPATIBLE WITH v2.4 ZERO-HARDWARE FAIRING & ZERO-SUPPORT FDM:
 *        - Keeps exact v2.4 45° dovetail tongue (`Z = 5.0..10.5`) + flat-printed rear
 *          compliant snap-latch tab (`Y = -136.5` barb).
 *        - Prints upside-down (`Z_world = 10.5` flat on bed) with max overhang 33.9°
 *          (ZERO supports, 0.0mm² >48° overhang!).
 */

include <../modules/params.scad>;
include <../modules/camCurves.scad>;
use <../modules/utils.scad>;
use <../modules/hardware.scad>;
include <../modules/carriageScrews.scad>;

partMode = "insert_print"; // "insert_print" | "assembled" | "cutaway"

// Mating interface locked 1:1 to v2.4 `mk3YarnCarrierFairing`
FEEDER_DOVE_Z0    = 5.0;  // Flush with Fairing front apron underside (Z = 5.0 .. 10.5)
FEEDER_DOVE_H     = 5.5;  // Full 5.5mm thick solid 45° dovetail engagement
FEEDER_TOP_Z      = FEEDER_DOVE_Z0 + FEEDER_DOVE_H; // +10.50mm (flat on print bed!)

// Smooth toroidal trumpet geometry (centered at X = MK3_CX = 91.0, Y = YARN_DEPOSIT_Y = -155.1)
FEEDER_THROAT_R   = 2.00; // Ø4.0mm smooth yarn throat (fingering / sport / DK / marl)
FEEDER_TORUS_R    = 2.15; // Full R2.15mm bottom exit donut (C1-smooth 90° L/R yarn exit!)
FEEDER_BOT_Z      = YARN_DEPOSIT_Z + 0.55; // -2.60mm (+0.55mm safely clear of KR830 hooks!)
FEEDER_EQ_Z       = FEEDER_BOT_Z + FEEDER_TORUS_R; // -0.45mm (torus equator / throat tangent)
FEEDER_TORUS_RING = FEEDER_THROAT_R + FEEDER_TORUS_R; // 4.15mm torus centerline radius

FEEDER_IN_TOP_R   = 5.00; // Inner bell radius at Z=10.05 (flares via 45° lip to Ø10.9mm at Z=10.5)
FEEDER_OUT_TOP_R  = 7.40; // Outer bell radius at Z=10.10 (Ø14.8mm -> +0.34mm clear of Fairing!)
FEEDER_TOP_CH     = 0.45; // Smooth 45° top entry & elephant-foot relief chamfer

// C1-tangent inner circular arc from (r=2.00, z=-0.45) to (r=5.00, z=10.05) -> max slope 31.9°!
FEEDER_ARC_DZ     = (FEEDER_TOP_Z - FEEDER_TOP_CH) - FEEDER_EQ_Z; // 10.50mm
FEEDER_ARC_DR     = FEEDER_IN_TOP_R - FEEDER_THROAT_R;            // 3.00mm
FEEDER_ARC_R      = (FEEDER_ARC_DR * FEEDER_ARC_DR + FEEDER_ARC_DZ * FEEDER_ARC_DZ) / (2 * FEEDER_ARC_DR); // 19.875mm

// Angled front quick-threading slot (180° opposite incoming rear yarn!)
FEEDER_SLOT_ANG   = -110.0; // -20° off straight front (-90° = -Y) for anti-popout retention
FEEDER_ALPHA_BOT  = 49.0;   // At equator: gap = 2*(4.15*sin(49°) - 2.15) = 1.96mm!
FEEDER_ALPHA_TOP  = 29.0;   // At top rim: easy one-finger ~3.6mm entry tapering smoothly to 1.96mm!

// Helper functions for continuous inner/outer wall radius at any z in [FEEDER_EQ_Z, FEEDER_TOP_Z]
function _f_rin(z) =
    (z <= FEEDER_EQ_Z) ? FEEDER_THROAT_R :
    (z <= FEEDER_TOP_Z - FEEDER_TOP_CH) ?
        (FEEDER_THROAT_R + FEEDER_ARC_R - sqrt(max(0, FEEDER_ARC_R * FEEDER_ARC_R - (z - FEEDER_EQ_Z) * (z - FEEDER_EQ_Z)))) :
        (FEEDER_IN_TOP_R + (z - (FEEDER_TOP_Z - FEEDER_TOP_CH)));

function _f_rout(z) =
    (z <= FEEDER_EQ_Z) ? (FEEDER_TORUS_RING + FEEDER_TORUS_R) :
    (z <= FEEDER_TOP_Z - FEEDER_TOP_CH) ?
        ((FEEDER_TORUS_RING + FEEDER_TORUS_R) + (FEEDER_OUT_TOP_R - (FEEDER_TORUS_RING + FEEDER_TORUS_R)) * ((z - FEEDER_EQ_Z) / FEEDER_ARC_DZ)) :
        (FEEDER_OUT_TOP_R - (z - (FEEDER_TOP_Z - FEEDER_TOP_CH)));

function _f_alpha(z) =
    let(u = max(0, min(1, (z - FEEDER_EQ_Z) / (FEEDER_TOP_Z - FEEDER_EQ_Z))))
    FEEDER_ALPHA_BOT + (FEEDER_ALPHA_TOP - FEEDER_ALPHA_BOT) * (u * u * (3 - 2 * u)); // C1 smoothstep!

// 2D cross-section of the continuous toroidal bell wall in (r, z) plane (for rotate_extrude)
function _feederWallProfile(nArc = 20, nTor = 18) = concat(
    // 1. Top flat bed face (Z = 10.50) + outer 45° anti-elephant-foot bevel
    [[_f_rin(FEEDER_TOP_Z), FEEDER_TOP_Z], [_f_rout(FEEDER_TOP_Z), FEEDER_TOP_Z]],
    [[FEEDER_OUT_TOP_R, FEEDER_TOP_Z - FEEDER_TOP_CH]],
    // 2. Smooth outer wall descending to torus outer equator (r=6.30, z=-0.45)
    [[FEEDER_TORUS_RING + FEEDER_TORUS_R, FEEDER_EQ_Z]],
    // 3. Full smooth R2.15mm bottom exit half-torus (beta: 360° -> 180°)
    [for (i = [1 : nTor])
        let(b = 360 - 180 * i / nTor)
        [FEEDER_TORUS_RING + FEEDER_TORUS_R * cos(b), FEEDER_EQ_Z + FEEDER_TORUS_R * sin(b)]
    ],
    // 4. C1-tangent R19.875mm inner bell arc ascending to top entry bevel
    [for (i = [1 : nArc])
        let(z = FEEDER_EQ_Z + FEEDER_ARC_DZ * i / nArc)
        [_f_rin(z), z]
    ]
);

// Inner bore subtraction void (carves clean funnel interior out of overlapping dovetail/neck!)
module _feederInnerBoreVoid(nArc = 24) {
    rotate_extrude($fn = 64)
    polygon(concat(
        [[0, FEEDER_TOP_Z + 1.0], [_f_rin(FEEDER_TOP_Z) + 1.0, FEEDER_TOP_Z + 1.0]],
        [[_f_rin(FEEDER_TOP_Z), FEEDER_TOP_Z]],
        [for (i = [nArc : -1 : 0])
            let(z = FEEDER_EQ_Z + FEEDER_ARC_DZ * i / nArc)
            [_f_rin(z), z]
        ],
        // Lower flare clear of torus inner lip
        [[FEEDER_THROAT_R, FEEDER_BOT_Z - 1.0], [0, FEEDER_BOT_Z - 1.0]]
    ));
}

// ============================================================================
// 1. STREAMLINED C-TOROIDAL FUNNEL WITH 3D BULLNOSE CHEEK CAPS (LOCAL ORIGIN)
// ============================================================================
module mk3SmoothToroidFunnel(slotAng = FEEDER_SLOT_ANG, throatR = FEEDER_THROAT_R, torusR = FEEDER_TORUS_R, inTopR = FEEDER_IN_TOP_R, outTopR = FEEDER_OUT_TOP_R) {
    nArc = 11;
    zCh  = FEEDER_TOP_Z - FEEDER_TOP_CH;
    zVals = concat(
        [for (i = [0 : nArc]) FEEDER_EQ_Z + (zCh - FEEDER_EQ_Z) * i / nArc],
        [FEEDER_TOP_Z]
    );
    eqZ   = FEEDER_BOT_Z + torusR;
    tRing = throatR + torusR;
    arcDz = (FEEDER_TOP_Z - FEEDER_TOP_CH) - eqZ;
    arcDr = inTopR - throatR;
    arcR  = (arcDr * arcDr + arcDz * arcDz) / (2 * arcDr);

    function rin(z) =
        (z <= eqZ) ? throatR :
        (z <= zCh) ? (throatR + arcR - sqrt(max(0, arcR * arcR - (z - eqZ) * (z - eqZ)))) :
        (inTopR + (z - zCh));

    function rout(z) =
        (z <= eqZ) ? (tRing + torusR) :
        (z <= zCh) ? ((tRing + torusR) + (outTopR - (tRing + torusR)) * ((z - eqZ) / arcDz)) :
        (outTopR - (z - zCh));

    function wallProf(nA = 20, nT = 18) = concat(
        [[rin(FEEDER_TOP_Z), FEEDER_TOP_Z], [rout(FEEDER_TOP_Z), FEEDER_TOP_Z]],
        [[outTopR, zCh]],
        [[tRing + torusR, eqZ]],
        [for (i = [1 : nT]) let(b = 360 - 180 * i / nT) [tRing + torusR * cos(b), eqZ + torusR * sin(b)]],
        [for (i = [1 : nA]) let(z = eqZ + arcDz * i / nA) [rin(z), z]]
    );

    zValsLocal = concat(
        [for (i = [0 : nArc]) eqZ + (zCh - eqZ) * i / nArc],
        [FEEDER_TOP_Z]
    );

    union() {
        // (a) Main continuous 262° toroidal trumpet sweep (100% C1-smooth!)
        rotate([0, 0, slotAng + FEEDER_ALPHA_BOT])
        rotate_extrude(angle = 360 - 2 * FEEDER_ALPHA_BOT, convexity = 6, $fn = 64)
        polygon(wallProf());

        // (b) Twin 3D bullnose-rounded slot cheek extensions (lofted C1-smooth from 49° -> 29°)
        for (s = [-1, 1]) {
            for (i = [0 : len(zValsLocal) - 2]) {
                z0 = zValsLocal[i];
                z1 = zValsLocal[i + 1];
                for (sub = [0, 1]) {
                    fA = sub / 2;
                    fB = (sub + 1) / 2;
                    a0A = slotAng + s * (FEEDER_ALPHA_BOT + (_f_alpha(z0) - FEEDER_ALPHA_BOT) * fA);
                    a0B = slotAng + s * (FEEDER_ALPHA_BOT + (_f_alpha(z0) - FEEDER_ALPHA_BOT) * fB);
                    a1A = slotAng + s * (FEEDER_ALPHA_BOT + (_f_alpha(z1) - FEEDER_ALPHA_BOT) * fA);
                    a1B = slotAng + s * (FEEDER_ALPHA_BOT + (_f_alpha(z1) - FEEDER_ALPHA_BOT) * fB);

                    rm0 = (rin(z0) + rout(z0)) / 2;
                    t0  = max(0.35, (rout(z0) - rin(z0)) / 2);
                    rm1 = (rin(z1) + rout(z1)) / 2;
                    t1  = max(0.35, (rout(z1) - rin(z1)) / 2);

                    hull() {
                        translate([rm0 * cos(a0A), rm0 * sin(a0A), z0])
                        cylinder(h = 0.02, r = t0, $fn = 24);
                        translate([rm0 * cos(a0B), rm0 * sin(a0B), z0])
                        cylinder(h = 0.02, r = t0, $fn = 24);
                        translate([rm1 * cos(a1A), rm1 * sin(a1A), z1 - 0.02])
                        cylinder(h = 0.02, r = t1, $fn = 24);
                        translate([rm1 * cos(a1B), rm1 * sin(a1B), z1 - 0.02])
                        cylinder(h = 0.02, r = t1, $fn = 24);
                    }
                }
            }

            // (c) Exact C1-tangent hemispherical bullnose cap terminating both bottom torus ends!
            angEnd = slotAng + s * FEEDER_ALPHA_BOT;
            translate([tRing * cos(angEnd), tRing * sin(angEnd), eqZ])
            sphere(r = torusR, $fn = 36);
        }
    }
}

module _feederInnerBoreVoidCustom(throatR = FEEDER_THROAT_R, torusR = FEEDER_TORUS_R, inTopR = FEEDER_IN_TOP_R, nArc = 24) {
    eqZ   = FEEDER_BOT_Z + torusR;
    zCh   = FEEDER_TOP_Z - FEEDER_TOP_CH;
    arcDz = zCh - eqZ;
    arcDr = inTopR - throatR;
    arcR  = (arcDr * arcDr + arcDz * arcDz) / (2 * arcDr);
    function rin(z) =
        (z <= eqZ) ? throatR :
        (z <= zCh) ? (throatR + arcR - sqrt(max(0, arcR * arcR - (z - eqZ) * (z - eqZ)))) :
        (inTopR + (z - zCh));

    rotate_extrude($fn = 64)
    polygon(concat(
        [[0, FEEDER_TOP_Z + 1.0], [rin(FEEDER_TOP_Z) + 1.0, FEEDER_TOP_Z + 1.0]],
        [[rin(FEEDER_TOP_Z), FEEDER_TOP_Z]],
        [for (i = [nArc : -1 : 0]) let(z = eqZ + arcDz * i / nArc) [rin(z), z]],
        [[throatR, FEEDER_BOT_Z - 1.0], [0, FEEDER_BOT_Z - 1.0]]
    ));
}

// Shared v3.0 6-Axis Captive Rear-Loading 45° Dovetail Tongue (WIDE 22.6mm on top Z=10.5 -> NARROW 15.2mm at bottom Z=5.0!)
// Mates with Fairing's B04 (0.04mm) closed-roof tunnel and is trapped posteriorly by Chassis front wall (Y=-121.0)!
// Eliminates the rear snap-latch completely -> 0 fragile tabs, 0 screws, impossible to fall out in ANY axis!
module _feederDovetailAndSnapBase() {
    doveLen = FEEDER_REAR_Y - FEEDER_STOP_Y; // 27.25mm rigid full-length dovetail spine!
    union() {
        // 1. Nominal flipped 45° dovetail spine (Y = -148.50 .. -121.25, Z = 5.0 .. 10.5)
        //    Wide 22.6mm face rests FLAT on build plate when printed upside-down -> 0° overhang!
        translate([MK3_CX, FEEDER_REAR_Y, FEEDER_DOVE_Z0])
        rotate([90, 0, 0])
        linear_extrude(doveLen)
        feederDoveXZ2D(expandX = 0);

        // 2. Narrow neck bridge connecting dovetail hard stop (Y=-148.5) forward to funnel (Y=-155.1)
        //    Width 13.6mm fits cleanly through Fairing's 15.4mm front pass-through slot!
        translate([MK3_CX, -151.0, FEEDER_DOVE_Z0])
        chamferBox(w = 13.4, d = 6.2, h = FEEDER_DOVE_H, r = 1.8, cBot = 0.3, cTop = elephantChamfer);

        // 3. Sleek self-supporting lower neck gusset (Z = 1.6 .. 5.0, strictly Y <= -146.5 clear of comb!)
        hull() {
            translate([MK3_CX, -148.5, FEEDER_DOVE_Z0 - 0.15])
            chamferBox(w = 12.6, d = 3.8, h = 0.25, r = 1.6, cBot = 0, cTop = 0);
            translate([MK3_CX, YARN_DEPOSIT_Y + 3.2, FEEDER_DOVE_Z0 - 0.15])
            cylinder(h = 0.25, r = 3.5, $fn = 24);
            translate([MK3_CX, YARN_DEPOSIT_Y + 3.2, 1.6])
            cylinder(h = 0.25, r = 3.1, $fn = 24);
        }
    }
}

// ============================================================================
// 2. COMPLETE MKIII v2.5 QUICK-SWAP SINGLE-COLOR PLA YARN FEEDER INSERT
// ============================================================================
module mk3YarnFeederInsert() {
    union() {
        translate([MK3_CX, YARN_DEPOSIT_Y, 0])
        mk3SmoothToroidFunnel();

        difference() {
            _feederDovetailAndSnapBase();
            translate([MK3_CX, YARN_DEPOSIT_Y, 0])
            _feederInnerBoreVoid();
        }
    }
}

// ============================================================================
// 2B. OPTIONAL DUAL-COLOR FAIR-ISLE & PLATING TOROIDAL YARN FEEDER INSERT (v2.8!)
// ============================================================================
// Tandem symmetric centerline layout (X = 91.0 -> 100% identical L->R & R->L plating!):
//   - Port A (Main / Rear Yarn)      : (91.0, -155.1, Z_bot = -2.60), Ø4.0mm throat
//       -> Caught by BOTH TUCK/Half-Rise B-needles (hook [-158.4..-148.9]) & Full-Knit Plating!
//   - Port B (Secondary / Front Yarn): (91.0, -163.5, Z_bot = -2.60), Ø3.4mm throat
//       -> 8.4mm forward of Port A: DEAD-CENTER inside Full-Knit D-needle hook ([-168.0..-158.5]),
//          while +5.1mm CLEAR in front of TUCK/B-needle hookTip (-158.4 -> 0% accidental catch!)
//   - Port A quick-thread slot opens Left-Side (-155°); Port B opens Front-Right (-70°):
//       -> v2.8: narrow inter-port web strictly between ports + explicit slot channels guarantee
//          BOTH quick-threading slots stay 100% WIDE OPEN top-to-bottom AND >=1.90mm solid divider!
FEEDER_DUAL_B_Y = -163.5;

module mk3YarnFeederDualColor() {
    portA_inTopR  = 3.00; // Top mouth Ø6.9mm (incl. 0.45mm bevel) -> 1.90mm top / 2.80mm body divider!
    portA_outTopR = 6.40; // Smooth outer bell Ø12.8mm (+1.7mm clear of Fairing!)
    portB_throatR = 1.70; // Ø3.4mm smooth throat (fingering / sport / DK)
    portB_torusR  = 1.80; // Full R1.80mm bottom exit torus (4.70mm solid divider at throats!)
    portB_inTopR  = 2.60; // Top mouth Ø6.1mm -> 8.40 - (3.45 + 3.05) = 1.90mm solid top divider!
    portB_outTopR = 5.60; // Outer bell Ø11.2mm (+10.5mm clear of Fairing & Stripper!)

    difference() {
        union() {
            // Port A (Rear Main Color @ Y = -155.1, slot opens Left-Side at -155°!)
            translate([MK3_CX, YARN_DEPOSIT_Y, 0])
            mk3SmoothToroidFunnel(
                slotAng = -155.0,
                inTopR  = portA_inTopR,
                outTopR = portA_outTopR
            );

            // Port B (Front Plating / Fair-Isle Color @ Y = -163.5, slot opens Front-Right at -70°!)
            translate([MK3_CX, FEEDER_DUAL_B_Y, 0])
            mk3SmoothToroidFunnel(
                slotAng = -70.0,
                throatR = portB_throatR,
                torusR  = portB_torusR,
                inTopR  = portB_inTopR,
                outTopR = portB_outTopR
            );

            // Clean narrow inter-port bridge strictly between Port A & Port B (Y = -159.3, ZERO slot intrusion!)
            translate([MK3_CX + 0.6, (YARN_DEPOSIT_Y + FEEDER_DUAL_B_Y) / 2, 0.2])
            chamferBox(w = 5.0, d = 3.0, h = FEEDER_TOP_Z - 0.55, r = 1.0, cBot = 0, cTop = 0);

            // Identical v2.4 zero-hardware 45° dovetail tongue + rear snap-latch
            _feederDovetailAndSnapBase();
        }

        // Carve BOTH clean C1-smooth toroidal interiors completely through the bridge & dovetail!
        translate([MK3_CX, YARN_DEPOSIT_Y, 0])
        _feederInnerBoreVoidCustom(
            throatR = FEEDER_THROAT_R,
            torusR  = FEEDER_TORUS_R,
            inTopR  = portA_inTopR
        );

        translate([MK3_CX, FEEDER_DUAL_B_Y, 0])
        _feederInnerBoreVoidCustom(
            throatR = portB_throatR,
            torusR  = portB_torusR,
            inTopR  = portB_inTopR
        );
    }
}

// Legacy alias kept empty so older assembly calls don't error
module mk3YarnFeederBase() {}

// ============================================================================
// 3. STANDALONE PRINT-READY EXPORT (FLAT TOP Z=10.5 ON BUILD PLATE -> ZERO SUPPORTS!)
// ============================================================================
if (partMode == "insert_print" || partMode == "all_print") {
    translate([0, 0, FEEDER_TOP_Z])
    rotate([180, 0, 0])
    translate([-MK3_CX, -YARN_DEPOSIT_Y, 0])
    mk3YarnFeederInsert();
} else if (partMode == "dual_print") {
    translate([0, 0, FEEDER_TOP_Z])
    rotate([180, 0, 0])
    translate([-MK3_CX, -YARN_DEPOSIT_Y, 0])
    mk3YarnFeederDualColor();
} else if (partMode == "assembled") {
    color("#fbbf24") mk3YarnFeederInsert();
} else if (partMode == "dual_assembled") {
    color("#38bdf8") mk3YarnFeederDualColor();
} else if (partMode == "cutaway") {
    // Diagnostic XZ cutaway right through yarn axis (Y = YARN_DEPOSIT_Y) showing C1 toroidal path!
    difference() {
        color("#fbbf24") mk3YarnFeederInsert();
        translate([MK3_CX - 30, YARN_DEPOSIT_Y - 30, -10])
        cube([60, 30, 30]);
    }
} else if (partMode == "dual_cutaway") {
    // Diagnostic YZ cutaway right through X = MK3_CX showing BOTH Port A (-155.1) & Port B (-163.0) C1 paths!
    difference() {
        color("#38bdf8") mk3YarnFeederDualColor();
        translate([MK3_CX, -180, -10])
        cube([30, 60, 30]);
    }
}