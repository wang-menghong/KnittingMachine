/*
 * MkIII Modular Flatbed Knitting Machine — Central Parameters
 *
 * Conventions:
 *   - `SCREAMING_SNAKE_CASE`: Architectural constants calibrated to Brother
 *     KR830/KR838/KR850 needles and 100% backwards-compatible with existing
 *     printed Scarlet 4.5mm standard-gauge needlebeds (`needlebed_std.stl`).
 *     Do NOT change unless redesigning the entire needlebed & cam geometry.
 *   - `camelCase`: User-tunable configuration, tolerances, and module options.
 */

$fn = 50;

// ============================================================================
// 1. GAUGE & BED CONFIGURATION
// ============================================================================
STANDARD_GAUGE = 4.5;
MID_GAUGE      = 6.5;
BULKY_GAUGE    = 9.0;

gauge      = STANDARD_GAUGE; // Confirmed default: 4.5mm standard gauge
numNeedles = 20;             // 20 needles -> 90.0mm bed width (easy 20-needle counting; 4 old + 6 new = 200 needles!)

// ============================================================================
// 2. GRANULAR 3D-PRINTING (PLA) TOLERANCES & DFM SETTINGS
// ============================================================================
// v3.0 Bambu Lab P1S / A1 Mini physically calibrated per-side clearances:
tolFairing      = 0.00; // A00: Split-collar XY-flex Fairing <-> Chassis dovetail (zero-wobble C-clamp!)
tolLinear       = 0.02; // C02: Precision linear Stitch Cam Y-slots & high-res Dial spiral groove
tolFeeder       = 0.04; // B04: 6-axis captive rear-loading 45-deg Yarn Feeder dovetail
tolCart         = 0.06; // D1 : Side-printed XY-fiber Quick-Swap K/T/S Cartridge stem & collar
tolMagnet       = 0.06; // M06: True vertical XY-dovetail Magnet Shuttle (inverted-safe + easy swap!)

tolerance       = 0.20; // Legacy alias kept for compatibility with existing modules
tolSnug         = 0.06; // General snug fit (updated from 0.10)
tolPrecise      = 0.04; // General precision slide (updated from 0.14)
tolTight        = 0.15; // Captive hex nut traps, press-fits (kept unchanged — verified ideal!)
tolSlide        = 0.25; // Bowtie keys, rear dock shoes, loose sliding clearances
tolLoose        = 0.35; // Free-running clearances, carriage rail clearance (PTFE tape relief kept!)
elephantChamfer = 0.40; // 45-deg bottom chamfer to eliminate first-layer elephant's foot
layerHeight     = 0.20; // Used for 1-layer sacrificial bridge membranes in counterbores

// ============================================================================
// 3. UNIFIED METRIC HARDWARE (DIN 912 SHCS + DIN 934 HEX NUTS, US-AVAILABLE)
// ============================================================================
// Nut retention style for newly printed MkIII parts:
//   "hex"     -> DIN 934 M3 hex nut captive traps (confirmed default, zero special tools)
//   "heatset" -> M3 brass heat-set inserts (optional toggle)
nutStyle = "hex";

// --- M3 Standard Metric (replaces all #4-40 and #6-32 imperial screws) ---
M3_DIAM         = 3.0;
M3_CLEAR        = 3.40; // Free-fit through-hole (printed)
M3_TAP          = 2.75; // Self-tapping hole in PLA (matches legacy 2.79mm bed holes!)
M3_HEAD_DIAM    = 5.5 + 0.6; // DIN 912 SHCS head (5.5mm nominal + 0.6mm print clearance)
M3_HEAD_H       = 3.0 + 0.2; // DIN 912 SHCS head height
M3_NUT_AF       = 5.5 + 0.25; // DIN 934 M3 hex nut across flats
M3_NUT_H        = 2.4 + 0.30; // DIN 934 M3 hex nut thickness
M3_HEATSET_D    = 4.6;
M3_HEATSET_H    = 5.0;

