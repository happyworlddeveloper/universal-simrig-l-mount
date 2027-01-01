// =============================================================================
// Happy World Developer — Universal SimRig & Extrusion L-Mount Generator
// =============================================================================
// Author:  Happy World Developer (https://www.happyworlddeveloper.com)
// License: Creative Commons Attribution-NonCommercial-ShareAlike 4.0 (CC BY-NC-SA 4.0)
//          https://creativecommons.org/licenses/by-nc-sa/4.0/
//          Free for personal/non-commercial use, modification & local OpenSCAD use.
//          Commercial resale of the code or printed parts is not permitted without consent.
// Target:  100% Pure Native OpenSCAD (2021.01+) — Zero External Dependencies
// =============================================================================
// Target:  MakerWorld Parametric Model Maker & Local-First OpenSCAD (2021.01+)
//
// Engineering & Industrial Design Highlights:
//   - Zero-90°-Corner Finish: true concave circular fillets at every internal
//     structural junction (flange-to-deck R4.0, rib-to-deck R3.0 with early
//     tapered runouts & exact p_side geometric clipping, full-height vertical
//     rib-to-flange R4.0, and R8.0 width-step transitions), rounded outer nose
//     corners (>= R4), sculpted flange perimeter (R3.0 front / R4.0 YZ top /
//     1.5 mm top bevel / 1.0 mm back edge break), C1-smooth rib runouts, and
//     0.6 mm 45-deg chamfered fastener entries.
//   - Print-first orientation: horizontal device deck flat on build plate (Z = 0),
//     100% support-free (45-deg gothic-arch horizontal counterbores, 2-layer
//     stepped bridges for bottom-recessed deck counterbores, inward-tapering
//     elliptical/triangular gusset ribs, flush outer rib-to-deck silhouette).
//   - Complete Bambu Lab printer lineup (A1 Mini through H2S / H2D / H2C + Custom)
//     with hard geometric build-volume clamping and zero silent preset distortion.
//   - 15 officially verified SimRig, HOTAS, VESA, AMPS & 40-series presets
//     (supporting arbitrary exact diagonal/asymmetric hole lists with Left/Right
//     rig mirroring) plus 7 universal templates in Custom / Universal mode.
//   - Adaptive "Happy World Developer" branding engraving with automatic "HWD"
//     printability fallback (0.4 mm nozzle calibrated) and full hole/fillet avoidance.
// =============================================================================

/* [1. Printer & Bed Clamping] */

// Target 3D printer (automatically clamps Custom models to fit usable build volume)
printer_model = "Bambu Lab A1 Mini"; // [Bambu Lab A1 Mini, Bambu Lab A1, Bambu Lab P1P / P1S, Bambu Lab P2S, Bambu Lab X1 / X1C / X1E, Bambu Lab H2S, Bambu Lab H2D / H2D Pro, Bambu Lab H2C, Custom Printer]

// Total safety margin subtracted from bed X/Y/Z in mm (default 8 mm = 4 mm/side clear of purge lines & edges)
bed_safety_margin = 8; // [2:1:24]

/* [2. Quick Preset] */

// Choose Custom / Universal for full manual control, or a 100% blueprint-verified hardware preset
preset = "Custom / Universal"; // [Custom / Universal, Thrustmaster T.16000M FCS / Airbus TCA / SOL-R, Thrustmaster TWCS Throttle, Logitech G / Saitek X56 HOTAS (4080 Rail), Thrustmaster HOTAS Warthog Stick / AVA Base, Thrustmaster Warthog / WinWing Orion2 Throttle [300mm+ Bed], VKB Gladiator NXT / NXT EVO, Simagic DS-8X Shifter, Simagic TB-1 Handbrake, Fanatec Podium / CSW Base (4-Hole), Logitech G Driving Force Shifter (G29/G920/G923), Logitech G RS Shifter & Handbrake, VESA 75 x 75 mm (Button Box / Tablet), VESA 100 x 100 mm (Button Box / Display), AMPS 4-Hole Universal (30 x 38 mm - RAM), 40-Series Profile Cross-Mount (40 x 40 mm M8)]

// Rig mounting side (mirrors asymmetric / diagonal preset hole patterns like T.16000M cleanly in Y)
preset_mount_side = "Right Side of Rig"; // [Right Side of Rig, Left Side of Rig]

/* [3. Extrusion Profile Flange] */

// 40-series aluminium extrusion height (determines vertical T-slot rows at 40 mm pitch)
profile_type = 4080; // [4040:4040 (40 mm - 1 Slot Row), 4080:4080 (80 mm - 2 Slot Rows), 40120:40120 (120 mm - 3 Slot Rows)]

// Metric bolt size for aluminium profile mounting flange
flange_bolt_size = "M6"; // [M2, M2.5, M3, M4, M5, M6, M8]

// Bolt head recess style on vertical flange (auto-clamped to keep >= 4 mm solid backing wall)
flange_hole_style = "Counterbore"; // [Counterbore, Countersink, Plain Through-Hole]

// Number of vertical bolt columns on extrusion flange (Dual auto-validates against width & ribs)
flange_columns = "Single Column"; // [Single Column, Dual Column]

// Center-to-center Y spacing between Dual Column flange bolts in mm
flange_col_spacing = 80; // [20:2:280]

// Vertical profile flange wall thickness in mm (default 12 mm for rigid clamping)
flange_thickness = 12; // [8:1:24]

// Match vertical flange width to horizontal deck width, or set an independent flange width
flange_width_mode = "Match Deck Width"; // [Match Deck Width, Custom Flange Width]

// Custom vertical flange width in mm (used only when Flange Width Mode = Custom Flange Width)
custom_flange_width = 60; // [35:1:320]

/* [4. Horizontal Deck & Support Ribs] */

// Total mount protrusion length from extrusion back face to outer tip in mm
deck_length = 140; // [50:1:340]

// Horizontal device deck width along extrusion in mm
deck_width = 60; // [35:1:320]

// Horizontal device deck plate thickness in mm (default 10 mm; auto-guarded below Z=20 mm flange bolt)
deck_thickness = 10; // [4:1:20]

// Outer nose corner rounding radius in mm (minimum 4 mm eliminates sharp 90-deg corners)
outer_corner_radius = 12; // [4:1:25]

// Structural gusset rib profile style (both feature smooth runouts & zero supports)
rib_style = "Elliptical Arch"; // [Elliptical Arch, Tapered Triangle]

// Thickness of outer and intermediate support ribs in mm
rib_thickness = 9; // [6:1:14]

// Target maximum unsupported span between ribs in mm (adds internal ribs automatically as width grows)
max_rib_span = 50; // [30:5:120]

/* [5. Device Mounting Pattern] */

// Hole / slot template on the horizontal device deck (used when Preset = Custom / Universal)
device_pattern = "Hole + Elongated Slot"; // [4-Hole Rectangular Grid, Single Center Hole, Hole + Elongated Slot, Dual Holes (Along X), Dual Holes (Along Y), Dual Elongated Slots, Single Elongated Slot]

// Metric bolt size for device mounting holes / slots
device_bolt_size = "M4"; // [M2, M2.5, M3, M4, M5, M6, M8]

// Enable counterbore on device holes (auto-disabled if < 3.0 mm floor or < 2.5 mm wall clearance)
device_counterbore = true;

// Which deck face the device counterbore is recessed from (both are 100% support-free)
device_cbore_side = "Top Bay (Rib Side)"; // [Top Bay (Rib Side), Bottom (Build Plate)]

// Hole / pattern spacing along mount length (X axis) in mm
pattern_spacing_x = 40; // [15:1:260]

// Hole / pattern spacing across mount width (Y axis) in mm
pattern_spacing_y = 60; // [15:1:260]

// Center-to-center travel length of elongated slots (along X axis) in mm
slot_travel_length = 24; // [8:1:80]

// Shift device pattern forward (+) or backward (-) along X in mm (auto-clamped safely inside deck)
pattern_x_offset = 0; // [-120:1:120]

/* [6. Branding & Mesh Quality] */

// Adaptive "Happy World Developer" / "HWD" engraving location (auto-avoids all holes, fillets & edges)
branding_placement = "Bottom Face (Build Plate)"; // [Bottom Face (Build Plate), Top Bay (Rib Side), Off]

// Branding engraving depth in mm (0.6 mm = 3 layers @ 0.2 mm layer height)
engrave_depth = 0.6; // [0.4:0.1:1.0]

// Curve smoothness ($fn) — 48 is ideal for MakerWorld speed and smooth circular holes
curve_resolution = 48; // [32:Draft (Fast), 48:Standard (Recommended), 64:High Detail]

/* [7. Custom Printer Bed (Custom Printer Only)] */

// Custom printer bed X length in mm (ignored unless Printer Model = Custom Printer)
custom_bed_x = 220; // [100:5:500]

// Custom printer bed Y width in mm (ignored unless Printer Model = Custom Printer)
custom_bed_y = 220; // [100:5:500]

// Custom printer max Z height in mm (ignored unless Printer Model = Custom Printer)
custom_bed_z = 220; // [80:5:500]


/* [Hidden] */
// =============================================================================
// INTERNAL CONSTANTS, LOOKUP TABLES & PURE-OPENSCAD ENGINEERING ENGINE
// =============================================================================

$fn = curve_resolution;

EPS = 0.25;                   // Boolean overlap cushion to prevent coplanar faces
BED_CHAMFER = 0.8;            // 45-deg build-plate outer chamfer (zero elephant's foot)
DECK_TOP_CHAMFER = 1.2;       // Continuous 45-deg top chamfer on exposed deck edges
FLANGE_BACK_CHAMFER = 1.0;    // 45-deg edge break on X=0 outer perimeter (main face stays dead-flat)
FLANGE_FRONT_R = 3.0;         // Smooth vertical rounding on exposed +X flange corners
FLANGE_TOP_YZ_R = 4.0;        // Smooth YZ top outer corner rounding on vertical flange
FLANGE_TOP_BEVEL = 1.5;       // 45-deg top perimeter bevel on flange (matches RIB_BEVEL!)
RIB_BEVEL = 1.5;              // 45-deg tactile bevel along exposed rib arch & top edges
HOLE_CHAMFER = 0.6;           // 45-deg lead-in chamfer on every hole & counterbore entry rim
RIB_RUNOUT_R = 6.0;           // Concave tangent runout radius where rib arch lands on deck
TRI_KNEE_R = 5.0;             // Smooth circular corner rounding for Tapered Triangle knees

NOM_FLANGE_FILLET = 4.0;      // Target true concave circular fillet at flange-to-deck corner
NOM_RIB_FILLET = 3.0;         // Target true concave circular fillet at rib-to-deck junctions
NOM_VERT_RIB_FILLET = 4.0;    // Target true concave circular vertical fillet at rib-to-flange
NOM_STEP_FILLET = 8.0;        // Target concave transition fillet when EFF_DECK_W != EFF_FLANGE_W

MIN_FLANGE_BACK_WALL = 4.0;   // Guaranteed solid material behind flange bolt heads
MIN_DECK_CB_FLOOR = 3.0;      // Guaranteed solid material behind deck counterbores
MIN_RADIAL_WALL = 2.5;        // Guaranteed solid wall around holes/cbore to edges & ribs
STEPPED_BRIDGE_H = 0.4;       // 2 x 0.2 mm support-free sequential bridge for bottom cbore
MIN_RIB_AIR_GAP = 12.0;       // Minimum clean air bay width between adjacent ribs
ENGRAVE_MARGIN = 3.0;         // Minimum solid clearance from engraving to holes, fillets & edges
MIN_FONT_SIZE = 5.5;          // Minimum readable/printable font size for 0.4 mm nozzle
MAX_FULL_FONT = 11.5;         // Tasteful upper size cap for "Happy World Developer"
MAX_HWD_FONT = 14.0;          // Tasteful upper size cap for "HWD" fallback
BRAND_FONT = "Liberation Sans:style=Bold";

// Empirically calibrated Liberation Sans:style=Bold ratios (size=S -> W, H) + 4% safety pad
FONT_1L_W_RATIO = 16.2;       // "Happy World Developer" single-line width / size
FONT_1L_H_RATIO = 1.40;       // Single-line height / size
FONT_2L_W_RATIO = 8.80;       // "Happy World" / "Developer" 2-line max width / size
FONT_2L_H_RATIO = 2.90;       // 2-line total height (with 1.45*S pitch) / size
FONT_HWD_W_RATIO = 3.35;      // "HWD" width / size
FONT_HWD_H_RATIO = 1.05;      // "HWD" height / size

