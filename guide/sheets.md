# Sheets: plans, sections, elevations, dimensions and tables

A project is delivered on paper. A page and the views on it are pieces too, so adding a sheet is adding lines to the file. Two words make them:

- `page SIZE as NAME by SCALE with ROWS` is a sheet of paper: `"A0"` to `"A4"` lying down, `"A3 upright"` standing, or its millimetres, like `(420, 594)`. `ROWS` is its strip of titles, a list of pairs of label and text.
- `view SOLID toward DIRECTION as NAME on PAGE at PLACE by SCALE of KINDS notes "seen"` looks into a solid from outside it. The solid is not built: it is the space the view covers. The side it is looked at from is the cut, and its depth is how far one sees. A piece that starts within that depth is drawn whole.

What comes after the first two values can be left out, in any order, except `on`. Without `at` the views share the page between them; `at (x, y)` puts the lower left corner of the box there, in millimetres of paper, and what is written around it stays out of the count: two views with the same `y` line up. Without `by`, or `by 0`, a view takes the scale of its page. The frame of a sheet is 10 mm inside the paper and its strip of titles is 16 mm high, and under each view goes its title: on a sheet with a strip, `at (20, 45)` is a safe lower left corner for a view with nothing written round it, and `at (75, 75)` for one with dimensions or heights. `of "pile post"` draws only those kinds of piece, of notes too, and `inside "pile"` draws those opened, with everything they are made of, `inside "all"` every kind. What is buried in another part of its piece, like the steel in a pile, shows through it.

## A set of sheets by itself

`hemaform sheets house.hema` makes a set of sheets for a file that has none and writes it at its end, as lines to change like any other. `hemaform export house.hema` makes the same set to print it, and leaves the file as it is. The set has:

- A first sheet, "General", with the list of the sheets, how much of each material there is, and the building seen from above one of its corners.
- A plan of each floor, with the dimensions of its walls, or of its posts when it has no walls, and where the sections go. Floors that are the same, and say the same, share one plan, "Floors 2 to 5". Then the plan of the roof, "Roof from above" when a floor is already called "Roof", and the site when there is a survey.
- Two sections, with the height of each floor. They look for a place near the middle that cuts the stair, walls and openings, and does not run along a wall. Look at where they went, and move them if another place says more.
- The four elevations.
- "Details": a wall cut from its foundation to its roof at 1:20, and at 1:10 its foot, where the next floor meets it, and its top. Everything it cuts is opened, with the name, the material and the thickness of each layer, bar and board. It looks for an outer wall along x or y, up to 600 thick, with a window away from the sections and nothing built against it, and takes a post when there are no walls. Without either there is no such sheet. The plan marks the place with a 1. A tower has no wall section, because it does not fit.
- "Structure", when the file has footings, columns, beams or trusses: the foundations, the slab under each floor cut through its middle, with its joists and its blocks, the beams and columns under it, and what holds the roof. "Water and drains": a plan of each floor that has some, with the sizes and falls the pipes write. "Electricity": the symbols and circuits of each floor, when the file has the piece `wiring_plan`, which comes with `wiring.hema`.
- The tables, on a sheet named by what it holds, like "Schedules, description, specifications", or on two when they take more room: a table of the rooms, with their finishes, when the file has `room`, and one of the doors and windows. The plans write the mark of each one, `D1` or `W2`, unless the project has a `tag` of its own beside a door or a window, or the plan is smaller than 1:100. Then the description of the building, with its levels, its size, its rooms and what each part is built of, and its specifications, with where each material goes. With structure, two more: its pieces with their sizes and bars, and how much of what each one holds is used. They say only what is in the file.

With `level` lines in the file, those are the floors: each one with walls, posts or a room on it has a plan with its name, but not a roof with nothing but parapets or the wall of a neighbour on it, which the plan of the roof already shows, nor a space lower than 1.80 m without a room. The plans, that of the roof too, and the heights are written with the words, so they go with them when a height changes. Without them, a floor is the ground, or a flat surface that is not small next to the largest one, with walls or four posts standing on it. Two of them less than 900 mm apart are one floor, and one more than 1.2 m under the ground is a "Basement". A floor less than 1.8 m over bare ground takes the place of the ground, and a platform with walls on one of its edges alone, like a loading dock or a terrace, is no floor. When it finds a floor that is none, or misses one, write the levels.

A plan writes no dimensions when its floor already has pieces called `dimension` or `chain`, when its walls do not follow x and y, or when it stands only on hollow or H-shaped posts, whose sides would be written over each other. What is up to 6 m from the building, like a fence or a tree, goes on the sheets with it. When there are more of the same kind farther away, like the trees of a garden, the elevations and the first sheet leave that kind out, so that the building stays large, unless one of them touches the building. With a survey they show everything. A small thing without floors, like a table, gets one plan from above.

