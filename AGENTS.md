# AGENTS.md — MkIII Modular 3D-Printable Flatbed Knitting Machine

> **Handoff & Engineering Guide for Local AI Agents and Maintainers**
> **Current Version**: `v3.1.0-beta` (GitHub tag `v3.1.0-beta` on `main`)
> **Upstream Attribution**: Parametric OpenSCAD overhaul of [Scarlett Sparks's KnittingMachine](https://github.com/ScarlettSparks/KnittingMachine) (`docs/README_ScarlettSparks_Original.md`), designed via AI + human maker (`@wang-menghong`) audit and physical test-print iterations.

---

## 1. Project Context & User Hardware Constraints (READ FIRST!)

Before changing any CAD parameter or geometry, respect these **hard user constraints**:

1. **Target Printers & Material**:
   - **Printers**: **Bambu Lab P1S** (`256 × 256 mm` bed) and **Bambu Lab A1 Mini** (`180 × 180 mm` bed). Test kits and small plates should fit A1 Mini (`<= 175 × 175 mm`) whenever possible.
   - **Material**: **PLA / PLA+** (`0.4 mm` nozzle, `0.20 mm` layer height; `0.16 mm` optional for yarn feeders & small teeth).
   - **Zero Supports**: **100% of all 65 active STLs MUST print with ZERO supports** (flat/side-lying/upside-down orientations, `<= 45°` overhangs, `0.20 mm` single-layer sacrificial bridges in counterbores).
2. **Existing Printed Legacy Hardware (DO NOT BREAK BACKWARDS COMPATIBILITY!)**:
   - The user has ALREADY printed **4× 20-needle beds**, **back covers**, **sponge bars**, and **legacy carriage rests (`carriageRest_nut.scad`)** using their custom parameters, and will print 6× new MkIII beds to reach a **200-needle (`4 old + 6 new`)** machine.
   - Locked constants in [`SCAD/modules/params.scad`](SCAD/modules/params.scad):
     - `gauge = 4.5` mm (Brother KR830 / KR838 / KR850 standard gauge)
     - `numNeedles = 20` (`90.0 mm` bed width per block)
     - `NEEDLE_BED_HEIGHT = 22.0` mm, `NEEDLE_BED_DEPTH = 144.0` mm
     - `NEEDLE_SLOT_HEIGHT = 7.50` mm (semicircular U-bottom cradle slots)
     - `BACK_COVER_RECESS = 4.60` mm, `LEGACY_CONN_TOP = 11.70` mm
     - `YARN_DEPOSIT_Y = -155.1`, `YARN_DEPOSIT_Z = -needleSlotHeight + HOOK_DIAM = -4.00` mm
     - Legacy carriage rest table clamp pocket: `50 × 119 × 6 mm`, `4× M4` bolts, `LEGACY_CLAMP_HOLLOW = 85.0` mm (`tableClamp_m8_for_legacy_rest.stl`).
3. **Hardware Standard (US-Available Metric)**:
   - Unified **DIN 912 M3 SHCS** + **captive DIN 934 M3 hex nuts** (`nutStyle = "hex"`, `M3_NUT_AF = 5.75 mm`, **zero heat-set inserts** by default).
   - **M8** hex bolts + DIN 934 M8 nuts for table clamps.
   - **M4** is used **ONLY** on `tableClamp_m8_for_legacy_rest.stl` to match the user's already-printed `carriageRest_nut.scad`.
   - **Guide rail slick tape**: **KEEP** `MK3_PTFE_RECESS = 0.25` mm in carriage rail channels (user lines them with `1/4"` PTFE/UHMW or Scotch electrical tape).
4. **User Communication & Preview Preferences**:
   - Respond concisely in **Chinese** (unless asked otherwise).
   - **NEVER rely on WebGL for 3D previews**: the user frequently inspects previews on mobile where WebGL is unavailable. Always generate **self-contained pure-Canvas-2D interactive 3D HTML previews** (`docs/previews/*.html`) whenever 3D models change.
   - **README BOMs**: Keep ALL BOMs in `README.md` (both CN & EN sections) strictly formatted as **Markdown tables**.

---

## 2. Coordinate Frame & Brother KR830 Needle Kinematics

All OpenSCAD modules share one master coordinate system (`SCAD/modules/params.scad`, `SCAD/modules/camCurves.scad`):

- **Needlebed Frame**:
  - `X`: along the bed (`0 .. 90 mm` per 20-needle bed; Carriage spans `X ∈ [0, 182]`, center `MK3_CX = 91.0 mm`).
  - `Y`: `Y = 0` is the **rear edge of the needlebed**; **`-Y` points forward** toward the front comb (`Y = -144.0`). Rear accessories live at `Y >= +3.5 mm` (`>= 3.5 mm` clear behind carriage sweep plane).
  - `Z`: `Z = 0` is the **top surface of the needlebed**. Needlebed body extends downward (`Z ∈ [-22, 0]`). Guide rails rise `Z ∈ [0, +8]`.
- **Carriage Z-Stack (`SCAD/modules/camCurves.scad`)**:
  - Active cam engagement zone: `Z ∈ [2.2, 15.0]` (`MK3_CAM_H = 12.8 mm`, clears needlebed by `2.2 mm`).
  - Monolithic stiffened chassis deck: `Z ∈ [15.0, 23.0]` (`MK3_DECK_H = 8.0 mm`).
  - Recessed Tension Yoke pocket: `Z ∈ [19.6, 23.2]`.
  - Front & Rear guide rail centers: `Y = -22.5 mm` (rear), `Y = -109.0 mm` (front).
- **Brother KR830 / KR838 / KR850 Needle Constants**:
  - Butt size: `1.25 mm (X) × 3.85..4.30 mm (Y)`, height `Z <= 9.5 mm` (keep ALL snap-arm relief cuts at `rootZ >= 11.5 mm` so they NEVER touch needle butts!).
  - Nominal butt-center tracks: **`A = -49.0`** (OOW), **`B = -59.5`** (Working/Slip), **`D = -79.5`** (Selected), **`E = -99.5`** (Hold).
  - Relative to butt center `Y_butt`: **Hook tip** = `Y_butt - 78.6 mm`; **Open latch tip** = `Y_butt - 59.6 mm`.
  - Key yarn/loop planes: **Old loop / Knock-over edge** = `-144.8 mm`; **Single Feeder yarn deposit** = `-154.7..-155.1 mm`; **Dual-Color Feeder Port A/B** = `-155.1 / -163.5 mm`.

---

## 3. Physically Calibrated Tolerance System (Bambu Lab P1S / A1 Mini)

All tolerances in [`SCAD/modules/params.scad`](SCAD/modules/params.scad) were calibrated via two rounds of physical print gauges (`STL/test_kits/mk3_v30_tolerance_calibration_plate.stl`):

| Variable | Value (mm/side) | Calibration Group | Application |
| :--- | :---: | :---: | :--- |
| `tolFairing` | `0.00` | **A00** | Zero-wobble Double-Female Bowtie Handle-Pin / Fairing lock |
| `tolLinear` | `0.02` | **C02** | Stitch Cam Y-slots (`7.04 mm` for `Ø7.00` boss) & Dial spiral groove |
| `tolFeeder` | `0.04` | **B04** | 6-axis captive wide-top 45° Yarn Feeder dovetail (`W_top=22.6`, `W_bot=15.2`) |
| `tolCart` | `0.06` | **D1** | Side-printed XY-fiber `Plug T` & `Plug S` quick-swap D1 stems & collars |
| `tolMagnet` | `0.06` | **M06** | Vertical XY-dovetail DIGITEN Magnet Shuttle (inverted-safe + easy swap) |
| `tolTight` | `0.15` | Nuts | Captive DIN 934 M3 hex nut traps (verified ideal on physical prints!) |
| `tolSlide` | `0.25` | Bed/Dock | Needlebed Bowtie H-keys, rear dock shoes, loose slides |
| `tolLoose` | `0.35` | Rails | Carriage guide-rail channels (`+ 0.25 mm` `MK3_PTFE_RECESS` for slick tape) |

---

## 4. Architecture & Complete File Map (65 Active STLs in 6 Folders)

### 4.1 Core OpenSCAD Modules (`SCAD/modules/`)
- `params.scad`: Master dimensions, tolerances, M3/M4/M8 hardware, locked 20N/22mm legacy bed constants.
- `camCurves.scad`: Pure-math MkIII v3.1 cam profiles (`rearGuardProfile2D`, `frontGuardContinuous2D`, `stitchCamProfile2D`, `raisingUpperProfile2D`, `raisingLowerProfile2D`), Double-Female Bowtie (`fairingBowtie2D`, concave-preserving two-half `fairingBowtieBevel`), `magnetDove2D`, `feederDoveXZ2D`, Dial/Yoke kinematics.
- `hardware.scad`: Metric DIN 912/934 pockets, `m3RetentionPocket`, `0.2 mm` sacrificial bridges, teardrop bores.
- `connector.scad`, `needlebedScrews.scad`, `carriageScrews.scad`, `rearDock.scad`, `roundedRail.scad`, `utils.scad` (`chamferExtrude`, `chamferBox`).

### 4.2 Subsystems & Production STL Map (`STL/`)

| Folder | Version | Count | Primary SCAD Sources | Current Design Highlights & Critical Gotchas |
| :--- | :---: | :---: | :--- | :--- |
| `STL/needle_bed/` | `v1.3` | 19 | `needlebed.scad`, `connectorKey.scad`, `backCover.scad`, `spongeBar.scad`, `carriageRest.scad`, `clampHead.scad` | 20N/`22 mm` U-bottom slots, anti-snag `R0.75` comb, symmetric Bowtie H-keys + Hybrid keys, `tableClamp_m8_for_legacy_rest.stl` (`4×M4` + `85 mm` jaw). |
| `STL/mk3_carriage/` | **`v3.1`** | 17 | `carriageChassis.scad`, `carriageCams.scad`, `tensionDial.scad`, `yarnCarrierCover.scad`, `yarnFeeder.scad`, `stripperPlate.scad` | Monolithic `182×121 mm` Chassis (integrated Rear + Continuous Front Guard & N-Hold); seamless `Plug T` (`R1.0` wingtips tucked inside `-53.3` rearGuard recess) & `Plug S` (`R2.4` apex, `+13.57 mm` open B-track); Double-Female Bowtie Fairing locked by Front Split Handle-Pins (or Rear Arch Handle + Flush Caps); 3-pt XY Dial detent + exposed rail-ceiling M3 nut trap; `B04` 6-axis captive Single/Dual Feeders; `M06` Magnet Shuttle + optional carbon-steel M3 keeper bore `(148, -9.2)`. Moving cam parts cut `14 -> 4`, carriage bolts `25 -> 11–13`. |
| `STL/pattern_runner/` | **`v4.0`** | 8 | `patternRunner.scad` | Split 3-layer zero-support 4N/6N/8N mechanical pattern copier; `19 mm` open-tunnel ergonomic bridge handle (`mk3_patternrunner_grip_cover_dual.stl`, dual spring/rubber-band); swappable flat `~6 g` cam bars; optional E-Booster. |
| `STL/flex_pusher/` | `v3.4` | 5 | `adjustablePusher.scad` | 100% 3D-printed (0 hardware) 8N & 16N C-snap programmable needle comb + pinch-snap depth stop. |
| `STL/accessories/` | `v4.1` *(held @ beta.3)* | 10 | `rearAccessoryShoe.scad`, `rearYarnMast.scad`, `rearRowCounter.scad`, `rearStorageBox.scad`, `castOnTools.scad` | 54 mm quick-clamp dock shoe, Dual Yarn Mast (`5/16"`/`1/4"` dowel), DIGITEN 5-digit counter mount (`61.4×36.4 mm`, `M12` Hall sensor coaxial at `Z=+15`), storage box, end stops, claw weight hangers. *(Cast-on comb was intentionally shelved — too fragile in PLA.)* |
| `STL/test_kits/` | `v3.1` | 6 | `calibrationKit.scad`, `carriageTestKit.scad`, `phase3TestKit.scad` | All test/calibration plates consolidated here: `calibrationKit.stl`, `mk3_test_carriage_all_in_one.stl` (v3.1 9-part A1-Mini plate `168.7×171.8×34.3 mm`), `mk3_v30_tolerance_calibration_plate.stl`, `mk3_test_patternrunner_4n_open.stl`, `mk3_test_pr_return_bridge.stl`, `mk3_test_flexpusher_3n_kit.stl`. |

### 4.3 Critical Geometry Gotchas (Learned the Hard Way — Do NOT Regress!)
1. **Never use single `hull()` on concave Bowtie shapes**: `hull()` fills the narrow waist of `fairingBowtie2D` into a rectangle, causing `10–24 mm³` overlap! Always use two-half convex `fairingBowtieBevel(z0, z1, e0, e1)`.
2. **Never let `offset(delta = -r)` erode thin cam wings**: `frontGuardContinuous2D(r = 0.6)` requires outer Fixed-N-Hold wings `>= 2.2 mm` thick (`> 2*r`) so `X = 8.5..173.5` survives intact.
3. **Never round `Plug T`'s acute rear tip inside the active needle track**: On Dial 1 (`dy = 0`), a butt rides flush with `rearGuard` (`Y = -55.3`). `Plug T`'s `R1.0` rounded tips (`Y = -53.6`) are tucked cleanly into `rearGuard`'s shallow `-53.3` recess (`+0.30 mm` clearance, `0.000 mm³` overlap) so needles ONLY contact the `40.0°` linear ramp.
4. **Keep `Plug T` & `Plug S` rear flat coplanar with their D1 stem datum (`PLUG_T_PRINT_DATUM_Y = CART_T_REAR_Y - tolCart`)**: Both plugs print side-lying with `-Y` pointing up so their flexing snap-arms have 100% continuous XY fibers and dead-flat `Z0 = 0.00` bed adhesion.
5. **Keep `rootZ = 11.5 mm` on D1 plug relief slots**: Brother KR830 needle butts reach `Z <= 9.5 mm`; `rootZ = 11.5 mm` guarantees `+2.0 mm` vertical clearance above butts.
6. **Exposed Rail-Ceiling Nut Traps**: Both the Tension Dial pivot `[91.0, -24.0]` and Front Bowtie lift-lock `[36/146, -109.0]` open directly into the underside rail channel ceilings (`Z = 8.40`), making DIN 934 M3 nut insertion effortless with zero loose nuts.

---

## 5. Build Commands & Mandatory QA Verification Protocol

### 5.1 Rebuilding MkIII v3.1 Carriage STLs from CLI
```bash
# Chassis (monolithic 182x121mm)
openscad --export-format=binstl -D 'partMode="print"' -o STL/mk3_carriage/mk3_carriage_chassis.stl SCAD/parts/carriageChassis.scad

# 4-part Cam & Plug Kit (or individual: stitch_left, stitch_right, plug_T, plug_S)
openscad --export-format=binstl -D 'partMode="all_print"'   -o STL/mk3_carriage/mk3_cam_kit_plate.stl SCAD/parts/carriageCams.scad
openscad --export-format=binstl -D 'partMode="plug_T"'      -o STL/mk3_carriage/mk3_raising_plug_T.stl SCAD/parts/carriageCams.scad
openscad --export-format=binstl -D 'partMode="plug_S"'      -o STL/mk3_carriage/mk3_raising_plug_S.stl SCAD/parts/carriageCams.scad
openscad --export-format=binstl -D 'partMode="stitch_left"' -o STL/mk3_carriage/mk3_cam_stitch_left.stl SCAD/parts/carriageCams.scad
openscad --export-format=binstl -D 'partMode="stitch_right"'-o STL/mk3_carriage/mk3_cam_stitch_right.stl SCAD/parts/carriageCams.scad

# Fairing, Front Handle-Pins, Rear Handle, Flush Bowtie Caps
openscad --export-format=binstl -D 'partMode="fairing"'      -o STL/mk3_carriage/mk3_yarn_carrier_fairing.stl SCAD/parts/yarnCarrierCover.scad
openscad --export-format=binstl -D 'partMode="handle_front"' -o STL/mk3_carriage/mk3_carriage_handle_front_split.stl SCAD/parts/yarnCarrierCover.scad
openscad --export-format=binstl -D 'partMode="handle_rear"'  -o STL/mk3_carriage/mk3_carriage_handle_rear.stl SCAD/parts/yarnCarrierCover.scad
openscad --export-format=binstl -D 'partMode="bowtie_caps"'  -o STL/mk3_carriage/mk3_bowtie_lock_caps.stl SCAD/parts/yarnCarrierCover.scad

# Dial, Yoke, Feeders, Strippers, Magnet Shuttle & A1-Mini 9-Part Test Kit
openscad --export-format=binstl -D 'partMode="dial"'      -o STL/mk3_carriage/mk3_tension_dial.stl SCAD/parts/tensionDial.scad
openscad --export-format=binstl -D 'partMode="yoke"'      -o STL/mk3_carriage/mk3_tension_yoke.stl SCAD/parts/tensionDial.scad
openscad --export-format=binstl -D 'partMode="single"'    -o STL/mk3_carriage/mk3_yarn_feeder_insert.stl SCAD/parts/yarnFeeder.scad
openscad --export-format=binstl -D 'partMode="dual"'      -o STL/mk3_carriage/mk3_yarn_feeder_dual_color.stl SCAD/parts/yarnFeeder.scad
openscad --export-format=binstl -D 'partMode="shuttle"'   -o STL/mk3_carriage/mk3_magnet_shuttle.stl SCAD/parts/carriageChassis.scad
openscad --export-format=binstl -D 'partMode="all_print"' -o STL/test_kits/mk3_test_carriage_all_in_one.stl SCAD/parts/carriageTestKit.scad
```

### 5.2 Mandatory Pre-Commit QA Checklist (Never Skip!)
Whenever ANY `.scad` part is modified:
1. **Mesh Watertight QA**: Every exported `.stl` MUST be manifold (`wt=True`), sit flush at `Z0 = 0.00`, have the exact expected shell count, and fit target printer build volume.
2. **Brother KR830 200/200 Kinematics Sweep** *(mandatory if ANY needle-contacting cam, guard, plug, or feeder changes)*:
   - Export live 2D SVGs from `SCAD/modules/camCurves.scad` (`rearGuardProfile2D`, `frontGuardContinuous2D`, `raisingUpperProfile2D`, `raisingLowerProfile2D`, `stitchCamProfile2D`).
   - Simulate `Dial 1..10 × 5 modes (K_plain, T_tuck, S_slip_B, S_slip_D, E_hold) × L->R & R->L × 3.85/4.30 mm butts`.
   - Require **200/200 PASS**: `0` jams, rolling `1.0 mm` contact slope `<= 46°` (currently `42.4°` max), exact peak clear / tuck / slip / knock-over positions.
3. **Full-Assembly 3D Boolean Interference QA (`0.000 mm³`)**:
   - Export world-space parts at BOTH travel extremes (`Dial 1` and `Dial 10`) and verify every mating pair (`Chassis`, `Fairing`, `Front Handle-Pins`, `Bowtie Caps`, `Rear Handle`, `Plug T`, `Plug S`, `Stitch Cams`, `Yoke`, `Dial`, `Single/Dual Feeders`, `Strippers`, `Magnet Shuttle`, `B-needles`) has `0.000 mm³` intersection volume.
4. **Visual Cutaway & Assembly Inspection**: Render PNGs (assembly + Bowtie cutaway + Dial/Feeder cutaway + underside Knit/Slip) and visually inspect before committing.
5. **Sync Offline Preview & Docs**: Rebuild `docs/previews/phase2_carriage_3d_preview.html` (pure Canvas 2D, no WebGL) and update `README.md` (keeping all BOMs as Markdown tables).

---

## 6. Current Progress & Pending Local Work Queue

### Completed & Released (`v3.1.0-beta`)
- [x] **Phase 1 (`v1.3`)**: 20N/`22 mm` U-bottom needlebed, Bowtie/Hybrid keys, M3 back covers & sponge bars, side-printed M8 table clamps (MkIII & Legacy-Rest `4×M4`/`85 mm` editions).
- [x] **Phase 2 (`v3.1`)**: Monolithic MkIII Carriage, `Plug T`/`Plug S` (`T+S=K`), Double-Female Bowtie Fairing + Handle-Pins / Flush Caps, P1S/A1 Mini calibrated fits (`A00`/`B04`/`C02`/`D1`/`M06`), 3-pt XY Dial detent + rail-ceiling nut traps, `200/200` kinematics & `39/39` boolean QA.
- [x] **Phase 3 (`v4.0` / `v3.4`)**: `PatternRunner v4.0` (`19 mm` bridge handle + 4N/6N/8N swappable cam bars) + `FlexPusher` (0-hardware 8N/16N comb).
- [x] **Phase 4 (`v4.1` @ beta.3)**: Rear 54 mm dock shoe, Dual Yarn Mast, DIGITEN counter bracket, storage box, end stops, claw weight hangers.
- [x] **Repo Hygiene & Docs**: 65 clean STLs in 6 folders (incl. `STL/test_kits/`), bilingual `README.md`, `docs/mk3_carriage_manual.md`, `docs/plan.md`, `docs/previews/*.html`, `docs/stretch_goal_electronic_selection_plan.md`.

### Next Steps (Waiting on User's Physical Print & Knitting Tests!)
1. **Print & Test MkIII v3.1 Carriage** (`STL/test_kits/mk3_test_carriage_all_in_one.stl` first, then full carriage):
   - Verify `Plug T + Plug S` plain-knit transition on real Brother KR830 needles & yarn. *(Fallback planned: if the seam between `T` and `S` ever snags under real yarn tension, add an optional one-piece `Plug K` using the same dual D1 sockets.)*
   - Verify Double-Female Bowtie Handle-Pin friction (`A00 = 0.00 mm`) & optional `2× M3×16` vertical lift-lock; check if `M3×16` carbon-steel Magnet Keeper holds `M06` shuttle cleanly without affecting DIGITEN Hall sensing.
   - Verify `B04` 6-axis captive Yarn Feeder and single/dual-color yarn feeding smoothness.
2. **Rear Accessory Dock Decision (`STL/accessories/`)**:
   - Currently held at `v3.0.0-beta.3`. After the user tests the rear dock coupon, finalize whether rear accessories mount onto the native needlebed dovetail vs. alternative rear dovetail geometry, then regenerate `STL/accessories/` with calibrated tolerances.
3. **PatternRunner v4.0 & FlexPusher Physical Knitting Trial**:
   - Test `PatternRunner v4.0` `19 mm` bridge handle & `4N/6N/8N` needle sweeping across multi-bed seams; tune tolerances if needed.
4. **Promote `v3.1.0-beta` -> `v3.1.0` Stable Release** once physical knitting passes!
5. **Stretch Goal (Optional Future Phase 5)**:
   - Implement CAD/firmware for the Silver Reed-style self-contained **Solenoid + Hall-effect electronic needle selector** documented in [`docs/stretch_goal_electronic_selection_plan.md`](docs/stretch_goal_electronic_selection_plan.md).
