# Tool-Organizer — Modular Interlocking Bins

Parametric 3D-printable tool organizer bins matching the exact dovetail connector system from `Container50x50.stl`, `Containers200x50_wavy.STL`, and `Connector_fit.STL` / `Connector_fit_extra.STL` / `Connector_loose.stl`.

## Previews

| `200 × 50 × 30 mm` | `70 × 50 × 30 mm` | Interlocked w/ `Connector_fit.STL` |
| :---: | :---: | :---: |
| ![200x50x30](images/preview_200x50x30.png) | ![70x50x30](images/preview_70x50x30.png) | ![Interlocked](images/preview_interlocked.png) |

## New Remodeled Files (`0%` Supports)

| Size | 3MF (recommended) | STL | Volume (100% solid) |
| :--- | :--- | :--- | :---: |
| **`200 × 50 × 30 mm`** | [`organizer_200x50x30.3mf`](organizer_200x50x30.3mf) | [`organizer_200x50x30.stl`](organizer_200x50x30.stl) | `78.9 cm³` (~98 g PLA) |
| **`70 × 50 × 30 mm`** | [`organizer_70x50x30.3mf`](organizer_70x50x30.3mf) | [`organizer_70x50x30.stl`](organizer_70x50x30.stl) | `33.0 cm³` (~41 g PLA) |

- **Parametric OpenSCAD source:** [`modular_organizer.scad`](modular_organizer.scad)

## Matching Butterfly Connectors (`0%` Supports — Open Top & Bottom)

Solid butterfly connectors extruded straight from bottom to top (no `hull()` taper/capping), so the waist grooves stay sharp and slide smoothly into the full-height bin grooves from either end.

![Connector preview](images/preview_connector.png)

| Fit Variant | 3MF | STL | Width × Thick × Height |
| :--- | :--- | :--- | :---: |
| **Standard snug (`fit`)** | [`connector_fit.3mf`](connector_fit.3mf) | [`connector_fit.stl`](connector_fit.stl) | `16.60 × 4.72 × 20.00 mm` |
| **Press fit (`tight`)** | [`connector_tight.3mf`](connector_tight.3mf) | [`connector_tight.stl`](connector_tight.stl) | `16.93 × 4.90 × 20.00 mm` |
| **Easy slide (`loose`)** | [`connector_loose.3mf`](connector_loose.3mf) | [`connector_loose.stl`](connector_loose.stl) | `16.19 × 4.50 × 20.00 mm` |

- **Parametric connector source:** [`organizer_connector.scad`](organizer_connector.scad)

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

- **Verified Kobra X fit:** `connector_tight` (`c_w = 0.12 mm`, `half_t = 2.45 mm`, `16.93 × 4.90 × 20.00 mm`)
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