The drawings are at 1:50, or as near as the largest paper allows, and the paper is the smallest of A3, A2 and A1 where the set takes few sheets. A thing smaller than a room is drawn larger. The date is the last day the file was changed, and the project has the name of the file.

It does not know which details your building needs besides those: add them with `detail`, and more sheets, after it, and the names of the rooms with `room` or `label`. The set in the file does not follow the building by itself. A dimension, a list of materials or a mark does, but a new floor needs its line, and a height typed as a number its change. To make the set again, delete from the line `paper(name: "A-01"` to the end, and run `hemaform sheets` once more. It does nothing to a file that already has a sheet, so to draw your own set do not run it.

### Sheets to present

`hemaform sheets house.hema --present` adds to the end of the file the sheets to show the project to whoever will live in it, called `PR-01`, `PR-02` and on. They go after the other sheets in the window, the PDF and the DXF, by their numbers, wherever the file writes them:

- A cover that a picture of the building fills, with the name of the project and the date. The name is the one that the first sheet of the file writes under "Project", or that of the file.
- The building seen from above one of its corners.
- The plans with their walls, their furniture and the names of their rooms, without dimensions, marks, wires or pipes, and the site when the land is measured. A `tree` that grows from a lower floor is left out of the upper ones.
- The elevations and two sections with their shadows in grey, which do not follow the sun of the place.

The picture of the cover is a file beside the project. For `house.hema` it is `house-day.png`, and the command says how to make it:

```sh
hemaform view house.hema --picture house-day.png 1600 1000 --keys 3 --clean --real
```

Until it is there the cover is grey, `check` warns of it and `export` ends with 1. Make it again when the building changes. Any other picture serves: write its name in the line `photo` of `PR-01`. It covers the whole place, so one of other proportions than 1600 by 1000 loses more of its edges: take `fill: true` off that line to see it whole.

In [the window](window.md), "Make sheets to present" makes the same ones, without the date.

These sheets go with the others or alone, and `sheets()`, the list of the sheets, leaves them out. To have both, run `hemaform sheets house.hema` first, since that one does nothing to a file that already has a sheet. To make them again, delete from the line `cover(name: "PR-01"` to the last line of `PR-` and run it once more.

## The data of the project and its revisions

These lines, outside the pieces, go on every sheet that has a strip of titles, so nothing has to be repeated in each `paper`:

```
title "Project" as "Rojas house"
title "Client" as "The Rojas family"
title "Drawn by" as "G. A."
revision "A" on "2026-08-11" as "For the client"
revision "B" on "2026-08-20" as "The kitchen grows to the garden" of "A-01, A-03"
```

- `title LABEL as TEXT` adds a box to the strip, or takes the place of the one with that label, whatever the `paper` says. The label is any but `Title`, `Sheet` and `Scale`, which are of each sheet. Six or seven boxes read well on an A3.
- `revision MARK on DATE as TEXT of SHEETS` is one delivery of the drawings. Each sheet shows the mark and the date of its last one, the line written last. Without `of` it is of all the sheets, and with it only of those named, with commas between them. `check` warns when one is not there.
- `revision_table(on_sheet: "A-01", at: (20, 280))` lists them all, with what changes in each and in which sheets, and the set that `hemaform sheets` makes brings it when there are revisions. Inside a piece, `revisions()` is that list: `[mark, date, text, sheets]` for each one.
- Only the lines of the file itself count, not those of a file it includes.

## Sheets in Spanish

`language = "spanish"`, a line outside the pieces, writes the sheets in Spanish: the names of the drawings and their sheets, the strip of titles, the marks, the tables, and the names of materials, kinds and parts wherever they are written. Without it, or with `language = "english"`, they are in English. Only the line of the file itself counts, not that of a file it includes. [The window](window.md) is shown in that language too.

```
hema 1
language = "spanish"
include "all.hema"
```

