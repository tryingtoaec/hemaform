# Hemaform

A building modeller for the browser and the Linux desktop, written in Blood. It knows no walls, doors or windows. Those are pieces, written in a few lines of its own language, and a person or an agent can change them, delete them or write others.

```
piece wall(a: point, b: point, thick = 200, high = 2700, base = 0, finish = #f2eee4) {
    add prism(band(a, b, thick), base, base + high) in finish
}

wall((0, 0), (4m, 0))
```

A piece written this way appears on the shelf with an icon drawn from its own code. It is placed with the pointer, shows its sizes, joins, moves and undoes like any other.

## A project from the terminal

To make or change a building only these parts of the guide are needed: The language, Dimensions, axes and labels, Materials and quantities, Pieces in the same place, What carries, Drawings and From the terminal, and The ground when there is a survey. The rest is about the app, the sun, clouds, phones and cameras.

1. `hemaform new house.hema` writes a file with the usual pieces: `wall`, `slab`, `roof`, `stair`, `door`, `window`, `dimension`, `chain`, `axis`, `label`, `tag`, `level`, those for sheets (`paper`, `plan`, `section`, `elevation`) and others. Read them, change them, delete what is not used, and write the materials and pieces that are missing: none exists unless the file has it.
2. Place pieces under them, a few at a time, and run `hemaform check house.hema`. `hemaform check house.hema wall` gives the size and place of every wall, to compare with what was asked. `hemaform set house.hema wall@south high=2.6m` changes a piece that is there.
3. `hemaform clashes house.hema` says which pieces are in the same place, like a pipe through a beam or a wall that goes into a slab. `check` only counts them.
4. `hemaform loads house.hema`, when something carries.
5. Add sheets with `paper`, `plan`, `section` and `elevation`, and `hemaform export house.hema`. `hemaform check` warns of a text over another, a mark cut by the edge of its view and a view that does not fit, and says how much to move it. Look at the PDF as pictures too, which any program can make (`pdftoppm -r 80 -png house.pdf sheet`): a window that the plan does not reach or a name wider than its room give no warning.

```
wall@south((0, 0), (6m, 0))
door@entry(on: face(@south, 0, 1500, 0), wide: 1000)
window@view(on: face(@south, 0, 4m, 0), wide: 1500, sill: 1000)
slab@floor([(0, 0), (6m, 0), (6m, 4m), (0, 4m)])
dimension(a: (0, 0), b: (6m, 0), off: -900)
```

## The language

A piece asks for places and has sizes. What it asks for decides how it is drawn:

| Asks for | Placed by |
|---|---|
| two `point`s | drawing a line |
| one `point` | a click |
| a `ring` | drawing an outline |
| a `foot` | a click along the base of another piece |
| a `face` | a click anywhere on another piece |

A `foot` and a `face` are both given as `face(@north, 0, 1500, 0)`: the piece, its side, how far along and how high. Doors and windows of the usual pieces have their middle that far along, and the height is added to their `sill`.

What follows `//` on a line is a comment. A size has a starting value, `thick = 200`. A type can be written with it or alone: `hole: ring = []`, `name: text = "A"`; the others are `number`, `material`, `color` and `flag`. The pointer draws only what has no starting value.

A point may have a height: `tube(a: (0, 0, 450), b: (3m, 0, 1200))` slopes. It is measured from the `level` of the piece, so what is drawn on a floor starts at that floor, and moving an end in the plan keeps its height.

Sizes are millimetres; `2.7m` and `15cm` also work. Inside a piece placed on another, x runs along it, y goes up, z comes out, `deep` is how thick it is there and `on.up` how high on it the piece was placed. The face is at z = 0, so the piece it stands on goes from z = `-deep` to 0: `open box(0, 0, -deep, wide, high, deep)` goes through it.

- `add SOLID in MATERIAL` puts material in, `cut SOLID` takes it from this piece, `open SOLID` takes it from the piece it stands on, or from every piece it goes through when it stands on none. Doors and windows in its way stay whole and warn, since half a door is no door: move one or the other. `open SOLID from slab` opens only the pieces of that name it goes through.
- Each `add` makes a part, and so does each solid joined with `+` inside it. A part is called after the piece that made it, so a `stud(...)` inside a `stud_wall` is a stud. `add box(0, 0, 0, long, 100, 50) in timber as "plate"` gives it another name.
- Outlines: `rect(x, y, wide, tall)`, `circle(x, y, radius)`, both centred on (0, 0) as `rect(wide, tall)` and `circle(radius)`, `inset(outline, by)`, `band(a, b, wide)`, or a list of points. A band is a line with a width that joins its neighbours, but not a kind of piece that runs over it or over its own kind, like the footings under walls. When two others run one over the other it joins the one nearest to its width.
- Solids: `prism(outline, from, to)` stands an outline up between two heights. `box(x, y, z, wide, deep, high)`. `rod(a, b, wide)` or `rod([a, b, c], wide)` is a round bar through points.
- `rod(a, b, rect(50, 100), wall: 2.5, roll: 25)` is a hollow tube turned 25 degrees about its own line. The third value is any outline, seen from `b` looking back to `a` with the line at (0, 0); on an upright rod it is the plan. `wall` and `roll` can be left out, and `roll` lifts the side on the left. A number instead of an outline is a round bar with few faces: use `circle(radius)` for a smooth one.
- `plate(corners, thick)` is a flat sheet in any position: `plate([(0, 0, 0), (0, 2440, 0), (0, 2440, 1220), (0, 0, 1220)], 12)` stands up, 12 thick. It grows towards whoever sees the corners run counterclockwise, and away from them when `thick` is negative.
- `across(outline, from, to)` is a prism lying down: draw the outline as seen from the side, x along and z up, and it runs from one y to another. `across([(0, 0), (4m, 0), (4m, 500)], 0, 1200)` is a ramp, `across([(0, 0), (4m, 0), (2m, 1500)], 0, 200)` a gable. `solid * across(...)` gives any solid that profile.
- `hull([a, b, c, d])` is the smallest solid without hollows that holds all the points of a list, up to 1000: a wedge from its six corners, a cut stone, the pyramid of a roof. Points inside it change nothing.
- `+`, `-` and `*` join, subtract and intersect solids. `move(solid, (x, y, z))`, `turn(solid, degrees, (x, y))`, `trim(solid, point, direction)` keeps what is behind a plane, `paint(solid, material)`.
- `along a to b { }` works from `a`: inside it x runs towards `b`, y to its left and z up. When `b` is higher everything inside tilts: `along (0, 0) to (4m, 0, 1m) { }` is how to lay bars or boards on a slope.
- `let`, `name = value`, `for i in 0..5 step 2 { }`, which stops before 5 (`0..3` is 0, 1 and 2), `if`, `else`, `and`, `or`, `not`, and any other piece by its name. An `if` can give a value: `let far = if tail > 0 { tail } else { high }`.
- `move` and `turn` also take an outline, `inset` works on any shape, and `low(outline)` and `high(outline)` give its corners, as `low(@north)` and `high(@north)` give those of the box a piece fills, wherever it is written in the file. A `ring` is a list of points, so `for p in edge` goes through it. `+` joins two lists, so a loop can draw an outline: `shape = shape + [(x, z)]`.
- `min max abs floor ceil round sqrt sin cos tan length unit count`. Angles are degrees. A point has `.x .y .z`; a list is read with `[i]`.
- `check CONDITION, "text"` warns when it is false. `guard SOLID, "text"` warns when an opening cuts into it. `free SOLID` is room that has to stay empty: nothing is drawn, and `hemaform clashes` says what stands in it. Text and numbers join with `+`, so a loop can name what it places: `pile((i * 3m, 0), name: "P" + i)`.
- `note [a, b, c]` draws a line through points and `note "text" at point` writes a text; `from point` starts it there and `to point` ends it there. Notes are seen and printed but take no material. `weight 0.35` after a line is the pen in millimetres of paper, 0.18 unless you say it, and stays the same at any zoom. `size 250` after a text is the height of its letters in the building, 125 unless you say it: 2.5 mm on paper at 1:50. A text has its middle at the point, and hides the lines under it. It runs along x, so `along` turns it; `move` and `turn` do not carry notes. `note circle(x, y, radius)` is a true circle, not a ring of short lines.
- `scale` is how many times smaller the note is being drawn: 50 on the screen, and the scale of its view on paper. `size 2.5 * scale` is 2.5 mm on paper in every view.
- `upright a to b { }` is `along` standing up: x runs towards `b`, y goes up and z comes out towards whoever sees `b` on the right. What is drawn flat for a plan is drawn the same way for a section.
- `fixed(2.5, 3)` is the text `2.500`. `where(point)` is that point measured from the zero of the drawing, whatever `along` or `level:` it is inside.
- `first(point)` is true for one of the pieces of this kind that meet there, so a shared column is built once.

A line outside a piece places it, and `wall@north(...)` gives it a name others can stand on: `window(on: face(@north, 0, 1500, 0))` is on side 0, 1500 along and 0 up. A name has letters, digits and `_`; the plain numbers of older files, like `wall@12`, are names too. A piece placed without one gets a short name of its own, like `wall@k7f3qd`, and keeps it when it moves. Two pieces cannot share a name, not even of different kinds: the file is not read until one of them changes, and the mistake says both lines. Any piece that stands on the ground takes `level: 2900` to stand higher. A piece knows its own values and what it stands on, not what is around it: a stair is told the thickness of the slab it opens. The saved file is this same text.

The short names are made so that two copies of a file do not give the same one to different pieces, so copies that grew apart can be joined line by line. With `*.hema merge=union` in `.gitattributes`, git does it alone. A piece changed in both copies comes out twice under one name, and that is the mistake that says both lines.

Side 0 of a wall is the one on your right going from `a` to `b`, side 2 the one on your left, and both are measured from the point `a` that was given, not from the outer corner; side 0 of an outline goes from its first point to the second, side 1 from there to the third. A lying `rod` of `rect` has side 0 on the right and side 1 on the left; an upright one counts them like its outline.

### Versions

```
hema 1
```

A line like this outside the pieces says which version of the language a file is written in. New files carry it. There is only version 1 so far.

- A file without the line is read as always, and Hemaform does not add it. Write it by hand to have its version checked. Said twice, as when two copies are joined, it is still fine.
- The number goes up when the language gains or changes something that an earlier `hemaform` cannot read.
- A file with a higher number than `hemaform` knows is not opened, and the mistake says to update it. Studio does not write over such a file.
- A lower number opens the same while `hemaform` still reads that version. When it no longer does, the mistake says so, and this section will say what to change in the file.

### Several files

```
hema 1

include "base.hema"
include "walls.hema"

window(on: face(@north, 0, 1500, 0))
```

`include` outside the pieces reads another `.hema` as if it were written there: its materials, its pieces, what it places and its survey. That is how a big project is split, and how several projects share the same pieces.

- The file has to be in the same folder. An included file can include others, and each one is read once however many ask for it.
- To split a project, put the materials and pieces in one file, `base.hema`, and begin each of the others with `include "base.hema"`. Each part then opens and is checked by itself, and a file that includes them all is the whole project: `hemaform check`, `clashes`, `parts`, `loads` and `export` on that one count everything. A part alone can warn that nothing holds it, or that a window has lost what it was placed on, when that is in another file: check the whole before mending it.
- To share pieces between projects of one folder, include the same file in each. A change in it reaches all of them.
- A material goes above what starts with it, so its `include` does too.
- An included file does not see a `let` written outside the pieces of the file that includes it.
- Names are shared. `@north` can be in another file, and one name in two files is a mistake that says both places. Two pieces or two materials called the same are a mistake too: to have your own version of a shared piece, give it another name.
- A mistake in an included file says which one: `walls.hema, line 12: ...`. `hemaform check FILE NAME` says which file a piece is in, `wall@north in walls.hema`.
- What a file includes is changed in that file. Studio shows it, measures it and lets you stand things on it, but does not move it; when the included file changes, it does too. Name a piece, like `wall@north`, before something in another file stands on it.
- `hema 1` and the `include` lines are kept as they are when Studio saves, and what is included is never copied in.
- When you undo a deletion in Studio and an included file has taken that name since, the piece comes back under a new short name.

## Looking at it

The bar has four places, and Tab goes to the next one. Each shows only what it needs.

- **Land** is the ground as a survey sheet: contours, slopes, profiles, areas and volumes. A file with land and nothing built on it opens there.
- **Existing** is for drawing what already stands, with the cloud under the pointer. What is drawn there is written with `existing: true`.
- **Project** is for what will be built. What exists is grey in it, and the cloud is put away.
- **Sheets** are the drawings to print.

Beside them are the views, and Show opens the rest with their keys: the inside of the pieces (X), a cut at the plan (K), Quantities (Q), Sun (4), Loads (O), Cloud (8), Code (C) and Fit (F). In a narrow window the views fold into a menu of their own. Quantities count what exists too.

The name of the file opens a menu with the last projects. Ctrl+O shows them all, with the day each was last written by the clock of this computer, and looks for others in the folders; Ctrl+N makes a new one. `hemaform view` alone starts there. In a browser a page is one file, so there is no list.

On a land, From ground (9) makes the floor being drawn start at the height of the ground that is clicked.

Plan, 3D, or both side by side. Front (5) looks at the building from the front, and again from the right, the back and the left. Section (6) asks for a line on the plan and shows the building cut there, looking to the left of the line, as a `section` on paper does: what is cut is heavy and has the colour of its material. Drag the line to move the cut, its ends to turn it, and click its middle to look the other way.

Pieces are picked and moved in these views too, with their height. The program tries the sizes, points and outlines of a piece to find which ones lift it, and changes those: `base` and `top` in one, `sill` in another. When none does, it writes `level`. Each size that moves an end up or down has a dot on that end, and a dot dragged close to a corner of another piece takes its exact place.

```
ground = -620
```

A line like this outside the pieces says how high the ground is when it was not measured; without it, it is at 0. A piece can read it as `ground`.

With more than sixteen kinds of piece the shelf keeps twelve at hand, the last ones used and the ones there are most of. All (/) opens the rest in groups, and typing part of a name finds one.

## Dimensions, axes and labels

The program knows none of these either: they are pieces of the library made with `note`, there to be changed.

- `dimension(a, b, off: 500)` writes the length from `a` to `b` in metres. `off` is how far to the left of that line it is written, and a negative one puts it on the right. `places: 2` leaves two decimals. Along a slope it is the true length. An upright one is read looking along y, to the left of its line, and `swing: -90` turns it to be read looking along x.
- `chain(at: [(0, 0), (1500, 0), (3000, 0)], off: 500)` is one dimension after another, measured along the line from the first point to the last.
- `axis(a, b, name: "A")` ends in a bubble before `a`, `over` past both points.
- `tag(at, text: "P1")` writes in a circle, with a line to what it names.
- `label(at, text: "Pile")` points at `at` from `right` and `up` of it. With both at 0 it writes the text on the point.
- `level(at, high: 620)` writes how high the point is, `+0.620`. In a section it goes inside `upright`.

`size` is the height of the letters in millimetres of paper, 2.5 unless you say it, so a dimension reads the same at 1:50 and at 1:10. `off`, `right` and `up` are in the building; multiply by `scale` to give them in paper. `reach` is the longest the side lines of a dimension go, also in paper.

