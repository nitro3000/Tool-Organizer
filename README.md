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

## Connector Compatibility

All side grooves run **full height from bottom (`Z = 0`) to top (`Z = 30 mm`) with no bottom capping** (open at both top and bottom):
- **Opening width:** `15.00 mm`
- **Entry collar:** `0.40 mm` straight
- **Flare:** `2.00 mm` deep → `17.80 mm` wide (`2.40 mm` total depth)
- **Slot height:** `30.00 mm` full-length through-groove (open top and bottom, no bottom cap)
- **200×50×30 slots:** 4 evenly spaced on each `200 mm` side (`X = 25, 75, 125, 175 mm`), 1 centered on each `50 mm` end (`Y = 25 mm`)
- **70×50×30 slots:** 1 centered on each `70 mm` side (`X = 35 mm`), 1 centered on each `50 mm` end (`Y = 25 mm`)

## Recommended Print Settings (Anycubic Kobra X)

- **Supports:** Off (`0%`)
- **Layer height:** `0.20–0.28 mm`
- **Walls:** `3` perimeters
- **Infill:** `15%` Gyroid
- **Material:** PLA / PETG