- What the program and the ready pieces write has its Spanish, and so do the usual names of floors, rooms and finishes: `room(…, name: "Kitchen", floor: "tile to 2.10 m")` prints "Cocina" and "cerámico a 2.10 m". Floors are counted as in Peru: "Ground floor" is "Primer piso", and in a file that has one "First floor" is "Segundo piso". A text with a word it does not know stays as it is, so write the rest in Spanish yourself: `level workshop = 0 as "Taller"`, `note "Muro de quincha" at (2m, 3m)`.
- The names in the file stay in English and are the ones to use in it: `of: "brick_wall"`, `marks: [["A", "Section A"]]`, `said: [["concrete", "Curado con agua por 7 días"]]`. So the line can come or go at any time and the same sheets follow it. The tables of a set are as wide as their words, so with the line written before `hemaform sheets` makes the set, it leaves them the room they need.
- Doors are marked P1, P2 and windows V1, V2, unless `tags`, `opening_tags` and `opening_table` say other letters than D and W.
- The page that `hemaform export house.hema house.html` writes is in Spanish too, with its materials and parts. What `check`, `parts`, `compare` and the other commands say, and the CSV, IFC and GLB files and the layers of the DXF, keep the names of the file.

## The pieces of a sheet

The file that `hemaform new` writes brings the pieces to make sheets with, and `hemaform sheets` adds to a file the ones that it is missing. `include "drawings.hema"`, of the folder `pieces`, brings them to a file made with `all.hema`, and `hemaform pieces house.hema paper plan section` writes only those in any other; `sizes` and `of` then say the wall you use, like `"brick_wall"`. If the file already has a piece called `plan` that is something else, or an older one that lacks a value of these, the new one is called `sheet_plan`. They are pieces like the rest, so change them or write yours:

```
paper(name: "A-01", title: "Plans", project: "House", date: "2026-08-11")
plan((0, 0), (8m, 6m), name: "Ground floor", on_sheet: "A-01", sizes: "wall", marks: [["A", "Section A"]])
plan((0, 0), (8m, 6m), name: "Upper floor", on_sheet: "A-01", sizes: "wall", level: 2900)
paper(name: "A-02", title: "Section and elevations", project: "House", date: "2026-08-11")
section((-1m, 3m), (9m, 3m), name: "Section A", on_sheet: "A-02", heights: [0, 2900, 5700])
elevation("front", on_sheet: "A-02", heights: [0, 2900, 5700])
elevation("right", on_sheet: "A-02")
```

- `paper` is a sheet with its strip of titles. `size` is `"A2"` and `scale` 50 when nothing is said, and `size: "A3 upright"` stands it up.
- `plan(a, b)` looks down on the building that has `a` and `b` as opposite corners, cut 1200 above its `level`. On the ground it sees 1.8 m under that level, and on an upper floor 400 mm, so that the open doors of the floor under it stay out; `deep` says how far down from the cut. In a file that already had its `plan`, it sees what that piece says, 3 m in the older ones. The plan of a roof goes higher and no deeper than the roof, like `cut_at: 7m, deep: 2m`, so that the names and dimensions of the floors under it stay out.
- `sizes: "wall"` writes two rows of dimensions on each side of the plan: every piece of those kinds and every opening on that side, also in a wall that stands up to 1.5 m farther in, and the whole from outside to outside. `sizes: "wall post"` counts both kinds. It counts what the cut goes through, so a window over the cut is not there: raise it with `cut_at`. An opening is a gap in one piece: through a gap between two walls it sees what stands behind, and a wall and its pilasters made as one piece are measured by the pilasters alone. Walls have to follow x and y. `past: [1200, 0, 0, 0]` leaves 1200 mm more before the rows of the front, to clear a balcony or a door that opens out there: they are the front, the right, the back and the left. `hemaform sheets` writes it by itself.
- `marks` says where each section goes, with a letter and the name of the section, and on which sheet it is. A cut shorter than 2.5 m that ends indoors, like a detail, has its circle only outside, and a small corner shows where it ends and which way it looks.
- `tags: ["D", "W"]` writes the mark of each door in its gap and that of each window beside it, the ones of `opening_table`. Give both the same letters: `["P", "V"]` in the plan and `doors: "P", windows: "V"` in the table. A window over the cut has its mark too. For a view of your own, `opening_tags(doors: "D", windows: "W")`.
- `names: true` writes the name of each room of that floor in its middle. The rooms of `pieces/rooms.hema` write their own, so it is for others.
- `through(a, b)` is one row of dimensions along a line, with the rooms and the walls between them. It goes from the first wall that the line meets to the last, so begin and end it outside the building: what is before the first or after the last is not written. It is a piece of its own, not of a view: it goes on every plan that sees that height, so give it the `level` of its floor.
- `section(a, b)` looks to the left of the line from `a` to `b`, with `a` on the left of the paper, and sees 12 m that way, or `deep`. It takes in all the height that is built, or goes from `foot` to `head`. `heights` writes those levels on its left and what is between them.
- `elevation(side)` shows the whole building from one side: `"front"` looks along y, `"right"` from the right of that, then `"back"` and `"left"`. It leaves out what is under `ground`. A section and an elevation draw the line of the `ground`, unless the file has the piece `land`: then they cut it.
- `plan`, `section` and `elevation` take the scale of their sheet, or their own. They also take `only: "wall roof"` to draw those kinds alone, which leaves out pieces of notes too unless they are named, and `at: (x, y)` for the place on the sheet.
- `elevation("front", shaded: "shadows")` puts in grey the shadows of eaves, canopies, recesses and whatever stands out. The light comes over the left shoulder at 45 degrees, not from the sun of the place, so a shadow is as high as the eave is deep. `section` takes it too, and in a view of your own it goes before `notes`: `view ... shaded "shadows"`, also from above, for the shadows of a building on its roofs and its yard. The shadows are flat areas on a layer called `shadows`, in the PDF and in the DXF. What is left out of the view throws no shadow, so take the eave in. The land gets none, and glass is taken as solid.