// -----------------------------------------------------------------------------
// 1. ISO METRIC FASTENER TABLE (M2 through M8 — FDM Print Clearance Calibrated)
//    Format: [thru_d, cbore_d, cbore_depth, csink_d, csink_90_depth]
// -----------------------------------------------------------------------------
function bolt_spec(sz) =
    (sz == "M2")   ? [2.4,  4.6, 2.2,  4.4, 1.00] :
    (sz == "M2.5") ? [2.9,  5.4, 2.7,  5.3, 1.20] :
    (sz == "M3")   ? [3.4,  6.5, 3.2,  6.4, 1.50] :
    (sz == "M4")   ? [4.5,  8.4, 4.2,  8.6, 2.05] :
    (sz == "M5")   ? [5.5, 10.2, 5.2, 10.6, 2.55] :
    (sz == "M6")   ? [6.5, 12.6, 6.2, 12.8, 3.15] :
    (sz == "M8")   ? [8.6, 15.2, 8.2, 16.8, 4.10] :
                     [6.5, 12.6, 6.2, 12.8, 3.15];

// -----------------------------------------------------------------------------
// 2. OFFICIAL BAMBU LAB PRINTER BUILD VOLUMES (Verified against bambulab.com)
// -----------------------------------------------------------------------------
function printer_bed_dims(model) =
    (model == "Bambu Lab A1 Mini")        ? [180, 180, 180] :
    (model == "Bambu Lab A1")             ? [256, 256, 256] :
    (model == "Bambu Lab P1P / P1S")      ? [256, 256, 256] :
    (model == "Bambu Lab P2S")            ? [256, 256, 256] :
    (model == "Bambu Lab X1 / X1C / X1E") ? [256, 256, 256] :
    (model == "Bambu Lab H2S")            ? [340, 320, 340] :
    (model == "Bambu Lab H2D / H2D Pro")  ? [325, 320, 325] : // Conservative single-nozzle safe volume
    (model == "Bambu Lab H2C")            ? [305, 320, 320] : // Conservative left/right single-nozzle volume
                                            [custom_bed_x, custom_bed_y, custom_bed_z];

BED_DIMS = printer_bed_dims(printer_model);
USABLE_X = max(45, BED_DIMS[0] - bed_safety_margin);
USABLE_Y = max(35, BED_DIMS[1] - bed_safety_margin);
USABLE_Z = max(40, BED_DIMS[2] - bed_safety_margin);

// -----------------------------------------------------------------------------
// 3. OFFICIALLY VERIFIED HARDWARE PRESET LIBRARY (15 Presets + Custom / Universal)
//    Format: [0:profile, 1:flg_bolt, 2:flg_cols, 3:flg_col_sp, 4:deck_len, 5:deck_w,
//             6:flg_w, 7:deck_t, 8:corner_r, 9:rib_t, 10:rib_span, 11:dev_bolt,
//             12:dev_cbore, 13:anchor_x (0=auto-center), 14:holes [[dx, dy, slot_travel], ...]]
// -----------------------------------------------------------------------------
function rect4(dx, dy) = [
    [-dx / 2, -dy / 2, 0],
    [ dx / 2, -dy / 2, 0],
    [-dx / 2,  dy / 2, 0],
    [ dx / 2,  dy / 2, 0]
];

function preset_spec(name) =
    // 1. Thrustmaster T.16000M FCS / Airbus TCA / SOL-R (Official T16000M-FCS Cockpit Setup PDF + T16000 mount.3mf)
    //    2x M6 diagonal: dX=50.0 mm (X=36.0 & 86.0), dY=156.6 mm (Y=-78.3 & +78.3), Flared 172x140 (W_flg=130)
    (name == "Thrustmaster T.16000M FCS / Airbus TCA / SOL-R") ?
        [4080, "M6", "Dual Column", 84, 140, 172, 130, 10, 14, 9, 55, "M6", false, 61.0,
         [[-25.0, -78.3, 0], [25.0, 78.3, 0]]] :

    // 2. Thrustmaster TWCS Throttle (Official TWCS-Cockpit-set-up.pdf: 2x M6 inline 130.0 mm)
    (name == "Thrustmaster TWCS Throttle") ?
        [4080, "M6", "Dual Column", 96, 120, 170, 170, 10, 12, 9, 55, "M6", false, 0,
         [[0, -65.0, 0], [0, 65.0, 0]]] :

    // 3. Logitech G / Saitek X56 HOTAS 4080 Rail Bracket (Verified x56_mount_bracket.stl: 170x60x80, M6 24mm slot @ X=144)
    (name == "Logitech G / Saitek X56 HOTAS (4080 Rail)") ?
        [4080, "M6", "Single Column", 40, 170, 60, 60, 10, 12, 10, 50, "M6", false, 144.0,
         [[0, 0, 24.0]]] :

    // 4. Thrustmaster HOTAS Warthog Stick / AVA Base (Official Thrustmaster blueprint: 4x M4 60.1 x 60.1 mm)
    (name == "Thrustmaster HOTAS Warthog Stick / AVA Base") ?
        [4080, "M6", "Dual Column", 60, 124, 118, 118, 10, 12, 9, 55, "M4", false, 0,
         rect4(60.1, 60.1)] :

    // 5. Thrustmaster Warthog / WinWing Orion2 Throttle [300mm+ Bed] (Official blueprint: 4x M4 110.0 x 258.0 mm)
    (name == "Thrustmaster Warthog / WinWing Orion2 Throttle [300mm+ Bed]") ?
        [4080, "M6", "Dual Column", 180, 168, 298, 298, 10, 12, 9, 55, "M4", false, 0,
         rect4(110.0, 258.0)] :

    // 6. VKB Gladiator NXT / NXT EVO (Official VKB baseplate spec: 4x M5 87.8 x 73.0 mm)
    (name == "VKB Gladiator NXT / NXT EVO") ?
        [4080, "M6", "Dual Column", 72, 144, 126, 126, 10, 12, 9, 55, "M5", false, 0,
         rect4(87.8, 73.0)] :

    // 7. Simagic DS-8X Shifter (Official Simagic technical drawing: 4x M6 44.23 x 72.42 mm)
    (name == "Simagic DS-8X Shifter") ?
        [4080, "M6", "Dual Column", 72, 106, 126, 126, 10, 12, 9, 55, "M6", false, 0,
         rect4(44.23, 72.42)] :

    // 8. Simagic TB-1 Handbrake (Official Simagic TB-1 spec: 4x M6 45.85 x 72.43 mm)
    (name == "Simagic TB-1 Handbrake") ?
        [4080, "M6", "Dual Column", 72, 106, 126, 126, 10, 12, 9, 55, "M6", false, 0,
         rect4(45.85, 72.43)] :

    // 9. Fanatec Podium / CSW Base 4-Hole (Official Fanatec manual: 4x M6 78.4 x 66.0 mm)
    (name == "Fanatec Podium / CSW Base (4-Hole)") ?
        [4080, "M6", "Dual Column", 66, 136, 122, 122, 10, 12, 9, 55, "M6", false, 0,
         rect4(78.4, 66.0)] :

    // 10. Logitech G Driving Force Shifter G29/G920/G923 (Official Logitech template: 2x M6 inline 82.0 mm)
    (name == "Logitech G Driving Force Shifter (G29/G920/G923)") ?
        [4080, "M6", "Dual Column", 82, 96, 130, 130, 10, 12, 9, 55, "M6", false, 0,
         [[0, -41.0, 0], [0, 41.0, 0]]] :

    // 11. Logitech G RS Shifter & Handbrake (Official Logitech setup manual: 4x M6 37.5 x 40.0 mm)
    (name == "Logitech G RS Shifter & Handbrake") ?
        [4080, "M6", "Single Column", 40, 96, 96, 96, 10, 12, 9, 80, "M6", false, 0,
         rect4(37.5, 40.0)] :

    // 12. VESA 75 x 75 mm (ISO/VESA MIS-D 75: 4x M4 75.0 x 75.0 mm)
    (name == "VESA 75 x 75 mm (Button Box / Tablet)") ?
        [4080, "M6", "Dual Column", 74, 132, 130, 130, 10, 12, 9, 55, "M4", true, 0,
         rect4(75.0, 75.0)] :

    // 13. VESA 100 x 100 mm (ISO/VESA MIS-D 100: 4x M4 100.0 x 100.0 mm)
    (name == "VESA 100 x 100 mm (Button Box / Display)") ?
        [4080, "M6", "Dual Column", 100, 156, 154, 154, 10, 12, 9, 60, "M4", true, 0,
         rect4(100.0, 100.0)] :

    // 14. AMPS 4-Hole Universal (Industry AMPS standard: 4x M4 30.0 x 38.0 mm — compact 4040)
    (name == "AMPS 4-Hole Universal (30 x 38 mm - RAM)") ?
        [4040, "M6", "Single Column", 40, 86, 86, 86, 10, 10, 9, 75, "M4", true, 0,
         rect4(30.0, 38.0)] :

    // 15. 40-Series Profile Cross-Mount (ISO 40-series standard: 4x M8 40.0 x 40.0 mm)
    (name == "40-Series Profile Cross-Mount (40 x 40 mm M8)") ?
        [4080, "M8", "Single Column", 40, 102, 100, 100, 10, 12, 9, 85, "M8", false, 0,
         rect4(40.0, 40.0)] :

    [];

IS_PRESET = (len(preset_spec(preset)) > 0);
PS        = IS_PRESET ? preset_spec(preset) : [];
SIDE_SIGN = (preset_mount_side == "Right Side of Rig") ? 1 : -1;

RAW_PROFILE     = IS_PRESET ? PS[0]  : profile_type;
RAW_FLG_BOLT    = IS_PRESET ? PS[1]  : flange_bolt_size;
RAW_FLG_STYLE   = IS_PRESET ? "Counterbore" : flange_hole_style;
RAW_FLG_COLS    = IS_PRESET ? PS[2]  : flange_columns;
RAW_FLG_COL_SP  = IS_PRESET ? PS[3]  : flange_col_spacing;
RAW_FLG_THICK   = IS_PRESET ? 12     : flange_thickness;

RAW_DECK_LEN    = IS_PRESET ? PS[4]  : deck_length;
RAW_DECK_W      = IS_PRESET ? PS[5]  : deck_width;
RAW_FLG_W       = IS_PRESET ? PS[6]  : ((flange_width_mode == "Match Deck Width") ? deck_width : custom_flange_width);
RAW_DECK_T      = IS_PRESET ? PS[7]  : deck_thickness;
RAW_CORNER_R    = IS_PRESET ? PS[8]  : outer_corner_radius;
RAW_RIB_T       = IS_PRESET ? PS[9]  : rib_thickness;
RAW_RIB_SPAN    = IS_PRESET ? PS[10] : max_rib_span;
RAW_RIB_STYLE   = IS_PRESET ? "Elliptical Arch" : rib_style;

RAW_DEV_PAT     = IS_PRESET ? "Preset Exact Holes" : device_pattern;
RAW_DEV_BOLT    = IS_PRESET ? PS[11] : device_bolt_size;
RAW_DEV_CBORE   = IS_PRESET ? PS[12] : device_counterbore;
RAW_DEV_CB_SIDE = IS_PRESET ? "Top Bay (Rib Side)" : device_cbore_side;
RAW_PAT_SP_X    = pattern_spacing_x;
RAW_PAT_SP_Y    = pattern_spacing_y;
RAW_SLOT_TRAVEL = slot_travel_length;
RAW_PAT_X_OFF   = pattern_x_offset;

RAW_PROFILE_H   = (RAW_PROFILE == 4040) ? 40 : ((RAW_PROFILE == 40120) ? 120 : 80);

// Preset Integrity Guard (ZERO silent distortion of real hardware bolt coordinates!)
// Computes minimum deck footprint strictly required to preserve exact blueprint holes intact.
PRESET_HOLES_MIR = IS_PRESET ? [for (h = PS[14]) [h[0], h[1] * SIDE_SIGN, h[2]]] : [];
PRESET_DEV_R_MIN = IS_PRESET ? (bolt_spec(RAW_DEV_BOLT)[RAW_DEV_CBORE ? 1 : 0] / 2) : 0;
PRESET_MAX_AY    = IS_PRESET ? max([for (h = PRESET_HOLES_MIR) abs(h[1])]) : 0;
PRESET_SPAN_X    = IS_PRESET
    ? (max([for (h = PRESET_HOLES_MIR) h[0] + h[2] / 2]) - min([for (h = PRESET_HOLES_MIR) h[0] - h[2] / 2]))
    : 0;
