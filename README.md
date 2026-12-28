![Hemaform — Written in Blood. Architectural illustration of a cutaway house with a blood-red pool.](assets/maquette.png)

**Write a building as text. Get the plans, the 3D, the sheets, the quantities and the checks.**

You or an agent write one `.hema` file, and everything else comes out of it. A window shows it all and lets you draw by hand on the same file.

[**Gallery**](examples/README.md) · [**Manual**](guide.md) · [**Start**](#start) · [The window](guide/window.md) · [For agents](guide/mcp.md)

## Six lines

```
wall@south((0, 0), (8m, 0), high: 2.7m)
wall@east((8m, 0), (8m, 5m), high: 2.7m)
wall@north((8m, 5m), (0, 5m), high: 2.7m)
wall@west((0, 5m), (0, 0), high: 2.7m)
door@entry(on: face(@south, 0, 1200, 0), wide: 1000)
window@living(on: face(@south, 0, 5m, 0), wide: 1800, sill: 1000)
```

![Four walls with a door and a window, drawn from the six lines](assets/six-lines.jpg)

The same six lines also give seven sheets in PDF, with plan, sections and elevations, and the list of what to buy.

No wall, door or window is built into the program. Each one is a piece written in the same language, so you can change it, delete it or write your own.

## The house on the cover

It is a file too: [`pool-house.hema`](examples/pool-house/pool-house.hema), 585 pieces and no clash, down to the lamps and the red water.

[![A low house of glass and timber at dusk, with its lamps lit over a long red pool](examples/pool-house/night.jpg)](examples/README.md#house-with-a-pool)

| [![The house by day, from the garden](examples/pool-house/pool-house.jpg)](examples/pool-house/pool-house.pdf) | [![The house without its roof, with its rooms, the terrace and the pool](examples/pool-house/section.jpg)](examples/pool-house/pool-house.pdf) |
|---|---|

## One building, six places

Each specialty has its place in the window, with its own tools, and the rest stays in grey behind. This is [a farmhouse](examples/README.md#modern-farmhouse) in all of them:

| **Architecture** | **Structure** |
|---|---|
| ![The farmhouse with its boards, roofs and porch](assets/tab-architecture.jpg) | ![Every stud, rafter and header of the same house](assets/tab-structure.jpg) |
| **Water** | **Electricity** |
| ![Its pipes and drains alone](assets/tab-water.jpg) | ![Its circuits, lamps and panel alone](assets/tab-electricity.jpg) |
| **Land** | **Coordination** |
| ![The meadow with its contours, in plan and in 3D](assets/tab-land.jpg) | ![Everything together, in its colours](assets/tab-coordination.jpg) |

## More of the gallery

| [![The farmhouse from the meadow](examples/farmhouse/farmhouse.jpg)](examples/farmhouse/farmhouse.pdf) | [![The farmhouse cut in two, with its rooms and trusses](examples/farmhouse/section.jpg)](examples/farmhouse/farmhouse.pdf) |
|---|---|
| [Modern farmhouse](examples/farmhouse/notes.md), framed in timber | The same, cut in two |
| [![A chapel on a hill, with its roof rising in a curve](examples/hill-chapel/hill-chapel.jpg)](examples/hill-chapel/hill-chapel.pdf) | [![Inside a coffee hall, under its steel trusses](examples/farm-hall/inside.jpg)](examples/farm-hall/farm-hall.pdf) |
| [Chapel on a hill](examples/hill-chapel/notes.md), for 60 people | [Coffee hall](examples/farm-hall/notes.md), 15 x 30 m with no column in the middle |

Click a picture for its sheets. [The gallery](examples/README.md) has them all, with a building of 1,535 pieces that four agents wrote at once.

## Three ways to edit

- **Draw it** in [the window](guide/window.md). Each change is one step of undo, and is written in the file. What an agent changes waits apart until you approve it.
- **Ask for a change**: `hemaform set house.hema wall@north thick=150`. It says which sizes, warnings and clashes changed. `hemaform change` does several at once, all or none, and `hemaform try` rehearses them without writing.
- **Write the text**, with any editor, or let an agent do it [through MCP](guide/mcp.md).

A change that does not fit is not written, two changes of one file wait for each other, and a piece you lock stays as you left it.

## What it does

| To | You get |
|---|---|
| **Draw** | Plans, sections, elevations, 3D and [sheets](guide/sheets.md) in PDF and DXF, in English or Spanish |
| **Show** | [Realistic pictures](guide/real.md), by day or at night, without a graphics card too |
| **Count** | Every brick, bar and board, the cuts, and [the cost](guide/materials.md) by the prices you write |
| **Check** | [Clashes](guide/clashes.md), [falls](guide/walk.md), [norms](guide/norms.md) of Peru, [loads](guide/loads.md) and [earthquakes](guide/quake.md) |
| **Follow** | [Water and drains](guide/pipes.md) and [electricity](guide/wiring.md) through the building |
| **Compare** | [Two versions](guide/compare.md): what came, what went and what changed |
| **Share** | [IFC, GLB, CSV and one page for the phone](guide/export.md) |
| **Measure** | The land, from a [film](guide/camera.md), a survey or a [point cloud](guide/scan.md) ([video, 35 s](media/field.mp4)) |

## Start

On Linux, download the package of [the latest version](https://github.com/tryingtoaec/hemaform/releases/latest) and, where it is:

```sh
tar xzf hemaform-*-linux-x86_64.tar.gz
./hemaform-*-linux-x86_64/hemaform install
```

It goes in your own folder and in the menu. Then make a building:

```sh
hemaform new house.hema
```

Put the six lines above at its end, and then:

```sh
hemaform check house.hema
hemaform view house.hema
```

An agent begins with [guide.md](guide.md).

To build the program instead, on Ubuntu 24.04, `./setup.sh` installs what is missing, [Blood](https://github.com/anomalyco/blood) included, and leaves it in `dist`. [Building Hemaform](guide/build.md) has the rest.

## Before you build anything

This is a first design, not a signed project. The loads are a first look, and the earthquake check covers only regular buildings of confined masonry, by the norm of Peru. A professional has to review and sign what gets built.

[GPL-3.0](LICENSE)
