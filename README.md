![Hemaform — Written in Blood. Architectural illustration of a cutaway house with a blood-red pool.](assets/maquette.png)

Hemaform makes whole building projects out of text. An agent or a person writes a `.hema` file; the plans, the 3D, the sheets, the quantities and the checks come out of it. A window shows it all, lets you draw by hand on the same file, and keeps what an agent changed apart until you approve it.

[**Gallery**](examples/README.md) · [**Manual**](guide.md) · [The window](guide/window.md) · [For agents without a terminal](guide/mcp.md) · [Filming the land](guide/camera.md) · [Point clouds and terrain](guide/scan.md) · [Land rebuilt from a video, 35 s](media/field.mp4)

[![The window, with the plan and the 3D of a house of two floors side by side](assets/window.jpg)](guide/window.md)

## How it is written

```
wall@south((0, 0), (8m, 0), high: 2.7m)
door@entry(on: face(@south, 0, 1200, 0), wide: 1000)
window@living(on: face(@south, 0, 5m, 0), wide: 1800, sill: 1000)
```

No wall, door or window is built into the program. Each one is a piece written in a few lines of the same language, so you can change it, delete it or write your own.

## What it does

- **Draws**: plans, sections, elevations, 3D and [sheets](guide/sheets.md) in PDF and DXF, to build from or to show to a client, in English or in Spanish.
- **Pictures** that [follow the light](guide/real.md), by day or at night with the lamps on, without a graphics card too.
- **Counts** every brick, bar and board, with a list of [materials](guide/materials.md) and of cuts, and says [what it costs](guide/materials.md) by the prices you write.
- **Checks** [what clashes](guide/clashes.md), [where one can fall](guide/walk.md), the [norms](guide/norms.md) of a country, Peru for now, [what carries](guide/loads.md), and what an [earthquake](guide/quake.md) does to a regular building of confined masonry, by the norm of Peru. The loads are a first look that an engineer signs.
- **Follows** [water and drains](guide/pipes.md) and [electricity](guide/wiring.md) through the building.
- **Compares** [two versions](guide/compare.md) and shows what came, went and changed.
- **Hands over** [IFC, GLB, CSV and one page for the phone](guide/export.md), and brings an IFC in, saying which pieces did not come.
- **Measures the land** from a [film of the site](guide/camera.md), a survey or a [point cloud](guide/scan.md). Filming and point clouds need programs that `setup.sh` does not build: see [Building Hemaform](guide/build.md).

## Start

On Ubuntu 24.04, from the root of the repository:

```sh
./setup.sh
dist/hemaform view examples/house/house.hema
```

The first command installs what is missing, [Blood](https://github.com/anomalyco/blood) 0.0.24 included, and builds the program. For a project of your own:

```sh
dist/hemaform new house.hema
```

It has the usual pieces and nothing built. Put the three lines above at its end, and then:

```sh
dist/hemaform check house.hema
dist/hemaform view house.hema
```

`dist/hemaform help` lists the commands and the topics of the manual. An agent begins with [guide.md](guide.md). [Building Hemaform](guide/build.md) has its parts, its rules and the commands to build and test it.

The Studio of before is in [studio](studio/CONTRIBUTING.md#build-studio-on-linux-x86-64), frozen, with Blood 0.0.20.