A dimension follows the pieces that have a point where it has one: move or stretch the wall and it says the new length. Dragging its own end only measures something else, and typing its length moves what it measures. In plan each floor shows its own notes, those with its `level`. A file without these pieces can have them by copying them from the one `hemaform new` writes.

## The ground

```
survey site = "plot.xyz" from (512300m, 8664100m, 3250m) every 500

piece land(finish = soil) { add under(site) in finish }
```

A survey is a file beside the building with one point on each line, `x y z` in metres with spaces between them; a line that starts with `#` is skipped. The building only says its name. `from` is the place of the survey where the building has its (0, 0, 0), and `every` is the distance between contour lines, one metre if it is left out. Its points are joined into a surface that keeps only the ones it needs: none of the others is more than 25 mm off it, until it has 40,000. A corner of the plot where nothing was measured is left open. When the file changes, the ground does too.

- `onto(site, point)` is that point on the ground, so `onto(site, at).z` is its height. `onto(site, [a, b])` is the line from `a` to `b` lying on the ground, with a point wherever it bends: a profile, or the way of a path.
- `under(site)` is everything under the surface. `solid * under(site)` is the part of a solid that is in the ground and `solid - under(site)` the part that stands out of it. `under(site, outline)` keeps the ground inside an outline.
- The ground stays where it was measured: `move`, `turn` and `level` do not change it, and `onto` and `under` always speak of it before anything was dug. That is why the order of the pieces does not matter.
- A piece digs with `open SOLID from land`, and counts what it dug with `use SOLID * under(site) of excavation`. The ground itself is not counted.

```
piece pile(at: point, wide = 250, top = 500, deep = 1200, finish = concrete) {
    let ground = onto(site, at).z
    check top > ground, "the ground covers this pile"
    add prism(circle(at.x, at.y, wide / 2), ground - deep, top) in finish
}
```

`hemaform land plot.xyz` says how big a survey is, its lowest and highest points, and the line that uses it. `hemaform land plot.xyz house.hema` writes that line in a building with three pieces to begin with: `land`, a level `platform` that digs and fills, and a `trench` that follows the ground. It makes the building when there is none. The solid of a `platform` is only what it fills, so its box and its drawing leave out the part that is dug: draw its `edge` with `note` to see it all.

### The ground in a cloud

`hemaform scan land field.ply field.land` finds the bare ground in a cloud of points in metres with z up, like the one `hemaform scan cloud` makes, and writes it as a survey. `hemaform land field.land house.hema` puts it under a building, where the cloud of that building already is. It looks at places of 25 cm; `10cm` at the end asks for finer ones, and `hemaform scan land` alone says how to write it all.

- In each place it takes the lowest points that agree with those around them. What stands on the ground goes: walls, posts, trunks, bushes, roofs and stray points, and so does the forest at the edge. A thing that rises more than 30 cm for each metre of its half width, and 7 cm more, is not ground, up to 12 m wide. A low bush with gentle sides can pass for a bump.
- `measured well` is right to 10 cm or better, 95 times in 100; `measured poorly` is worse. A gap up to 2 m with ground on both sides is bridged and stays marked, a larger one stays open. Loose pieces under 3 % of the whole are left out, and it says how much they were.
- Grass hides the soil. The height comes from the lowest points seen within half a metre, and the doubt grows by the height of what was seen over them. On made up land with grass of 5 to 20 cm the result stayed 3 cm too high in the middle and 10 cm at most in 95 of 100 places. Points that scatter for another reason look the same and get the same doubt.
- A cloud is written as the camera walked, so passes over the same place can be told apart. Where two differ by more than their own error the height lies between them, the doubt reaches both, the place counts as measured poorly, and the area and size of the difference are printed and kept in the file. A place seen in one pass has nothing to be compared with.
- Heights and doubt know nothing of an error in the whole cloud, such as a wrong scale or a tilt.
- A cloud of 10.7 million points takes 2 seconds and 300 MB; three hectares at 10 cm open in 1.4 seconds.

`hemaform scan land field.land shed.ply field.land` adds another cloud, in the same coordinates, to a land that is already made. Where they meet each weighs by how sure it is, and what they disagree on is told in the same way: also earth that was moved between the two.

On such ground:

- Contours are smoothed without going more than 3 cm from the measured height, and are printed broken where it was measured poorly or bridged.
- `under(site)` and `onto(site, [a, b])` leave the holes open. A platform that goes over one warns with how much of it was not measured, and does not count it.
- `works(site, edge, high)` is a list for level ground at `high` inside an outline: cubic metres to dig, to fill, square metres of ground, the same along the slope, the share of the outline that has ground, and how much the first two can be wrong, in cubic metres. That doubt is as if every place were wrong to the same side, so it is wide on purpose.

The file is one line, `hema land 1`, and then binary, little endian: the places across and along (`u32`), the side of a place and the centre of the first one (`f64`, millimetres), then for every place its height over that (`f32`), its doubt and how far two passes are apart (`u16`, millimetres), how high the cover is (`u8`, centimetres), and 0 well, 1 poorly, 2 bridged or 3 nothing (`u8`).

Outside Land the plan shows the contour lines too, every fifth one heavier and with its height, also where the ground rises over the height of the cut. The row at the bottom reads the height and slope under the pointer. In 3D a piece is drawn where the pointer meets the slope. Click the ground to see spot heights over it.

### The land on a sheet

Land draws the ground as it will be printed, with its metres along the frame, a scale and the north. The panel at the right says what is seen and changes it; L folds it away.

- *Surface* (T) colours it by height, in steps of one contour; by slope, over about a metre and a half; by its relief alone; or not at all. `+` and `-` change how far apart the contours are, which is the `every` of the file, so the printed sheet follows.
- *How sure* gives the area of each kind of ground. What was measured poorly is hatched and its contours are broken, what was bridged is pale, and what nobody measured is blank.
- *Cloud over it* (8) lets the cloud show through.
- The 3D view (3) is the same land as a block. Its sides are where the measuring ends, not cliffs.

Heights are measured from the zero of the drawing, not above sea level, and the sheet says so.

The tools at the left are pieces too. Each measure is a line of the file, so it can be moved, undone and printed, and an agent can read it:

| Tool | Piece | Says |
|---|---|---|
| Height (H) | `spot(at)` | the height there, its slope, how sure it is, and how far two passes of the camera differ |
| Distance (D) | `distance(a, b)` | how far level and along the ground, how much it rises |
| Profile (P) | `profile(a, b, name: "A")` | the same, and the ground along the line, drawn under the plan |
| Area (A) | `area(edge)` | its size level and along the ground |
| Volume (V) | `volume(edge, high)` | how much to dig and to fill to leave it level at `high`, with the doubt of both |

A volume starts at the level where as much is dug as filled. It only measures: `platform` is the piece that digs. A profile is broken where there is no ground, and pointing along it (J folds it away) marks the place on the plan. Where it is drawn taller than it is, it says how many times.

A cloud without ground offers *Find the ground*, which is `hemaform scan land`.

```
north = -26
```

This line outside the pieces says how far north is turned from the top of the plan, as the one in `place` does, for a land whose place on Earth is not written.

*Make its sheet* (S) adds a page to the file with the land at a round scale, its key, a table of what was measured and each profile, and later adds the profiles that are missing. They are the pieces `land_plan`, `land_profile` and `land_table`, there to be changed. Two words of the language make them:

- `view ... shaded "height"` colours the ground of a plan; `"slope"` and `"relief"` are the others. The PDF carries it as a picture under the lines, the DXF only the lines.
- `measured(site, [a, b])` is a list of the points of the ground under a line, without the parts nobody measured. `onto` refuses a line that leaves the ground.

## Drawings and pictures to draw over

A DXF, a DWG, a scanned plan or an aerial photo can lie under the model. It stays in its own file, in the same folder as the building, and one line puts it there:

```
underlay(at: (0, 0), file: "plan.dxf", x: 2684372.672, y: 1839965.144, scale: 1000)
```

- The point `(x, y)` of the drawing goes at `at`. `x`, `y`, `left`, `bottom`, `wide` and `tall` are real millimetres, after the scale.
- `scale: 1` trusts the unit the DXF names. A drawing made in metres in a file that says millimetres needs `scale: 1000`. In a picture, `scale` is the millimetres of one pixel, and `(0, 0)` is its lower left corner.
- `turn` is in degrees. `stands: true` stands it up, x along `turn` and y up, to follow an elevation in 3D.
- `layers: "walls, axes"` shows only those. Left empty, it shows the ones that are on in the drawing.
- With `wide` and `tall` only that part shows, from `(left, bottom)`: one elevation out of a file with twenty drawings.

The pointer takes its ends, middles, centres and crossings as it takes those of a piece. Pick it with a click on one of its lines, or anywhere on a picture. *Set its size* asks for two points and the real distance between them. When the file changes, the drawing does too.