- `detail((-300, 1m), (450, 1m), name: "Foot of the wall", on_sheet: "A-02", foot: -900, head: 500)` is a `section` at 1:10, or another `by`, that opens what it cuts and writes on its right the name, the material and the thickness of each part, from `cut_names`. Two that say the same share one name, and the thickness is that of the layer, also when the cut goes through it at an angle. It sees 600 mm past the cut. On a sheet of details, write `scale: 10` in its `paper`, so that its strip of titles says so. Give it `foot` and `head`, and begin it outside the wall, with the names on the side of the room. `only: "wall slab"` leaves the rest out, `inside: "wall"` opens those alone, and `heights` writes levels.
- `overview(on_sheet: "A-01")` is the building from above its front right corner, or from where `toward` says. `sheet_list` and `quantities` are the tables of the first sheet, with `at` for their upper left corner.
- `photo(file: "street.png", name: "From the street", on_sheet: "A-01")` puts on a sheet a PNG or a JPEG that is beside the file: the building as `hemaform view house.hema --picture street.png 1600 1000 --keys 3 --clean --real` draws it ([A realistic picture](real.md)), or a photo of the site. It keeps its proportions in the middle of `wide` by `tall`, 380 x 230 millimetres of paper when nothing is said, and `at` is the lower left corner of that place. It goes in the PDF, in the HTML and in the window. A DXF has only its outline. While the file is not there the sheet shows its place in grey, with the name of the file, and `check` says it. Change the building and the picture stays as it was, so make it again. `fill: true` covers all of that place and trims what is left over at the sides or above and below. `photo` is made of `picture(file, name, sheet, place, wide, tall, fill)`, for a piece of your own.
- `opening_table(on_sheet: "A-05")` has a row for each kind of door and window: its mark, its size, how high its sill is over the floor, in metres, and how many there are. `room_table(on_sheet: "A-05")` has the rooms of each level with their area, their height and a column for each finish that some room says. For other columns or words, write a piece like them from the lists they use, `openings` and `rooms`.
- `description_table(on_sheet: "A-06")` says what the project is, from the building itself: its norms, its levels, its size between the outer faces of its walls or posts, or of all that is built when it finds no floor, its height and its rooms, the kinds of piece in its foundation, walls, floors and roof with how many there are and of which materials, and what its soil holds. A kind goes where its name or its `as` puts it in an IFC. `specification_table(on_sheet: "A-06")` says where each material goes, and what it weighs and at what stress it gives when its line says so. What is asked of a material is yours to write: `said: [["concrete", "Cured with water for 7 days"], ["steel", "Grade 60, laps of 40 diameters"]]` adds a column with it. Use the name of the `material` line; another name, like `"Paint"`, gets a row of its own at the end. They write nothing that the file does not say, so a grade or a norm that is missing there is missing here.
- `structure_table(on_sheet: "A-07")` has the pieces of the structure, alike ones together, with the sizes and the bars they say, in millimetres, and how many there are. A size with another name, in a piece of your own, is not written nor tells two pieces apart. `load_table(on_sheet: "A-07")` has what `hemaform loads` works out: each piece at its worst, what limits it, the share it uses of what it holds and whether it holds. Its title says whether the earthquake is in it: `without the earthquake` when the file has no `quake` line, `only in the walls` when `loads` judges it, and then the use of a wall is the worse of its weight and its earthquake, and `not judged` when `loads` says that it is not judged, and then no piece is a `yes`. "Holds" says `yes` only for a piece that `loads` judges and has nothing against. `no` is a use over 1, or "none" for what nothing stops from moving or tipping. `see loads` is a piece with a warning in `hemaform loads FILE`, or a wall where its table of the earthquake says `bars` or it leaves out a part of the wall, whatever its use: read it there. `not judged` is one that carries and that `loads` cannot judge, like a slab that does not say `strong`, a beam of concrete of your own that is not a `framed` one, since its use leaves out its bars, a raft or a footing whose concrete it does not look at, or any footing without a `soil` line. Those that are not a `yes` go first. It writes 30 rows, or `most: 50`, and says how many it leaves out. A piece that says no `load` nor `bearing` is not in it, and it is a first check that an engineer signs.