PRESET_IS_FLARED = IS_PRESET && (RAW_DECK_W > RAW_FLG_W + 0.5);
PRESET_HARD_MIN_W = IS_PRESET
    ? (PRESET_IS_FLARED
        ? (2 * (PRESET_MAX_AY + PRESET_DEV_R_MIN + 3.5))
        : (2 * (PRESET_MAX_AY + PRESET_DEV_R_MIN + MIN_RADIAL_WALL + NOM_RIB_FILLET + RAW_RIB_T)))
    : 35;
PRESET_HARD_MIN_L = IS_PRESET
    ? ((PS[13] > 0)
        ? (max([for (h = PRESET_HOLES_MIR) PS[13] + h[0] + h[2] / 2]) + PRESET_DEV_R_MIN + MIN_RADIAL_WALL + 4.0)
        : (RAW_FLG_THICK + NOM_VERT_RIB_FILLET + PRESET_SPAN_X + 2 * (PRESET_DEV_R_MIN + MIN_RADIAL_WALL) + 8.0))
    : 45;

// Hard Internal Geometric Clamping (Presets clamp ONLY excess outer margin; NEVER shrink real holes!)
EFF_LENGTH   = IS_PRESET ? max(min(RAW_DECK_LEN, USABLE_X), PRESET_HARD_MIN_L) : min(max(45, RAW_DECK_LEN), USABLE_X);
EFF_DECK_W   = IS_PRESET ? max(min(RAW_DECK_W,   USABLE_Y), PRESET_HARD_MIN_W) : min(max(35, RAW_DECK_W),   USABLE_Y);
EFF_FLANGE_W = IS_PRESET ? min(RAW_FLG_W, EFF_DECK_W)                          : min(max(35, RAW_FLG_W),    USABLE_Y);
EFF_HEIGHT   = min(RAW_PROFILE_H, USABLE_Z);

PRESET_EXCEEDS_BED = IS_PRESET && ((EFF_LENGTH > USABLE_X + 0.01) || (EFF_DECK_W > USABLE_Y + 0.01));
WAS_CLAMPED = (!IS_PRESET) && (
    (EFF_LENGTH < RAW_DECK_LEN) ||
    (EFF_DECK_W < RAW_DECK_W) ||
    (EFF_FLANGE_W < RAW_FLG_W) ||
    (EFF_HEIGHT < RAW_PROFILE_H)
);

EFF_FLANGE_T  = min(max(8, RAW_FLG_THICK), EFF_LENGTH - 24);
EFF_RIB_SPAN  = max(25, RAW_RIB_SPAN);

// -----------------------------------------------------------------------------
// 4. VERTICAL FLANGE FASTENER, LOWER-BOLT DECK GUARD & CONCAVE FILLET SIZING
// -----------------------------------------------------------------------------
FLG_SPEC      = bolt_spec(RAW_FLG_BOLT);
FLG_THRU_D    = FLG_SPEC[0];
FLG_CB_D      = FLG_SPEC[1];
FLG_CB_NOM_DP = FLG_SPEC[2];
FLG_CS_D      = FLG_SPEC[3];
FLG_CS_NOM_DP = FLG_SPEC[4];

// Guaranteed >= 4.0 mm solid backing wall behind flange counterbore / countersink
FLG_MAX_RECESS = max(0, EFF_FLANGE_T - MIN_FLANGE_BACK_WALL);
FLG_EFF_CB_DP  = (RAW_FLG_STYLE == "Counterbore") ? min(FLG_CB_NOM_DP, FLG_MAX_RECESS) : 0;
FLG_EFF_CS_DP  = (RAW_FLG_STYLE == "Countersink") ? min(FLG_CS_NOM_DP, FLG_MAX_RECESS) : 0;
FLG_EFF_CS_D   = FLG_THRU_D + 2 * FLG_EFF_CS_DP;

FLG_EFF_STYLE  = (RAW_FLG_STYLE == "Counterbore" && FLG_EFF_CB_DP >= 0.8) ? "Counterbore" :
                 (RAW_FLG_STYLE == "Countersink" && FLG_EFF_CS_DP >= 0.6) ? "Countersink" :
                 "Plain Through-Hole";

FLG_TOOL_D    = (FLG_EFF_STYLE == "Countersink") ? max(FLG_EFF_CS_D, FLG_CB_D) : FLG_CB_D;
FLG_KO_R      = FLG_TOOL_D / 2 + MIN_RADIAL_WALL;

// Guard EFF_DECK_T so Z=20 mm flange bolt counterbore bottom always stays strictly above EFF_DECK_T + 1.0 mm
FLG_Z20_BOT        = 20.0 - FLG_TOOL_D / 2;
MAX_DECK_T_Z20     = max(4.0, FLG_Z20_BOT - 2.4);
EFF_DECK_T         = min(max(4.0, RAW_DECK_T), EFF_HEIGHT - 16, MAX_DECK_T_Z20);
DECK_T_CLAMPED_Z20 = (EFF_DECK_T < min(max(4.0, RAW_DECK_T), EFF_HEIGHT - 16) - 0.01);

// Concave circular horizontal flange-to-deck fillet (R4.0 nominal; auto-clamped >= 1.5 mm below Z=20 bolt)
EFF_FLANGE_FILLET = min(NOM_FLANGE_FILLET, max(0.9, (FLG_Z20_BOT - 1.5) - EFF_DECK_T));

// Vertical T-slot rows (Z = 20, 60, 100): validated against lower deck & upper gothic-arch apex
FLG_ROW_ZS = [
    for (z = [20, 60, 100])
        if ((z - FLG_TOOL_D / 2 >= EFF_DECK_T + 1.0) &&
            (z + (FLG_TOOL_D / 2) * 1.414214 + 2.0 <= EFF_HEIGHT - FLANGE_TOP_BEVEL))
            z
];

// Rib span & coupled outer corner radius (guarantees RIB_TIP_X <= EFF_LENGTH - EFF_CORNER_R - 0.5 ALWAYS!)
RIB_SPAN_W    = min(EFF_DECK_W, EFF_FLANGE_W);
EFF_RIB_T     = min(max(6, RAW_RIB_T), max(6, floor((RIB_SPAN_W - 18) / 2)));
MAX_CORNER_FOR_RIB = max(4.0, EFF_LENGTH - EFF_FLANGE_T - 11.0);
EFF_CORNER_R  = min(max(4, RAW_CORNER_R), max(4, EFF_DECK_W / 2 - 4), MAX_CORNER_FOR_RIB,
                    max(4, (EFF_LENGTH - EFF_FLANGE_T) * 0.45));

OUTER_RIB_Y   = RIB_SPAN_W / 2 - EFF_RIB_T / 2;
INNER_HALF_Y  = RIB_SPAN_W / 2 - EFF_RIB_T;

// Auto-clamped internal rib-to-deck (R3.0) & vertical rib-to-flange (R4.0) concave fillets
EFF_RIB_FILLET      = min(NOM_RIB_FILLET, max(1.2, (INNER_HALF_Y - 5.5) * 0.45));
EFF_VERT_RIB_FILLET = min(NOM_VERT_RIB_FILLET, max(1.5, INNER_HALF_Y - FLG_KO_R + 0.5));

// Width-step transition concave fillets (R8.0 nominal; wing fillet ALSO auto-clamped clear of wing holes!)
HAS_FLARED_WINGS = (EFF_DECK_W > EFF_FLANGE_W + 0.5);
HAS_FLANGE_EARS  = (EFF_FLANGE_W > EFF_DECK_W + 0.5);
WING_STEP_W      = HAS_FLARED_WINGS ? (EFF_DECK_W - EFF_FLANGE_W) / 2 : 0;
EAR_STEP_W       = HAS_FLANGE_EARS  ? (EFF_FLANGE_W - EFF_DECK_W) / 2 : 0;

// Check if preset places any holes outboard on flared wings (e.g. T.16000M at Y=+/-78.3 on W_flg=130)
PRESET_WING_CLEAR = (IS_PRESET && HAS_FLARED_WINGS)
    ? let(
        wing_ys = [for (h = PRESET_HOLES_MIR) if (abs(h[1]) > RIB_SPAN_W / 2) abs(h[1])]
      )
      (len(wing_ys) > 0)
          ? (min(wing_ys) - PRESET_DEV_R_MIN - HOLE_CHAMFER - MIN_RADIAL_WALL - RIB_SPAN_W / 2)
          : NOM_STEP_FILLET
    : NOM_STEP_FILLET;

EFF_WING_FILLET  = HAS_FLARED_WINGS
    ? min(NOM_STEP_FILLET, max(1.5, PRESET_WING_CLEAR), max(2.0, WING_STEP_W * 0.45), (EFF_HEIGHT - EFF_DECK_T) * 0.30)
    : 0;
EFF_EAR_FILLET   = HAS_FLANGE_EARS
    ? min(NOM_STEP_FILLET, max(2.0, EAR_STEP_W * 0.45), (EFF_LENGTH - EFF_FLANGE_T) * 0.25)
    : 0;

RIB_HALF_EFF_DEV = EFF_RIB_T / 2 + EFF_RIB_FILLET;

// Rib profile X bounds: strictly <= EFF_LENGTH - EFF_CORNER_R - 0.5 with >= 10 mm rib run
RIB_TIP_MAX_X = EFF_LENGTH - EFF_CORNER_R - 0.5;
RIB_TIP_X     = min(RIB_TIP_MAX_X, max(EFF_FLANGE_T + 10.0, EFF_LENGTH - max(EFF_CORNER_R + 1.0, 5.0)));
RIB_FOOT_X    = min(EFF_FLANGE_T + min(8.0, (EFF_HEIGHT - EFF_DECK_T) * 0.16),
                    max(EFF_FLANGE_T + 2.0, RIB_TIP_X - 10.0));

// Validate Dual Column vs Single Column against flange width, vertical rib fillets & flange ears
FLG_MIN_DUAL_HY    = FLG_KO_R + 2.5;
FLG_MAX_HY_INBOARD = INNER_HALF_Y - EFF_VERT_RIB_FILLET - FLG_KO_R;
FLG_EAR_MIN_HY     = RIB_SPAN_W / 2 + EFF_EAR_FILLET + FLG_KO_R;
FLG_EAR_MAX_HY     = EFF_FLANGE_W / 2 - FLANGE_BACK_CHAMFER - FLG_KO_R;
FLG_EARS_FIT       = HAS_FLANGE_EARS && (FLG_EAR_MAX_HY >= FLG_EAR_MIN_HY);

FLG_DUAL_INBOARD_OK = (FLG_MAX_HY_INBOARD >= FLG_MIN_DUAL_HY);
FLG_USE_EARS = (RAW_FLG_COLS == "Dual Column") && FLG_EARS_FIT &&
               (!FLG_DUAL_INBOARD_OK || (RAW_FLG_COL_SP / 2 >= FLG_EAR_MIN_HY));

FLG_EFF_DUAL = (RAW_FLG_COLS == "Dual Column") && (FLG_DUAL_INBOARD_OK || FLG_EARS_FIT);
FLG_EFF_HALF_Y = !FLG_EFF_DUAL ? 0 :
    FLG_USE_EARS
        ? min(max(RAW_FLG_COL_SP / 2, FLG_EAR_MIN_HY), FLG_EAR_MAX_HY)
        : min(max(RAW_FLG_COL_SP / 2, FLG_MIN_DUAL_HY), FLG_MAX_HY_INBOARD);

FLG_COL_YS = FLG_EFF_DUAL ? [-FLG_EFF_HALF_Y, FLG_EFF_HALF_Y] : [0];

// Final clamp on vertical rib-to-flange fillet so it NEVER grazes the resolved flange bolts
FLG_INBOARD_DIST = FLG_USE_EARS ? 99 :
    (FLG_EFF_DUAL ? (INNER_HALF_Y - FLG_EFF_HALF_Y - FLG_KO_R) : (INNER_HALF_Y - FLG_KO_R));
FINAL_VERT_RIB_FILLET  = min(EFF_VERT_RIB_FILLET, max(1.2, FLG_INBOARD_DIST));
RIB_HALF_EFF_FLG_FINAL = EFF_RIB_T / 2 + FINAL_VERT_RIB_FILLET;

// -----------------------------------------------------------------------------
// 5. HORIZONTAL DEVICE MOUNTING ENGINE (EXACT PRESET LISTS + 7 UNIVERSAL TEMPLATES)
// -----------------------------------------------------------------------------
DEV_SPEC      = bolt_spec(RAW_DEV_BOLT);
DEV_THRU_D    = DEV_SPEC[0];
DEV_CB_D      = DEV_SPEC[1];
DEV_CB_NOM_DP = DEV_SPEC[2];