`hemaform import FILE` says what is in a DXF or DWG: its unit, its layers, each part that stands apart with its corner and size, and what is not shown. `hemaform import FILE.dwg OUT.dxf` writes it as DXF. A DWG is read through `dwg2dxf`, from [LibreDWG](https://www.gnu.org/software/libredwg/), beside `hemaform` or on the `PATH`. Text is drawn with one plain stroke, a hatch as its outline, and every line as a continuous one.

`underlay` is a piece like the others. What it is made of is `trace(file, corner, right, up, layers, low, high)`: `corner` is where the zero of the drawing goes, `right` and `up` are where one of its millimetres points, and the last three can be left out. `low` and `high` are two corners of the part to show, in the millimetres of the file.

## Point clouds beside the building

```
cloud field = "field.ply" from (12m, 3.5m, -1.2m) turn 15
```

A cloud of points, like the one `hemaform scan cloud` makes, can lie where the building will stand. It stays in its own file, in the same folder, and this line outside the pieces puts it there. `from` is the place of the cloud where the building has its (0, 0, 0), and `turn` turns the cloud around that place, in degrees; both can be left out. The file is a binary little endian PLY in metres with z up, with `x`, `y` and `z` and, if it has them, `red`, `green` and `blue`. When it changes, the cloud does too.

`hemaform view field.ply` opens a cloud in a window with no more to do. It writes `field.hema` beside it, with that line and the usual pieces, and never touches the PLY. `hemaform view one.ply two.ply` opens several clouds of one folder together, in `takes.hema`, each with its name.

- It shows in its colours in plan, in 3D and in the views from the side. In plan it lies under the pieces; in 3D it hides what is behind it. Cut (K) opens it at the height of the plan.
- Hollows are shaded, so a bank or a tree stands out without lights.
- Click a point to read its x, y and height in the building. A second click gives the distance between the two, how much of it is level and how much is height. Esc clears them.
- The wheel goes towards the point under the pointer. Cloud (8) hides and shows it. Where there is ground, Land shows the cloud only as much as its slider says, and Project starts without it.

Cloud view (0, also in Show) says how clouds look. What is chosen there is kept for the next time in `~/.local/share/hemaform/view`, or by the browser, except hidden clouds and cuts.

- The list shows or hides each cloud, and adds others from the same folder. While one is picked in it, brightness, contrast and warmth change only that one.
- Points grow as you come closer or keep one size on the screen. *Fill gaps* blends points of one surface and closes the holes between them. Ground seen almost edge on still shows some points as discs.
- *How many* is automatic: fewer points while the view moves late, all that count when it stops.
- Colour is the photo, the height, the slope of the surface where the PLY has normals (`nx`, `ny`, `nz`), one colour for each cloud, or none.
- *Loose points* hides those that are alone in the air and small groups more than some metres from the rest.
- *Keep only* leaves a band of heights or a box, to look under trees and inside a roof. The pointer does not take what is cut.

`--view "colour height, dark yes"` at the end of `hemaform view FILE --picture OUT.png` sets the same things with the words of that file, and also `heights LOW HIGH`, `box X Y Z SIDE` and `from X Y Z DISTANCE TURN TILT`, in metres and degrees.

The points are sorted into blocks of 8,192, each one mixed so that any part of it covers it all. For each frame it chooses the blocks in view and how many points their pixels can hold, and the card keeps those, 64 MB at a time, while 512 MB stay free. When it is full it drops what was not looked at lately, thins what is far, and says so. Sorting uses every core and needs 16 bytes for each point, then 8 while it is open; a cloud of 100 million was opened with 2.7 GB. In the browser the card holds 64 million points at once. `hemaform view FILE --pace WIDE TALL` turns once around a file from three distances, or zooms over the plan of a land, without a window, and says how long a frame takes.

A cloud is only looked at: it is not printed on the sheets and the pointer does not draw on it. `hemaform scan land` makes a survey of its ground.

## Materials and quantities

```
material brick = #b5614a by piece
material concrete = #b9b5aa90
material steel = #4a5058 by weight 7850
```

A material is measured by `volume` unless it says `piece`, `area`, `length`, for pipes and rails bought by the metre, or `weight` with its kilograms in a cubic metre. A colour has six digits; eight make it see-through. Quantities come from the solids, after openings are taken out; each `add` or `prism` is one piece, even when it is cut. `use 0.02 of mortar` counts what is not drawn. It goes with the last solid added in the same piece, and an opening that takes a share of that solid takes the same share of the mortar: write it after the solid, since before any it stays whole. Where another piece keeps nothing of that solid, as in `row() * box(...)`, the mortar goes too. `use SOLID of excavation` measures a solid without drawing it.

A material can also say what a cubic metre of it weighs in kilograms, how stiff it is and at what stress it gives, both in N/mm²: `material timber = #c08a4e weighs 550 stiff 9000 strong 18`. `by weight 7850` already says the first.

`hemaform parts FILE` is the cut list. It names every kind of part, how many there are of each size, and what to buy: metres of each section, sheets of each thickness and how many are whole, kilograms of each tube. Write each board, stud and sheet as its own solid, also inside a loop, and it is counted by itself:

```
piece stud_wall(a: point, b: point, high = 2440, every = 610) {
    let long = length(b - a)
    along a to b {
        for z in [0, high - 50] { add box(0, 0, z, long, 100, 50) in timber as "plate" }
        for x in 0..long - 50 step every { add box(x, 0, 50, 50, 100, high - 100) in timber as "stud" }
        for x in 0..long step 1220 { add box(x, 100, 0, min(1220, long - x), 12, high) in drywall as "sheet" }
    }
}
```

```
     2  4000 x 100 x 50                 8.00 m    0.040 m³
```

A size is length, width and thickness along the part itself, whichever way it lies; a fourth number is the wall of a tube, and a bent `rod` is as long as its line. Sizes a millimetre apart are one line. `cut to shape` means it is not a straight length: a slanted end, a notch, a hole. A solid with a colour and no material is not listed.

`hemaform export FILE OUT.csv` writes the same list for a spreadsheet, with one row for each size of part: part, material, count, length, width, thickness and wall in millimetres, round or not, how many are cut to shape, metres, amount and its unit. What `use` counts goes in rows called `not drawn`, so the amounts of a material add up to what `hemaform check` says. It is separated by commas, with a point for decimals.

`detailed` is true when someone looks inside a piece and when quantities are counted. A piece draws one block while it is false and everything it is made of when it is true. While a piece is open, pointing at a part lights it up and says its name and size.

## Pieces in the same place

`hemaform clashes FILE` says which pieces take the same room, the largest first:

```
clash  beam@b1 in beams.hema and drain@d1 in pipes.hema: 111 x 250 x 114 mm from (945, 3875, 2798)

7 pieces, 1 clash
```

The size is that of the box around what the two share, along x, y and z, and the point is its lowest corner. A name in brackets, `gate@g (hinge plate)`, is the part that is hit.

`hemaform check FILE` says at the end how many clashes there are, if any. They are not warnings, so it can still end with 0.

- Pieces that touch do not clash, nor do those that go up to 5 mm into one another. For what is thinner than 12 mm, like a sheet or the wall of a tube, it is two fifths of its thickness.
- What goes into another piece on purpose makes its own room with `open`, and then it does not clash: a window in its wall, a drain in a sleeve, a post set in its footing. `open rod(a, b, circle(60)) from slab` is the hole for a pipe. Without it the material that both take is also counted twice.
- Two pipes that join clash when one goes into the other: end one at the face of the other, or draw both in one piece. `rod(a, b, 110)` has six sides and its corners stand out up to a tenth of the radius more than a pipe of 110: draw pipes with `circle(55)`.
- So two pieces of concrete that are poured together clash while one is drawn inside the other. End the beam at the face of its column, and a wall that meets the middle of another at its face.
- What a piece draws only while `detailed` is true can go into others: the bars of a beam that end inside its column do not clash. Two pieces whose outsides meet are looked at with all their parts, so a pipe between the studs of a wall does not clash and one through a stud does.
- It does not look at the ground, which `open SOLID from land` digs, at the solids of one piece among themselves, nor at two pieces that both have `existing: true`.
- Room that a piece needs empty is said with `free`, and what goes into it clashes with the `free room` of that piece. The usual `stair` keeps its headroom, `head` over every step and 600 mm before the first and past the last, so a slab that closes the way up is told even if it does not touch the stair: that slab needs the `climb` of the stair as its `top`. The usual `door` keeps 600 mm on each side. Nothing looks for the way from one door to another.
- Write a `free` where someone has to pass, open a drawer or read a meter, and not inside `if detailed`, where it is not seen. `hemaform check FILE NAME` says which room a piece keeps free. Two free rooms can be in the same place, and when the pieces themselves clash their rooms are not told until that is mended.
- What has to stay inside a plot is the same thing the other way round, with the room outside it free. Here it is free for 100 m around, above and below. With `existing: true` it lets the houses next door be, when they have it too:

```
piece plot(edge: ring) { free prism(inset(edge, -100m), -100m, 100m) - prism(edge, -100m, 100m) }

plot@lot([(0, 0), (8m, 0), (8m, 20m), (0, 20m)], existing: true)
```

`hemaform clashes FILE drain@d1` says only those of that piece, and `hemaform clashes FILE drain` those of every drain. Without a name it prints the 20 largest and how many more there are; `--json` gives them all, with `count`, and for each one its two `pieces`, its `size` and where it is `from`. When a project is in several files, ask about the one that includes them all.

`2 pieces not drawn whole` at the end means that something in them is wrong, and a `warning` line says what for each: what they could not draw was not looked at, so mend that and ask again. `--json` has them in `warnings`. It ends with 0 when there are no clashes and every piece is drawn whole, 1 when not or when there is a mistake in the text of the file, and 2 when there is no such file or piece.

## What carries

A piece can say that its solids carry load. Each of these gives back the same solid, so they go inside `add` and can hold one another:

- `member(solid, a, b)` carries from one point to the other: `add member(rod(a, b, rect(100, 100), wall: 3), a, b) in steel`. Its section is what a cut through its middle shows, so it always is what is drawn. Its ends are rigid, like a weld; `member(solid, a, b, "pinned")` is free to bend where it meets others, like a bolt, though it cannot spin.
- `support(solid, at)` is held by the ground at that point and cannot turn there. With `"pinned"` it holds the member by its middle line, and the member can bend there but not roll over.
- `load(solid, 30)` rests on the members it touches, with its own weight and 30 kg on each square metre of its largest side. `load(solid, 0)` is only its weight. Each part of it goes to the nearest member it lies on. Where another piece takes it out with `open` it carries and weighs nothing, and where some of its thickness stays it still carries all its load. A hole of another piece takes its weight from a `member` too, right where it is, but not its strength: the section is still the one drawn without the hole, so judge a beam with a big hole by hand. What fills the hole counts when it says that it carries, and not otherwise. A part that they open away whole weighs nothing and warns: take it out of the file, since it is still taken as if it held.
- `push(solid, at, (100, 0, 0))` is a force of 100 kg on the member it touches, or on itself when it is one.

```
piece beam(a: point, b: point, wide = 90, deep = 200, finish = timber) {
    let long = length(b - a)
    along a to b { add member(box(0, -wide / 2, -deep / 2, long, wide, deep), (0, 0, 0), (long, 0, 0)) in finish }
}
```

A load or a push is `"live"` unless it ends with another name: `load(solid, (0, 0, 40), "wind")`. Three numbers instead of one are a push in any direction, turned with `along` like everything inside it. `"dead"` joins the weight of the pieces. The combinations are dead, dead and live, and each other name with dead and with both.

A wall carries nothing on its own, but it weighs and the wind pushes it. This one stands on a beam, inside a frame, and gives both:

```
piece panel_wall(a: point, b: point, base = 200, top = 2700, inset = 100, thick = 150, wind = 40) {
    along a to b {
        let panel = box(inset, -thick / 2, base, length(b - a) - 2 * inset, thick, top - base)
        add load(load(load(panel, 0), (0, wind, 0), "wind"), (0, -wind, 0), "wind back") in brick as "wall"
    }
}
```

`load(panel, 0)` is its weight, with a brick that says `weighs`. `(0, wind, 0)` is kg/m² across it, to the left going from `a` to `b`, and `"wind back"` is the same from the other side: two names, because they never blow together. When members lie against its face, like rails or posts, they take all of it. When none does, its weight goes to the member under it and its wind to the nearest of those that touch its edges. So `base` is the top of the beam, `top` the underside of the next, and `inset` half the width of the posts. With a gap of more than 5 mm it touches nothing, and if it goes into a post, the posts take its weight and the beam none: `hemaform loads FILE NAME` of the wall says who got it. A wall on the ground needs no `load`, unless a frame has to hold its wind.

Members join where their solids touch, within 5 mm, and nowhere else: a tube drawn 30 mm short of the next is not joined to it, and warns when nothing else holds it. A piece that says none of this is not counted, and `hemaform loads` tells how many there are and what they weigh.

`hemaform loads FILE` prints each member with the share it uses of what is safe, its axial force, shear, bending and sag, and what each support takes. Above 1 it is a warning on its piece, also in `hemaform check FILE` and, in the app, while Loads is on. There O colours each member by its use, red above 1, draws how it moves many times larger and says the numbers under the pointer.

Then it follows the load down: what each kind of piece hands to the next, from the roof to the ground, under the combination that weighs most. `hemaform loads FILE post@a1`, or `post` for all of them, says it for one piece: its members, what it takes and from which piece, what it hands on and to which.

```
soil = 100
```

A line like this outside the pieces says what the soil holds, in kN/m² (1 kg/cm² is 98): the number of its soil study, not one of Hemaform. With it, each solid that says `support` is judged as a footing, so say it of the one that touches the ground. It warns when it presses more than that, when it is pulled up with more than it weighs, and when it tips over because its load falls outside its base. Without the line the same table is written and nothing is judged.

What comes down on a footing is what its supports take and its own weight. A push from the side turns it over the whole height down to its lowest point. Its base is its underside where it is flatter than 45 degrees and either reaches its lowest point or lies below `ground`, less the holes other pieces open through it, though not a hollow they leave under it; of two supports at one point, the lower one is on the ground. The pressure is the load over the part of the base that has it in its middle: in a rectangle, the length and the width less twice what the load is off, after Meyerhof (1953). In a base that is not the same turned around, like a triangle or an L, the whole base may take a share of it when that presses less. Give each pad a `support` of its own: several pads in one solid read as tipping before they do. It leaves out the earth on top and at the sides, sliding, settling and the steel of the concrete, and takes no margin on tipping and lifting: the engineer who signs decides those.

It is a first check, not a signed design. It takes 1.67 off the strength, off buckling between joints and off the whole giving way sideways, 1 in 240 for sag and 200 for slenderness, with steel in mind. The sag is measured from the straight line between the joints that hold a member, and 1 in 240 of that length is what Table 1604.3 of the International Building Code gives floors under dead and live load, with a cantilever counted as twice its length. Here it is the same for every member and every combination: a roof with no ceiling may be allowed more, and a floor under a brittle finish less, so the engineer has the last word. It is linear, loads every floor at once, and does not look at joints, earthquakes, reinforced concrete, or the twist of open sections like angles. For timber write the strength for loads that stay, not the one of the laboratory.

## What flows

A piece can say that something flows through it, and the program follows it from where it is taken to where it ends: which pipe joins which, how much each one carries, whether a drain falls and with how much height the water comes. `drain`, `vent`, `water_pipe` and the fixtures of [Shared pieces](#shared-pieces) already say it. A bath with its drains, its vents and its water is this:

```
hema 1
include "all.hema"
norms = "peru" for "house"

ground_slab([(0, 0), (3400, 0), (3400, 3200), (0, 3200)])
brick_wall((3400, 3100), (0, 3100), high: 2700)
shower@shower((600, 3000))
toilet@toilet((1300, 3000))
basin@basin((2200, 3000))

inspection_box@box((3800, 3135), way: 0, low: -380)
drain@main([(1300, 2695, 0), (1300, 2970), (1465, 3135), (3400, 3135, -372)])
drain@shower_drain([(600, 2550, 0), (1300, 2845, -349)], wide: 50, slope: 1.5, into: 100)
drain@basin_drain([(2200, 3000, 500), (2200, 3135, -360)], wide: 40, slope: 1.5, into: 100, drop: 1)
vent@main_vent([(1465, 3135, -353), (1465, 3135, 3m)])
vent@basin_vent([(2200, 3135, 498), (2200, 3135, 3m)])

water_meter@meter((3400, 3052, 300), way: 180, wide: 20, head: 12m)
water_heater@heater((2900, 3000, 1500))
water_pipe@cold([(3400, 3052, 300), (675, 3052, 300), (675, 3052, 1000), (675, 3000, 1000)], wide: 20)
water_pipe@cold_toilet([(1150, 3052, 300), (1150, 3052, 200), (1150, 3000, 200)])
water_pipe@cold_basin([(2300, 3052, 300), (2300, 3052, 550), (2300, 3000, 550)])
water_pipe@cold_heater([(2980, 3052, 300), (2980, 3052, 1400), (2980, 2755, 1400), (2980, 2755, 1500)], label: false)
water_pipe@hot([(2820, 2755, 1500), (2820, 2755, 1400), (2820, 3080, 1400), (2820, 3080, 400), (525, 3080, 400), (525, 3080, 1000), (525, 3000, 1000)], what: "hot water")
water_pipe@hot_basin([(2100, 3080, 400), (2100, 3080, 550), (2100, 3000, 550)], what: "hot water")
```

- A pipe goes from point to point, with the height of its middle. In a `drain` only the first and the last points have one: it falls `slope`, in percent, all along to the last, and the height that is left goes down at the first. `drop: 1` makes it go down at the second, inside the wall, as in the one of the basin. One point over another is a stack. A drain with no height for its slope says how much it lacks.
- A pipe is joined where one of its **ends** touches another, within 10 mm of its side: end each one on the line of the pipe it goes to. Two that only cross are not joined. The height of a drain at a point is the one of its end and its slope for what is left: the main one ends at -372, so 1200 before it is at -360. A drain that comes in lower than the one it joins is told. Where there is more than one end, what is taken goes to the nearest.
- In a house with more floors the drains of each one end on a stack, `drain@stack([(1180, 2940, 2500), (1180, 2940, -383)])`, which goes down to the main drain, and a `vent` as wide as the stack goes on from its top to over the roof. Give `level` to the pipes of each floor and their heights count from it. Water comes down from a `water_tank` over the roof in one upright `water_pipe`, and each floor takes its own from that one. A pipe of `what: "mains water"` fills the tank.
- Start with the fixtures and the box or the tank, and let `hemaform check` say the rest: `toilet@toilet: no pipe of "cold water" comes to it: from (1150, 3000, 200) it is 113 mm to water_pipe@cold, at (1150, 3052, 300)` gives the point where a pipe begins and the nearest one, and `this pipe of "drain" goes nowhere that ends, with 1 fixture on it: from (2200, 3135, -500) it is 140 mm to drain@main, at (2200, 3135, -360)` the point to write as its end. While nothing of one kind has a pipe, nothing is said of it, and `hemaform flows FILE` lists where it has to come.
- `hemaform flows FILE` writes a line for each pipe: its size, its metres, how much it falls, the units it takes, the litres a second and the metres a second of its water, and the most it may take. Then what comes to each end, and how much height of water is left at each fixture. `hemaform flows FILE main` writes each stretch of that one, with the height of both ends.
- What a fixture drains and takes is in units, those of annexes 6, 1 and 2 of IS.010 of Peru, and going along the pipes they add up. A water heater asks the cold water for what its hot one gives, and hands on its height of water without what the pipes took.
- `hemaform clashes FILE` says where a pipe goes through a beam or a column. It also names the walls and slabs that pipes go through, since they make no hole there: leave those on site.

To write a piece of yours that takes, carries or ends something:

```
flow "drain" at (300, 0, 0) units 4 size 100
flow "drain" through [(0, 0, -300), (3m, 0, -330)] size 100 bore 99.8 across 105
flow "drain" ends at (3m, 0, -330)
flow "cold water" at (80, 0, 0) for "hot water"
flow "cold water" ends at (0, 0, 100) head 12m
```

The points are inside the piece, turned with `along` like its solids. `units` is what is taken there, and `size` the pipe that leaves it, so that none after it is narrower. `size` is the name of the pipe, 50 or 100, `bore` what it measures inside, for the speed of the water and the height it loses, and `across` what it measures outside, for the space between two that cross. `for` takes what another flow of the same piece gives out. `head` is the height of water at that end over the point, in millimetres: 0 in a tank that empties, and what the company that serves it assures in a meter. Without it no height is worked out. The name is yours. `"drain"` and `"rain"` have to fall, `"vent"` has to touch a drain, and what ends in `water` runs under pressure.

With `norms = "peru" for "house"`, or any other use, what it warns of is in IS.010, `hemaform norms` has the words of each article, and:

| It looks at | As in |
|---|---|
| how much a drain falls: 1 %, or 1.5 % up to 75 mm | art. 6.2.c |
| the units in a branch, in a stack and in a collector, which is what comes after a stack or, where there is none, a drain from where another comes into it. A drain that comes down with one fixture alone is a branch | annexes 8 and 9 |
| how far a trap is from its vent, the metres that go down among them, and the size of the vent: 50 mm, and half its drain | art. 6.5.c and 6.5.k |
| the size of an inspection box for its depth | art. 6.2.k |
| the flow of the water, by Hunter for fixtures with a tank, and its speed | annex 3 and art. 2.3.f |
| at least 2 m of water at each fixture, but not where a tank is filled, and at most 50 m standing still | art. 2.3.d and 2.3.c |
| water over a buried drain that it crosses | art. 2.3.e |

What is `existing: true` is followed and not judged, but for a drain that something new comes into (art. 6.2.h). `hemaform norms FILE` counts these too.

The height that water loses in a pipe is worked out with Hazen and Williams, with the C of 150 that OS.050 gives to PVC, taken for CPVC too, along each pipe and not in its elbows, tees, valves, meter and heater: leave some to spare.

A sheet of pipes is a `view` that names them with `of`. Their lines are seen through a slab over them, but not in a view with `notes "seen"`. In a plan, a pipe that `across` makes less than 1.5 mm wide on the paper is its line alone. In plan each one has its line, its size, its fall and an arrow; hot water has two dots between dashes, cold water one, and a vent none. The size of cold water is under its line and that of hot water over it. `name: "D1"` in a pipe is written before its size, to find on the plan what a table lists: `p.name` in a table made with `all("drain")`. A pipe is drawn whole on the plan of the floor where its longest flat stretch begins, and a stack is a ring: write one for each floor, end to end, for each plan to have its own. From a corner, `toward (-1, 1, -0.8)`, it is the drawing with all the pipes in the air. `flows("drain")` gives a `table` the same rows as `hemaform flows`: name, size and metres, then the fall in a drain, the units, the flow and the speed in a pipe with water, and the most.

```
piece pipe_sheet(name = "IS-01") {
    let shown = "ground_slab brick_wall toilet basin shower "
    page "A3" as name by 25
    view box(-300, 1900, -700, 5m, 1800, 1900) toward (0, 0, -1) as "Drains" on name at (15, 190) of shown + "drain vent inspection_box"
    view box(-300, 1900, -50, 5m, 1500, 1700) toward (0, 0, -1) as "Water" on name at (15, 100) of shown + "water_pipe water_heater water_meter valve"
    view box(-300, 1900, -700, 5m, 1500, 4m) toward (-1, 1, -0.8) as "Pipes" on name at (225, 15) by 33 of "drain vent water_pipe water_heater water_meter valve"
    table [["Drain", "mm", "Long", "Falls", "Units", "Most"]] + flows("drain") as "Drains" on name at (15, 80)
    table [["Cold water", "mm", "Long", "Units", "Flow", "Speed", "Most"]] + flows("cold water") as "Cold water" on name at (120, 80)
}
pipe_sheet()
```

It is a first check, not a signed design: the engineer who signs goes over it. It does not look at how much a tank has to hold and how wide the pipe that fills it is, pumps, rain and its gutters, fixtures with a flush valve, the least speed of 0.60 m/s, cleanouts, how far the boxes are from one another, how far water runs beside a drain, or how high and how near a window a vent ends. Cold and hot water of one fixture add up in a pipe that serves both, a little over what the norm counts.

## Shared pieces

`pieces/` has pieces ready to use, each built of what a builder buys: bricks, bars, studs, boards. Copy the files of that folder beside the project, since `include` reads from the same folder, and include them all or only what is needed:

```
hema 1
include "all.hema"

ground_slab([(0, 0), (6m, 0), (6m, 4m), (0, 4m)])
brick_wall@front((0, 80), (6m, 80))
gable_roof([(0, 0), (6m, 0), (6m, 4m), (0, 4m)], base: 2600)
```

Change their sizes where they are placed. To change one inside, copy it into the project under another name. A file that already has a material or a piece of the same name, like those a new file starts with, has to drop its own.

| File | Pieces |
|---|---|
| `materials.hema` | the materials all the others use |
| `structure.hema` | `concrete_column` `round_column` `concrete_beam` `rebar_cage` `pad_footing` `strip_footing` `pile` `solid_slab` `ribbed_slab` `ground_slab` `retaining_wall` `steel_beam` `steel_column` `timber_post` `timber_beam` `joist_floor` |
| `walls.hema` | `brick_wall` `confined_wall` `block_wall` `stud_wall` `partition` `concrete_wall` `sandwich_wall` `gable_wall` `stud_gable` `brick_panel` |
| `stairs.hema` | `straight_stair` `corner_stair` `return_stair` `open_stair` `spiral_stair` `concrete_ramp` `railing` `timber_railing` `glass_railing` `flight` |
| `roofs.hema` | `slope_roof` `gable_roof` `hip_roof` `vault_roof` `flat_roof` `skylight` `scupper` `truss` |
| `openings.hema` | `hinged_door` `double_door` `sliding_door` `garage_door` `fixed_window` `sliding_window` `casement_window` `lintel` `framed_opening` `curtain_wall` `glass_screen` |
| `fixtures.hema` | `toilet` `basin` `shower` `bathtub` `laundry_sink` `cabinet` `worktop` `fridge` `cooker` |
| `pipes.hema` | `drain` `vent` `water_pipe` `floor_drain` `cleanout` `inspection_box` `water_meter` `water_tank` `water_heater` `valve` |
| `furniture.hema` | `bed` `table` `chair` `desk` `sofa` `tree` `person` `car` |
| `all.hema` | includes the others |

- Walls go from `a` to `b` along their middle, stand from `base` up `high`, and meet in corners. Where one ends against the side of another, end it at that face and not at its middle.
- `top` is the upper face of a slab or a beam, `bottom` the underside of a footing. Both are heights, so what is under the ground is negative.
- `concrete_beam` goes between the middles of two columns; `start` and `end` are how much of it is inside them, and only its bars go in there. The concrete of a beam and a slab is counted twice where they are drawn in the same place: give the beam the `top` of the underside of the slab.
- `brick_wall(a, b, thick: 400, long: 400, tall: 100, joint: 20, finish: adobe)` is a wall of adobe. `coat: 0` leaves bricks bare.
- `confined_wall` has a column at each end and one every `spacing` or less. `columns: [2m, 4500]` says instead where the ones between its ends have their middle, from `a`: put one where another wall meets it. That other wall stops at its face and leaves its own out with `post_a: false`, or `post_b` when it is its `b` that touches. In a corner both change nothing: one of the two walls always has the column.
- `concrete_column` and `confined_wall` send their bars down by `root` into what is under them, and do not know how thick it is: for a column on a `pad_footing` 500 thick `root: 400`, and for a `confined_wall` over a `strip_footing` the height of its stem and 300 more. On an upper floor use `root: 0`, and `lap` in the column below.
- An opening takes the bricks, studs and bars in its way and puts nothing round itself. `beam: 200` in a door or a window brings its `lintel`, that high, with the `coat` below. Or place another piece on the same point: `lintel` in a wall of bricks or blocks, `framed_opening` in one of studs, both with the `wide` of the door or window. `high` of a `lintel` is its underside, so for a window it is `sill` and `high` together, and `coat` the plaster it leaves on each face: 0 in `block_wall`, `confined_wall` and bare bricks. `framed_opening` takes the `sill` and `high` of the window, `sill: 0` and `high: 2100` for a door, the height of the wall as `wall`, and as `out` what covers the studs: 26 on side 0 of a `stud_wall` and 12 on side 2.
- Doors take `into` as in [Norms](#norms). `swing` is how far open a leaf is drawn, and `left: false` puts the hinges of `hinged_door` on the other side. The norms hear `wide`, the hole: a `sliding_door` of two leaves frees a little less than half of it. Stand a door on the face its leaf opens towards.
- Windows have their `sill` at 1000, as the norm of Peru asks in dwellings. `fixed_window` does not measure it, since what does not open may go lower: its glass then has to be safety glass.

```
brick_wall@front((0, 80), (6m, 80))
hinged_door(on: face(@front, 0, 1m, 0), wide: 1000, into: "entrance")
lintel(on: face(@front, 0, 1m, 0), wide: 1000)
sliding_window(on: face(@front, 0, 4m, 0), wide: 1500)
lintel(on: face(@front, 0, 4m, 0), wide: 1500, high: 2200)
stud_wall@side((8m, 0), (8m, 4m), high: 2600)
hinged_door(on: face(@side, 0, 2m, 0))
framed_opening(on: face(@side, 0, 2m, 0), wide: 900, sill: 0, high: 2100, wall: 2600)
```

- A stair goes up from `a` towards `b` as long as it needs: `climb` is from floor to floor, `floor` the thickness of the slab it reaches, and it opens that slab where a head would touch it. `straight_stair` starts at the first step, `return_stair` ends beside where it began, and `corner_stair` and `return_stair` turn to the left unless `left: false`. One leaves `spiral_stair` outwards from its last step, whose tread the norms do not hear of. A stair puts no railing round the hole it opens: draw those with `railing`. `waist`, 150, is for short flights: a long one asks for more, and an engineer says how much.
- `concrete_ramp` leaves its underside empty: `fill: true` puts gravel under it, down to the height where it starts. `desk` is one of a school with its chairs, in the size of a child: `high` and `seat` are for the class to say.
- Stairs, ramps and railings say their sizes to the norms: the width of a stair is what its railings leave free. `high` of a railing is up to the middle of its handrail. For a railing say `drop`, how far one would fall; without it the norm is not looked at.
- The `edge` of a roof is the outside of the walls and `over` its eaves. `base` is the height of the underside of the rafters, or of the arches, over that edge, and the arches are as thick as `deep` outwards from it: to rest them on a wall use `over`, or bring `edge` in. `slope_roof` is one side alone, over any outline, for roofs of other shapes.
- `way`, in degrees, is the direction of the ridge in `gable_roof` and the straight one in `vault_roof`. In `slope_roof` and `flat_roof` it is where the water goes. `hip_roof` has its ridge along the longer side, and `way` only says how the rectangle is turned.
- `parapet` of `flat_roof` counts from the highest of the finished roof, so 1100 is what the norm hears. It closes its low side with the parapet and leaves no outlet: put a `scupper` there, with `at` on that edge. `skylight` opens the roof and the slab, and its `base` is that of the roof. Say the thickness of what they go through when it is not the usual: `thick` of the parapet in one, `slab` in the other. `beside: [1, 3]` says which sides touch a neighbour, counted from 0 for the one that goes from the first point of `edge` to the second: their parapet is `beside_high`, 2100, or `parapet` if that is higher, and the norm hears it as such.
- `gable_wall` and `stud_gable` close the triangle between a wall and a `gable_roof`: the `high` of the wall as `base`, the `pitch` of the roof, and `a` and `b` on the middle of the wall but from outside to outside, where the `edge` of the roof is. Over a wall of 128 between two corners that is 64 more at each end. Of blocks: `gable_wall(a, b, thick: 190, wide: 390, tall: 190, joint: 10, shell: 30, finish: block)`.
- `a` and `b` of `timber_beam` and `steel_beam` are its middle line. Under a `gable_roof` with `base: 2700`, a purlin of `high: 190` that has its outer face on the `edge` goes at 2605, and one further in goes up with the slope.
- `base` of `truss` is the underside of its lower chord.
- Fixtures and furniture have `at` in the middle of their back, on the floor, and `way` is where their front looks: 270, down in the plan, unless it says. `level` lifts them to another floor. `worktop` runs from `a` to `b` with the wall on its left, 900 high over cabinets of 870, and `sink` and `hob` are how far from `a` their middles are, 300 or more from both ends. In a kitchen that turns, start the second one 600 away from the corner. What is higher than the cut of a plan, like a hanging cabinet, is not seen in it. `cabinet` is also a wardrobe, `high: 2300, doors: 4, shelves: 3`, a shelf, `doors: 0`, or one that hangs, `bottom: 1450, plinth: 0, high: 700, deep: 330`.
- Pipes begin at the points where a fixture says that it is connected, with `at` against the wall and seen from the front. `hemaform flows FILE` lists them all.

| Fixture | Drain | Cold water | Hot water |
|---|---|---|---|
| `toilet` | 305 out of the wall, on the floor, 100 | 150 to the left, 200 high | |
| `basin` | on the wall, 500 high, 40 | 100 to the right, 550 high | 100 to the left |
| `shower` | under its middle, on the floor, 50 | 75 to the right, 1000 high | 75 to the left |
| `bathtub` | under its middle, on the floor, 50 | 75 to the right, 150 over its edge | 75 to the left |
| `worktop` with `sink` | on the wall, 500 high, 50 | 100 to the right, 550 high | 100 to the left |
| `laundry_sink` | on the wall, 400 high, 40 | 75 to the right, 1100 high | 75 to the left, with `hot: true` |

- `hot: false` is for a fixture with cold water alone, and `public: true` for one that anyone uses, which counts for more. A `floor_drain` begins `drop` under the floor, 200.
- `wide` of a pipe is the size it is called by: 40, 50, 75, 100 or 150 for drains, 15, 20, 25, 32, 40 or 50 for water, and up to 25 for hot water. What it measures outside is that of PVC of NTP 399.003 and 399.002, and of CPVC. `into: 100` in a drain counts the wye where it joins one of 100, and elbows are counted alone. `label: false` leaves the name and the size out of the plan where it does not fit.
- `inspection_box` has the pipe that leaves at `low`, to `way`, and lets others in at the back and the sides, 20 mm higher for each metre. The drains of the building end in it: say `last: false` in all but the last one, and go on with a `drain` from its front. `water_tank` gives water at `way` and is filled from the other side with a pipe of `what: "mains water"`, which begins in a `water_meter` with `feeds: "mains water"`.
- `tree`, `person`, `car`, `sofa`, `fridge` and `cooker` are only colours: they are seen and take no material.
- `hemaform loads` sees `truss`, `steel_beam`, `steel_column`, `timber_beam` and `timber_post`. A floor, a roof or a wall says nothing to those who carry it, nor a footing that it holds them: wrap each in a piece of your own, `add` and all. `load` weighs its closed shape, as solid as it is drawn: plywood, tiles and sheets say no weight, so what a `joist_floor` or a roof weighs goes in its kilograms per square metre. `check` still says that the material does not say it. A floor with `deck: timber` weighs as a block of timber. `concrete`, `lean`, `mortar`, `plaster`, `brick` and `adobe` weigh what annex 1 of E.020 of Peru says.

```
piece footing(at: point, top = -688) { add support(pad_footing(at), (at.x, at.y, top)) }
footing((0, 20m))
steel_column((0, 20m), base: -700, high: 3400, held: false)
```

- `held: false` leaves the hold to the footing: a `steel_column` or a `timber_post` with its own is judged as if it stood on the ground by itself. `top` is where the post itself begins, over its plate or its shoe: 12 over `base` in `steel_column` and 100 in `timber_post`. A footing that holds with `"pinned"` leaves the post free to lean, so only a frame can stand on those.

- Bars, stirrups and boards are drawn and counted inside: X shows them, `hemaform parts` lists them.
- The steel in concrete is what is usual in small buildings, not a design. Its sizes are for an engineer to say.

## Norms

```
norms = "peru" for "house"
```

With a line like this outside the pieces, `hemaform check` and the app also warn about what breaks the norms of that country. Each warning says the norm, the article, what it asks and what there is: `A.010 art. 23.2.c: stair riser at most 180 mm, and here it is 200 mm`. From the terminal it also says which size to change, and where it is measured when no size alone was found to mend it. A file without the line hears of no norm.

Peru is the only country so far, with rules of A.010, A.020, A.120 and IS.010 of its building code, the RNE, and what [What flows](#what-flows) asks of pipes. The use is `"house"` for one family, `"apartments"` for two or more, `"hotel"`, `"office"`, `"shop"`, `"school"`, `"health"`, `"community"`, `"industry"`, `"recreation"` or `"transport"`. A file has one use.

- `hemaform norms` lists every rule with its article, the uses it is for, the words of the norm in Spanish and the link to its official text.
- `hemaform norms FILE` says which rules of its use are met, which are broken, which are out of range, like the one for a drop of 11 m in a house of 3 m, and which found nothing to measure. `check` ends with the count, and names the measures that no rule asks for or that miss the one they need.
- A thing that is missing gives no warning: without a railing, the rules of guards are only not measured. Read what `hemaform norms FILE` could not measure before you call a project done.

A rule only sees what a piece says it measures. In the library `stair`, `door` and `window` do. A file keeps its own copy of those pieces: one made before has to get the `measure` lines, by copying the pieces from a new file. In a piece of yours, name the measure as `hemaform norms` writes it:

```
piece ramp(a: point, b: point, wide = 1200, rise = 300) {
    let long = length(b - a)
    measure "ramp rise" = rise
    measure "ramp slope" = rise / long * 100
    measure "ramp width" = wide
    along a to b { add across([(0, 0), (long, 0), (long, rise)], -wide / 2, wide / 2) in concrete }
}
```

A railing is a piece of yours too. `guard drop` goes first, because the others need it:

```
piece railing(a: point, b: point, high = 1020, gap = 100, drop = 3m) {
    let long = length(b - a)
    let n = ceil(long / (gap + 20))
    measure "guard drop" = drop
    measure "guard height" = high - 20
    measure "guard gap" = (long - 20) / n - 20
    along a to b {
        add box(0, -20, high - 40, long, 40, 40) in steel
        for i in 0..n + 1 { add box(i * (long - 20) / n, -10, 0, 20, 20, high - 40) in steel }
    }
}
```

- `guard height` goes from the finished floor to the axis of the handrail, half its thickness below the top, as A.120 measures it; A.010 only says from the floor. `drop = 3m` is only where it starts: write how far one falls in each place, since the height asked for depends on it. `guard gap` is the clear space between bars. On the flight of a stair measure `"stair guard height"`, upright from the edge of a step. On a roof measure `"roof guard height"`.
- Lengths are in millimetres and slopes in percent. A name no rule asks for is not a mistake, but look at it: it may be misspelt, or belong to another use.
- Some rules hold only with another measure, like the height of a guard with its `guard drop`, how far one would fall. Write that one before, in the same piece. Without it the rule judges nothing, and `check` names the one that is missing. With `--json` that text is in `norms`.
- The width of a `door` is that of its opening, frame included. It takes `into`, what it is for: `"entrance"` is the door of a dwelling, `"building"` the main door of any other building, also of one with apartments. `"room"` is for bedrooms, living rooms and kitchens, `"bath"` and `"accessible bath"` for those, and `"shared inner"` for the inner doors apartments share. Without it only its height is looked at. A.010 lets a certified fire door be lower: take the `measure "door height"` line out of a piece for it.
- `window` takes `guarded: true` when its glass below one metre is fixed or has a rail. Its sill counts from the foot of the wall: `on.up` is how high on its face a piece was placed.
- A stair in a dwelling is taken as open on one side, or as two flights with no wall between. A flight between two walls, also one of two with a wall between them, should also measure `"stair width between walls"`.
- In `"apartments"` what the neighbours share has names of its own, like `"shared stair width between walls"`, `"shared guard height"` and `"shared ramp slope"`. Take them for the whole railing: `"shared guard drop"`, `"shared stair guard height"` and `"shared guard gap"`. The ramp ones are for the entrance hall, and for the rest where the building must have a lift; any other ramp uses the plain names. `"outside stair width between walls"` is for the one that only serves two dwellings.
- A ramp rises and runs from one landing to the next. The table of A.120 ends at 720 mm of rise, so split one that rises more in a building it covers; past that only the 12 % of A.010 is looked at.
- Do not measure a `guard` where the norm asks for none, as in a loading dock or a curtain wall.
- What has `existing: true` is not looked at, also inside another piece.

These are some rules and not the whole norm: `0 broken` does not mean that a project complies, and who signs it answers for the rest. The plan of the town, fire, exits and the sizes of rooms are not looked at.

A country is a file of data like `model/peru.blood`. A rule goes in only with its article and its words, read in the official text.

## Drawings

A project is delivered on paper. A page and the views on it are pieces too, so adding a sheet is adding lines to the file. Two words make them:

- `page SIZE as NAME by SCALE with ROWS` is a sheet of paper: `"A0"` to `"A4"` lying down, or its millimetres, like `(420, 594)`. `ROWS` is its strip of titles, a list of pairs of label and text.
- `view SOLID toward DIRECTION as NAME on PAGE at PLACE by SCALE of KINDS notes "seen"` looks into a solid from outside it. The solid is not built: it is the space the view covers. The side it is looked at from is the cut, and its depth is how far one sees. A piece that starts within that depth is drawn whole.

What comes after the first two values can be left out, in any order, except `on`. Without `at` the views share the page between them; `at (x, y)` puts the lower left corner of the box there, in millimetres of paper, and what is written around it stays out of the count: two views with the same `y` line up. Without `by`, or `by 0`, a view takes the scale of its page. The frame of a sheet is 10 mm inside the paper and its strip of titles is 16 mm high, and under each view goes its title: on a sheet with a strip, `at (20, 45)` is a safe lower left corner for a view with nothing written round it, and `at (75, 75)` for one with dimensions or heights. `of "pile post"` draws only those kinds of piece, of notes too, and `inside "pile"` draws those opened, with everything they are made of. What is buried in another part of its piece, like the steel in a pile, shows through it.

The file that `hemaform new` writes brings the pieces to make sheets with, and any other file can have them by copying them from one. They are pieces like the rest, so change them or write yours:

```
paper(name: "A-01", title: "Plans", project: "House", date: "2026-08-11")
plan((0, 0), (8m, 6m), name: "Ground floor", on_sheet: "A-01", sizes: "wall", marks: [["A", "Section A"]])
plan((0, 0), (8m, 6m), name: "Upper floor", on_sheet: "A-01", sizes: "wall", level: 2900)
paper(name: "A-02", title: "Section and elevations", project: "House", date: "2026-08-11")
section((-1m, 3m), (9m, 3m), name: "Section A", on_sheet: "A-02", heights: [0, 2900, 5700])
elevation("front", on_sheet: "A-02", heights: [0, 2900, 5700])
elevation("right", on_sheet: "A-02")
```

- `paper` is a sheet with its strip of titles. `size` is `"A2"` and `scale` 50 when nothing is said.
- `plan(a, b)` looks down on the building that has `a` and `b` as opposite corners, cut 1200 above its `level`, and sees 3 m down from there. The plan of a roof goes higher and no deeper than the roof, like `cut_at: 7m, deep: 2m`, so that the names and dimensions of the floors under it stay out.
- `sizes: "wall"` writes two rows of dimensions on each side of the plan: every piece of those kinds and every opening on that side, also in a wall that stands up to 1.5 m farther in, and the whole from outside to outside. `sizes: "wall post"` counts both kinds. It counts what the cut goes through, so a window over the cut is not there: raise it with `cut_at`. An opening is a gap in one piece: through a gap between two walls it sees what stands behind, and a wall and its pilasters made as one piece are measured by the pilasters alone. Walls have to follow x and y.
- `marks` says where each section goes, with a letter and the name of the section, and on which sheet it is.
- `through(a, b)` is one row of dimensions along a line, with the rooms and the walls between them. It is a piece of its own, not of a view: it goes on every plan that sees that height, so give it the `level` of its floor.
- `section(a, b)` looks to the left of the line from `a` to `b`, with `a` on the left of the paper, and sees 12 m that way, or `deep`. It takes in all the height that is built, or goes from `foot` to `head`. `heights` writes those levels on its left and what is between them.
- `elevation(side)` shows the whole building from one side: `"front"` looks along y, `"right"` from the right of that, then `"back"` and `"left"`. It leaves out what is under `ground`. A section and an elevation draw the line of the `ground`, unless the file has the piece `land`: then they cut it.
- `plan`, `section` and `elevation` take the scale of their sheet, or their own: `section((-500, 1m), (500, 1m), name: "Detail 1", on_sheet: "A-02", by: 10, foot: -900, head: 500)` is a detail. They also take `only: "wall roof"` to draw those kinds alone, which leaves out pieces of notes too unless they are named, and `at: (x, y)` for the place on the sheet.

They use each other, and `dimension`, `chain` and `level`, so copy them all. For a view of your own, `around(a, b, of: "wall")` writes the dimensions of a plan, `cut_mark(of: "Section A", name: "A")` one mark at the ends of its section, and `rises([0, 2900])` the heights, inside `upright a to b`: after a `view`, in the same piece.

When the line of a section passes outside the building nothing is cut and it is an elevation. A plan has y up, and an arrow to the north when the file has a `place`.

What is cut is drawn heavy and filled with the colour of its material, what lies beyond is drawn light, and what is behind something is not drawn. Two pieces side by side show the line between them; one piece made of several solids joined with `+` shows none. A turn of less than 16 degrees is taken as a curve and only its outline is drawn. Where two pieces run into each other there is a line. A circle of 12 sides or more is drawn as a true circle, or as an arc where something hides part of it. A dimension, an axis or any other piece of notes is printed over the rest when it lies flat to the paper and inside the depth of the view, and is cut where the view ends. What a piece writes of itself besides what it builds, like the arc of a door or the tag of a footing, is printed too, also where the rest hides that piece. A view with `notes "seen"` leaves it out there. `plan`, `section` and `elevation` look that way, so the plan of a roof has no arcs of the doors under it; for the tags of the footings under a slab make a plan with `only: "footing"`.

A section cuts the ground too, as it was measured less what was dug, and fills it. The ground beyond the cut is not drawn. A plan shows its contour lines where nothing covers them, every fifth one heavier and with its height.

A material can be hatched where it is cut, with one line outside the pieces, below the material: `hatch concrete = "stones"`. The others are `"lines"`, `"cross"`, `"grain"`, `"dots"` and `"plain"`. The spacing is the same on paper at any scale.

### What goes with a view

Notes written after a `view`, in the same piece, are printed only on that view, wherever they are, and do not show in the model. There a piece can also ask what is built, so its dimensions follow the building:

```
piece pile_plan(name = "Piles", on_sheet = "S-01") {
    view box(-1m, -1m, -2m, 11m, 8m, 2m) toward (0, 0, -1) as name on on_sheet by 25 of "pile"
    let row = []
    for p in all("pile") {
        if p.at.y == 0 { row = row + [p.at] }
        label(at: p.at, text: "Ø" + p.wide, right: 5 * scale, up: 5 * scale)
    }
    chain(at: sort(row, (1, 0)), off: -12 * scale)
}
```

Loose notes, those of other pieces, are cut where the box of the view ends, so make the box of a plan larger than them. A plan cut at 1200 does not show a window whose sill is higher.

- `all("pile post")` is a list of the pieces of those kinds, and `all()` of everything that builds something, but the land. `all("wall", a, b)` are those in the box between two points: at one height, `(0, 0, 1200)` and `(8m, 6m, 1200)`, what a plan cuts there. `p.wide` reads a value of one. `low(p)` and `high(p)` are the corners of the box it fills, measured in the building, and `low(all())` of the box they all fill.
- `crossed("wall", a, b)` is a list of the points where the line from `a` to `b` goes into those kinds of piece or out of them, in order, and `""` is any kind. An opening counts as out, and two pieces side by side as one. Give the points a height to pass above the sill: `(0, 0, 1200)`. The line sees whole the pieces where it starts and where it ends. `crossed("wall", a, b, 1500)` looks from the line to its left, as far as that, and gives the edges of what it sees: the openings of a wall that stands behind columns. It does not look through an opening.
- `sort(points, (1, 0))` puts points in order along a direction and leaves one of those at the same place.
- `page_of("Section A")` is the name of the sheet that view is on, and `frame_of("Section A")` its four corners in the building, from the lower left one and round. A mark made with them cannot point to the wrong sheet: it moves with the section, and a name that does not exist is a warning. The title of the view says on which other sheets it is marked.

`table ROWS as TITLE on PAGE at PLACE size 2.5` writes a list of rows, each one a list of texts and numbers. The first row is the head, `at` is the upper left corner, and what does not fit under it goes on beside it. Columns are as wide as they need. Four lists come from the building, the first three with the same figures as `hemaform parts`:

- `amounts()`: material, amount. An amount is a text with its unit, like `2.052 m³`.
- `parts()`: name, material, count, length, width, thickness, wall, round or not, metres, amount, how many are cut to shape. Metres and amount are texts with their unit; the sizes and counts are numbers.
- `stock()`: `"length"`, `"sheet"` or `"unit"`, material, count, length, width, thickness, wall, round or not, metres, amount, how many are whole.
- `flows("drain")`: what each pipe of drain carries, as [What flows](#what-flows) says.

```
piece quantities(on_sheet = "S-01", at: point = (400, 380)) { table [["Material", "Amount"]] + amounts() as "Quantities" on on_sheet at at }
```

A solid cannot depend on any of these.

`hemaform export FILE [DIR]` writes every page beside the file, or in `DIR`: one PDF with a page for each, and one DXF with every view at its real size in millimetres and a layout for each page. Each material has its own layers, `steel`, `steel cut` and `steel fill`, and `steel hatch` when it has one, so the weight or colour of all of it is changed in one place. It also says how much there is on each layer, and warns of what cannot be read, as `hemaform check` does.

### What cannot be read

`hemaform check` and `hemaform export` warn of what is wrong on the sheets and name the piece to change:

- `dimension@b: "2.40" is written over "0.10" of chain@a in Plan on S-01: move it 375 mm up or 653 mm right`. The millimetres are of the building and the directions of the paper. Change `off`, `right`, `up` or the place of the text by that much, or move the other one the opposite way. Two rows of dimensions read well with 7 mm of paper between them, `7 * scale`.
- `chain@a: "1.00" is written over its own "0.10" in Plan on S-01: part them 253 mm up or 375 mm left`. Both are of the same piece: use smaller letters, a bigger drawing, or a piece that moves the text away when there is no room, as `chain` of `hemaform new` does.
- `axis@1: the mark "1" is cut by the lower edge of Plan on S-01: make its view 340 mm larger there`. The box of the `view` has to reach that much farther on that side. It is also said of a text, and of a dimension whose number shows and whose line does not. What is all out of the box is left out and is no fault. A dimension of the whole building that crosses a detail prints its line without its number there and gives no warning: name with `of` the pieces that the detail shows.
- `plan@p: Plan does not fit on S-01 at 1:50: 34 mm past the right edge, with "8.00" of chain@a. It takes 440 x 180 mm with its title, and there are 400 x 261. Try 1:75`. These millimetres are of paper. When there is room for it, move its `at` by what it goes past; when there is not, use a bigger sheet or another scale, or bring the text it names closer.
- `section@s: Section A lies over Plan on S-01, near (120, 85) of its paper`, from the lower left corner.
- A view that shows nothing, a page that does not exist, and two pages with one name.

A text hides the lines under it, so a name wider than its room hides the walls, and that gives no warning: use smaller letters or two lines. `hemaform check FILE cut_mark` lists the pieces of a kind with what each one says, to find one that has no name in the file.

### A page for the phone

`hemaform export FILE OUT.html` writes the whole project in one page that opens in the browser of a phone or a computer. It asks for nothing else: no program, no network, no other file. Its words are in Spanish or in English, as the browser is.

- *3D* is the building with everything it is made of. One finger turns it, two move it and bring it closer, a tap says what a piece is, how big it is and what it takes, and two taps go to that place. With a mouse, the right button moves it and the wheel brings it closer. When it stops moving, the shadows and the light of the sky are drawn little by little.
- The slider cuts the building at any height, and each `level` has a button that cuts it 1.1 m above, like a plan. What is cut is dark. The ground is cut too, so a basement shows. *Ground* hides it.
- *Sheets* are the pages of the file, as they are printed, at any zoom. A file without pages has none here.
- *Quantities* are the amounts of `hemaform check` and the sizes of `hemaform parts`. From there the CSV and the GLB are saved. It also names the pieces that could not be counted.

A building whose GLB would pass 40 MB is shown with its pieces closed, as `detailed` false draws them, so that a phone can hold it, and the GLB saved from it is that one. Its quantities are the same.

In 3D a material that is more than 55 % solid is shown as if it were all solid. It needs a browser of 2023 or later. An iPhone shows a file from the Files app without running it: open it from a link, or in a browser.

`hemaform export FILE OUT.glb` writes only the building in 3D, in metres, for other viewers and for augmented reality. It has one object for each piece, called as in the file, with what it takes, and stands on the zero with its middle there. A see-through material stays see-through. Notes, drawings under the model and clouds go in neither of the two.

Sheets (7) shows the pages in the app as they will be printed, at any zoom. They follow the model as it changes. Pointing at something says what it is, a click goes to it in the model, in a section through the same place, and a piece that is picked says which sheets show it. S saves the PDF and D the DXF, the same files as `hemaform export`: beside the building in the window, as a download in the browser. A file without pages offers a first sheet. A page of the land comes from *Make its sheet* in Land.

The letters of a sheet on the screen are the outlines of Liberation Sans, under the SIL Open Font License in `app/sans.license`.

### For other programs

`hemaform export FILE OUT.ifc` writes the building as IFC4, the open format that Revit, ArchiCAD, BlenderBIM and the free viewers read. What goes in it is what is built, with its openings already cut and everything it is made of inside, in millimetres.

- Each piece is one element, called like `wall@north`, with its colours, its materials and, under *Hemaform amounts*, what it takes to build. It carries `Existing` when it was written with `existing: true`.
- The program knows no walls, so the last word of the name of a piece says its class: `wall` and `partition`, `slab` and `floor`, `roof`, `beam`, `girder`, `joist`, `rafter`, `purlin` and `lintel`, `column` and `post`, `door`, `window`, `stair` and `stairs`, `railing`, `pile`, `footing` and `foundation`, `pipe`, `drain`, `vent`, `valve`, `tank` and `floor_drain`. A `stud_wall` is a wall. Any other is an `IfcBuildingElementProxy`, which programs show just the same.
- There is a storey for each `level`, and the ground goes in the site as a terrain. `place` gives the latitude, the longitude and the north.
- An element keeps its identity from one export to the next while the name of the file and of the piece stay the same, so another program can tell what changed.

Notes, sheets, loads, clouds and drawings to draw over do not go, and neither does a piece that draws nothing, even if it counts something with `use`. The shapes are finished surfaces: other programs measure and place them, but do not stretch them as their own walls. A wall of loose bricks takes about 0.3 MB, so a large building drawn brick by brick makes a file of more than 100 MB.

### From other programs

`hemaform import FILE.ifc` says what is built in an IFC of Revit, ArchiCAD or any other program: how many walls, slabs, doors, and what will not be brought. A file that was cut short, by a copy or an export that did not finish, is refused. `hemaform import FILE.ifc NEW.hema` starts a project with it, in millimetres whatever the unit of the file, with its levels, materials, colours, place on Earth and north. It never writes over a file that is there.

Each element is one line of text, to read, move or change like any other:

- `wall(edge: [...], high: 2800, base: 0, finish: brick, name: "W-01", level: 3000)` is what stands straight up from an outline: most walls, slabs and columns. Give it another height or another edge and it follows. An opening keeps the depth of the wall it came with, so a thicker wall needs a deeper one.
- `tilted_beam(corners: [...], thick: 3000, ...)` is an outline pushed in any other direction, thick being how far.
- `shaped_window(at: ..., parts: [...])` is everything else, as the solids it is made of, one `hull` each. It moves with `at`, but to change its shape write a piece of your own and take this one away.
- `opening_in_wall(...)` cuts what a door or a window opens in its wall. Move it together with the door.

What was called `wall@north` when Hemaform wrote the IFC keeps that name. A building drawn thousands of kilometres from its zero is brought near, and `import` says how far it was: its survey needs the same shift.

It brings what is built, not how: a wall of layers comes whole, in the material of its thickest layer. A window of several materials takes each from the colour or the style of its parts, and stays in a plain colour when the file does not say which is which: `import` counts those. Materials are measured in m³ until you say `by weight` or `by piece`. The slope of the flanges of a rolled section is left out. Rooms, grids, notes, terrain, reinforcement given only as data, and surfaces that do not close a solid stay out. Compare a volume or two with the program it came from before relying on it.

## The sun

```
place = (-12.05, -77.04) north 15 zone -5
```

One line outside the pieces says where on Earth the building stands: latitude and longitude in degrees, south and west negative. `north` is how far north is turned from the top of the plan, in degrees, the same way `turn` goes: 15 leans the arrow to the left. It is true north; a compass is some degrees off. `zone` is the hours of the clock from Greenwich on that day, with summer time if there is any. Without `north` it is 0, and without `zone` it comes from the longitude. A file without a place keeps the fixed light of a drawing.

With a place the shadows follow a day and an hour, and the plan has a north arrow. Sun (4) opens the panel that moves them, plays a day and draws the path of the sun. Day and Year there colour the ground by its hours of direct sun, or the top of the piece that is picked; Year is the average of twelve days, one from each month. The ground is the survey where there is one, and at the height `ground` says, or 0, elsewhere. What is see-through takes no sun away, and neither do hills: only what is built is counted.

`hemaform sun FILE 2026-06-21 door=1200,-500 table=3000,2000,750 @14` prints when the sun rises and sets, the hours of sun at each point and between which hours, the same over the top of piece 14, and the average through the year. A point is x, y and z in millimetres, and lies on the ground without z. The day from sunrise to sunset is looked at 64 times, so in Peru a time is right to about six minutes. Without a day it takes both solstices.

`--sun 2026-06-21T08:00` at the end of `hemaform view FILE --picture OUT.png` draws the shadows of that hour, and `--sun 2026-06-21` the hours of sun of that day.

## Examples

`examples` has whole projects to read, copy and change, each in a folder of its own. Each one passes `hemaform check` without a warning, and `blood test model` keeps its figures from changing unseen.

- `shed/shed.hema` is a timber shed of 6 x 12 m: footings, posts, trusses, braces, purlins, sheets, boards and a gate, all as separate parts for `hemaform parts`. `hemaform loads` works it out under its weight, the load of the roof and wind from two sides. It prints two sheets.
- `platform/platform.hema` is a level platform on the slope of `slope.xyz`, beside it, with banks instead of walls, gravel, a slab and a ditch above it. Its `terrace` counts what is dug and what is filled, banks included: change `high` and say `hemaform check platform/platform.hema terrace` until they balance. It prints a plan with contours, a section and the corners to stake in the coordinates of the survey.

The strength of the timber, the loads and the slopes of the banks are ordinary values to begin with, not those of a place: put yours.

## From the terminal

`hemaform` is one command with an action after it, and `hemaform --help` lists them. `new`, `check`, `set`, `compare`, `clashes`, `norms`, `parts`, `loads`, `flows`, `sun`, `export`, `import` and `land` need only the file: no window, no graphics card and no network. `view` and `scan` are programs of their own, `hemaform-view` and `hemaform-scan`, that go beside it.

`hemaform check FILE` reads a building and prints only what is wrong, how many pieces there are, what all of them take to build and how many clashes there are, if any. Without a name it also draws the sheets, and warns of what cannot be read on them, as `export` does. A mistake in the text of the file is said with its line, and nothing else is.

What comes from a `check` or from a norm also says which size of the piece ends it: `Now high is 880, and 1000 would do`. It tries each size alone, nearest first, in steps of 10 mm from 100 up and of 1 below, and leaves out one that brings another warning of the same piece. It ends the warning and does not say that it suits the building: a stair with short treads offers another `climb` too, and that one is given by the floors; the pieces around it, like the wall of a window, are not looked at. When it says nothing, more than one size may have to change. It stops after some work, so in a building with many warnings or very large pieces only the first ones say it: ask for the others by name.

A line like `add`, `page` or `note` outside a piece draws nothing, and gives a warning too: it goes inside a `piece`, and that piece is placed by its name.

- `hemaform check FILE wall@north` prints one piece: its size, the lowest corner of the box it fills, what its notes say, what is wrong with it and what it takes to build. `hemaform check FILE wall` prints the same for every wall. The name alone is enough: `north` or `@north`.
- `hemaform set FILE wall@north high=2.6m thick=150` changes a piece by its name and leaves the rest of the text as it is. It writes in the file where the piece is, also when `FILE` only includes it. Then it says where the piece is now, what each size was and is, and the warnings that were not there before.
  - Several names, or a kind, change together: `hemaform set FILE wall@north wall@south high=2.6m`, `hemaform set FILE window sill=1m`. A word that is a kind and a name too is the kind: `@wall` is the piece.
  - A value is written as in the file, between quotes when it has brackets: `'a=(4m, 0)'`, `'on=face(@north, 0, 2300, 0)'`. A size that is a text gets its quotes alone, `into=entrance`. `level` and `existing` are given in the same way.
  - A piece without a name gets one in the file, the one `check` calls it by. What is placed inside a `for`, an `if` or a `let` is changed by hand, and it says on which line.
  - When a value does not fit, nothing is written. It ends with 0 when the change is written, even if it brings warnings.
- `hemaform clashes FILE` prints which pieces are in the same place. `check` only says how many clashes there are.
- `hemaform parts FILE` prints the cut list and what to buy.
- `hemaform flows FILE` follows the pipes, as [What flows](#what-flows) says, and ends with 1 when something is wrong in them.
- `--json` at the end of any `check` writes the answer for a program: `count`, `warnings`, `takes` and how many `clashes` for the whole building, `pieces` when a name is asked for, and `mistake` with its `line` and `text` when the file cannot be read as a building. Sizes are in millimetres.

It ends with 0 when nothing is wrong in what it prints, 1 when something is, and 2 when there is no such file or piece. Volumes and weights under ten have three decimals, to compare with a calculation by hand. `hemaform serve FILE` opens it in the browser and follows it: what an agent writes in the file appears in the drawing, and what a person draws is written to the file.

`hemaform view FILE` opens it in its own window instead, with no server or browser. `hemaform view FILE --picture OUT.png [WIDE TALL]` draws the same view to a picture without opening anything, so an agent can look at what it built. `--keys 3o` at the end presses those keys first: 3 for 3D, 5 for the front, 7 for the sheets, O for loads. `@420,300` among them clicks there, so `--keys 'p@300,400@700,380'` draws a profile. `hemaform view` alone, or `--home` before `--picture`, is the list of projects.

With `HEMAFORM_AGENT` set to the command of an agent, both show a row to ask it for changes. `hemaform ask FILE TEXT` does the same from a script. `HEMAFORM_PAGES` is the folder with `guide.md`, a copy of this file for the agent to read.

### Two versions of a project

```sh
cp -r house before
hemaform compare before/house.hema house/house.hema
```

`hemaform compare OLD NEW` says what NEW changes in OLD, to read before approving what someone else did. Copy the whole folder before the work begins, since what a file includes and its survey are read beside each version, and name the `.hema` file in each. With git, `git worktree add ../before HEAD` puts the last commit in a folder of its own.

```
warning  door@back: it goes past the edge of what it stands on
text  piece slab is written another way
came  door@back  900 x 992 x 2100 mm from (-250, 3900, 0), on wall@south, wood 0.068 m³, metal 1 u
went  window@w2  1200 x 70 x 1200 mm from (3900, -35, 900), on wall@north, glass 1.21 m², metal 1 u
changed  window@w1  wide 1200 -> 1800, size 1200 x 70 x 1200 -> 1800 x 70 x 1200 mm, moved (-300, 0, 0), glass 1.21 -> 1.87 m²
affected  wall@north  plaster 13.86 -> 14.58 m²
affected  wall@south  plaster 16.74 -> 15.17 m²

1 came, 1 went, 1 changed, 2 affected, 3 the same, 1 new warning
takes  plaster 53.28 -> 52.43 m², 0.86 less
takes  wood 0 -> 0.068 m³, 0.068 more
takes  glass 2.42 -> 1.87 m², 0.55 less
```

- `came` and `went` are the pieces that only one version has. `changed` ones have another value, written in their line or given by their piece when the line leaves it out. `affected` ones have the same values and still come out another way: a window went into that wall, its neighbour moved, the ground is another, or its piece is written another way. `moved` is how far the lowest corner of its box went.
- `takes` at the end is what the whole building takes, only the materials that are not the same.
- `warning` is one that was not there before, `still` one that was and now gives other figures, and `mended` one that is gone. `text` is a line that defines something and is written another way: a material, a piece, an `include`, a survey, the ground, the norms. A sheet is a piece like the others. The lines that place pieces, and a `let`, `for` or `if` outside a piece, show only by the pieces they change.
- Pieces that change in the same way share a line, and `came`, `went`, `changed` and `affected` show 20 lines each at most. `hemaform compare OLD NEW wall` prints every wall that is not the same one by one, with where it was and is when it moved, and `wall@north` only that one. Then there is no `text`, nor what the whole building takes.
- Pieces are compared by name. One without a name in the file gets it from what its line says, so it is another one after changing the line by hand. It is followed all the same when it fills the same place, or when only one thing of its line changed; if not, it shows as one that went and one that came. To be sure, write in the new file the name that `hemaform check` gives it in the old one.
- Comments, spaces and the order of the lines are not compared, though sheets are printed in that order. Where the order changes a piece, as with `first`, that piece shows. An opening that overlaps several names only two of them in its warnings, so the order can change which ones it names.
- A sheet, a table or a label that is written the same does not show, though what it draws or counts is another. Drawings to draw over and clouds are not opened: only their lines are compared.
- `--json` at the end writes `came`, `went`, `changed`, `affected`, `text`, `takes`, `warnings`, `still` and `mended` as lists, and `same` as a number. What changed has `was` and `now`, and `before` is the name a piece had when it is another. When a file cannot be read as a building it writes `mistake` instead, as `check` does, with its `file`.

It ends with 0 when there is nothing to tell, 1 when something is not the same, and 2 when a file cannot be read or no piece has that name.

### From phone to project

Open **Hemaform** without a file. **Projects** lists recent work. Press **P** for **Phone**, or **Ctrl+O** to return from a project.

1. On a trusted Wi-Fi network, choose **Connect** if offline, then **Pair** (Q). Scan the private code with the phone and choose **Conectar la cámara a esta PC**. Leave Hemaform Camera open when not filming. It sends recordings automatically.
2. Choose **Process** on a verified recording. The original movie, its frame times and sensor readings belong together; a movie alone is not enough. Uploading never starts reconstruction. Jobs run one at a time and survive closing the window. Use **Stop** to free the card and **Retry** to reuse completed steps.
3. Choose **Open** for the cloud and its ground in one editable project. Each recording gets its own folder, suitable for `hemaform scan join`. A failed scale check stops before the dense cloud. Sensor-only scale is not a surveyed distance.

From a terminal, `hemaform scan RECORDING OUT` does the same as **Process**. `RECORDING` is a folder with the files of one take under their own names, like `video.mp4` and `sensors.csv`. Run it again to go on from the last finished step.

The Linux desktop needs what `scan/build.sh` leaves in `dist` and the program `hemaform`, all beside `hemaform-view`, and `phone/build.sh` for pairing. It uses a systemd user session, Bash, iproute2, curl, qrencode and flock. The receiver uses Wi-Fi port 4097 and leaves 20 GB free. By default recordings go under `~/.local/share/hemaform/recordings`, with projects in `Hemaform` there. The bridge keeps its receipts and destination in `~/.local/share/hemaform/bridge`. The bundled lens is for the POCO M5s main camera in Hemaform Camera; set `HEMAFORM_LENS` to an absolute calibration file for another camera.

## Photos and videos of the site

`hemaform scan bridge STATE ADDRESS PORT FOLDER KEEP_GB` receives what a phone filmed, over the Wi-Fi of the house. The phone opens `http://ADDRESS:PORT/TOKEN/`, picks files and sends them in pieces of 8 MB, each with its CRC-32. A cut, a locked screen or a page opened again costs the pieces that were on their way, no more. A file is called `NAME.incompleto` until every piece is there and has been read back from the disk; then it takes its own name, or the next free one, and a line with its SHA-256 goes into `STATE/llegadas.txt`.

`STATE/token` holds the word in the address, 16 letters or more. Uploaded files cannot be listed or read back. Anyone with the link can download the published terrain map, including its location. The receiver stops accepting files when less than `KEEP_GB` would be left on the disk. `HEMAFORM_PAGES` is the folder that `phone/build.sh` makes, `dist/phone`. The traffic is plain HTTP, so use it on a network you trust. The page speaks Spanish.

## A camera that measures

`camera` is an Android app that films the land with the motion sensors on the same clock as the frames, so the video can be turned into a point cloud with real sizes. It is written in Blood, has no Java, and speaks Spanish. `camera/build.sh` makes `dist/camera/hemaform-camera.apk`, signed with a key it keeps in `~/.local/share/hemaform/android/llave/`, so every build installs over the last one. It needs the Android NDK, build tools and platform under `~/.local/share/hemaform/android`, or wherever `HEMAFORM_ANDROID` says, and a JDK for `jar`, `keytool` and `apksigner`.

### Install

With wireless debugging or a cable, `adb install -r dist/camera/hemaform-camera.apk`; MIUI also wants *Install via USB* switched on in the developer options. Without either, the build leaves the APK beside the page of `hemaform scan bridge`, which then offers *Instalar la cámara Hemaform*: tap it on the phone and let the browser install apps.

Then tap *Conectar la cámara a esta PC* on the same page. The app shows the address and keeps it only when *Guardar* is tapped, since every take will go there. It can also be pasted, shared to the app as text, or typed. The address with its token stays in the private storage of the app.

| Permission | What for |
|---|---|
| Camera | filming |
| Precise and approximate location | `location.csv` |
| High sampling rate sensors | more than 200 samples a second |
| Internet | sending takes to the bridge, over plain HTTP |
| Vibrate | warnings when he is not looking at the screen |

### Record

Hold the phone sideways for a wide strip of ground, or upright to fit the foot and crest of a bank in one picture. Let the controls turn before tapping the red button. The screen and playback orientation stay fixed until you stop. To change orientation, start a new take. The preview fills the screen; the video keeps the edges that do not fit.

Choose *Zona* (1 to 5) before starting. In portrait the map is at the top right and the red button at the bottom. Walk past the same ground from another side: turning the phone in place gives no new baseline.

- The dashed line is the horizon, worked out from gravity. Between the two marks at the top the camera looks 10 to 20 degrees down, the line is green, and the ground ahead is in view. Outside them it says *más abajo* or *más arriba*.
- For the first seconds it asks to turn the phone every way, which is what gives the sensors a scale.
- The edge of the screen turns yellow and then red when turning smears the picture, from 3 pixels of 4K: `turning speed × exposure × focal length`. In the sun that is a fast turn; in the dark, almost any.
- After half a minute *Inicio* points to where the take began and says how many metres away it is.
- The small map fills in as he walks. See below.
- Warnings about turning, walking faster than 1.5 m/s by GPS, darkness, space, battery and heat are also a vibration of 80 ms, at most one every four seconds. `events.csv` says when, because it shakes the sensors.

It records 4K at 30 frames a second in HEVC at 50 Mbit/s, about 375 MB a minute, with a key frame each second. Exposure is manual: 1/120 s or shorter, more ISO before more exposure, and up to 1/60 s only when it is really dark. Focus stays at the hyperfocal distance the lens reports, the same in every take so the lens can be calibrated once. White balance settles on the scene for one or two seconds and is then locked. Stabilisation, noise reduction, sharpening and distortion correction are off.

The recording is closed properly when space or battery run out, when the camera fails, and when another app or a call comes to the front.

### Where to film next

On the same Wi-Fi as the paired PC, open *Tomas → Terreno PC → Actualizar*. Once it says *Al día*, tap *Mapa*. Tap a gap to zoom in, then tap again for the whole site. The last good map stays on the phone offline. It opens even without a GPS fix or any recordings left on the phone.

- **Red · Huecos:** gaps inside the measured area, including places where the surface was interpolated. Film across them from two sides.
- **Yellow · Revisar:** weak ground measurements. Try a different angle.
- **Green · Medido:** better supported ground, not a guarantee of survey accuracy.
- **Dark:** no data outside that footprint. The phone does not know the property boundary.

Near the site with a recent GPS fix, the small map switches to *PC*. Tap it to switch between the PC terrain and *Toma*, the phone's estimate. The cyan trail on *PC* is the current walk, not new measurements. If GPS is weak or you leave the area, the phone falls back to *Toma*. Allow several metres for GPS drift.

The desktop offers the last successfully placed recording after **Process**. To pin a joined site instead, run `hemaform scan coverage GROUND.land METRES RECORDING STATE/coverage.json YAW DX DY` using one registered recording. The last three numbers rotate its metric cameras counterclockwise in radians, then translate them in metres into the terrain frame. Omit them if the frames already agree. Publish the joined site again after registering more takes: an individual take never replaces a pinned site. No movie or cloud needs to be reprocessed.

### The map of what was seen (*Toma*)

The map in the corner is turned the way he looks, with a white ring where he began and a bar of 10 m. It shows half-metre squares of ground:

- green: seen from two directions 20 degrees apart or more, which is what a measurement needs,
- yellow: seen from one side only,
- red: only seen while the picture was smeared, so it does not count,
- dark: not seen.

Ground counts between 1.5 and 8 m in front of the camera. Takes of the same zone stay on the map, so the next day it shows what is missing; with no zone chosen it shows every take nearby. *Zona* turns yellow and proposes a zone when he stands within 15 m of one filmed before. *Mapa* in the list of takes shows it whole, north up, with the square metres of each colour.

It is worked out on the phone from GPS, steps and the gyroscope, without the network, the compass or the pictures. The direction he looks in is only known after walking some metres: until then the map says so, and then paints what it had missed.

The map follows the actual tilt and roll of the phone, not the screen lock. It takes the ground as flat, the camera at 1.5 m, and knows nothing of banks, walls or plants in the way. On a landscape take of 306 s, 92 % of what it painted had been seen and it showed 90 % of what was, with the place 2.5 m off on average. GPS can move a whole take by some metres from one day to another, so do not trust a gap narrower than 3 m.

Maps stay in the private storage of the app, also after *Liberar*, and are never sent.

### Send

Recording never looks for the network. When the app is open, nothing is being recorded and the PC answers, takes go by themselves, the oldest first, and carry on where they stopped. Each one says *Solo en el teléfono*, *Enviando 40 %* or *En la PC, comprobado*. That is said only when the PC holds every file, whole and under its own name. Only then does *Liberar* appear, and it deletes the take from the phone when it is tapped twice. Nothing else is ever deleted.

### A recording

A take is a folder called `DATE-TIME-zonaN-tomaN`, with 0 for no zone; on the PC its files arrive as `TAKE.FILE`. Each CSV but `video.csv` begins with a `#` line with the name of the take and a word about its clock, then come the names of the columns. They are written as the recording goes, four times a second for the sensors, so an interrupted one is good up to its last whole line. The video is a fragmented MP4, good up to its last whole second.

Use the original MP4 in either orientation. A player turns it by `display_rotation_cw` degrees (also in `take.txt`). Hemaform reads the original rows without that turn, so the same lens calibration, sensor axes and shutter timing apply. Do not rotate or re-encode it before processing.

| File | A line for each | Columns |
|---|---|---|
| `video.mp4` | | the frames |
| `video.csv` | frame in the video | `frame,pts_us,bytes,key` |
| `frames.csv` | frame taken by the camera | `frame,sensor_ns,exposure_ns,iso,skew_ns,focus_diopters,frame_duration_ns,awb_state,gain_red,gain_green_even,gain_green_odd,gain_blue` |
| `sensors.csv` | sensor sample | `kind,t_ns,x,y,z,bias_x,bias_y,bias_z` |
| `location.csv` | new position | `provider,elapsed_ns,utc_ms,latitude,longitude,altitude_m,accuracy_m,vertical_accuracy_m,speed_mps,bearing_deg` |
| `clocks.csv` | second | `monotonic_ns,boottime_ns,realtime_ns,thermal_status,battery_percent` |
| `events.csv` | vibration, and the lock of the white balance | `t_ns,event,value` |
| `take.txt` | | name of the take, camera, lens, settings, clocks and zone |

`kind` is `accel`, `gyro`, `mag` or `gravity`, and `accel_raw`, `gyro_raw` and `mag_raw` for the uncalibrated ones, whose bias columns hold what Android would take off. Units are m/s², rad/s and µT, in the axes of Android: x to the right of the phone held upright, y towards its top, z out of the screen.

`sensors.csv`, `location.csv` and `events.csv` use `CLOCK_BOOTTIME`. `frames.csv` uses the clock of the camera, which is the same one when `take.txt` says `timestamp_source: realtime`. `pts_us` in `video.csv` is `CLOCK_MONOTONIC`, which stops while the phone sleeps: add `boottime_ns - monotonic_ns` from `clocks.csv` to find its line in `frames.csv`. The MP4 counts from its first frame. Its colours are BT.601, limited range, as a POCO M5s gives them. Takes made before version 0.1.61 say BT.709 by mistake; begin the filters of ffmpeg with `setparams=colorspace=bt470bg:color_primaries=bt470bg` to read them right. Join the two by time and not by number, since the last frame may be missing from one of them. `skew_ns` is the time to read every row of the sensor, 3472 on a POCO M5s. The 16:9 video holds only 2601 of them, so its rows take `skew_ns × 2601 / 3472`: 21.1 ms of 28.2.

### Testing it on a phone

`TEST=1 camera/build.sh` makes `hemaform-camera-test.apk`, which also obeys a word written in `order.txt` in the folder of the app: `record`, `stop`, `zone`, `map TAKE`, `probe` (writes the picture the camera gives), `demo` (puts on the map the walk in the folder `demo`), `camera`, `takes`, `address`, `buzz`, `now`, `pc ADDRESS`, `forget`. To learn what the cameras can do, `hold` stops sending, `rest` and `wake` close and open the main camera, `cameras` writes `cameras.txt` with every id that answers, `other ID WIDTH HEIGHT SECONDS` records with that camera into the folder `trial`, `other 5+0+3 WIDTH HEIGHT SECONDS` asks logical camera 5 for two of its physical ones, and `other photo` or `other plain` keep the JPEG or the plain picture of the camera beside the video, in five tints. The build fails if that is found in the APK that is not for tests, and if `camera/ui.patch`, which lets the picture show under the interface, no longer applies.

## A dense cloud from a video

`hemaform scan cloud MODEL FRAMES OUT.ply [PIXELS] [RECORDING]` turns the frames of a video, and where the camera was for each of them, into a cloud of coloured points. `MODEL` is a COLMAP model, binary or text, and `FRAMES` the folder its image names are read from. Pinhole, radial and OpenCV lenses are read. `PIXELS` is the width the frames are matched at, 1200 if it is left out and 2048 at most. It needs `ffmpeg` on the `PATH` and a graphics card that wgpu can compute with; `HEMAFORM_GPU` names the `libwgpu_native.so` when it is not in `~/.local/share/hemaform/wgpu-29/lib`.

The points are in the coordinates of the model, so they have its scale and its up, which are arbitrary until something measured is put in. Each one has its place, its normal and its colour, in a binary PLY that CloudCompare, MeshLab and Blender open.

The card finds a depth and a slope for every pixel of every frame by comparing it with up to eight of the 32 frames on each side, then keeps a point where other frames find the same surface:

- A point seen from directions 4 degrees apart or more needs two other frames, from 2.5 degrees three, and from 1.5 degrees four. Below that it is left out, so what is far from the walk, or was only filmed turning on the spot, comes out thin or not at all.
- Surfaces seen almost edge on, pixels with nothing to tell them apart (a clear sky, a blank wall), depths their neighbours do not share and pixels that touch bright sky are left out. Pure white paint can be taken for sky.
- A surface already given by one frame is not given again by the next.
- Where the walk saw a place more than once, the better view wins. The expected error of a point comes from how far it was, how wide apart the frames that found it stood, and how low they looked: seen from far and low, grass is its tips and not the ground. A point is given up when one with half its error or less lies on its own line of sight, within what it could be wrong by. For an uncertain depth from less than 4 degrees apart, a better surface between it and the camera can rule it out from farther away. A single point or a wire does not count as that surface. Two equally good views both stay, so misplaced cameras can still give two layers.

A phone reads a frame row by row, and a camera that turns meanwhile bends it: at 12 degrees a second, the last row of a frame 1200 pixels wide is 4 pixels off the first. `RECORDING`, the folder of the camera of Hemaform for the same video, undoes that turn with the gyroscope, read as `metres.txt` says. It only goes with a model that `hemaform scan metres` solved with that recording, and is refused with any other, where it would do harm. Give it whenever there is one: on one walk of five minutes such a model kept 10.6 million points with it and 7.7 without. What the camera travels while a frame is read is not undone.

Frames are read one at a time and at most 97 stay on the card. Hemaform writes the points to a temporary file beside `OUT.ply` and replaces the old cloud only after choosing the best points across the whole walk. Allow room for both.

Run the same command with the same output path to reuse work in `OUT.ply.cache`. If the inputs and finished cloud are unchanged, Hemaform leaves the file alone. If the output is missing but all its sections are present, Hemaform rebuilds it without decoding images or using the graphics card.

A section also depends on the pictures it looks into on either side: changing one picture, camera pose or lens can cause neighbouring sections to be rebuilt. Changing the width affects the whole walk. The cache keeps up to 8 GiB of sections per output, skipping individual sections larger than 256 MiB. You can remove it between runs. Set `HEMAFORM_CACHE=off` to read and write no cached matches or sections.

## Cameras from a video

`hemaform scan poses VIDEO FOLDER [LENS] [RECORDING]` finds where the camera was in the sharp frames of a video of a walk. The result is a model in COLMAP's binary format in `FOLDER/models/0`, the frames are in `FOLDER/frames`, the same ones 1600 pixels wide in `FOLDER/small`, and each step says how long it took. COLMAP itself is not needed.

`hemaform scan follow` stops after following corners on the graphics card. It writes their paths to `FOLDER/tracks.txt` and a compact picture index to `FOLDER/looks.bin`. It can save an extra frame from the same pass when too few corners carry across the gap. The index suggests places you may have returned to; it does not by itself move a camera.

`RECORDING` is the folder of the camera of Hemaform for the same video. Give it whenever there is one:

- The gyroscope tells the card where to look for each corner in the next frame.
- The gyroscope and the accelerometer give a first path in seconds, held level by gravity along the way and, when there are positions, loosely in shape by GPS. One adjustment of pictures and sensors turns it into a placing in metres with z up. The rolling of the shutter is undone from the start.
- That placing says which frames look at the same ground at different times, and how a piece of ground seen in one looks from the other. The card searches for those pieces, bent to the other view, about a metre around where they should be, and three metres where that finds nothing. What a walk is off when it comes back is spread along it, and a second and a third adjustment close it.
- The scale comes from the accelerometer and GPS, and was between 2 and 10 % small on the walks where it was checked. `hemaform scan metres` corrects it with the sheets.

To check a return, Hemaform fits a correction on one set of patches and checks it against patches held back in other parts of the picture. If those disagree it keeps the old path.

Without `RECORDING`, or when the sensors cannot start the path, Hemaform uses the pictures alone. It compares local patches in both directions on the graphics card where tracks are weak or the walk appears to return, and checks the geometry before adding matches. It starts from two views with parallax, checks the frames between them and grows the path in both directions. A turn in place is not enough. Only cameras it can place are written. Without a scale reference the distances are not metres.

`hemaform scan place FOLDER LENS [RECORDING]` places the cameras again from what `hemaform scan follow` or `hemaform scan poses` left in `FOLDER`, without following the video again. The points come out grey. The median and 95th percentile of reprojection errors say how well points fit the pictures in pixels, not how accurate heights are in metres.

`SPACING%`, 4 unless you say it, is how far the picture moves between two chosen frames, as a part of its width.

`LENS` is a text file with one value a line: `ancho` and `alto` (the size of the video in pixels), `f`, `cx`, `cy`, `k1`, `k2`, and `camara`, the folder its frames go to. Without it the lens is guessed and refined, and the cameras are less sure.

It needs `ffmpeg` and `ffprobe` on the PATH and `libwgpu_native.so` of wgpu-native 29 (at `HEMAFORM_GPU`, or `~/.local/share/hemaform/wgpu-29/lib/`). It does not download weights or run an external matcher.

## Seeing how it goes

`hemaform view walk`, with the folder given to `hemaform scan poses`, shows in a window how the work is going: the frame being followed with its corners and where they came from, then the path of the camera over the land with its points, the frames that recognise an earlier place joined by an arc, the moment it goes into metres, and the dense cloud as it fills. It can be opened late or closed at any time. Drag to turn, the wheel to come closer, F to go back. When all is done, Space plays it again.

It says the step, its counts and the time since the start. The time left is of this step only, from its own pace once there is one and from other runs before that; when neither holds, it says nothing. Without metres it shows no metres.

`hemaform scan poses`, `hemaform scan follow`, `hemaform scan metres` and `hemaform scan cloud` tell what they do in `walk/progress.hemarun`, a line of small records that is only added to. `metres` and `cloud` add to it when it is beside the folder of the frames, and otherwise write nothing. If it cannot be written the work goes on without it. It holds the paths of the video and the frames. Telling took 0.14 % of the time of `follow` and 0.03 % of `cloud`; the window uses the card too, some 20 frames a second.

`hemaform scan progress walk walk/progress.hemarun walk/metres walk.ply walk.mp4` makes that file for a run from before it existed, from what it left. The hours are those of its files and its log. Instead of `walk/metres` it takes a `frame.txt`.

### A film of it

`hemaform view walk --film OUT.mp4 [WIDE TALL] [SECONDSs] [--from SECOND]` makes a film to share of a finished run, on paper, at 1920 x 1080 and 60 frames a second unless you say another size. `1080 1920` is for a phone. It rides the video at twice its speed, from `SECOND` or from where the camera looks farthest, leaves it, draws the path, bends it into metres and fills the cloud. Two more options tell more of the way, and it is as long as what it has to tell:

- `--field FILE.hema` goes on to the ground. The file needs a `survey` with the same origin as the cloud, a `land` with an edge, a `profile` and a `platform`. The cloud sinks into that land, its contours are drawn, the profile is cut and the platform is dug and filled from side to side. Every figure is the one the program gives: draw another platform and the film counts that one.
- `--phone CLIP.mp4` opens with a clip of the screen of the phone, 20 by 9 and 60 frames a second. End it at `SECOND` and the film dives into the picture and rides on.

`--at SECOND` writes one picture of the film as PNG instead, and `--at 1,4.5,9` with `OUT-%02d.png` writes several.

It writes no names of files, coordinates or places, but it does show the video: look for people, plates and houses before sharing it. It needs `ffmpeg` on the `PATH`, and the frames, the cloud and, for a smooth ride, the video where they were.

## Metres from printed sheets

A model made from photos has a shape but no size and no up. `hemaform scan sheets MODEL FRAMES` gives it both from sheets of paper lying on the ground: AprilTags of the 36h11 family, numbers 1 to 24, each with a black square 160 mm wide and white around it. `MODEL` is a COLMAP model folder, text or binary, and `FRAMES` the folder of its images.

It finds the sheets in every frame, places each one in the model from all the frames that see it, and writes two files into `MODEL`:

- `frame.txt` puts the model in metres with z up. `hemaform scan cloud` applies it when it is there, and refuses it when it was made from another model.
- `sheet-pairs.txt` lists pairs of frames far apart in time that see the same sheet, for closing loops.

It prints each sheet with its side as measured, the angle it was seen across, and the distances between sheets. Sheets seen from wider angles weigh more, since a sheet glanced at from one spot has no certain depth. The scale comes with its uncertainty, which is how much the sheets disagree, those left out too: a model can grow or shrink along a long walk, and more sheets do not average that away. A number found in two places is reported as such, not averaged: a sheet was moved or printed twice, or the model drifted between the two visits. Up comes from the camera held level over the walk, the upright edges in the frames and, loosely, the sheets, since ground is uneven.

To measure well, walk around each sheet: move a couple of metres sideways while it stays in view, and pass the first one again at the end. A sheet seen whole, sharp and at least 40 pixels wide is usually read, also lying flat and seen from standing height a few metres away.

`frame.txt` is lines of words:

```
hema frame 1
model 705 images 81624 points
scale 4.238
rotation r11 r12 r13 r21 r22 r23 r31 r32 r33
shift x y z
scale_doubt_percent 2.06
up_doubt_degrees 0.67
sheet 3 1 1 5 160.3  0.000 0.000 0.000  ...
```

A point `X` of the model is at `scale * rotation * X + shift` metres. The origin is the centre of the lowest numbered sheet and x points from it towards the next one. Each `sheet` line is its number, which of the places of that number it is, 1 if it counts for the scale, how many frames see it, its side in millimetres, its centre, and its corners in the order top left, top right, bottom right, bottom left of the printed page, all in metres.

Each line of `sheet-pairs.txt` is two image names (a space in a name is written `%20`), the number of the sheet, 1 if the model puts both sightings in the same place and 0 if not, then the four corners of the sheet in the first image and in the second, as x and y in pixels with the centre of the first pixel at 0.5.

## Metres along a whole walk

A model from pictures alone bends: its scale wanders as the walk goes on, and nothing says what is up. `hemaform scan metres MODEL FRAMES OUT [RECORDING]` bends it back. `RECORDING` is a folder of the camera of Hemaform, with the accelerometer and the gyroscope of the same video. It solves again for every camera and every point, so that they fit the pictures, the sensors, the 160 mm of each printed sheet and, loosely, the GPS. It undoes the rolling of the shutter with the gyroscope, and finds by itself the lens, the time the picture takes to be read, and the scale errors of the gyroscope and the accelerometer, which reach 4 % in a phone. The model has to come from `hemaform scan poses`, whose `motion.txt` says which frame of the video each picture is.

`OUT` gets a COLMAP model of the same frames and points, in metres with z up, that `hemaform scan cloud` takes as it is. `metres.txt` says for each ten seconds how far the camera went, and how sure its scale and its vertical are. It also measures each sheet, and says how many centimetres apart its passes lie: more than a few is a path that does not close. It never claims better than 1.6 % and 0.04° with sheets and sensors, 2.5 % with sheets alone and 8 % with sensors alone: that is how far off sheets left out of a real walk came, and how small one came without any. `misfit of the sensors` is about 0.5 when all is well; above 2, distrust the result. Nothing is written when the parts do not fit.

Begin a video by turning the phone every way, keep walking, and pass the first sheets again at the end. Turning on the spot gives no scale. Without `RECORDING` only the sheets give metres: the scale is good near them and less so than it claims in between, and `hemaform scan sheets` still has to say what is up.

## One map from many takes

A plot filmed in several walks, on different days, becomes one map that grows take by take:

```
hemaform scan poses monday.mp4 monday
hemaform scan metres monday/models/0 monday/frames monday/metres monday/recording
hemaform scan join field monday
hemaform scan join field friday
```

A take is a folder with the `frames` and `motion.txt` of `hemaform scan poses` and the binary model of `hemaform scan metres` in `metres`. With a recording, put it or a link to it in `recording`: it gives the GPS, the date, and what is needed to undo the rolling of the shutter. Without sensors run `hemaform scan sheets` on `metres` first, which gives it an up. A `date.txt` with one line dates a take that has no GPS.

Hemaform looks for overlapping views using positions and, when available, the picture index. It matches patches against takes already in the map and sets each new take down by points both saw: ground, walls and objects, never the sheets. Then the takes that touch are adjusted together in pieces of a few metres, each kept level and continuous with its neighbours. Printed sheets hold the scale. A sheet found in the same place in two takes is shared; one that moved is another sheet, and `hemaform scan join` says by how far. Hemaform reuses previous matches for unchanged pairs of pictures.

One in four of the shared points is kept out of the adjustment and used to judge it. Each side places those points on its own, and most of them have to land within 25 cm of each other, wrong matches included. If not, the take is refused with its numbers and the map stays as it was. The median and 95th percentile of the height differences measure agreement between passes. Both passes can share the same error, so this is not an absolute accuracy claim.

Joining a take with the same folder name replaces it. `hemaform scan unjoin MAP NAME` takes one out and lets the others go back to what they say without it.

A take that by GPS looks at nothing within 15 m of the map starts a zone of its own, placed by GPS and gravity alone. `hemaform scan join` and `map.txt` call it APPROXIMATE and say how doubtful it is, often ten metres and several degrees: never measure from one zone to another. Inside a zone everything is measured. A later take that sees both zones ties them, and the GPS is no longer used for that. `map.txt` holds metres from the first take and no coordinates of the Earth.

In `MAP`, each take keeps its own folder with its date and a `model` in the coordinates of the map; `hemaform scan join` prints the `hemaform scan cloud` line for each. `hemaform scan share FOLDER CLOUD.ply...` then gives every spot of ground to the cloud that has most points there, so overlapping clouds do not double it, and writes each one and `all.ply` in `FOLDER`. Coordinates are those of the first take: metres, z up.

## Parts

- `model` holds the pieces, the elements and one way to change them, an `Edit`. Drawing, typing, code, undo and files all go through it. `model/dxf` reads drawings, and `model/cloud` point clouds and the progress of a run.
- `app` is the program: tools, cameras, interface and shader. It does not know where it runs. `mist` paints clouds with compute shaders, `replay` and `live` show a run. A file that sits beside the building comes through `Beside`: add its name in `State.siblings`, and `beside.take(name)` gives its bytes once, each time they arrive or change. Each host only answers `beside.next()`. In the window clouds do not come that way: `native/takes` sorts them on every core and hands over each piece as it is ready, with the same `model/cloud/sorting` the browser runs a step at a time.
- `cli` is `hemaform`, for agents, scripts and people. It does what needs only the file, and hands `scan` and `view` to the programs beside it.
- `scan` is `hemaform scan`: from a recording to measured land, and what receives it from the phone. It knows nothing of buildings.
- `web` puts it in a browser.
- `phone` is the page of `hemaform scan bridge`.
- `take` is what the camera and a PC agree on: the format, exposure, warnings and sending. `camera` is the Android app over it.
- `native` is `hemaform view`: it puts it in a Linux window, over the same `app`.

## Rules

- A frame stays under 16 ms with 5,000 elements. `?walls=5000` opens that model.
- Every thing that is built is its own piece, with its real size: a board, a stud, a sheet.
- Nothing joins until what is already there is fast and pleasant.

## Build

On Ubuntu 24.04, `./setup.sh` installs what is missing, Blood included, builds `hemaform` and `hemaform-view` in `dist` and draws `dist/ready.png` with them, without a graphics card. Run it again after a pull.

Run these commands from the repository root with [Blood 0.0.24](https://github.com/anomalyco/blood/releases/tag/v0.0.24). [Hemaform Studio](studio/CONTRIBUTING.md#development-tools) builds separately in `studio/` with Blood 0.0.20.

```sh
blood pkg fetch
mkdir -p dist
blood test model
blood test scan --release --timeout 180
native/build.sh test
blood test take
blood build web --release --opt z --target wasm32-unknown-unknown --emit cdylib -o dist/hemaform.wasm
blood build cli.main --release -o dist/hemaform
scan/build.sh
native/build.sh
phone/build.sh
camera/build.sh
```

Serve `web/page/index.html`, `web/page/boot.js` and the module as raw deflate, named `hemaform.wasm.deflate`.

`native/build.sh` makes `dist/hemaform-view`. It builds its own copy of the `ui` toolkit with `native/ui.patch`, which adds sideways scrolling, dragging out of an X11 window with any button, and drawing under the interface. `native/hemaform.svg` and `native/hemaform.desktop` are its icon and its entry in the menus: they go to `~/.local/share/icons/hicolor/scalable/apps` and `~/.local/share/applications`. It needs the headers of Wayland, xcb, xkbcommon, HarfBuzz, FreeType and Fontconfig, and `$WGPU` naming the `wgpu-linux-x86_64-release.zip` of wgpu-native 29.0.1.1. `native/build.sh test` runs the tests of `app` over that same copy.