They use each other, and `dimension`, `chain` and `level`, so copy them all when you do it by hand. When its pieces would be too close to read, a plan writes only the size of the whole on that side, and a section only its heights. For a view of your own, `around(a, b, of: "wall")` writes the dimensions of a plan, `cut_mark(of: "Section A", name: "A")` one mark at the ends of its section, and `rises([0, 2900])` the heights, inside `upright a to b`: after a `view`, in the same piece.

When the line of a section passes outside the building nothing is cut and it is an elevation. A plan has y up, and an arrow to the north when the file has a `place`.

What is cut is drawn heavy and filled with the colour of its material, what lies beyond is drawn light, and what is behind something is not drawn. Two pieces side by side show the line between them; one piece made of several solids joined with `+` shows none. A turn of less than 16 degrees is taken as a curve and only its outline is drawn. Where two pieces run into each other there is a line. A circle of 12 sides or more is drawn as a true circle, or as an arc where something hides part of it. A dimension, an axis or any other piece of notes is printed over the rest when it lies flat to the paper and inside the depth of the view, and is cut where the view ends. What a piece writes of itself besides what it builds, like the arc of a door or the tag of a footing, is printed too, also where the rest hides that piece. A view with `notes "seen"` leaves it out there. `plan`, `section` and `elevation` look that way, so the plan of a roof has no arcs of the doors under it; for the tags of the footings under a slab make a plan with `only: "footing"`.

A section cuts the ground too, as it was measured less what was dug, and fills it. The ground beyond the cut is not drawn. A plan shows its contour lines where nothing covers them, every fifth one heavier and with its height.

A material can be hatched where it is cut, with one line outside the pieces, below the material: `hatch concrete = "stones"`. The others are `"lines"`, `"cross"`, `"grain"`, `"dots"` and `"plain"`. The spacing is the same on paper at any scale.

## A sheet of your own, place by place

This sheet has a plan with its section right under it, a detail and three tables, on an A2 of 594 x 420:

```
paper(name: "A-06", title: "Plan and details", project: "House", date: "2026-08-11", size: "A2", scale: 50)
plan((0, 0), (8m, 6m), name: "Ground floor", on_sheet: "A-06", sizes: "wall", at: (40, 210))
section((-1m, 3m), (9m, 3m), name: "Section A", on_sheet: "A-06", heights: [0, 2900], at: (59, 80))
section((1800, -500), (1800, 700), name: "Window sill", on_sheet: "A-06", by: 10, foot: -400, head: 1200, at: (300, 230))
opening_table(on_sheet: "A-06", at: (300, 170))
room_table(on_sheet: "A-06", at: (300, 110))
quantities(on_sheet: "A-06", at: (440, 170))
```

Work the places out in millimetres of paper, which is the size of the building divided by the scale:

- What can be used of the sheet goes from 10 to its width less 10, and from 26, over the strip of titles, to its height less 10. Under each view go 18 mm for its title.
- `at` is the lower left corner of what a view sees, not of the building. `plan` sees 37 mm more than its corners on each side, or than the walls when it writes `sizes`: this one is 8.2 m / 50 + 74 = 238 mm wide and its wall begins at x = 40 + 37 = 77. A `section` begins where its line does, and its heights need 32 mm more on the left, or 17 more for each one that is close under another: this one starts 900 mm before the wall, 18 mm of paper, so with x = 59 its wall is at 77 too, right under that of the plan. It goes from `foot` to `head`, or without them from 10 mm of paper under all that is built to 10 over it, and `at` is at its lowest point.
- `at` can be negative, when a view sees empty land on that side: what cannot leave the sheet is what is drawn.
- For a table `at` is the upper left corner. It takes 7 mm for its name and 4.75 for each row, with that of the titles.
- Give a place to every view of the sheet or to none.

Without any `at`, the views of a sheet share it by themselves, in the order they are written, and that is enough for a plan and its section on an A3:

