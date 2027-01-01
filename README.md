<div align="center">

# 💖 Universal SimRig & Extrusion L-Mount Generator
**Free • Pure Native OpenSCAD • 100% Local-First • Zero Supports**

[![Download .SCAD](https://img.shields.io/badge/Download-.SCAD_Offline-FF00FF?style=for-the-badge&logo=openscad&logoColor=white)](https://github.com/happyworlddeveloper/universal-simrig-l-mount/releases/latest)
[![MakerWorld](https://img.shields.io/badge/Customize_Online-MakerWorld-00E5FF?style=for-the-badge&logoColor=0D0D12)](https://makerworld.com/en/models/3841748-universal-simrig-extrusion-l-mount-generator#profileId-4438255)
[![Verified Presets](https://img.shields.io/badge/15_Verified-Presets-FF69B4?style=for-the-badge)](docs/PRESETS_REFERENCE.md)
[![License](https://img.shields.io/badge/License-CC_BY--NC--SA_4.0-0D0D12?style=for-the-badge)](LICENSE)

*We don't track; we empower — **Mission: Developing a happy world 💖***

<br/>

<img src="images/cover_web.jpg" alt="Happy World Developer Universal SimRig L-Mount" width="88%" />

</div>

# Universal SimRig & Extrusion L-Mount Generator

![Universal SimRig L-Mount Hero](images/cover_web.jpg)

A rock-solid, **100% support-free**, zero-90°-corner parametric L-bracket generator for **4040, 4080, and 40120 aluminium extrusion** sim rigs, flight cockpits, and workstations — written in **100% pure native OpenSCAD** with **zero external libraries**.

Built by **[Happy World Developer](https://www.happyworlddeveloper.com)** following a strict **Local-First** philosophy: customize in the browser on MakerWorld, or download the standalone `.scad` file and generate mounts **100% offline forever**.

---

## Quick Download (Offline Use in OpenSCAD)

1. Go to the **[Latest Release](https://github.com/happyworlddeveloper/universal-simrig-l-mount/releases/latest)** and download **`hwd_universal_simrig_l_mount.scad`** (and the optional **Visual User Guide PDF**).
2. Install free, open-source **[OpenSCAD](https://openscad.org/)** (Windows, macOS, or Linux — version `2021.01` or newer).
3. Open `hwd_universal_simrig_l_mount.scad` in OpenSCAD — **no library installation required**.
4. Open the **Customizer** panel (`Window → Customizer`), select your printer, hardware preset (or Custom mode), and settings.
5. Press **F6** (Render), then **F7** (Export as STL / 3MF).

> **Prefer browser customization?** Customize directly online via **[MakerWorld Parametric Model Maker](https://makerworld.com/en/models/3841748-universal-simrig-extrusion-l-mount-generator#profileId-4438255)**.

---

## Key Features

- **15 Blueprint-Verified Hardware Presets (Zero Guessing):** Every bolt pattern is verified against official manufacturer drawings and checked to `0.00 mm` on exported STL cross-sections.
- **14 of 15 Presets Fit Bambu Lab A1 Mini:** Built-in hard geometric bed clamping supports the full Bambu Lab lineup (**A1 Mini, A1, P1P/P1S, P2S, X1/X1C/X1E, H2S, H2D/H2D Pro, H2C**) plus a **Custom Printer** tab — without ever silently shrinking real hardware bolt spacing.
- **1-Click Left & Right HOSAS Mirroring:** Cleanly mirrors diagonal/asymmetric mounts like the **Thrustmaster T.16000M FCS** for dual-stick rigs.
- **Zero Sharp 90° Corners:** True concave circular fillets at flange-to-deck (`R4.0`), rib-to-deck (`R3.0` C1-cosine tapered), vertical rib-to-flange (`R4.0`), and width transitions (`R8.0`), plus `0.6 mm` chamfered hole entries.
- **Auto-Scaling Support Ribs:** Wider plates automatically add symmetric intermediate gusset ribs while mathematically avoiding every mounting hole, counterbore, and hex-key wrench tunnel.
- **100% Support-Free Print-First Geometry:** Prints completely flat on the build plate (`Z = 0`) with 45° gothic-arch horizontal bores and 2-layer stepped bridges for bottom counterbores, then flips **180°** to bolt flush onto your rig.
- **Adaptive Branding:** Clean `0.6 mm` engraved **Happy World Developer** signature (auto-switches to **HWD** on compact mounts, hides beneath mounted hardware, or can be switched **Off**).

---

## Included Verified Presets

Full blueprint dimensions, bolt specs, and sources are documented in **[docs/PRESETS_REFERENCE.md](docs/PRESETS_REFERENCE.md)**.

| Category | Verified Presets |
|---|---|
| **Flight Sim / HOTAS** | Thrustmaster T.16000M FCS / Airbus TCA / SOL-R *(L/R mirrored)*, Thrustmaster TWCS Throttle, Logitech G / Saitek X56 *(4080 Rail Pair)*, Thrustmaster Warthog Stick / AVA Base, Thrustmaster Warthog / WinWing Orion2 Throttle *(300mm+ bed)*, VKB Gladiator NXT / NXT EVO |
| **Sim Racing** | Simagic DS-8X Shifter, Simagic TB-1 Handbrake, Fanatec Podium / CSW Base (4-Hole), Logitech G Driving Force Shifter (G29/G920/G923), Logitech G RS Shifter & Handbrake |
| **Rig Accessories** | VESA 75 × 75 mm, VESA 100 × 100 mm, AMPS 4-Hole Universal (30 × 38 mm), 40-Series Profile Cross-Mount (40 × 40 mm M8) |
| **Custom Mode** | **7 Universal Templates** (`4-Hole Grid`, `Single Hole`, `Hole + Slot`, `Dual X`, `Dual Y`, `Dual Slots`, `Single Slot`) with `M2`–`M8` fasteners |

---

## Recommended Print Settings

- **Orientation:** Print **flat on the horizontal deck (`Z = 0`)** — do not rotate. Flip **180°** after printing so the flat deck is on top and ribs support from underneath.
- **Material:** PETG, PLA+, ABS, or ASA *(PETG or PLA+ recommended)*
- **Nozzle / Layer Height:** `0.4 mm` nozzle / `0.20 mm` layers
- **Walls / Shells:** `4–5` wall loops • `5` top & `5` bottom layers
- **Infill:** `25%–40%` Gyroid
- **Supports & Brim:** **Supports OFF (`0%`)** • No brim needed (`0.8 mm` built-in bed chamfer)

---

## Request a New Verified Preset

Want your joystick, throttle, shifter, or handbrake added as an official preset?
Open a **GitHub Issue** with:
1. Device brand and exact model name
2. Link to the official manufacturer drilling template / manual (or caliper-verified center-to-center hole spacing in `mm`)
3. Bolt size (`M4`, `M5`, `M6`, etc.)

In the meantime, you can print it today using **Custom / Universal** mode in Tab 2!

---

## License

Released under **[Creative Commons Attribution-NonCommercial-ShareAlike 4.0 (CC BY-NC-SA 4.0)](LICENSE)**.
Free to download, customize, print, and share non-commercially with credit to **Happy World Developer**. Commercial resale of the source code or printed brackets requires prior permission (`contact@happyworlddeveloper.com`).

---

<div align="center">

### Made with 💖 by [Happy World Developer](https://www.happyworlddeveloper.com)
*Joyful, privacy-first, local-first software & free 3D-printable tools.*

[![Website](https://img.shields.io/badge/Website-happyworlddeveloper.com-FF00FF?style=flat-square)](https://www.happyworlddeveloper.com)
[![Contact](https://img.shields.io/badge/Contact-contact@happyworlddeveloper.com-FF69B4?style=flat-square)](mailto:contact@happyworlddeveloper.com)

</div>
