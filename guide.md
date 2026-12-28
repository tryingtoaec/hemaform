# Hemaform

A building modeller for the browser and the Linux desktop, written in Blood. It knows no walls, doors or windows. Those are pieces, written in a few lines of its own language, and a person or an agent can change them, delete them or write others.

```
piece wall(a: point, b: point, thick = 200, high = 2700, base = 0, finish = #f2eee4) {
    add prism(band(a, b, thick), base, base + high) in finish
}

wall((0, 0), (4m, 0))
```

A piece written this way appears in the library of the window, or as a type of the tool that its name ends in, with a picture drawn from its own code. It is placed with the pointer, shows its sizes, joins, moves and undoes like any other.

This page is enough to begin a building or to change one. Each topic has a page of its own, listed at the end: read the ones the work needs, and only then.

## A project from the terminal

1. `hemaform new house.hema` writes a file with the usual pieces and nothing built: `wall`, `slab`, `roof`, `stair`, `door`, `window`, `dimension`, `paper`, `plan`, `section` and others. `grep '^piece' house.hema` shows what each one takes. Change them, delete what is not used, and write the materials and pieces that are missing: none exists unless the file has it. `hemaform pieces house.hema hinged_door` writes in it a ready one with what it uses, and `hemaform help pieces` lists them all.
2. Place pieces under them, a few at a time, and run `hemaform check house.hema`: it says what is wrong, which size to change, and what the building takes. `hemaform check house.hema wall` gives the size and place of every wall, to compare with what was asked.
3. `hemaform clashes house.hema` says which pieces are in the same place, like a pipe through a beam or a wall across a stair. `check` only counts them. `hemaform rooms house.hema` lists the floors and the rooms, with their areas.
4. `hemaform loads house.hema`, when something carries.
5. `hemaform sheets house.hema` writes a set of sheets at the end of the file: change it, or write your own with `paper`, `plan`, `section` and `elevation`. `hemaform export house.hema` prints them. `check` warns of a text over another, a mark cut by the edge of its view and a view that does not fit, and says how much to move it.
6. Look at it: `hemaform view house.hema --picture house.png --keys 3` draws it in 3D, `1` in plan, `6` in section and `7` its sheets. Look at the PDF as pictures too, which any program can make (`pdftoppm -r 80 -png house.pdf sheet`): a window that the plan does not reach or a name wider than its room give no warning.

```
norms = "peru" for "house"

let up = 2900
let outline = [(-100, -100), (8100, -100), (8100, 6100), (-100, 6100)]

slab@ground(outline)
wall@south((0, 0), (8m, 0), high: up - 200)
wall@east((8m, 0), (8m, 6m), high: up - 200)
wall@north((8m, 6m), (0, 6m), high: up - 200)
wall@west((0, 6m), (0, 0), high: up - 200)
door@entry(on: face(@south, 2, 1200, 0), wide: 1000, into: "entrance")
window@living(on: face(@south, 0, 5m, 0), wide: 1800, sill: 1000)

slab@upper(outline, top: up)
stair@main((1500, 5400), (6m, 5400), climb: up)
wall@south2((0, 0), (8m, 0), level: up)

paper(name: "A-01", title: "Plans", project: "House")
plan((0, 0), (8m, 6m), name: "Ground floor", on_sheet: "A-01", sizes: "wall")
```

The walls are drawn by their middle, so the slabs go 100 further, out to their faces, and the walls below stop 200 under `up`, where the upper slab begins. With rooms drawn, `check` tells of a wall that stops short of the slab over it.

## What a line says

