# Minecraft Gift Card Holder (Chest)

This is a 3D-printable box for a Minecraft gift card. The box looks like a Minecraft chest. It has 4 unique parts: a body, a lid, a long panel, and a short panel. Print each part in 1 color. For a 2-color chest, print the body and the lid in 1 color and the panels in a different color.

![Assembled](images/assembled.png)

## Files

| File | Description |
|------|-------------|
| `chest_holder.scad` | The OpenSCAD source file. You can change all of the dimensions in this file. |
| `stl/chest_body.stl` | The body. Print 1. |
| `stl/chest_lid.stl` | The lid. Print 1. It is already turned over for printing. |
| `stl/chest_panel_long.stl` | 1 long panel for the front and back faces. Print 6. |
| `stl/chest_panel_short.stl` | 1 short panel for the left and right faces. Print 6. |
| `stl/chest_panels.stl` | 1 print plate with all 12 panels (6 long and 6 short). |
| `stl/chest_assembled.stl` | The closed box with all panels installed. Use this file for preview only. Do not print it. |
| `images/*.png` | The preview images. |

## Dimensions

| Item | Value |
|------|-------|
| Card (CR80) | 85.6 x 54.0 x 0.76 mm |
| Card cavity | 89.0 x 57.4 mm, 16 mm deep |
| Outer size (closed) | 95.0 x 63.4 x 30.0 mm |
| Outer size with latch | 95.0 x 66.4 x 30.0 mm |
| Lid lip clearance | 0.5 mm on each side |
| Latch to lid clearance | 0.5 mm |
| Panel recess | 6.0 mm high, 1.2 mm deep |
| Long panel | 88.0 x 5.0 x 1.2 mm |
| Short panel | 56.4 x 5.0 x 1.2 mm |
| Panel clearance | 0.5 mm on each edge |

## Features

- 12 inset panels with plank grooves. The body has 2 panels on each side. The lid has 1 panel on each side. All panels have the same height. Thus, the body and the lid use the same 2 panel types.
- The panels are flush with the outer surface when installed.
- A creeper face engraved in the top of the lid.
- A latch on the front of the body. The latch goes up over the lid front. The latch is for decoration only. It does not lock.
- A lip on the lid that goes into the body. The lip keeps the lid aligned. The clearance is 0.5 mm, thus the lid is a loose fit. It does not stay on by friction.
- A finger pocket in the floor of the body, at the front. Push the card down at this pocket to lift it out.

## Print Instructions

1. Use PLA or PETG.
2. Use a 0.2 mm layer height.
3. Use 15% infill and 3 perimeters.
4. Put the body on the bed with the open side up.
5. Put the lid on the bed with the creeper face down. The STL file is already in this orientation.
6. Put the panels on the bed with the plank grooves up. The STL files are already in this orientation.
7. You do not need supports.

## Panel Installation

1. Remove the brim or the elephant foot from the panel edges, if necessary.
2. Put the panel in the recess with the plank grooves out. The chamfered edge goes in first.
3. Apply a small quantity of glue (cyanoacrylate) in the recess. The panel clearance is 0.5 mm, thus the panel is loose without glue.
4. Push the panel into the recess. Make the gaps equal on all edges before the glue becomes hard.

## Fit Adjustment

If the lid is too tight, increase `fit_gap` in `chest_holder.scad`. If the lid is too loose, decrease `fit_gap`. Start with a change of 0.05 mm.

If a panel is too tight, increase `inlay_gap`. If a panel is too loose, decrease `inlay_gap`. Start with a change of 0.05 mm.

## Export Procedure

1. Install OpenSCAD (version 2021.01 or newer).
2. Run these commands:

```sh
for p in body lid panel_long panel_short panels assembled; do
  openscad -D "part=\"$p\"" -o stl/chest_$p.stl chest_holder.scad
done
```

## Import into Fusion 360

1. In Fusion 360, select **Insert > Insert Mesh**.
2. Select the STL file.
3. To change the mesh into a solid body, select **Mesh > Modify > Convert Mesh**. Use the **Prismatic** method.