DEV_CB_BOTTOM  = (RAW_DEV_CB_SIDE == "Bottom (Build Plate)");
DEV_CB_TOTAL_Z = DEV_CB_NOM_DP + (DEV_CB_BOTTOM ? STEPPED_BRIDGE_H : 0);

// Strict Rule 1: Deck thickness must leave >= 3.0 mm solid floor behind counterbore
DEV_CB_Z_OK = RAW_DEV_CBORE && ((EFF_DECK_T - DEV_CB_TOTAL_Z) >= MIN_DECK_CB_FLOOR);

BAY_FLANGE_FILLET_X = max(EFF_FLANGE_FILLET, FINAL_VERT_RIB_FILLET);

// Universal Custom pattern classification (ignored when IS_PRESET)
PAT_IS_DUAL_Y = (!IS_PRESET) && (
    (RAW_DEV_PAT == "4-Hole Rectangular Grid") ||
    (RAW_DEV_PAT == "Dual Holes (Along Y)") ||
    (RAW_DEV_PAT == "Dual Elongated Slots")
);
PAT_IS_DUAL_X = (!IS_PRESET) && (
    (RAW_DEV_PAT == "4-Hole Rectangular Grid") ||
    (RAW_DEV_PAT == "Dual Holes (Along X)")
);
PAT_IS_H_SLOT = (!IS_PRESET) && (RAW_DEV_PAT == "Hole + Elongated Slot");
PAT_IS_SLOTS  = (!IS_PRESET) && (
    (RAW_DEV_PAT == "Dual Elongated Slots") ||
    (RAW_DEV_PAT == "Single Elongated Slot")
);

function custom_pattern_fits_radial(r) =
    let(
        ko = r + MIN_RADIAL_WALL,
        x_lo = EFF_FLANGE_T + BAY_FLANGE_FILLET_X + ko,
        x_hi = EFF_LENGTH - DECK_TOP_CHAMFER - ko,
        avail_x = x_hi - x_lo,
        inboard_max_y = INNER_HALF_Y - EFF_RIB_FILLET - ko,
        wing_min_y = RIB_SPAN_W / 2 + EFF_WING_FILLET + ko,
        wing_max_y = EFF_DECK_W / 2 - DECK_TOP_CHAMFER - ko,
        y_ok = PAT_IS_DUAL_Y
            ? ((inboard_max_y >= ko + 1.5) || (HAS_FLARED_WINGS && (wing_max_y >= wing_min_y)))
            : (inboard_max_y >= 0),
        x_ok = PAT_IS_DUAL_X ? (avail_x >= 2 * r + 3.0) :
               PAT_IS_H_SLOT ? (avail_x >= 2 * r + 9.0) :
               PAT_IS_SLOTS  ? (avail_x >= 6.0) :
                               (avail_x >= 0)
    )
    y_ok && x_ok;

// Strict Rule 2: Radial clearance >= 2.5 mm from deck edges, chamfers, fillets & ribs
EFF_DEV_CBORE = IS_PRESET ? DEV_CB_Z_OK : (DEV_CB_Z_OK && custom_pattern_fits_radial(DEV_CB_D / 2));
DEV_EFF_R     = EFF_DEV_CBORE ? (DEV_CB_D / 2) : (DEV_THRU_D / 2);
DEV_KO_R      = DEV_EFF_R + MIN_RADIAL_WALL;

// Safe Y coordinate(s) for Custom / Universal templates
DEV_INBOARD_MAX_Y = INNER_HALF_Y - EFF_RIB_FILLET - DEV_KO_R;
DEV_WING_MIN_Y    = RIB_SPAN_W / 2 + EFF_WING_FILLET + DEV_KO_R;
DEV_WING_MAX_Y    = EFF_DECK_W / 2 - DECK_TOP_CHAMFER - DEV_KO_R;
DEV_WINGS_FIT     = HAS_FLARED_WINGS && (DEV_WING_MAX_Y >= DEV_WING_MIN_Y);
DEV_MIN_DUAL_HY   = DEV_KO_R + 1.5;

DEV_USE_WINGS = PAT_IS_DUAL_Y && DEV_WINGS_FIT &&
                ((DEV_INBOARD_MAX_Y < DEV_MIN_DUAL_HY) || (RAW_PAT_SP_Y / 2 >= DEV_WING_MIN_Y));

DEV_EFF_HALF_Y = !PAT_IS_DUAL_Y ? 0 :
    DEV_USE_WINGS
        ? min(max(RAW_PAT_SP_Y / 2, DEV_WING_MIN_Y), DEV_WING_MAX_Y)
        : (DEV_INBOARD_MAX_Y >= DEV_MIN_DUAL_HY
            ? min(max(RAW_PAT_SP_Y / 2, DEV_MIN_DUAL_HY), DEV_INBOARD_MAX_Y)
            : 0);

CUSTOM_DEV_YS = (PAT_IS_DUAL_Y && DEV_EFF_HALF_Y > 0) ? [-DEV_EFF_HALF_Y, DEV_EFF_HALF_Y] : [0];

function max_safe_x_at_y(abs_y, ko_r) =
    let(
        cy = EFF_DECK_W / 2 - EFF_CORNER_R,
        cx = EFF_LENGTH - EFF_CORNER_R,
        pad = ko_r + DECK_TOP_CHAMFER
    )
    (abs_y <= cy)
        ? (EFF_LENGTH - pad)
        : let(
            dy = abs_y - cy,
            rad_eff = max(0, EFF_CORNER_R - pad)
          )
          (dy < rad_eff)
              ? (cx + sqrt(rad_eff * rad_eff - dy * dy))
              : (cx - pad);

DEV_X_LO    = EFF_FLANGE_T + BAY_FLANGE_FILLET_X + DEV_KO_R;
DEV_X_HI    = max(DEV_X_LO, max_safe_x_at_y(DEV_EFF_HALF_Y, DEV_KO_R));
DEV_AVAIL_X = max(0, DEV_X_HI - DEV_X_LO);
DEV_NOM_CX  = (DEV_X_LO + DEV_X_HI) / 2 + RAW_PAT_X_OFF;

EFF_SLOT_TRAVEL =
    PAT_IS_SLOTS
        ? min(max(4, RAW_SLOT_TRAVEL), DEV_AVAIL_X)
    : PAT_IS_H_SLOT
        ? min(max(4, RAW_SLOT_TRAVEL), max(4, DEV_AVAIL_X - 2 * DEV_EFF_R - 4.0))
        : 0;

EFF_DX =
    PAT_IS_DUAL_X
        ? min(max(2 * DEV_EFF_R + 3.0, RAW_PAT_SP_X), DEV_AVAIL_X)
    : PAT_IS_H_SLOT
        ? min(max(EFF_SLOT_TRAVEL / 2 + 2 * DEV_EFF_R + 3.0, RAW_PAT_SP_X),
              max(0, DEV_AVAIL_X - EFF_SLOT_TRAVEL / 2))
        : 0;

PAT_LEFT_EXT  = PAT_IS_DUAL_X ? (EFF_DX / 2) :
                PAT_IS_H_SLOT ? (EFF_DX / 2) :
                PAT_IS_SLOTS  ? (EFF_SLOT_TRAVEL / 2) : 0;
PAT_RIGHT_EXT = PAT_IS_DUAL_X ? (EFF_DX / 2) :
                PAT_IS_H_SLOT ? (EFF_DX / 2 + EFF_SLOT_TRAVEL / 2) :
                PAT_IS_SLOTS  ? (EFF_SLOT_TRAVEL / 2) : 0;

DEV_GX_MIN = DEV_X_LO + PAT_LEFT_EXT;
DEV_GX_MAX = max(DEV_GX_MIN, DEV_X_HI - PAT_RIGHT_EXT);
DEV_GX     = min(max(DEV_NOM_CX, DEV_GX_MIN), DEV_GX_MAX);

// Compute exact Preset anchor X (never distorts relative hole spacing!)
PRESET_AUTO_CX = (EFF_FLANGE_T + BAY_FLANGE_FILLET_X + (EFF_LENGTH - DECK_TOP_CHAMFER)) / 2;
PRESET_ANCHOR_X = IS_PRESET ? ((PS[13] > 0) ? PS[13] : PRESET_AUTO_CX) : 0;

// Unified list of device cutouts: each item is [x_center, y_center, slot_travel]
DEV_FEATURES =
    IS_PRESET ?
        [for (h = PRESET_HOLES_MIR) [PRESET_ANCHOR_X + h[0], h[1], h[2]]] :
    (RAW_DEV_PAT == "4-Hole Rectangular Grid") ?
        [for (y = CUSTOM_DEV_YS) for (sx = [-1, 1]) [DEV_GX + sx * EFF_DX / 2, y, 0]] :
    (RAW_DEV_PAT == "Dual Holes (Along X)") ?
        [[DEV_GX - EFF_DX / 2, 0, 0], [DEV_GX + EFF_DX / 2, 0, 0]] :
    (RAW_DEV_PAT == "Hole + Elongated Slot") ?
        [[DEV_GX - EFF_DX / 2, 0, 0], [DEV_GX + EFF_DX / 2, 0, EFF_SLOT_TRAVEL]] :
    (RAW_DEV_PAT == "Dual Holes (Along Y)") ?
        [for (y = CUSTOM_DEV_YS) [DEV_GX, y, 0]] :
    (RAW_DEV_PAT == "Dual Elongated Slots") ?
        [for (y = CUSTOM_DEV_YS) [DEV_GX, y, EFF_SLOT_TRAVEL]] :
    (RAW_DEV_PAT == "Single Elongated Slot") ?
        [[DEV_GX, 0, EFF_SLOT_TRAVEL]] :
        [[DEV_GX, 0, 0]];

// -----------------------------------------------------------------------------
// 6. AUTO-SCALING SYMMETRIC RIB SOLVER WITH MATHEMATICAL KEEP-OUT AVOIDANCE
//    Ingests EVERY individual [hx, hy, slot_travel] from DEV_FEATURES (including
//    arbitrary diagonal/asymmetric presets!) PLUS every vertical flange bolt column.
// -----------------------------------------------------------------------------

ALL_KO_Y = concat(
    [for (f = DEV_FEATURES) [f[1], DEV_KO_R + HOLE_CHAMFER + RIB_HALF_EFF_DEV]],
    [for (y = FLG_COL_YS)   [y,    FLG_KO_R + RIB_HALF_EFF_FLG_FINAL]]
);

RIB_MAX_INNER_Y = INNER_HALF_Y - EFF_RIB_T / 2 - MIN_RIB_AIR_GAP;
RIB_MIN_PITCH   = EFF_RIB_T + MIN_RIB_AIR_GAP;

function is_rib_y_safe(y_rib) =
    (abs(y_rib) <= RIB_MAX_INNER_Y + 0.01) &&
    (len([for (ko = ALL_KO_Y)
        if (abs(y_rib - ko[0]) < ko[1]) 1
    ]) == 0);

// Mirror-safe check guarantees symmetric rib pairs (+y and -y) NEVER hit asymmetric holes!
function is_rib_pair_safe(y_pos) = is_rib_y_safe(y_pos) && is_rib_y_safe(-y_pos);

function find_nearest_safe_y(y_nom, min_y, max_delta, step = 0.5) =
    let(
        n_steps = floor(max_delta / step),
        cands = [
            for (k = [0 : n_steps])
                for (sgn = (k == 0 ? [0] : [1, -1]))
                    let(y = y_nom + sgn * k * step)
                    if (y >= min_y && y <= RIB_MAX_INNER_Y && is_rib_pair_safe(y))
                        y
        ]
    )
    (len(cands) > 0) ? cands[0] : -1;

function filter_rib_spacing(ys, idx = 0, acc = []) =
    (idx >= len(ys)) ? acc :
    let(
        y = ys[idx],
        ok = (len(acc) == 0) || (abs(y - acc[len(acc) - 1]) >= RIB_MIN_PITCH)
    )
    filter_rib_spacing(ys, idx + 1, ok ? concat(acc, [y]) : acc);