- Sizes are millimetres; `2.7m`, `15cm` and `7ft 6in` also work. x goes right and y up in the plan, z is height. Angles are degrees, counterclockwise.
- Values go in the order the piece asks for them or by name: `wall((0, 0), (8m, 0), high: 3m)`. What has a starting value can be left out.
- `wall@south(...)` gives it a name that others can stand on. A name is one for the whole project, whatever the kind: a door and a wall cannot both be `@south`.
- `face(@south, 0, 1200, 0)` is a place on another piece: its side, how far along and how high. Side 0 of a wall is on your right going from `a` to `b`, and side 2 on your left; both are measured from `a`. Doors and windows have their middle that far along, and the leaf of a door opens towards the side it is on: `door@entry` opens inwards.
- `level: 2900` puts any piece that stands on the ground that much higher. `level upper = 2900 as "First floor"`, outside the pieces, gives that height a name to write in its place, `level: upper`, and in the drawings. `room` gives a room its name, area and height: `hemaform help levels`.
- `let up = 2900`, `for i in 0..5 { wall((i * 3m, 0), (i * 3m, 4m)) }`, which stops before 5, and `if` work outside the pieces too. A piece does not see them: what it needs from outside goes between its `( )`. `//` starts a comment.
- A `slab` hangs from its `top`, and the walls stand on it with `level`. A `stair` begins at `a` and goes towards `b`, as far as its steps take to climb `climb` and not up to `b`, and opens the slab it arrives at. `hemaform check house.hema stair` says where it ends.
- The usual `wall` ends flat, and `roof` leaves a triangle open over two of them. `hemaform pieces house.hema gable_wall` writes the piece that closes it: `hemaform help pieces`.

## A piece of your own

```
material timber = #c08a4e weighs 550

piece bench(at: point, long = 1500, high = 450, thick = 40, finish = timber) {
    check long <= 1800, "a board of " + long + " bends without a leg in the middle"
    add box(at.x, at.y, high - thick, long, 350, thick) in finish as "seat"
    for x in [100, long - 100 - thick] { add box(at.x + x, at.y, 0, thick, 350, high - thick) in finish as "leg" }
}

bench@porch((1m, -2m), long: 1700)
```

`add` puts a solid in a material, `cut` takes it from this piece and `open` from the one it stands on, or from every piece it goes through when it stands on none, like a stair. The solids are `box`, `prism`, `across`, `rod`, `plate` and `hull`, joined with `+`, `-` and `*`. A mistake in a call says how it is written, and `hemaform help box` too. Every board, stud and sheet is its own solid with its real size: that is what the cut list counts.

## Changing a building that exists

- `hemaform read house.hema upper` prints only the lines that write one floor, and the kinds that are on none; with a name or a kind, only those of that piece. In a long file, read that way before a change and not the whole file.
- `hemaform set house.hema wall@south high=2.6m thick=150` changes a piece by its name in the file where it is written, and says what came of it. `set house.hema window sill=1m` changes all the windows. A piece with two ends is moved by giving both, `set house.hema wall@south 'a=(0, -1m)' 'b=(8m, -1m)'`; one alone makes it longer or turns it. When others are measured from it by a `let west = 3500`, `set house.hema west=3m` moves them all. `hemaform rename house.hema wall@south front` gives it another name, also where others stand on it. `try` in place of `set` says the same and writes nothing.
- `hemaform add house.hema 'window@bath(on: face(@south, 0, 5m, 0), sill: 1.8m)'` writes a new piece beside the last of its kind, in the right file, and says what came of it, like `set`. Several go in one command, each between quotes, and a name that is taken is refused. `hemaform remove house.hema window@bath` takes it out.
- `hemaform change house.hema 'set wall@south a=(0, -1m) b=(8m, -1m)' 'remove door@back' 'add door@patio(on: face(@south, 0, 2m, 0))'` does several of those in order, each whole between quotes: all of them are written or none is, and it says once what came of it. `try` in place of `change` writes nothing.
- Both ways cost an agent about the same: a wall, a bath and a new room, done once by the text and once by these actions, took as many steps and ended as clean. Use the actions for pieces with a name, since they say what came of each change and leave the file whole, and the text for what is inside a `for` or a `piece`, like the dimensions and notes of the sheets, which no action reaches.
- `hemaform repeat house.hema upper attic` puts one floor more in the building, the same as the one on the level `upper`, raises the roof and says what did not follow: `hemaform help levels`. In a new building, write floors that are the same only once, in `for l in [first, second] { wall@north(..., level: l) }`: the names become `north_first` and `north_second`.
- `hemaform check house.hema wall@south` says where it is and in which file. A project can be `house.hema` and the files it includes: check and export the whole, and edit each piece in its own.
- What goes together is changed together, as a piece does not know what is around it. A thicker `slab` that keeps its `top` comes down into the walls under it: lower their `high`, and give the stair the new `floor`. A wider `stair` needs its railing moved. A wall moved takes its doors with it, since they stand on it, but not its neighbours: `set` names the ones it no longer touches.
- Copy the folder before beginning, beside it and not inside, `cp -r . ../before`, and `hemaform compare ../before/house.hema house.hema` says all that changed, also what was not meant to, and which sheets print another way; with a name like `changes.pdf` after them it draws those before and after, also for a building without sheets.
- Finish when `check` says nothing new, `clashes` has no more than before, and the pictures look right.