```
paper(name: "A-07", title: "Plan and section", project: "House", date: "2026-08-11", size: "A3", scale: 75)
plan((0, 0), (8m, 6m), name: "Plan", on_sheet: "A-07", sizes: "wall", marks: [["B", "Section B"]])
section((-1m, 3m), (9m, 3m), name: "Section B", on_sheet: "A-07", heights: [0, 2900])
```

Tables are not in that share, so with one of them give a place to the views too.

`hemaform export` says what does not fit or lies over something else, and by how much. Then open the PDF and look at it.

## Dimensions, axes and labels

The program knows none of these either: they are pieces of the library made with `note`, there to be changed.

- `dimension(a, b, off: 500)` writes the length from `a` to `b` in metres. `off` is how far to the left of that line it is written, and a negative one puts it on the right. `places: 2` leaves two decimals. Along a slope it is the true length. An upright one is read looking along y, to the left of its line, and `swing: -90` turns it to be read looking along x.
- `chain(at: [(0, 0), (1500, 0), (3000, 0)], off: 500)` is one dimension after another, measured along the line from the first point to the last.
- `axis(a, b, name: "A")` ends in a bubble before `a`, `over` past both points.
- `axis_grid(at, across: [6m, 6m, 4500], up: [5m, 5m])` is a whole grid of them. `at` is where the first two cross, and the lists are the gaps from there, to the right and up. The ones that go up are A, B, C, without I and O, and the others 1, 2, 3; `first_across` and `first_up` say where to start, with a letter or a number, like `first_across: "1", first_up: "A"`. `turn` turns it in degrees, and `both_ends: true` writes the names at the two ends.
- `tag(at, text: "P1")` writes in a circle, with a line to what it names.
- `label(at, text: "Pile")` points at `at` from `right` and `up` of it. With both at 0 it writes the text on the point.
- `level(at, high: 620)` writes how high the point is, `+0.620`. In a section it goes inside `upright`.

`size` is the height of the letters in millimetres of paper, 2.5 unless you say it and 5 in `axis` and `axis_grid`, so a dimension reads the same at 1:50 and at 1:10. `off`, `right` and `up` are in the building; multiply by `scale` to give them in paper. `reach` is the longest the side lines of a dimension go, also in paper.

A dimension follows the pieces that have a point where it has one: move or stretch the wall and it says the new length. Dragging its own end only measures something else, and typing its length moves what it measures. Its ends are points, not a `face`: a wall of 200 drawn from `(0, 0)` to `(8m, 0)` has its faces 100 to each side of that line, so the clear width to the one in front, at 6m, is `dimension((2m, 100), (2m, 5900))`. To measure from the walls themselves, wherever they are, use `through`. In plan each floor shows its own notes, those with its `level`. A file without these pieces can have them by copying them from the one `hemaform new` writes.

## What goes with a view

Notes written after a `view`, in the same piece, are printed only on that view, wherever they are, and do not show in the model. In a piece with several views each note goes to the one written last before it, so write the notes of each view right after it, inside the same `for` when there is one. There a piece can also ask what is built, so its dimensions follow the building:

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

`detail` writes the names by itself. For your own sizes and words, write one that stands up: the box of the `view` starts at the cut, here at `y = 1m`, and the notes go inside `upright` along that same line, where x runs along it and y is the height:

```
piece foot_detail(on_sheet = "A-05") {
    view box(-600, 1m, -400, 1800, 500, 1200) toward (0, 1, 0) as "Foot of the wall" on on_sheet by 10
    upright (0, 1m) to (1m, 1m) {
        dimension((-100, 0), (100, 0), off: 650)
        dimension((-100, -200), (-100, 0), off: 200)
        label((0, 400), text: "Wall, plastered both sides", right: 200, up: 100)
        label((300, -100), text: "Slab, concrete", right: 100, up: -200)
    }
}
```

A view `by 1` that shows nothing but the notes of its own piece is a diagram: they are drawn in millimetres of paper, and its title goes without a scale. `wiring_legend` and `one_line` of `pieces/wiring.hema` are two.

Loose notes, those of other pieces, are cut where the box of the view ends, so make the box of a plan larger than them. A plan cut at 1200 does not show a window whose sill is higher.