// --- M4 Metric (used ONLY on legacy carriageRest_nut.scad table clamp interface) ---
M4_CLEAR        = 4.40; // Matches user's carriageRest_nut.scad screwDiam = 4 + 0.4
M4_HEAD_DIAM    = 8.40; // Matches user's carriageRest_nut.scad screwHeadDiam = 8 + 0.4
M4_HEAD_H       = 3.60; // Matches user's carriageRest_nut.scad screwHeadHeight = 3.2 + 0.4

// --- M8 Standard Metric (replaces 5/16" eyebolt & imperial HexNut.svg on table clamp) ---
M8_DIAM         = 8.0;
M8_CLEAR        = 8.5;
M8_HEAD_AF      = 13.0 + 0.35; // DIN 933 M8 hex bolt head across flats
M8_HEAD_H       = 5.3 + 0.3;
M8_NUT_AF       = 13.0 + 0.35; // DIN 934 M8 hex nut across flats
M8_NUT_H        = 6.5 + 0.35;

// --- Legacy parameter aliases (mapped safely to metric so older assemblies don't break) ---
screwDiam         = M3_CLEAR;
screwHeight       = 18;
screwHeadDiam     = M3_HEAD_DIAM;
screwHeadHeight   = M3_HEAD_H;
nutWidth          = M3_NUT_AF;
screwDiamSm       = M3_TAP;
screwHeightSm     = 16;
screwHeadDiamSm   = M3_HEAD_DIAM;
screwHeadHeightSm = M3_HEAD_H;
nutHeight         = M3_NUT_H;

// ============================================================================
// 4. BROTHER KR830/KR838/KR850 NEEDLE CONSTANTS (DO NOT CHANGE)
// ============================================================================
BUTT_HEIGHT       = 15.0;
NEEDLE_WIDTH      = 1.25;
NEEDLE_LEG_HEIGHT = 1.85;
HOOK_DIAM         = 3.5;

// ============================================================================
// 5. NEEDLEBED GEOMETRIC CONSTANTS (LOCKED TO USER'S PRINTED 20N / 22mm BEDS!)
// ============================================================================
BACK_COVER       = 45;
OOW_TRACK        = 8;
B_TRACK          = 42;
C_TRACK          = 0;
WORKING_TRACK    = B_TRACK + C_TRACK;
HOLD_TRACK       = 8;
SPONGE_BAR       = 12;
COMB             = 29;
NEEDLE_EXTENSION = 34.5;

NEEDLE_BED_DEPTH   = BACK_COVER + OOW_TRACK + WORKING_TRACK + HOLD_TRACK + SPONGE_BAR + COMB; // 144.0mm
NEEDLE_BED_HEIGHT  = 22.0; // Matched 1:1 to user's already-printed 20N beds & carriageRests (22.0mm)
NEEDLE_SLOT_HEIGHT = 7.50; // Matched 1:1 to user's printed U-bottom slots (7.30 + 0.20 = 7.50mm)
BACK_COVER_RECESS  = 4.60; // Matched 1:1 to user's printed beds (3.60 + 1.00 = 4.60mm)
LEGACY_CONN_TOP    = 11.70; // Exact legacy T-connector height on user's printed 22mm beds (22 - 7.3 - 3 = 11.70mm)

needleBedHeight    = NEEDLE_BED_HEIGHT;
needleSlotHeight   = NEEDLE_SLOT_HEIGHT;
needleSlotWidth    = NEEDLE_WIDTH + 0.25; // 1.50mm
combWidth          = gauge * 2 / 3;       // 3.00mm on 4.5mm gauge
spongeThickness    = 2.5;
spongeBarThickness = needleSlotHeight - NEEDLE_LEG_HEIGHT - spongeThickness;
YARN_DEPOSIT_Y     = -155.1;
YARN_DEPOSIT_Z     = -needleSlotHeight + HOOK_DIAM; // -4.00mm (auto-tracks 7.50mm slot depth!)

screwPlacement     = 3;    // Screw column index (X = 11.25mm & 74.25mm on 20-needle 4.5mm bed)
connectorOffset    = 20.0; // Y offset from rear/front edges (-20mm and -124mm)

