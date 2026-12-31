# Tool-Organizer — Modular Interlocking Bins

Parametric 3D-printable tool organizer bins matching the exact dovetail connector system from `Container50x50.stl`, `Containers200x50_wavy.STL`, and `Connector_fit.STL` / `Connector_fit_extra.STL` / `Connector_loose.stl`.

## Previews

| `200 × 50 × 30 mm` | `70 × 50 × 30 mm` | `270 mm` Puzzle Alignment (`200+70` × `150+120`) |
| :---: | :---: | :---: |
| ![200x50x30](images/preview_200x50x30.png) | ![70x50x30](images/preview_70x50x30.png) | ![270mm Puzzle](images/preview_puzzle_270_top.png) |

| `150 × 100 × 30 mm` | `120 × 100 × 30 mm` |
| :---: | :---: |
| ![150x100x30](images/preview_150x100x30.png) | ![120x100x30](images/preview_120x100x30.png) |

## New Remodeled Files (`0%` Supports)

| Size | 3MF (recommended) | STL | Drawer Span (`X`) | Local X / Y Grooves (mm) | Volume (100% solid) |
| :--- | :--- | :--- | :---: | :---: | :---: |
| **`200 × 50 × 30 mm`** | [`organizer_200x50x30.3mf`](organizer_200x50x30.3mf) | [`organizer_200x50x30.stl`](organizer_200x50x30.stl) | `0..200` | `[25, 75, 125, 175]` / `[25]` | `78.9 cm³` (~98 g PLA) |
| **`70 × 50 × 30 mm`** | [`organizer_70x50x30.3mf`](organizer_70x50x30.3mf) | [`organizer_70x50x30.stl`](organizer_70x50x30.stl) | `200..270` | `[35]` / `[25]` | `33.0 cm³` (~41 g PLA) |
| **`150 × 100 × 30 mm`** | [`organizer_150x100x30.3mf`](organizer_150x100x30.3mf) | [`organizer_150x100x30.stl`](organizer_150x100x30.stl) | `0..150` | `[25, 75, 125]` / `[25, 75]` | `91.8 cm³` (~114 g PLA) |
| **`120 × 100 × 30 mm`** | [`organizer_120x100x30.3mf`](organizer_120x100x30.3mf) | [`organizer_120x100x30.stl`](organizer_120x100x30.stl) | `150..270` | `[25, 85]` / `[25, 75]` | `77.5 cm³` (~96 g PLA) |
| **`270 × 30 × 30 mm` Hex Strip (46 bits + 10 magnets)** | [`hex_bit_strip_270x30x30.3mf`](hex_bit_strip_270x30x30.3mf) | [`hex_bit_strip_270x30x30.stl`](hex_bit_strip_270x30x30.stl) | `0..270` | `[25, 75, 125, 175, 235]` / `[15]` | `202.2 cm³` (~80 g @ 10%) |
| **`270 × 30 × 17 mm` Low-Profile Hex Strip (fast)** | [`hex_bit_strip_270x30x17.3mf`](hex_bit_strip_270x30x17.3mf) | [`hex_bit_strip_270x30x17.stl`](hex_bit_strip_270x30x17.stl) | `0..270` | `[25, 75, 125, 175, 235]` / `[15]` | `104.1 cm³` (~42 g @ 10%) |

- **Parametric OpenSCAD sources:** [`modular_organizer.scad`](modular_organizer.scad) · [`organizer_hex_bit_strip.scad`](organizer_hex_bit_strip.scad)

## Matching Butterfly Connectors (`0%` Supports — Full-Height `29.5 mm`, Tight Default)

Solid butterfly connectors extruded straight from bottom to top (no `hull()` taper/capping), extended to **`29.5 mm`** to span the full height of the `30.0 mm` bins. **`tight`** (`c_w = 0.12 mm`, `half_t = 2.45 mm`) is the verified default for the Anycubic Kobra X.

| Single `29.5 mm` Tight Connector | Magnetic Tight (`2× Ø10×3 mm`) | `20×` Tight Plate (`89 × 57 mm`) |
| :---: | :---: | :---: |
| ![Connector preview](images/preview_connector.png) | ![Magnetic connector](images/preview_connector_magnetic.png) | ![20x Connector Plate](images/preview_connector_plate_20x.png) |

| Variant / Plate | 3MF (recommended) | STL | Dimensions | Mass (100% PLA) |
| :--- | :--- | :--- | :---: | :---: |
| **`tight` *(default, single)*** | [`connector_tight.3mf`](connector_tight.3mf) | [`connector_tight.stl`](connector_tight.stl) | `16.93 × 4.90 × 29.50 mm` | `~2.8 g` |
| **`tight` low-profile (`16.5 mm`)** *(for 17 mm strip)* | [`connector_tight_16.5mm.3mf`](connector_tight_16.5mm.3mf) | [`connector_tight_16.5mm.stl`](connector_tight_16.5mm.stl) | `16.93 × 4.90 × 16.50 mm` | `~1.6 g` |
| **`tight` magnetic (`2× Ø10×3 mm`)** | [`connector_tight_magnetic.3mf`](connector_tight_magnetic.3mf) | [`connector_tight_magnetic.stl`](connector_tight_magnetic.stl) | `16.93 × 29.50 × 4.90 mm` *(flat)* | `~2.2 g` |
| **`tight` 10× plate (`2×5`)** | [`connector_tight_plate_10x.3mf`](connector_tight_plate_10x.3mf) | [`connector_tight_plate_10x.stl`](connector_tight_plate_10x.stl) | `40.93 × 56.90 × 29.50 mm` | `~28.1 g` |
| **`tight` 20× plate (`4×5`)** | [`connector_tight_plate_20x.3mf`](connector_tight_plate_20x.3mf) | [`connector_tight_plate_20x.stl`](connector_tight_plate_20x.stl) | `88.93 × 56.90 × 29.50 mm` | `~56.2 g` |
| **`fit` (standard snug)** | [`connector_fit.3mf`](connector_fit.3mf) | [`connector_fit.stl`](connector_fit.stl) | `16.60 × 4.72 × 29.50 mm` | `~2.7 g` |
| **`loose` (easy slide)** | [`connector_loose.3mf`](connector_loose.3mf) | [`connector_loose.stl`](connector_loose.stl) | `16.19 × 4.50 × 29.50 mm` | `~2.5 g` |

