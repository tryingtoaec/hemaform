# Gallery

Projects written only as text, in `.hema` files. The plans, the 3D, the quantities and every picture here come out of that text: most pictures of buildings [follow the light](../guide/real.md), and the program draws them without a graphics card.

A project enters the gallery when `hemaform check` gives no warning and an architect, an engineer and a site foreman, each played by an agent that did not design it, have looked at its sheets and pictures and approved it. It is a first design all the same: a professional signs what is built.

## A building made by four agents at once

[![The building on its corner, with the shop below and two flats above](corner-building/corner-building.jpg)](corner-building/corner-building.pdf)

A shop and two flats on a corner lot of 10 x 16 m with two neighbours. Each agent wrote one file, for the structure, the walls and rooms, the pipes and wires, or the sheets, and never touched the file of another. They wrote the first design one after another, and then corrected it twice with the four working at once, 6 to 14 minutes each time. Together it is 1,535 pieces, with no clash and no warning.

| From the back, with the roof and the patio | Cut from the neighbour to the side street |
|---|---|
| ![The flat roof, the patio and the water tanks, seen from the back](corner-building/back.jpg) | ![Section with the shop, the two flats and the footings](corner-building/section.jpg) |

![The same corner after sunset, lit by the lamps of its own file](corner-building/night.jpg)

At night it is lit only by the lamps that the agent of the services wrote.

- What it takes: 25,709 bricks and 22,272 kg of steel in bars, and the rest by name with `hemaform check`.
- To read here: [its 18 sheets in PDF](corner-building/corner-building.pdf), [what the client asked](corner-building/ask.md), [how the four worked, what clashed and what is not worked out](corner-building/notes.md), [their agreement](corner-building/agreement.md), and the files of [structure](corner-building/frame.hema), [architecture](corner-building/architecture.hema), [services](corner-building/services.hema) and [sheets](corner-building/sheets.hema).
- Earthquakes are only a first count by hand, and the soil is assumed.

## House of two floors

[![The house from the street](house/house.jpg)](house/house.pdf)

Living and dining room, kitchen and bath with laundry on the ground floor; three bedrooms and a bath on the first; a flat roof with its water tank. The walls are brick held by concrete columns. It has footings, slabs, stair, doors, windows, furniture, cold and hot water, drains and vents: 239 pieces with no clash between them.

| Ground floor | First floor |
|---|---|
| ![Ground floor, seen from above](house/ground_floor.jpg) | ![First floor, seen from above](house/first_floor.jpg) |

| Front | Back |
|---|---|
| ![Front, with the door and four windows](house/front.jpg) | ![Back, with the ladder to the roof](house/back.jpg) |

[![Sheet A-01, with the plans of both floors](house/sheet.jpg)](house/house.pdf)

- What it takes: 8,711 bricks, 43.9 m³ of concrete, 2,617 kg of steel in bars, 13.6 m³ of mortar, and the rest by name with `hemaform check`.
- To read here: [its nine sheets in PDF](house/house.pdf), [the house](house/house.hema), [what it prints](house/sheets.hema) and [its own drawings](house/drawings.hema).
- Its weight goes from the roof through every wall to the footings with `hemaform loads`, and every wall is enough for it, one of them with little to spare. Earthquakes are not worked out.
- Not in it yet: electricity.

```sh
dist/hemaform view examples/house/house.hema
dist/hemaform export examples/house/house.hema house.html
```

## Four projects from a paragraph

Each one began with what a client would write, its `ask.md`, and an agent that had only the guide and `hemaform`. Its `notes.md` says what it chose, what it assumed and what an engineer still has to work out: the soil and the loads of wind and earthquake are assumed, and in the chapel and the hall the strength of bolts, and in the hall that of welds and plates too, was not calculated.

| [Weekend module on piles](pile-module/project.hema) | [Narrow house between neighbours](narrow-house/project.hema) |
|---|---|
| [![The module, with its covered deck](pile-module/pile-module.jpg)](pile-module/pile-module.pdf) | [![The house behind its yard and gates](narrow-house/narrow-house.jpg)](narrow-house/narrow-house.pdf) |
| 22 m² with a light steel frame and a covered deck. 216 pieces, 1,672 kg of steel, 14 sheets. | Two floors on a lot of 8 x 20 m, with a court for light. 559 pieces, 12,942 bricks, 78.8 m³ of concrete, 15 sheets. |
| [Sheets](pile-module/pile-module.pdf) · [asked](pile-module/ask.md) · [notes](pile-module/notes.md) · [back](pile-module/back.jpg) · [section](pile-module/section.jpg) | [Sheets](narrow-house/narrow-house.pdf) · [asked](narrow-house/ask.md) · [notes](narrow-house/notes.md) · [living room](narrow-house/living.jpg) · [section](narrow-house/section.jpg) |

| [Chapel on a hill](hill-chapel/project.hema) | [Coffee hall](farm-hall/project.hema) |
|---|---|
| [![The chapel, with its roof rising in a curve](hill-chapel/hill-chapel.jpg)](hill-chapel/hill-chapel.pdf) | [![The hall, with its loading platform](farm-hall/farm-hall.jpg)](farm-hall/farm-hall.pdf) |
| For 60 people, on measured land, with a timber roof that climbs in a curve and needs no crane. 391 pieces, 147 m³ dug, 10 sheets. | 15 x 30 m with no column in the middle, a loading platform and an office. 673 pieces, 21.8 t of structural steel, 15 sheets. |
| [Sheets](hill-chapel/hill-chapel.pdf) · [asked](hill-chapel/ask.md) · [notes](hill-chapel/notes.md) · [altar](hill-chapel/altar.jpg) · [section](hill-chapel/section.jpg) | [Sheets](farm-hall/farm-hall.pdf) · [asked](farm-hall/ask.md) · [notes](farm-hall/notes.md) · [inside](farm-hall/inside.jpg) · [section](farm-hall/section.jpg) |

Each folder also has its page for a phone, such as `pile-module/pile-module.html`: download it and open it, because GitHub only shows its text.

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
| `dist/hemaform view FILE.hema --picture OUT.png 1200 750 --keys 3 --clean --real` | a realistic picture, in a minute or more; `--night` instead of `--real` is after sunset |
| `dist/hemaform export FILE.hema OUT.html` | one page for a phone, with the 3D, the sheets and the quantities |
| `dist/hemaform export FILE.hema FOLDER` | its sheets in PDF and DXF |
| `dist/hemaform export FILE.hema OUT.ifc` | the building for Revit, ArchiCAD and other programs |
| `dist/hemaform export FILE.hema OUT.glb` | the building for augmented reality |
| `dist/hemaform export FILE.hema OUT.csv` | its quantities for a spreadsheet |

The PDF of each project of the gallery is kept here, and the page for a phone of the four from a paragraph. The other files are large, and the text makes them again. [How each project is written](../guide/examples.md) is in the manual.