- `all("pile post")` is a list of the pieces of those kinds, and `all()` of everything that builds something, but the land. `all("wall", a, b)` are those in the box between two points: at one height, `(0, 0, 1200)` and `(8m, 6m, 1200)`, what a plan cuts there. `p.wide` reads a value of one. `low(p)` and `high(p)` are the corners of the box it fills, measured in the building, and `low(all())` of the box they all fill.
- `crossed("wall", a, b)` is a list of the points where the line from `a` to `b` goes into those kinds of piece or out of them, in order, and `""` is any kind. An opening counts as out, and two pieces side by side as one. Give the points a height to pass above the sill: `(0, 0, 1200)`. The line sees whole the pieces where it starts and where it ends. `crossed("wall", a, b, 1500)` looks from the line to its left, as far as that, and gives the edges of what it sees: the openings of a wall that stands behind columns. It does not look through an opening.
- `sort(points, (1, 0))` puts points in order along a direction and leaves one of those at the same place.
- `levels()` is the list of levels from the lowest up, each one `[name, height, height to the next]`, with 0 to the next in the last. When the levels have names it goes outside the pieces too, and can build. `for l in levels() { plan((0, 0), (8m, 5m), name: l[0], on_sheet: "A-01", level: l[1]) }` is a plan of each floor.
- `rooms()` is the list of rooms, those of the lowest level first, each one `[name, level, area in m², height, perimeter, outline, finishes]`, with lengths in millimetres. The finishes are pairs like `["Floor", "tile"]`, and there are none when the room says none.
- `cut_parts("wall slab", a, b, 40)` is the list of what the drawing goes through between the corners `a` and `b`, in a piece that stands inside `upright`, from the top down: each one `[kind, part, material, size, point, height for its name]`. The size is a text, like `130 mm` or `Ø12.7 mm`, or nothing when the piece has no clear thickness there. The heights leave 40 between them, so that names do not touch. `""` is every kind, and one more text at the end says which to open, layer by layer. It is empty on the screen: only a sheet draws it.
- `openings("D", "W")` is the list of doors and windows, in the order of their marks, each one `[mark, kind, width, height, sill, level, middle of its foot, way from there to the face toward the middle of the building]`, all in millimetres. They are the pieces that stand on a wall with `on:` and open it from side to side, 300 x 300 or more. The size is that of the hole in the wall, and those with the same kind, size and sill, to the centimetre, share a mark. What starts at the floor or at the foot of its wall takes the first letter, whatever its kind is called, and the rest the second. The sill is measured from the floor its wall stands on, or from the highest `level` that the wall goes on over for a storey more: in a wall as high as two floors, without `level` lines, those above are measured from the ground. One 1.8 m high or more, with its foot over 1.2 m up, that opens on a floor beside its wall, like each door of a lift shaft made as one piece, is measured from that floor. A piece that opens several holes counts as one, and a hole that the wall itself leaves, or a `curtain_wall`, is not there.
- `facts()` is the list of `description_table`, each one `[topic, text]`, and `materials()` that of `specification_table`, each one `[name, kinds it goes in, kg/m³, N/mm² it gives at, N/mm² of its stiffness]`, with 0 for what its line does not say.
- `structure_rows()` is the list of `structure_table`, each one `[kind, sizes, amount]`, and `load_rows()` that of `load_table`, whole, each one `[piece, what limits it, use, whether it holds]`, all of them texts. `load_title()` is its title, which says whether the earthquake is in it.
- `page_of("Section A")` is the name of the sheet that view is on, and `frame_of("Section A")` its four corners in the building, from the lower left one and round. A mark made with them cannot point to the wrong sheet: it moves with the section, and a name that does not exist is a warning. The title of the view says on which other sheets it is marked.

`table ROWS as TITLE on PAGE at PLACE size 2.5 wide 90` writes a list of rows, each one a list of texts and numbers. The first row is the head, `at` is the upper left corner, and what does not fit under it goes on beside it. Columns are as wide as they need; with `wide 90` a text of more than 90 mm goes on in the line under it, cut at a space, or after a `_` in a name longer than that. `sheets()` is a list of the sheets, each with its name and what its strip of titles says under "Title": with that label in another language the second is empty. Four lists come from the building, the first three with the same figures as `hemaform parts`:

- `amounts()`: material, amount. An amount is a text with its unit, like `2.052 m³`.
- `parts()`: name, material, count, length, width, thickness, wall, round or not, metres, amount, how many are cut to shape. Metres and amount are texts with their unit; the sizes and counts are numbers.
- `stock()`: `"length"`, `"sheet"` or `"unit"`, material, count, length, width, thickness, wall, round or not, metres, amount, how many are whole. In what is bought by the metre the length is that of its longest piece; in sheets, length and width are those of the largest one.
- `flows("drain")`: what each pipe of drain carries, as `hemaform help pipes` says. `flows("circuit")` is the load table of `hemaform help wiring`.

`amount(all("beam"), concrete)` is a number to add instead of a text: `hemaform help materials`.

```
piece materials_used(on_sheet = "S-01", at: point = (400, 380)) { table [["Material", "Amount"]] + amounts() as "Materials" on on_sheet at at }
```