- **Parametric connector source:** [`organizer_connector.scad`](organizer_connector.scad)

## One-Sided Magnetic Wall Bracket / End Cap (`0%` Supports)

Sticks flat onto any metal wall / toolbox via **two `Ø10 × 3 mm` round magnets**, letting you slide any organizer bin straight down onto the one-sided `tight` dovetail rail until it rests on the integrated **`3.0 mm` bottom stopper ledge** (`6.0 mm` under the bin).

| Front (One-Sided Dovetail + Bottom Stopper) | Back (`2× Ø10×3 mm` Magnet Pockets) | Mounted on `70×50×30` Bin |
| :---: | :---: | :---: |
| ![Bracket front](images/preview_bracket_front.png) | ![Bracket back](images/preview_bracket_back.png) | ![Bracket mounted](images/preview_bracket_assembly_bottom.png) |

| File | Format | Print Dimensions (Flat on Back) | Mass (100% PLA) |
| :--- | :---: | :---: | :---: |
| [`magnetic_wall_bracket.3mf`](magnetic_wall_bracket.3mf) | 3MF *(recommended)* | `20.00 × 32.50 × 8.40 mm` | `~3.1 g` |
| [`magnetic_wall_bracket.stl`](magnetic_wall_bracket.stl) | STL | `20.00 × 32.50 × 8.40 mm` | `~3.1 g` |

- **Parametric bracket source:** [`organizer_magnetic_bracket.scad`](organizer_magnetic_bracket.scad)

## 270 mm Drawer Master Puzzle Grid (Design Rule)

The drawer depth is **`270 mm`** (`200 + 70 mm`). Every new bin size in this project inherits its side-groove positions from a single fixed **Master Puzzle Grid** so that any combination of bins totaling `270 mm` locks together with **flush front (`0 mm`) and back (`270 mm`) edges**:

- **Master X groove coordinates (front `0 mm` → back `270 mm`):** `[25, 75, 125, 175, 235]` mm
  - Front `0–200 mm` zone: `25, 75, 125, 175 mm` (`50 mm` pitch)
  - Back `200–270 mm` zone: `235 mm` (`35 mm` from the back wall, `60 mm` after `175 mm`)
- **Master Y groove coordinates (column widths in multiples of `50 mm`):** `25, 75, 125, ...` (`25 + 50k` mm)
- **Rule for any bin spanning `[x_start, x_start + len]`:** include every master X groove at least `15 mm` from the bin ends (grooves are **not** evenly spaced when a bin enters the back `200–270 mm` zone).

| Example 270 mm Column Layout | Bin Spans (`X`) | Local X Grooves (mm) | Front/Back Edges |
| :--- | :--- | :--- | :---: |
| **`200 + 70`** *(anchor)* | `[0..200]` + `[200..270]` | `[25, 75, 125, 175]` + `[35]` | Flush (`0` & `270`) |
| **`100 + 100 + 70`** | `[0..100]` + `[100..200]` + `[200..270]` | `[25, 75]` + `[25, 75]` + `[35]` | Flush (`0` & `270`) |
| **`100 + 170`** | `[0..100]` + `[100..270]` | `[25, 75]` + `[25, 75, 135]` | Flush (`0` & `270`) |
| **`150 + 120`** | `[0..150]` + `[150..270]` | `[25, 75, 125]` + `[25, 85]` | Flush (`0` & `270`) |
| **`270` (full depth)** | `[0..270]` | `[25, 75, 125, 175, 235]` | Flush (`0` & `270`) |

## Connector Compatibility

- **Verified Kobra X fit:** `connector_tight` (`c_w = 0.12 mm`, `half_t = 2.45 mm`, `16.93 × 4.90 × 29.50 mm`)
- All side grooves run **full height from bottom (`Z = 0`) to top (`Z = 30 mm`) with no bottom capping** (open at both top and bottom):
  - **Opening width:** `15.00 mm`
  - **Entry collar:** `0.40 mm` straight
  - **Flare:** `2.00 mm` deep → `17.80 mm` wide (`2.40 mm` total depth)
  - **Slot height:** `30.00 mm` full-length through-groove (open top and bottom, no bottom cap)

## Recommended Print Settings (Anycubic Kobra X)

- **Supports:** Off (`0%`)
- **Layer height:** `0.20–0.28 mm`
- **Walls:** `3` perimeters
- **Infill:** `15%` Gyroid
- **Material:** PLA / PETG