## Topics

`hemaform help TOPIC` prints one of these. Of a long one it prints the beginning and the titles of its parts: `hemaform help sheets dimensions` prints that part, and `hemaform help sheets all` the whole page. `hemaform help WORD` prints how a function, a piece or a command is written, the first lines of the guide that speak of it and the topics with more: `hemaform help face`, `hemaform help stair`.

| Topic | Read it to |
|---|---|
| [language](guide/language.md) | write a piece: solids, notes, `along`, `check`, names |
| [commands](guide/commands.md) | use `check`, `set`, `add`, `view`, `--json` and what they end with |
| [pieces](guide/pieces.md) | place ready pieces: brick and stud walls, footings and other foundations, stairs, pitched and flat roofs, doors, furniture |
| [levels](guide/levels.md) | name the floors, put one floor more in a building, write the rooms with their areas |
| [files](guide/files.md) | split a project, or share pieces between several |
| [materials](guide/materials.md) | define a material, count amounts, get the cut list, write prices and get the budget |
| [sheets](guide/sheets.md) | draw plans, sections, elevations, dimensions, hatching, tables and door schedules, and print them, in English or in Spanish |
| [norms](guide/norms.md) | check against the building code of a country |
| [own-norms](guide/own-norms.md) | write the rules of a city, a client or another country, alone or on top of others |
| [us-norms](guide/us-norms.md) | build in the United States: what the program looks at of ADA, and what it does not |
| [walk](guide/walk.md) | find rooms nobody can enter, edges and doors one can fall from, walls that stop short and railings left in the air |
| [clashes](guide/clashes.md) | find what is in the same place, and leave out what is meant to be |
| [pipes](guide/pipes.md) | draw drains, vents and water, and follow what flows: slopes, sizes, pressure and metres |
| [wiring](guide/wiring.md) | draw lamps, outlets, panels and conduits, and work out loads, breakers, wires and voltage lost, with their sheet |
| [loads](guide/loads.md) | see whether it stands, and what reaches the ground |
| [quake](guide/quake.md) | take a first look at what an earthquake does to a building of brick walls, by the norms of Peru |
| [steel](guide/steel.md) | see whether the bars and stirrups of a concrete beam or column, or the bars of a slab or a footing, are enough for its load |
| [sizes](guide/sizes.md) | begin with a size for a slab, a beam, a column or a footing, from its span and its load |
| [ground](guide/ground.md) | use a survey, dig, fill, draw contours |
| [compare](guide/compare.md) | see what changed between two versions |
| [export](guide/export.md) | hand it over as a page for the phone, IFC, GLB or CSV, or bring an IFC in |
| [underlay](guide/underlay.md) | draw over a DXF, a DWG, a scan or a photo |
| [sun](guide/sun.md) | count the hours of sun, draw shadows |
| [mcp](guide/mcp.md) | let an agent without a terminal build |
| [install](guide/install.md) | put it in the menu, open a `.hema` with a double click, get a newer version, take it out |
| [examples](guide/examples.md) | read whole projects |
| [window](guide/window.md) | use the program with a pointer |
| [real](guide/real.md) | get a realistic picture, by day or at night with the lamps on |
| [clouds](guide/clouds.md) | put a point cloud beside the building |
| [camera](guide/camera.md) | film the site with a phone |
| [scan](guide/scan.md) | turn a film into a measured cloud |
| [build](guide/build.md) | build Hemaform itself |