function solve_ribs_for_bays(n_bays) =
    let(
        has_center = (n_bays % 2 == 0),
        center_ok  = has_center && is_rib_y_safe(0),
        pitch      = (RIB_SPAN_W - EFF_RIB_T) / n_bays,
        n_pos      = has_center ? (n_bays / 2 - 1) : ((n_bays - 1) / 2),
        min_pos_y  = center_ok ? RIB_MIN_PITCH : (EFF_RIB_T / 2 + MIN_RIB_AIR_GAP / 2),
        raw_pos    = [
            for (k = [1 : n_pos])
                let(
                    y_nom = has_center ? (k * pitch) : ((k - 0.5) * pitch),
                    y_s   = find_nearest_safe_y(y_nom, min_pos_y, max(pitch * 0.65, 22))
                )
                if (y_s > 0) y_s
        ],
        pos_clean  = filter_rib_spacing(raw_pos),
        ribs_inner = concat(
            [for (i = [len(pos_clean) - 1 : -1 : 0]) -pos_clean[i]],
            center_ok ? [0] : [],
            pos_clean
        )
    )
    (!has_center || center_ok) ? ribs_inner : [];

function max_bay_gap(all_ys) =
    max([for (i = [0 : len(all_ys) - 2]) (all_ys[i + 1] - all_ys[i] - EFF_RIB_T)]);

CENTER_RIB_SAFE = is_rib_y_safe(0);
CLEAR_SPAN_W    = 2 * INNER_HALF_Y;
NEED_INNER_RIBS = (CLEAR_SPAN_W > EFF_RIB_SPAN) && (RIB_MAX_INNER_Y >= EFF_RIB_T / 2 + 2);

N_BAYS_BASE = max(2, ceil(CLEAR_SPAN_W / EFF_RIB_SPAN));
CAND_BAYS_1 = (!CENTER_RIB_SAFE && (N_BAYS_BASE % 2 == 0)) ? (N_BAYS_BASE + 1) : N_BAYS_BASE;
CAND_BAYS_2 = CENTER_RIB_SAFE ? (CAND_BAYS_1 + 1) : (CAND_BAYS_1 + 2);

INNER_CAND_1 = NEED_INNER_RIBS ? solve_ribs_for_bays(CAND_BAYS_1) : [];
INNER_CAND_2 = NEED_INNER_RIBS ? solve_ribs_for_bays(CAND_BAYS_2) : [];

FULL_CAND_1 = concat([-OUTER_RIB_Y], INNER_CAND_1, [OUTER_RIB_Y]);
FULL_CAND_2 = concat([-OUTER_RIB_Y], INNER_CAND_2, [OUTER_RIB_Y]);

RIB_YS = !NEED_INNER_RIBS ? [-OUTER_RIB_Y, OUTER_RIB_Y] :
         (len(INNER_CAND_1) == 0 && len(INNER_CAND_2) > 0) ? FULL_CAND_2 :
         (max_bay_gap(FULL_CAND_2) + 4.0 < max_bay_gap(FULL_CAND_1)) ? FULL_CAND_2 :
         FULL_CAND_1;

// -----------------------------------------------------------------------------
// 7. ADAPTIVE "Happy World Developer" / "HWD" ENGRAVING ZONE SOLVER
//    Automatically ingests EVERY individual cutout in DEV_FEATURES (including
//    arbitrary diagonal presets) + clears all fillets, chamfers, and edges >= 3 mm.
// -----------------------------------------------------------------------------

ENGRAVE_OBS = [
    for (f = DEV_FEATURES)
        let(
            hx = f[0],
            hy = f[1],
            st = f[2],
            r  = DEV_EFF_R + HOLE_CHAMFER + ENGRAVE_MARGIN
        )
        [hx - st / 2 - r, hx + st / 2 + r, hy - r, hy + r]
];

ENGRAVE_BASE_RECTS =
    (branding_placement == "Off") ? [] :
    (branding_placement == "Bottom Face (Build Plate)") ?
        let(
            x0 = max(FLANGE_BACK_CHAMFER, BED_CHAMFER) + ENGRAVE_MARGIN,
            x1_fullw = EFF_LENGTH - max(EFF_CORNER_R, BED_CHAMFER + ENGRAVE_MARGIN),
            y_fullw  = EFF_DECK_W / 2 - (BED_CHAMFER + ENGRAVE_MARGIN),
            x1_fulll = EFF_LENGTH - (BED_CHAMFER + ENGRAVE_MARGIN),
            y_fulll  = EFF_DECK_W / 2 - max(EFF_CORNER_R, BED_CHAMFER + ENGRAVE_MARGIN)
        )
        concat(
            (x1_fullw - x0 >= 12 && 2 * y_fullw >= 8) ? [[x0, x1_fullw, -y_fullw, y_fullw]] : [],
            (x1_fulll - x0 >= 12 && 2 * y_fulll >= 8) ? [[x0, x1_fulll, -y_fulll, y_fulll]] : []
        ) :
    let(
        x0 = EFF_FLANGE_T + BAY_FLANGE_FILLET_X + ENGRAVE_MARGIN,
        x1 = EFF_LENGTH - max(EFF_CORNER_R, DECK_TOP_CHAMFER + ENGRAVE_MARGIN)
    )
    [
        for (i = [0 : len(RIB_YS) - 2])
            let(
                y0 = RIB_YS[i]     + RIB_HALF_EFF_DEV + ENGRAVE_MARGIN,
                y1 = RIB_YS[i + 1] - RIB_HALF_EFF_DEV - ENGRAVE_MARGIN
            )
            if ((x1 - x0 >= 12) && (y1 - y0 >= 8))
                [x0, x1, y0, y1]
    ];

function split_rect_by_obs(rc, ob) =
    let(
        x0 = rc[0], x1 = rc[1], y0 = rc[2], y1 = rc[3],
        ox0 = ob[0], ox1 = ob[1], oy0 = ob[2], oy1 = ob[3],
        disjoint = (x1 <= ox0) || (x0 >= ox1) || (y1 <= oy0) || (y0 >= oy1)
    )
    disjoint ? [rc] :
    [
        for (sub = [
            [x0, min(x1, ox0), y0, y1],
            [max(x0, ox1), x1, y0, y1],
            [x0, x1, y0, min(y1, oy0)],
            [x0, x1, max(y0, oy1), y1]
        ])
        if ((sub[1] - sub[0] >= 10) && (sub[3] - sub[2] >= 6)) sub
    ];

function carve_all_obs(rects, obs, idx = 0) =
    (idx >= len(obs) || len(rects) == 0) ? rects :
    let(
        next_rects = [for (r = rects) for (sr = split_rect_by_obs(r, obs[idx])) sr]
    )
    carve_all_obs(next_rects, obs, idx + 1);

SAFE_ENGRAVE_RECTS = carve_all_obs(ENGRAVE_BASE_RECTS, ENGRAVE_OBS);

function eval_engrave_rect(rc) =
    let(
        rw = rc[1] - rc[0],
        rh = rc[3] - rc[2],
        cx = (rc[0] + rc[1]) / 2,
        cy = (rc[2] + rc[3]) / 2,
        s1_0  = min(rw / FONT_1L_W_RATIO,  rh / FONT_1L_H_RATIO),
        s1_90 = min(rh / FONT_1L_W_RATIO,  rw / FONT_1L_H_RATIO),
        s1    = max(s1_0, s1_90),
        r1    = (s1_0 >= s1_90) ? 0 : 90,

        s2_0  = min(rw / FONT_2L_W_RATIO,  rh / FONT_2L_H_RATIO),
        s2_90 = min(rh / FONT_2L_W_RATIO,  rw / FONT_2L_H_RATIO),
        s2    = max(s2_0, s2_90),
        r2    = (s2_0 >= s2_90) ? 0 : 90,

        sh_0  = min(rw / FONT_HWD_W_RATIO, rh / FONT_HWD_H_RATIO),
        sh_90 = min(rh / FONT_HWD_W_RATIO, rw / FONT_HWD_H_RATIO),
        sh    = max(sh_0, sh_90),
        rhw   = (sh_0 >= sh_90) ? 0 : 90,

        sym_bonus   = (abs(cy) < 1.0) ? 1.2 : 0.0,
        dist_center = abs(cx - EFF_LENGTH / 2) + abs(cy),
        ctr_bonus   = max(0, 0.6 - dist_center * 0.006),
        horz_b1     = (r1 == 0) ? 0.6 : 0.0,
        horz_b2     = (r2 == 0) ? 0.6 : 0.0,
        horz_bh     = (rhw == 0) ? 0.8 : 0.0,
        sc1         = min(s1, MAX_FULL_FONT) + sym_bonus + ctr_bonus + horz_b1,
        sc2         = min(s2, MAX_FULL_FONT) + sym_bonus + ctr_bonus + horz_b2
    )
    (s1 >= MIN_FONT_SIZE && (s2 < MIN_FONT_SIZE || sc1 >= sc2))
        ? [100 + sc1, 3, min(s1, MAX_FULL_FONT), r1, cx, cy] :
    (s2 >= MIN_FONT_SIZE)
        ? [100 + sc2, 2, min(s2, MAX_FULL_FONT), r2, cx, cy] :
    (sh >= MIN_FONT_SIZE)
        ? [ 10 + min(sh, MAX_HWD_FONT) + sym_bonus + ctr_bonus + horz_bh, 1, min(sh, MAX_HWD_FONT), rhw, cx, cy] :
          [0, 0, 0, 0, cx, cy];

function pick_best_engrave(evals, idx = 0, best = [0, 0, 0, 0, 0, 0]) =
    (idx >= len(evals)) ? best :
    pick_best_engrave(evals, idx + 1, (evals[idx][0] > best[0]) ? evals[idx] : best);

ENGRAVE_EVALS = [for (rc = SAFE_ENGRAVE_RECTS) eval_engrave_rect(rc)];
ENGRAVE_PLAN  = pick_best_engrave(ENGRAVE_EVALS);
ENGRAVE_MODE  = ENGRAVE_PLAN[1];
ENGRAVE_SIZE  = ENGRAVE_PLAN[2];
ENGRAVE_ROT   = ENGRAVE_PLAN[3];
ENGRAVE_CX    = ENGRAVE_PLAN[4];
ENGRAVE_CY    = ENGRAVE_PLAN[5];
ENGRAVE_LABEL = (ENGRAVE_MODE == 3) ? "Happy World Developer (1-Line)" :
                (ENGRAVE_MODE == 2) ? "Happy World Developer (2-Line)" :
                (ENGRAVE_MODE == 1) ? "HWD (Auto Printability Fallback)" :
                                      "None (Omitted / Off)";

EFF_ENGRAVE_DEPTH = min(engrave_depth, max(0.4, EFF_DECK_T * 0.15));

// -----------------------------------------------------------------------------
// 8. CONSOLE ENGINEERING DIAGNOSTICS
// -----------------------------------------------------------------------------
echo(str("=== Happy World Developer Universal SimRig L-Mount ==="));
echo(str("Printer: ", printer_model, " | Usable Bed: ", USABLE_X, " x ", USABLE_Y, " x ", USABLE_Z, " mm | Clamped: ", WAS_CLAMPED));
echo(str("Preset: ", preset, " | Side: ", preset_mount_side));
if (PRESET_EXCEEDS_BED) {
    echo(str("PRINTER BED WARNING: Selected preset '", preset, "' physically requires ",
             EFF_LENGTH, " x ", EFF_DECK_W, " mm to preserve true hardware hole spacing (selected ",
             printer_model, " usable bed is ", USABLE_X, " x ", USABLE_Y,
             " mm). Real bolt spacing was preserved intact — please select a larger printer (e.g. Bambu Lab H2S / H2D / H2C or Custom Printer)."));
}
echo(str("Final Envelope (X x Y x Z): ", EFF_LENGTH, " x ", max(EFF_DECK_W, EFF_FLANGE_W), " x ", EFF_HEIGHT, " mm"));
if (DECK_T_CLAMPED_Z20) {
    echo(str("NOTE: Deck thickness auto-clamped from ", RAW_DECK_T, " mm to ", EFF_DECK_T,
             " mm to maintain >= 1.0 mm solid deck clearance & concave fillet below Z=20 mm ", RAW_FLG_BOLT, " flange bolt."));
}
echo(str("Flange: ", RAW_PROFILE, " | W=", EFF_FLANGE_W, " T=", EFF_FLANGE_T, " | Bolt=", RAW_FLG_BOLT, " ", FLG_EFF_STYLE,
         " (cb_dp=", FLG_EFF_CB_DP, ", cs_dp=", FLG_EFF_CS_DP, ") | Cols=", FLG_COL_YS, " | Rows Z=", FLG_ROW_ZS));