// ============================================================================
// 6. CONNECTOR & BACKWARDS COMPATIBILITY OPTIONS
// ============================================================================
// Modes: "bowtie" (MkIII heavy-duty removable H-key), "legacy_female", "legacy_male",
//        "legacy_male_reinforced", "none"
leftConnector  = "bowtie";
rightConnector = "bowtie";

// Bowtie / H-Key dimensions (flat-printed in XY for continuous tension fibers)
BOWTIE_HEIGHT      = 7.5;  // Z height from -22mm up to -14.5mm -> leaves 7.00mm solid beam below needle slots!
BOWTIE_HALF_LEN    = 9.5;  // Penetration into each bed (clears 13.5mm screw column by 4mm)
BOWTIE_NECK_W      = 6.5;  // Thick neck across seam (vs. original 2.4mm -> 2.7x wider!)
BOWTIE_HEAD_W      = 12.5; // Flared dovetail end width
BOWTIE_FILLET_R    = 1.8;  // Corner & neck fillet radius to eliminate stress risers

// ============================================================================
// 7. REAR MODULAR ACCESSORY DOCK (Y >= +3.5mm, CLEARS CARRIAGE AT Y <= 0)
// ============================================================================
REAR_DOCK_GAP      = 3.5;  // Clearance behind Y=0 carriage sweep plane
REAR_DOCK_DEPTH    = 8.0;  // Rail depth from Y=+3.5 to Y=+11.5
REAR_DOCK_TOP_Z    = 8.0;  // Matches backRail top Z=+8.0
REAR_DOCK_BOT_Z    = -(BACK_COVER_RECESS - 0.15); // Coplanar with backCover underside (-4.45mm) -> 100% flat print!
REAR_DOCK_BEVEL    = 3.5;  // 45-degree dual opposing dovetail bevel (zero supports!)

// ============================================================================
// 8. CARRIAGE & RAIL DIMENSIONS
// ============================================================================
camHeight       = BUTT_HEIGHT; // 15mm
camPlateHeight  = 4;           // Legacy MkII reference (MkIII uses reinforced chassis)
CAM_PLATE_WIDTH = 91 * 2;      // 182mm
CAM_PLATE_DEPTH = NEEDLE_BED_DEPTH - COMB + 6; // 121mm

railDepth = 8;
railHeight = 8;
xOffset = 16.5;

// ============================================================================
// 9. DIGITEN 5-DIGIT MAGNETIC ROW COUNTER DIMENSIONS (FROM USER PHOTO)
// ============================================================================
COUNTER_BEZEL_W    = 64.0; // Outer bezel width
COUNTER_BEZEL_H    = 38.0; // Outer bezel height
COUNTER_CUTOUT_W   = 61.0; // Snap-in panel cutout width (add +0.4mm print clearance)
COUNTER_CUTOUT_H   = 36.0; // Snap-in panel cutout height (add +0.4mm print clearance)
COUNTER_BODY_D     = 38.0; // Total front-to-back depth
COUNTER_SENSOR_D   = 12.0; // M12 proximity switch cylinder OD
COUNTER_SENSOR_L   = 57.0; // Proximity switch length
COUNTER_MAGNET_D   = 12.0; // Included neodymium magnet OD
COUNTER_MAGNET_H   = 3.5;  // Magnet pocket depth

// ============================================================================
// 10. TABLE CLAMP PARAMETERS (M8 METRIC, SIDE-PRINTED SUPPORT-FREE)
// ============================================================================
clampWidth          = 46.0;
clampDepth          = 90.0; // Rearward extent under carriage rest
clampThickness      = 8.0;  // Thickened from 6mm to 8mm for PLA rigidity
clampHollow         = 65.0; // Max table thickness for MkIII dovetail rest (adjust up to 85mm)
LEGACY_CLAMP_HOLLOW = 85.0; // Preserved 85mm opening matching user's printed carriageRest_nut.scad
