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

## Connector Compatibility

All dovetail pockets match the uploaded reference system directly:
- **Opening width:** `15.00 mm`
- **Entry collar:** `0.40 mm` straight
- **Flare:** `2.00 mm` deep → `17.80 mm` wide (`2.40 mm` total depth)
- **Slot height:** `20.50 mm` down from top rim (fits existing `20.30 mm` clips flush!) with a `45°` support-free sloped bottom
- **200×50×30 slots:** 4 evenly spaced on each `200 mm` side (`X = 25, 75, 125, 175 mm`), 1 centered on each `50 mm` end (`Y = 25 mm`)
- **70×50×30 slots:** 1 centered on each `70 mm` side (`X = 35 mm`), 1 centered on each `50 mm` end (`Y = 25 mm`)

## Recommended Print Settings (Anycubic Kobra X)

- **Supports:** Off (`0%`)
- **Layer height:** `0.20–0.28 mm`
- **Walls:** `3` perimeters
- **Infill:** `15%` Gyroid
- **Material:** PLA / PETG