echo(str("Fillets: Flange-Deck R", EFF_FLANGE_FILLET, " | Rib-Deck R", EFF_RIB_FILLET,
         " | Vert Rib-Flange R", FINAL_VERT_RIB_FILLET, " | Wing R", EFF_WING_FILLET, " | Ear R", EFF_EAR_FILLET));
echo(str("Deck: L=", EFF_LENGTH, " W=", EFF_DECK_W, " T=", EFF_DECK_T, " (R_nose=", EFF_CORNER_R,
         ") | Pattern=", RAW_DEV_PAT, " | Bolt=", RAW_DEV_BOLT, " | Cbore=", EFF_DEV_CBORE, " (Requested=", RAW_DEV_CBORE, ")"));
echo(str("Device Cutouts [x,y,travel]: ", DEV_FEATURES));
echo(str("Support Ribs (count=", len(RIB_YS), ", style=", RAW_RIB_STYLE, "): Y=", RIB_YS, " | Max Clear Bay=", max_bay_gap(RIB_YS), " mm"));
echo(str("Branding: ", ENGRAVE_LABEL, " | Size=", ENGRAVE_SIZE, " mm | Pos=(", ENGRAVE_CX, ", ", ENGRAVE_CY, ") rot=", ENGRAVE_ROT));


// =============================================================================
// REUSABLE PURE-OPENSCAD CONCAVE FILLET & SWEPT-BEVEL PRIMITIVES
// =============================================================================

function concave_fillet_pts(r, ov = 0.6, segs = 12) =
    concat(
        [[-ov, -ov], [r, -ov]],
        [for (i = [0 : segs])
            let(ang = 270 - 90 * (i / segs))
            [r + r * cos(ang), r + r * sin(ang)]
        ],
        [[-ov, r]]
    );

// Helper: interpolate upper-curve Z of a rib's beveled side loop p_side at any X.
// p_side indices [2 .. len(p_side)-1] walk monotonically from x_tip back to x_back.
function rib_side_z_at_x(p_side, x, extend_to_flange = false) =
    (extend_to_flange && x <= EFF_FLANGE_T) ? (EFF_HEIGHT - FLANGE_TOP_BEVEL) :
    let(
        n = len(p_side),
        hits = [
            for (i = [2 : n - 2])
                let(x0 = p_side[i][0], x1 = p_side[i + 1][0],
                    z0 = p_side[i][1], z1 = p_side[i + 1][1])
                if (x <= x0 + 1e-6 && x >= x1 - 1e-6)
                    (abs(x0 - x1) < 1e-6) ? max(z0, z1) :
                    z0 + (z1 - z0) * ((x0 - x) / (x0 - x1))
        ]
    )
    (len(hits) > 0) ? min(hits) :
    (x <= p_side[n - 1][0]) ? p_side[n - 1][1] : p_side[2][1];

// Helper: find largest X along p_side upper curve where Z >= z_target.
function rib_side_x_at_z(p_side, z_target) =
    let(
        n = len(p_side),
        hits = [
            for (i = [2 : n - 2])
                let(x0 = p_side[i][0], x1 = p_side[i + 1][0],
                    z0 = p_side[i][1], z1 = p_side[i + 1][1])
                if ((z0 <= z_target && z1 >= z_target) || (z0 >= z_target && z1 <= z_target))
                    (abs(z1 - z0) < 1e-6) ? min(x0, x1) :
                    x0 + (x1 - x0) * ((z_target - z0) / (z1 - z0))
        ]
    )
    (len(hits) > 0) ? min(hits) : p_side[n - 1][0];

// Closed pure-triangle swept concave fillet polyhedron along X on a rib/flange wall.
// Smoothly C1-tapers radius to zero BEFORE p_side reaches EFF_DECK_T and enforces
// r(x) <= z_side(x) - EFF_DECK_T - 0.25 at every station -> mathematically IMPOSSIBLE
// to protrude above p_side ("shark fin") and ZERO coplanar boolean slivers!
module swept_concave_fillet_x(p_side, y_face, sgn, x_start, r_max, ov = 0.6, segs = 10, extend_to_flange = false) {
    x_end = min(RIB_TIP_X - 0.5, rib_side_x_at_z(p_side, EFF_DECK_T + 0.35));
    if (r_max >= 0.4 && x_end > x_start + 1.5) {
        x_full_raw = rib_side_x_at_z(p_side, EFF_DECK_T + r_max + 0.55) - 1.5;
        x_taper0   = max(x_start, min(x_end - 2.0, x_full_raw));
        n_tap      = 10;

        raw_xs = (x_taper0 > x_start + 0.5)
            ? concat([x_start, x_taper0],
                     [for (k = [1 : n_tap]) x_taper0 + (x_end - x_taper0) * (k / n_tap)])
            : [for (k = [0 : n_tap]) x_start + (x_end - x_start) * (k / n_tap)];

        stations = [
            for (x = raw_xs)
                let(
                    t_tap    = (x <= x_taper0) ? 0.0 : min(1.0, (x - x_taper0) / max(0.5, x_end - x_taper0)),
                    r_smooth = r_max * 0.5 * (1.0 + cos(180 * t_tap)),
                    z_avail  = rib_side_z_at_x(p_side, x, extend_to_flange) - EFF_DECK_T,
                    r_cap    = max(0.08, z_avail - 0.25),
                    rk       = max(0.08, min(r_smooth, r_cap))
                )
                [x, rk]
        ];

        ns  = len(stations);
        m   = segs + 4;
        eps = 0.02;

        // Cross-section in (u, v) = (+Y_out, +Z_up), CCW around interior cap center (-ov/2, -ov/2).
        // Shifted inward by eps=0.02 so arc endpoints sit strictly inside rib & deck (zero coplanarity).
        pts = concat(
            [for (s = stations)
                let(xk = s[0], rk = s[1],
                    loop = concat(
                        [[-ov, -ov], [rk - eps, -ov]],
                        [for (i = [0 : segs])
                            let(ang = 270 - 90 * (i / segs))
                            [(rk - eps) + rk * cos(ang), (rk - eps) + rk * sin(ang)]
                        ],
                        [[-ov, rk - eps]]
                    ))
                for (uv = loop) [xk, uv[0], uv[1]]
            ],
            [[stations[0][0], -ov / 2, -ov / 2],
             [stations[ns - 1][0], -ov / 2, -ov / 2]]
        );

        c0 = ns * m;
        c1 = ns * m + 1;
        b1 = (ns - 1) * m;

        cap0 = [for (i = [0 : m - 1]) [c0, i, (i + 1) % m]];
        cap1 = [for (i = [0 : m - 1]) [c1, b1 + (i + 1) % m, b1 + i]];

        sides = [
            for (k = [0 : ns - 2])
                for (i = [0 : m - 1])
                    let(
                        j = (i + 1) % m,
                        a = k * m + i,
                        b = k * m + j,
                        c = (k + 1) * m + j,
                        d = (k + 1) * m + i
                    )
                    for (tri = [[a, d, c], [a, c, b]]) tri
        ];

        translate([0, y_face, EFF_DECK_T])
            mirror([0, sgn < 0 ? 1 : 0, 0])
                polyhedron(points = pts, faces = concat(cap0, cap1, sides), convexity = 6);
    }
}

// Closed pure-triangle swept polyhedron for ANY (convex OR concave!) 2D XZ rib profile with
// exact 45-deg beveled side faces and mathematically positive end-cap fan triangles!
module beveled_rib_polyhedron(P_core, P_side_neg, P_side_pos, half_t, bv_neg, bv_pos) {
    n = len(P_core);
    cx = P_core[0][0] + min(1.5, (P_core[1][0] - P_core[0][0]) * 0.15);
    cz = (P_core[0][1] + min(P_side_neg[2][1], P_side_pos[2][1])) / 2;

    y0 = -half_t;
    y1 = -(half_t - bv_neg);
    y2 =  (half_t - bv_pos);
    y3 =  half_t;

    pts = concat(
        [for (p = P_side_neg) [p[0], y0, p[1]]],
        [for (p = P_core)     [p[0], y1, p[1]]],
        [for (p = P_core)     [p[0], y2, p[1]]],
        [for (p = P_side_pos) [p[0], y3, p[1]]],
        [[cx, y0, cz], [cx, y3, cz]]
    );

    c_neg = 4 * n;
    c_pos = 4 * n + 1;

    cap_neg = [for (i = [0 : n - 1]) [c_neg, (i + 1) % n, i]];
    cap_pos = [for (i = [0 : n - 1]) [c_pos, 3 * n + i, 3 * n + ((i + 1) % n)]];

    strip_01 = [for (i = [0 : n - 1]) let(j = (i + 1) % n)
        for (tri = [[i, j, n + j], [i, n + j, n + i]]) tri];
    strip_12 = [for (i = [0 : n - 1]) let(j = (i + 1) % n)
        for (tri = [[n + i, n + j, 2 * n + j], [n + i, 2 * n + j, 2 * n + i]]) tri];
    strip_23 = [for (i = [0 : n - 1]) let(j = (i + 1) % n)
        for (tri = [[2 * n + i, 2 * n + j, 3 * n + j], [2 * n + i, 3 * n + j, 3 * n + i]]) tri];

    polyhedron(
        points = pts,
        faces  = concat(cap_neg, cap_pos, strip_01, strip_12, strip_23),
        convexity = 6
    );
}


// =============================================================================
// 2D & 3D MAIN STRUCTURAL MODULES (ZERO SHARP 90-DEG CORNERS, SUPPORT-FREE)
// =============================================================================

module deck_footprint_2d(len_x, wid_y, rad, inset_front = 0, inset_side = 0, inset_back = 0) {
    x0 = inset_back;
    x1 = max(x0 + 4, len_x - inset_front);
    hy = max(2, wid_y / 2 - inset_side);
    r  = min(max(1.0, rad - max(inset_front, inset_side)), hy - 0.5, (x1 - x0) - 2);
    bc = max(0, FLANGE_BACK_CHAMFER - max(inset_back, inset_side));

    hull() {
        if (bc > 0.15) {
            polygon([
                [x0,      -(hy - bc)],
                [x0 + bc, -hy],
                [x0 + max(bc + 1.0, 3.0), -hy],
                [x0 + max(bc + 1.0, 3.0),  hy],
                [x0 + bc,  hy],
                [x0,       hy - bc]
            ]);
        } else {
            translate([x0, -hy]) square([min(4.0, (x1 - x0) * 0.25), 2 * hy]);
        }
        translate([x1 - r,  hy - r]) circle(r = r);
        translate([x1 - r, -hy + r]) circle(r = r);
    }
}

module horizontal_deck() {
    ch_b = min(BED_CHAMFER, EFF_DECK_T * 0.20);
    ch_t = min(DECK_TOP_CHAMFER, EFF_DECK_T * 0.28);
    x_st = HAS_FLANGE_EARS ? 1.5 : 0;

    translate([x_st, 0, 0])
        hull() {
            linear_extrude(height = 0.02)
                deck_footprint_2d(EFF_LENGTH - x_st, EFF_DECK_W, EFF_CORNER_R,
                                  inset_front = ch_b, inset_side = ch_b,
                                  inset_back = HAS_FLANGE_EARS ? 0 : ch_b);
            translate([0, 0, ch_b])
                linear_extrude(height = 0.02)
                    deck_footprint_2d(EFF_LENGTH - x_st, EFF_DECK_W, EFF_CORNER_R, 0, 0, 0);
            translate([0, 0, EFF_DECK_T - ch_t - 0.02])
                linear_extrude(height = 0.02)
                    deck_footprint_2d(EFF_LENGTH - x_st, EFF_DECK_W, EFF_CORNER_R, 0, 0, 0);
            translate([0, 0, EFF_DECK_T - 0.02])
                linear_extrude(height = 0.02)
                    deck_footprint_2d(EFF_LENGTH - x_st, EFF_DECK_W, EFF_CORNER_R,
                                      inset_front = ch_t, inset_side = ch_t, inset_back = 0);
        }
}

module flange_yz_envelope_2d(w, h) {
    hw = w / 2;
    r  = min(FLANGE_TOP_YZ_R, hw - 2.0, (h - EFF_DECK_T) * 0.30);
    ch = BED_CHAMFER;
    hull() {
        polygon([
            [-(hw - ch), 0],
            [ (hw - ch), 0],
            [ hw,        ch],
            [ hw,        h - r],
            [-hw,        h - r],
            [-hw,        ch]
        ]);
        translate([ hw - r, h - r]) circle(r = r);
        translate([-hw + r, h - r]) circle(r = r);
    }
}

