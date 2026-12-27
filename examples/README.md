# Gallery

Projects written only as text, in `.hema` files. The plans, the 3D, the quantities and every picture here come out of that text.

A project enters the gallery when `hemaform check` gives no warning and an architect, an engineer and a site foreman, each played by an agent that did not design it, have looked at its sheets and pictures and approved it. It is a first design all the same: a professional signs what is built.

## House of two floors

[![The house from the street](house/house.jpg)](house/house.pdf)

Living and dining room, kitchen and bath with laundry on the ground floor; three bedrooms and a bath on the first; a flat roof with its water tank. The walls are brick held by concrete columns. It has footings, slabs, stair, doors, windows, furniture, cold and hot water, drains and vents: 236 pieces with no clash between them.

| Ground floor | First floor |
|---|---|
| ![Ground floor, seen from above](house/ground_floor.jpg) | ![First floor, seen from above](house/first_floor.jpg) |

| Front | Back |
|---|---|
| ![Front, with the door and four windows](house/front.jpg) | ![Back, with the ladder to the roof](house/back.jpg) |

[![Sheet A-01, with the plans of both floors](house/sheet.jpg)](house/house.pdf)

- What it takes: 8,711 bricks, 43.9 m³ of concrete, 2,356 kg of steel in bars, 13.6 m³ of mortar, and the rest by name with `hemaform check`.
- To read here: [its nine sheets in PDF](house/house.pdf), [the house](house/house.hema), [what it prints](house/sheets.hema) and [its own drawings](house/drawings.hema).
- Its weight goes from the roof through every wall to the footings with `hemaform loads`, and every wall is enough for it. Earthquakes are not worked out.
- Not in it yet: electricity.

```sh
dist/hemaform view examples/house/house.hema
dist/hemaform export examples/house/house.hema house.html
```

## Smaller examples

These two are short, to read first and to copy from. The three reviewers did not look at them.

| [Timber shed](shed/shed.hema) | [Platform on a slope](platform/platform.hema) |
|---|---|
| ![Inside the shed, with its posts, braces and boards](shed/shed.jpg) | ![The platform between its banks, with a ditch above it](platform/platform.jpg) |
| 6 x 12 m, with every post, brace, purlin and board as a part of its own, and its loads worked out under weight and wind. | Level ground of 12 x 8 m on a surveyed slope, with what is dug and what is filled, and its corners to stake. |

## Open one

[Build Hemaform](../guide/build.md) first; on Ubuntu 24.04, `./setup.sh` does it. Then, from the root of the repository, with the file of any project:

| Command | What it gives |
|---|---|
| `dist/hemaform view FILE.hema` | a window to turn it, cut it and change it |
| `dist/hemaform export FILE.hema OUT.html` | one page for a phone, with the 3D, the sheets and the quantities |
| `dist/hemaform export FILE.hema FOLDER` | its sheets in PDF and DXF |
| `dist/hemaform export FILE.hema OUT.ifc` | the building for Revit, ArchiCAD and other programs |
| `dist/hemaform export FILE.hema OUT.glb` | the building for augmented reality |
| `dist/hemaform export FILE.hema OUT.csv` | its quantities for a spreadsheet |

Apart from the PDF of the house, these files are not kept here: they are large, and the text makes them again. [How each project is written](../guide/examples.md) is in the manual.