A schedule of anything else is a row for each one, from what `all` gives:

```
piece schedule(of = "footing", on_sheet = "S-01", at: point = (30, 380)) {
    let rows = [["Number", "Wide", "High"]]
    for f in all(of) { rows = rows + [[count(rows), f.wide, f.high]] }
    table rows as "Schedule of " + of + "s" on on_sheet at at
}
```

A solid or a room cannot depend on any of these, except on `levels()` when they have names.

## On paper

`hemaform export FILE [DIR]` writes every page beside the file, or in `DIR`: one PDF with a page for each, and one DXF with every view at its real size in millimetres and a layout for each page. Each material has its own layers, `steel`, `steel cut` and `steel fill`, and `steel hatch` when it has one, so the weight or colour of all of it is changed in one place. A colour that is not the first one of its layer has a layer with the colour in its name, `wood fill a23b36`, so the paper has the colours of the window. It also says how much there is on each layer, and warns of what cannot be read, as `hemaform check` does. `hemaform export FILE OUT.pdf` writes only the PDF, with that name, and `OUT.dxf` only the DXF. A survey or a drawing that the project reads is never written over. A `DIR` that is not there is made; a name that ends like a file of another program, `plans.dwg`, is refused.

## What cannot be read

`hemaform check` and `hemaform export` warn of what is wrong on the sheets and name the piece to change:

- `dimension@b: "2.40" is written over "0.10" of chain@a in Plan on S-01: move it 375 mm up or 653 mm right`. The millimetres are of the building and the directions of the paper. Change `off`, `right`, `up` or the place of the text by that much, or move the other one the opposite way. Two rows of dimensions read well with 7 mm of paper between them, `7 * scale`.
- `chain@a: "1.00" is written over its own "0.10" in Plan on S-01: part them 253 mm up or 375 mm left`. Both are of the same piece: use smaller letters, a bigger drawing, or a piece that moves the text away when there is no room, as `chain` of `hemaform new` does.
- `axis@1: the mark "1" is cut by the lower edge of Plan on S-01: make its view 340 mm larger there`. The box of the `view` has to reach that much farther on that side. It is also said of a text, and of a dimension whose number shows and whose line does not. What is all out of the box is left out and is no fault. A dimension of the whole building that crosses a detail prints its line without its number there and gives no warning: name with `of` the pieces that the detail shows.
- `door@2: it is cut by the left edge of Section A on S-01, and its hole is not: make its view 393 mm larger there`. An open door goes past the edge of the view and leaves a line that ends nowhere. In `section` begin the line that much farther out, and in `plan` take its corner that much farther.
- `plan@p: Plan does not fit on S-01 at 1:50: 34 mm past the right edge, with "8.00" of chain@a. It takes 440 x 180 mm with its title, and there are 400 x 261. Try 1:75`. These millimetres are of paper. When there is room for it, move its `at` by what it goes past; when there is not, use a bigger sheet or another scale, or bring the text it names closer.
- `section@s: Section A lies over Plan on S-01, near (120, 85) of its paper. With `at (262, 45)` Section A is clear of the rest`. That place, from the lower left corner, is the nearest one with room for it. Views without `at` keep out of each other's way, but not of a view with a place nor of a table: when there are some of those on the sheet, give a place to them all.
- `paper@p: the views without `at` do not fit together on S-01: in rows they take 282 mm of height with their titles, and there are 261`. Each one would fit by itself.
- `section@b: Section B shows none of the pieces, only notes: it looks away from the building, so give its two points the other way round`. A `section` looks to the left of whoever walks from its first point to the second. It also says when the building is over the cut of a plan, or farther than the view sees. A diagram made of notes, away from the building, gives no warning.
- `room@bed: no plan on the sheets shows First floor: it has "Bedroom", "Bath". Add a `plan` with level: upper`. It is said when some room is in a plan and others are in none. A plan shows a room when it reaches down to its floor and nothing covers it: a roof plan does not count for the attic. Floors that are the same can share a plan: a room with the shape and the name of one that is drawn, whatever their numbers, like "Bedroom 101" and "Bedroom 201", counts as drawn.
- A view with nothing to draw, a page that does not exist, and two pages with one name.

A text hides the lines under it, so a name wider than its room hides the walls, and that gives no warning: use smaller letters or two lines. `hemaform check FILE label` lists the pieces of a kind with what each one says, to find one that has no name in the file; what a piece writes inside itself is in what that piece says. What a `plan` or a `section` writes, like a `cut_mark`, shows only on its sheet.