module vertical_flange() {
    hw = EFF_FLANGE_W / 2;
    bc = FLANGE_BACK_CHAMFER;
    fr = min(FLANGE_FRONT_R, EFF_FLANGE_T * 0.35, hw - 2.0);
    tb = FLANGE_TOP_BEVEL;
    ch = BED_CHAMFER;
    z_start = HAS_FLANGE_EARS ? 0 : min(EFF_DECK_T - 1.5, ch + 0.6);

    intersection() {
        translate([0, 0, z_start - 0.5])
            linear_extrude(height = EFF_HEIGHT - z_start + 2)
                hull() {
                    polygon([
                        [0,  -(hw - bc)],
                        [bc, -hw],
                        [bc + 1, -hw],
                        [bc + 1,  hw],
                        [bc,  hw],
                        [0,   hw - bc]
                    ]);
                    translate([EFF_FLANGE_T - fr,  hw - fr]) circle(r = fr);
                    translate([EFF_FLANGE_T - fr, -hw + fr]) circle(r = fr);
                }

        translate([-1, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = EFF_FLANGE_T + 2)
                    flange_yz_envelope_2d(EFF_FLANGE_W, EFF_HEIGHT);

        rotate([90, 0, 0])
            linear_extrude(height = EFF_FLANGE_W + 4, center = true)
                polygon(HAS_FLANGE_EARS ? [
                    [ch,                 0],
                    [EFF_FLANGE_T,       0],
                    [EFF_FLANGE_T,       EFF_HEIGHT - tb],
                    [EFF_FLANGE_T - tb,  EFF_HEIGHT],
                    [tb,                 EFF_HEIGHT],
                    [0,                  EFF_HEIGHT - tb],
                    [0,                  ch]
                ] : [
                    [0,                  z_start],
                    [EFF_FLANGE_T,       z_start],
                    [EFF_FLANGE_T,       EFF_HEIGHT - tb],
                    [EFF_FLANGE_T - tb,  EFF_HEIGHT],
                    [tb,                 EFF_HEIGHT],
                    [0,                  EFF_HEIGHT - tb]
                ]);
    }

    // True concave circular horizontal flange-to-deck fillet
    ff = EFF_FLANGE_FILLET;
    f_span = RIB_SPAN_W - 2.0;
    if (ff >= 0.5 && f_span > 4) {
        translate([EFF_FLANGE_T, -f_span / 2, EFF_DECK_T])
            rotate([90, 0, 0])
                translate([0, 0, -f_span])
                    linear_extrude(height = f_span)
                        polygon(concave_fillet_pts(ff, ov = 0.6, segs = 12));
    }

    // Full-height concave XY transition fillets when flange is wider than deck (wide flange ears)
    if (HAS_FLANGE_EARS && EFF_EAR_FILLET >= 1.0) {
        er = EFF_EAR_FILLET;
        ear_z0 = ch + 0.1;
        for (sgn = [-1, 1]) {
            intersection() {
                translate([EFF_FLANGE_T, sgn * (EFF_DECK_W / 2), 0])
                    mirror([0, sgn < 0 ? 1 : 0, 0]) {
                        translate([0, 0, ear_z0])
                            linear_extrude(height = EFF_HEIGHT - ear_z0)
                                polygon(concave_fillet_pts(er, ov = 1.2, segs = 14));
                        translate([0, -ch, 0])
                            linear_extrude(height = ear_z0 + 0.1)
                                polygon(concave_fillet_pts(er, ov = 1.2, segs = 14));
                    }
                rotate([90, 0, 0])
                    linear_extrude(height = EFF_FLANGE_W + 4, center = true)
                        polygon([
                            [0, 0],
                            [EFF_FLANGE_T + er + 2, 0],
                            [EFF_FLANGE_T + er + 2, EFF_HEIGHT - tb],
                            [EFF_FLANGE_T - tb, EFF_HEIGHT],
                            [0, EFF_HEIGHT]
                        ]);
                translate([-1, 0, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height = EFF_FLANGE_T + er + 3)
                            flange_yz_envelope_2d(EFF_FLANGE_W, EFF_HEIGHT);
            }
        }
    }
}

// -----------------------------------------------------------------------------
// SMOOTH ZERO-90-DEG GUSSET RIB PROFILES (C1-TANGENT ELLIPTICAL & ROUNDED TRIANGLE)
// Returns [P_core, P_side, xj_runout] with curvature-guarded normal offsets!
// -----------------------------------------------------------------------------

function unit_vec(v) =
    let(m = sqrt(v[0] * v[0] + v[1] * v[1]))
    (m > 1e-6) ? [v[0] / m, v[1] / m] : [0, 1];

function elliptical_rib_loops(z_bot, bv) =
    let(
        x_back = max(FLANGE_BACK_CHAMFER + 0.6, min(3.0, EFF_FLANGE_T - 2.0)),
        z_top  = EFF_HEIGHT,
        x_tip  = RIB_TIP_X,
        dz_f   = max(8.0, z_top - EFF_DECK_T),
        x_foot = (dz_f / max(6.0, x_tip - RIB_FOOT_X) > 2.8)
                    ? min(RIB_FOOT_X, max(EFF_FLANGE_T + 2.0, x_tip - max(18.0, dz_f * 0.25)))
                    : RIB_FOOT_X,
        dx_f   = max(6.0, x_tip - x_foot),
        r_run  = min(RIB_RUNOUT_R, dx_f * 0.22, dz_f * 0.25),
        m_tan  = min(4.5, max(2.6 * (dz_f / dx_f), 1.55)),
        psi    = atan(m_tan),
        xj     = x_tip - r_run * sin(psi),
        zj     = EFF_DECK_T + r_run * (1 - cos(psi)),
        dx     = max(4.0, xj - x_foot),
        dz     = max(4.0, z_top - zj),
        k_val  = max(2.15, m_tan * dx / dz),
        s_raw  = 1.0 / (k_val - 1.0),
        s_curv = (dx * dx) / max(1.0, dz * max(0.5, bv) * 1.6) - 1.0,
        sin_t0 = min(0.88, max(0.08, min(s_raw, s_curv))),
        t0     = asin(sin_t0),
        a_semi = dx / max(0.2, cos(t0)),
        b_semi = dz / max(0.1, 1.0 - sin_t0),
        z_ce   = z_top - b_semi,

        r_top  = (a_semi * a_semi) / max(0.5, b_semi),
        r_bot  = (b_semi * b_semi) / max(0.5, a_semi),
        bv_x   = min(bv, r_top * 0.65),
        bv_z   = min(bv, r_bot * 0.65),

        n_run  = 10,
        n_arc  = max(22, round($fn * 0.6)),

        run_items = [
            for (i = [0 : n_run - 1])
                let(
                    ang = 270 - psi * (i / n_run),
                    pt  = [x_tip + r_run * cos(ang), (EFF_DECK_T + r_run) + r_run * sin(ang)],
                    nrm = [-cos(ang), -sin(ang)]
                )
                [pt, nrm]
        ],

        arc_items = [
            for (i = [0 : n_arc])
                let(
                    t   = t0 + (90 - t0) * (i / n_arc),
                    pt  = [x_foot + a_semi * cos(t), z_ce + b_semi * sin(t)],
                    nrm = unit_vec([b_semi * cos(t), a_semi * sin(t)])
                )
                [pt, nrm]
        ],

        top_pts = concat(run_items, arc_items),

        p_core = concat(
            [[x_back, z_bot], [x_tip, z_bot]],
            [for (it = top_pts) it[0]],
            [[x_back, z_top]]
        ),
        p_side = concat(
            [[x_back, z_bot], [x_tip, z_bot]],
            [for (it = top_pts) [
                max(x_foot, it[0][0] - bv_x * it[1][0]),
                min(z_top - bv_z, max(z_bot + 0.2, it[0][1] - bv_z * it[1][1]))
            ]],
            [[x_back, z_top - bv_z]]
        )
    )
    [p_core, p_side, xj];

function triangle_rib_loops(z_bot, bv) =
    let(
        x_back = max(FLANGE_BACK_CHAMFER + 0.6, min(3.0, EFF_FLANGE_T - 2.0)),
        z_top  = EFF_HEIGHT,
        x_foot = RIB_FOOT_X,
        x_tip  = RIB_TIP_X,
        dx_tot = max(8.0, x_tip - x_foot),
        dz_tot = max(10.0, z_top - EFF_DECK_T),
        r_max  = min(dx_tot, dz_tot) * 0.28,
        r_knee = min(TRI_KNEE_R, r_max),
        r_run  = min(RIB_RUNOUT_R, r_max),

        ck_x   = x_foot - r_knee * 0.5,
        ck_z   = z_top - r_knee,
        cr_x   = x_tip,
        cr_z   = EFF_DECK_T + r_run,
        ddx    = cr_x - ck_x,
        ddz    = cr_z - ck_z,
        dist   = sqrt(ddx * ddx + ddz * ddz),
        r_sum  = min(dist * 0.85, r_knee + r_run),
        base_a = atan2(-ddz, ddx),
        psi    = min(82, max(10, base_a + asin(min(0.85, r_sum / max(1, dist))))),
        xj     = cr_x - r_run * sin(psi),

        n_run  = 10,
        n_knee = 10,

        run_items = [
            for (i = [0 : n_run])
                let(
                    ang = 270 - psi * (i / n_run),
                    pt  = [cr_x + r_run * cos(ang), cr_z + r_run * sin(ang)],
                    nrm = [-cos(ang), -sin(ang)]
                )
                [pt, nrm]
        ],

        knee_items = [
            for (i = [0 : n_knee])
                let(
                    ang = (90 - psi) + psi * (i / n_knee),
                    pt  = [ck_x + r_knee * cos(ang), ck_z + r_knee * sin(ang)],
                    nrm = [cos(ang), sin(ang)]
                )
                [pt, nrm]
        ],

        top_pts = concat(run_items, knee_items),

        p_core = concat(
            [[x_back, z_bot], [x_tip, z_bot]],
            [for (it = top_pts) it[0]],
            [[x_back, z_top]]
        ),
        p_side = concat(
            [[x_back, z_bot], [x_tip, z_bot]],
            [for (it = top_pts) [it[0][0] - bv * it[1][0], max(z_bot + 0.2, it[0][1] - bv * it[1][1])]],
            [[x_back, z_top - bv]]
        )
    )
    [p_core, p_side, xj];

// Single zero-90-deg structural gusset rib centered at Y = y_pos:
//   - Swept 45-deg beveled smooth rib body (elliptical or rounded triangle)
//   - Flush outer wall down inside deck on outermost ribs (zero recessed groove!)
//   - True concave circular R3.0 horizontal rib-to-deck fillets tapering BEFORE xj AND
//     strictly intersected against p_side -> ZERO "shark fin" protrusion mathematically guaranteed!
//   - Outer R8.0 flared-wing fillets ALSO strictly intersected against p_side!
//   - Full-height true concave circular R4.0 vertical rib-to-flange fillets
module single_support_rib(y_pos) {
    is_neg_outer = (abs(y_pos + OUTER_RIB_Y) < 0.2);
    is_pos_outer = (abs(y_pos - OUTER_RIB_Y) < 0.2);
    is_outer     = is_neg_outer || is_pos_outer;

    bv = min(RIB_BEVEL, EFF_RIB_T * 0.28);
    flush_outer_deck = is_outer && !HAS_FLARED_WINGS;
    z_bot = flush_outer_deck ? min(EFF_DECK_T - DECK_TOP_CHAMFER - 0.8, BED_CHAMFER + 0.6)
                             : max(1.0, EFF_DECK_T - bv - 1.0);

    loops  = (RAW_RIB_STYLE == "Tapered Triangle")
                ? triangle_rib_loops(z_bot, bv)
                : elliptical_rib_loops(z_bot, bv);
    p_core = loops[0];
    p_side = loops[1];
    xj_run = loops[2];

    // 1. Main beveled rib solid (outermost ribs trimmed by exact flange YZ R4.0 top envelope)
    if (is_outer) {
        intersection() {
            translate([0, y_pos, 0])
                beveled_rib_polyhedron(p_core, p_side, p_side, EFF_RIB_T / 2, bv, bv);
            translate([-1, 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(height = EFF_LENGTH + 2)
                        flange_yz_envelope_2d(RIB_SPAN_W, EFF_HEIGHT);
        }
    } else {
        translate([0, y_pos, 0])
            beveled_rib_polyhedron(p_core, p_side, p_side, EFF_RIB_T / 2, bv, bv);
    }

    // 2. True concave circular horizontal rib-to-deck fillets (R3.0):
    //    Swept directly against p_side with C1 cosine taper ending strictly BEFORE p_side
    //    reaches the deck and capped >= 0.25 mm below p_side at every X -> ZERO shark fin
    //    and ZERO coplanar slivers on both Manifold and CGAL!
    rf = EFF_RIB_FILLET;
    ov = 0.6;

    if (!is_neg_outer) {
        swept_concave_fillet_x(p_side, y_pos - EFF_RIB_T / 2, -1, EFF_FLANGE_T - ov, rf, ov = ov, segs = 10, extend_to_flange = false);
    }

    if (!is_pos_outer) {
        swept_concave_fillet_x(p_side, y_pos + EFF_RIB_T / 2,  1, EFF_FLANGE_T - ov, rf, ov = ov, segs = 10, extend_to_flange = false);
    }

    // 3. Concave wing-transition fillet on OUTER side of outermost ribs when deck is flared
    //    Swept seamlessly from flange back chamfer along flange + outer rib, capped strictly below p_side!
    if (HAS_FLARED_WINGS && EFF_WING_FILLET >= 1.0 && is_outer) {
        wf = EFF_WING_FILLET;
        sgn = is_pos_outer ? 1 : -1;
        y_face = sgn * (RIB_SPAN_W / 2);
        swept_concave_fillet_x(p_side, y_face, sgn, FLANGE_BACK_CHAMFER + 0.1, wf, ov = 0.8, segs = 14, extend_to_flange = true);
    }

    // 4. Full-height true concave circular VERTICAL rib-to-flange fillets (R4.0)
    vf = FINAL_VERT_RIB_FILLET;
    vf_taper = min(vf, max(2.0, (EFF_HEIGHT - FLANGE_TOP_BEVEL - EFF_DECK_T) * 0.22));
    vf_h = max(2.0, (EFF_HEIGHT - FLANGE_TOP_BEVEL - vf_taper) - (EFF_DECK_T - ov));
    if (vf >= 0.8) {
        if (!is_neg_outer) {
            translate([EFF_FLANGE_T, y_pos - EFF_RIB_T / 2, EFF_DECK_T - ov])
                mirror([0, 1, 0]) {
                    linear_extrude(height = vf_h)
                        polygon(concave_fillet_pts(vf, ov = ov, segs = 12));
                    translate([0, 0, vf_h - 0.15])
                        linear_extrude(height = vf_taper + 0.15, scale = 0.05, slices = 8)
                            polygon(concave_fillet_pts(vf, ov = ov, segs = 12));
                }
        }
        if (!is_pos_outer) {
            translate([EFF_FLANGE_T, y_pos + EFF_RIB_T / 2, EFF_DECK_T - ov]) {
                linear_extrude(height = vf_h)
                    polygon(concave_fillet_pts(vf, ov = ov, segs = 12));
                translate([0, 0, vf_h - 0.15])
                    linear_extrude(height = vf_taper + 0.15, scale = 0.05, slices = 8)
                        polygon(concave_fillet_pts(vf, ov = ov, segs = 12));
            }
        }
    }
}

// -----------------------------------------------------------------------------
// SUPPORT-FREE FASTENER CUTTERS WITH 0.6 MM 45-DEG ENTRY CHAMFERS
// -----------------------------------------------------------------------------

module gothic_arch_2d(d) {
    r  = d / 2;
    rt = min(0.35, r * 0.14);
    hull() {
        circle(r = r);
        translate([0, (r - rt) * 1.414214]) circle(r = rt, $fn = 12);
    }
}

module flange_bolt_cutter(y_pos, z_pos) {
    hc = HOLE_CHAMFER;
    use_arch = (FLG_THRU_D >= 6.0);

    translate([0, y_pos, z_pos]) {
        rotate([0, 90, 0])
            rotate([0, 0, 90])
                translate([0, 0, -1.0])
                    linear_extrude(height = EFF_FLANGE_T + 3.0)
                        if (use_arch) gothic_arch_2d(FLG_THRU_D);
                        else circle(d = FLG_THRU_D);

        rotate([0, 90, 0])
            rotate([0, 0, 90])
                hull() {
                    translate([0, 0, -0.3])
                        linear_extrude(height = 0.02)
                            if (use_arch) gothic_arch_2d(FLG_THRU_D + 2 * (hc + 0.3));
                            else circle(d = FLG_THRU_D + 2 * (hc + 0.3));
                    translate([0, 0, hc])
                        linear_extrude(height = 0.02)
                            if (use_arch) gothic_arch_2d(FLG_THRU_D);
                            else circle(d = FLG_THRU_D);
                }

        if (FLG_EFF_STYLE == "Counterbore") {
            cb_start_x = EFF_FLANGE_T - FLG_EFF_CB_DP;
            translate([cb_start_x, 0, 0])
                rotate([0, 90, 0])
                    rotate([0, 0, 90])
                        linear_extrude(height = FLG_EFF_CB_DP + BAY_FLANGE_FILLET_X + 4.0)
                            gothic_arch_2d(FLG_CB_D);

            rotate([0, 90, 0])
                rotate([0, 0, 90])
                    hull() {
                        translate([0, 0, EFF_FLANGE_T - hc])
                            linear_extrude(height = 0.02)
                                gothic_arch_2d(FLG_CB_D);
                        translate([0, 0, EFF_FLANGE_T + 0.4])
                            linear_extrude(height = 0.02)
                                gothic_arch_2d(FLG_CB_D + 2 * (hc + 0.4));
                    }
        }

        if (FLG_EFF_STYLE == "Countersink") {
            cs_start_x = EFF_FLANGE_T - FLG_EFF_CS_DP;
            translate([cs_start_x, 0, 0])
                rotate([0, 90, 0]) {
                    cylinder(h = FLG_EFF_CS_DP + 0.3, d1 = FLG_THRU_D, d2 = FLG_EFF_CS_D + 0.6);
                    translate([0, 0, FLG_EFF_CS_DP + 0.25])
                        cylinder(h = BAY_FLANGE_FILLET_X + 4.0, d = FLG_EFF_CS_D + 0.6);
                }
        }

        if (FLG_EFF_STYLE == "Plain Through-Hole") {
            rotate([0, 90, 0])
                rotate([0, 0, 90])
                    hull() {
                        translate([0, 0, EFF_FLANGE_T - hc])
                            linear_extrude(height = 0.02)
                                if (use_arch) gothic_arch_2d(FLG_THRU_D);
                                else circle(d = FLG_THRU_D);
                        translate([0, 0, EFF_FLANGE_T + 0.4])
                            linear_extrude(height = 0.02)
                                if (use_arch) gothic_arch_2d(FLG_THRU_D + 2 * (hc + 0.4));
                                else circle(d = FLG_THRU_D + 2 * (hc + 0.4));
                    }
        }
    }
}

module hole_or_slot_2d(d, slot_travel) {
    if (slot_travel <= 0.1) {
        circle(d = d);
    } else {
        hull() {
            translate([-slot_travel / 2, 0]) circle(d = d);
            translate([ slot_travel / 2, 0]) circle(d = d);
        }
    }
}

module vertical_opening_chamfer(d, slot_travel, z_face, is_top) {
    hc = HOLE_CHAMFER;
    ext = 0.3;
    if (is_top) {
        hull() {
            translate([0, 0, z_face - hc])
                linear_extrude(height = 0.02)
                    hole_or_slot_2d(d, slot_travel);
            translate([0, 0, z_face + ext])
                linear_extrude(height = 0.02)
                    hole_or_slot_2d(d + 2 * (hc + ext), slot_travel);
        }
    } else {
        hull() {
            translate([0, 0, z_face - ext])
                linear_extrude(height = 0.02)
                    hole_or_slot_2d(d + 2 * (hc + ext), slot_travel);
            translate([0, 0, z_face + hc])
                linear_extrude(height = 0.02)
                    hole_or_slot_2d(d, slot_travel);
        }
    }
}

module device_hole_cutter(hx, hy, slot_travel) {
    translate([hx, hy, 0]) {
        translate([0, 0, -1.0])
            linear_extrude(height = EFF_DECK_T + 2.0)
                hole_or_slot_2d(DEV_THRU_D, slot_travel);

        if (EFF_DEV_CBORE) {
            if (!DEV_CB_BOTTOM) {
                translate([0, 0, EFF_DECK_T - DEV_CB_NOM_DP])
                    linear_extrude(height = DEV_CB_NOM_DP + 2.0)
                        hole_or_slot_2d(DEV_CB_D, slot_travel);
                vertical_opening_chamfer(DEV_CB_D,   slot_travel, EFF_DECK_T, true);
                vertical_opening_chamfer(DEV_THRU_D, slot_travel, 0,          false);
            } else {
                translate([0, 0, -1.0])
                    linear_extrude(height = DEV_CB_NOM_DP + 1.0)
                        hole_or_slot_2d(DEV_CB_D, slot_travel);

                translate([0, 0, DEV_CB_NOM_DP - 0.20])
                    linear_extrude(height = 0.40)
                        intersection() {
                            hole_or_slot_2d(max(DEV_THRU_D + 0.4, DEV_CB_D - 0.15), slot_travel);
                            square([DEV_CB_D + slot_travel + 2, DEV_THRU_D + 0.15], center = true);
                        }

                translate([0, 0, DEV_CB_NOM_DP])
                    linear_extrude(height = 0.40)
                        square([DEV_THRU_D + slot_travel + 0.08, DEV_THRU_D + 0.08], center = true);

                vertical_opening_chamfer(DEV_CB_D,   slot_travel, 0,          false);
                vertical_opening_chamfer(DEV_THRU_D, slot_travel, EFF_DECK_T, true);
            }
        } else {
            vertical_opening_chamfer(DEV_THRU_D, slot_travel, EFF_DECK_T, true);
            vertical_opening_chamfer(DEV_THRU_D, slot_travel, 0,          false);
        }
    }
}

// -----------------------------------------------------------------------------
// ADAPTIVE BRANDING ENGRAVING CUTTER ("Happy World Developer" / "HWD")
// -----------------------------------------------------------------------------
module branding_text_2d() {
    if (ENGRAVE_MODE == 3) {
        text("Happy World Developer", size = ENGRAVE_SIZE, font = BRAND_FONT,
             halign = "center", valign = "center");
    } else if (ENGRAVE_MODE == 2) {
        pitch = ENGRAVE_SIZE * 1.45;
        translate([0,  pitch / 2])
            text("Happy World", size = ENGRAVE_SIZE, font = BRAND_FONT,
                 halign = "center", valign = "center");
        translate([0, -pitch / 2])
            text("Developer", size = ENGRAVE_SIZE, font = BRAND_FONT,
                 halign = "center", valign = "center");
    } else if (ENGRAVE_MODE == 1) {
        text("HWD", size = ENGRAVE_SIZE, font = BRAND_FONT,
             halign = "center", valign = "center");
    }
}

module branding_engraving_cutter() {
    if (ENGRAVE_MODE > 0) {
        if (branding_placement == "Bottom Face (Build Plate)") {
            translate([ENGRAVE_CX, ENGRAVE_CY, -EPS])
                linear_extrude(height = EFF_ENGRAVE_DEPTH + EPS)
                    rotate([0, 0, ENGRAVE_ROT])
                        mirror([0, 1, 0])
                            branding_text_2d();
        } else if (branding_placement == "Top Bay (Rib Side)") {
            translate([ENGRAVE_CX, ENGRAVE_CY, EFF_DECK_T - EFF_ENGRAVE_DEPTH])
                linear_extrude(height = EFF_ENGRAVE_DEPTH + EPS)
                    rotate([0, 0, ENGRAVE_ROT])
                        branding_text_2d();
        }
    }
}

// -----------------------------------------------------------------------------
// TOP-LEVEL SOLID ASSEMBLY (Centered in X & Y on Build Plate at Z = 0)
// -----------------------------------------------------------------------------
module simrig_l_mount() {
    translate([-EFF_LENGTH / 2, 0, 0]) {
        difference() {
            union() {
                horizontal_deck();
                vertical_flange();
                for (y_rib = RIB_YS) {
                    single_support_rib(y_rib);
                }
            }

            for (z_row = FLG_ROW_ZS) {
                for (y_col = FLG_COL_YS) {
                    flange_bolt_cutter(y_col, z_row);
                }
            }

            for (f = DEV_FEATURES) {
                device_hole_cutter(f[0], f[1], f[2]);
            }

            branding_engraving_cutter();
        }
    }
}

// Render final watertight, zero-90-deg, support-free solid
simrig_l_mount();
