# The language: pieces, solids, notes and names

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

`piece masonry(a: point, b: point) as "IfcWall" { }` says what the piece is for other programs, when its name does not: see [Export](export.md).

A point may have a height: `tube(a: (0, 0, 450), b: (3m, 0, 1200))` slopes. It is measured from the `level` of the piece, so what is drawn on a floor starts at that floor, and moving an end in the plan keeps its height.

Sizes are millimetres; `2.7m`, `15cm`, `7ft`, `7.75in` and `7ft 6in` also work. Inside a piece placed on another, x runs along it, y goes up, z comes out, `deep` is how thick it is there and `on.up` how high on it the piece was placed. The face is at z = 0, so the piece it stands on goes from z = `-deep` to 0: `open box(0, 0, -deep, wide, high, deep)` goes through it.

- `add SOLID in MATERIAL` puts material in, `cut SOLID` takes it from this piece, `open SOLID` takes it from the piece it stands on, or from every piece it goes through when it stands on none. Doors and windows in its way stay whole and warn, since half a door is no door: move one or the other. `open SOLID from slab` opens only the pieces of that name it goes through. `open SOLID from slab but ["steel", "rib"]` leaves whole the parts of those names and what is of those materials, and `hemaform clashes` tells what goes through them. A name that no part and no material there has saves nothing, and nothing says so. One piece can have several, each with its own solid: `open hole from floor_sheet`, `open wider from deck_board` and a plain `open shaft` beside them, which opens everything in its way. `from` and `but` also take the names in one text, `"slab wall"`, which is the same as the list `["slab", "wall"]`, written there or kept in a value of the piece: with `kinds = "slab wall"`, `open hole from kinds` opens both, and `drain(at, kinds: "brick_wall")` says others. With a class of the IFC, `open hole from "IfcSlab IfcRoof"` opens every piece that [goes as one](export.md), whatever its name, and `IfcSlab` also takes the ones drawn by an outline whose name says nothing, like a `losa(edge)`: a piece of the file with that same name wins over the class, a class that does not exist is told, and a piece that only opens is told when there is none in its way. A name that the file does not have opens nothing and is no mistake, so a pipe can be written before its walls; without any name nothing is opened. A word without quotes is the value of that name when it holds names, then the piece of that name, and a mistake when it is neither. A piece that stands on another opens only that one, with all its solids and whatever `from` says.
- Each `add` makes a part, and so does each solid joined with `+` inside it. A part is called after the piece that made it, so a `stud(...)` inside a `stud_wall` is a stud. `add box(0, 0, 0, long, 100, 50) in timber as "plate"` gives it another name, in a file that has a `material timber`.
- Outlines: `rect(x, y, wide, tall)`, whose lower left corner is at (x, y), and `circle(x, y, radius)`, whose middle is there. Without the point both have their middle at (0, 0): `rect(wide, tall)`, `circle(radius)`. Also `inset(outline, by)`, `band(a, b, wide)`, `band(a, b, wide, bow)` round an arc, or a list of points. An `inset` leaves out the sides that close on the way, as the notch of a porch narrower than twice the eaves, and is empty when no room is left. A band is a line with a width that joins its neighbours, but not a kind of piece that runs over it or over its own kind, like the footings under walls. When two others run one over the other it joins the one nearest to its width. `bow` is how far its middle is from the straight line, to the left going from `a` to `b` or to the right under 0, and `prism` of a band with one is curved too: what stands on its sides goes by the distance along it.
- Solids: `prism(outline, from, to)` stands an outline up between two heights. `box(x, y, z, wide, deep, high)`. `rod(a, b, wide)` or `rod([a, b, c], wide)` is a round bar through points.
- A piece warns when an outline crosses itself, as an `inset` that would leave two outlines does, when all it adds comes out empty, as with a height under zero, and when it is off the piece it opens. `hemaform check` also tells a piece that keeps only its bars or its finish, like the steel of a column 0 high or the plaster of a brick wall 0 thick. A part that can be left out goes inside an `if thick > 0 { }`. An outline can touch itself: a hole can be drawn with a line that goes in to it and comes back, but `prism(...) - prism(...)` is easier to read.
- What does nothing is told too: `level:` on a piece that stands on another, a value given twice, an `open` with no piece where it goes, a solid made before `along` and used alone inside it, a piece built from its own `low` or `high`, and names in the brackets of a function like `box`, which reads its values in order.
- `rod(a, b, rect(50, 100), wall: 2.5, roll: 25)` is a hollow tube turned 25 degrees about its own line. The third value is any outline, seen from `b` looking back to `a` with the line at (0, 0); on an upright rod it is the plan. `wall` and `roll` can be left out, and `roll` lifts the side on the left. A number instead of an outline is a round bar with few faces: use `circle(radius)` for a smooth one. To keep only part of a rod write it first, `rod(...) * shape`: in `shape * rod(...)` `hemaform parts` measures it by the box it fills.
- `plate(corners, thick)` is a flat sheet in any position: `plate([(0, 0, 0), (0, 2440, 0), (0, 2440, 1220), (0, 0, 1220)], 12)` stands up, 12 thick. It grows towards whoever sees the corners run counterclockwise, and away from them when `thick` is negative.
- `across(outline, from, to)` is a prism lying down: draw the outline as seen from the side, x along and z up, and it runs from one y to another. `across([(0, 0), (4m, 0), (4m, 500)], 0, 1200)` is a ramp, `across([(0, 0), (4m, 0), (2m, 1500)], 0, 200)` a gable. `solid * across(...)` gives any solid that profile.
- `hull([a, b, c, d])` is the smallest solid without hollows that holds all the points of a list, up to 1000: a wedge from its six corners, a cut stone, the pyramid of a roof. Points inside it change nothing.
- `+`, `-` and `*` join, subtract and intersect solids. What two solids share is counted twice, joined with `+` or in two `add`: `hemaform check` says how much, once cuts and openings are out, if it is over half a litre and 1 % of the material, and `a + (b - a)` counts it once. It says nothing of rods, which meet at their bends. `move(solid, (x, y, z))`, `turn(solid, degrees, (x, y))`, `trim(solid, point, direction)` keeps what is behind a plane, `paint(solid, material)`.
- `along a to b { }` works from `a`: inside it x runs towards `b`, y to its left and z up. When `b` is higher everything inside tilts: `along (0, 0) to (4m, 0, 1m) { }` is how to lay bars or boards on a slope. A solid stays where it was made: one made before the block, like `let shape = across(...)`, does not turn with it, so make it inside.
- `let`, `name = value`, `for i in 0..5 step 2 { }`, which stops before 5 (`0..3` is 0, 1 and 2), `if`, `else`, `and`, `or`, `not`, and any other piece by its name. What is inside an `if` that is not met is not there and is not told, a `table` or a `view` as much as a solid. An `if` can give a value: `let far = if tail > 0 { tail } else { high }`.
- `move` and `turn` also take an outline, `inset` works on any shape, and `low(outline)` and `high(outline)` give its corners, as `low(@north)` and `high(@north)` give those of the box a piece fills, wherever it is written in the file. A `ring` is a list of points, so `for p in edge` goes through it. `+` joins two lists, so a loop can draw an outline: `shape = shape + [(x, z)]`.
- `hips(outline)` finds a roof that rises the same from every side. It gives two lists: `for s in hips(eave)[0]` has the outline of each slope in plan, a point of its eave and the way the water goes, in degrees; `for b in hips(eave)[1]` has the two ends of each ridge, hip and valley, and how far in from the eave each end is, which times `tan(pitch)` is how high. `hip_roof` in `pieces/roofs.hema` is drawn with it.
- `min max abs floor ceil round sqrt sin cos tan length unit count`. Angles are degrees. `floor` and `ceil` take what is less than a millionth from a whole number as that number, so `ceil(long / 1000)` is 4 for a `long` of 4 m that was worked out from a slope. A point has `.x .y .z`; a list is read with `[i]`, counting from 0 and without the decimals of `i`.
- `check CONDITION, "text"` warns when it is false. `guard SOLID, "text"` warns of each piece that opens into it, and how much it takes. One that leaves something whole with `but` may go through where it is a bar no thicker than a third of it, like a conduit up a beam. `free SOLID` is room that has to stay empty: nothing is drawn, and `hemaform clashes` says what stands in it. Text and numbers join with `+`, so a loop can name what it places: `pile((i * 3m, 0), name: "P" + i)`.
- `note [a, b, c]` draws a line through points and `note "text" at point` writes a text; `from point` starts it there and `to point` ends it there. Notes are seen and printed but take no material. `weight 0.35` after a line is the pen in millimetres of paper, 0.13 unless you say it, and stays the same at any zoom. `size 250` after a text is the height of its letters in the building, 125 unless you say it: 2.5 mm on paper at 1:50. A text has its middle at the point, and hides the lines under it. It runs along x, so `along` turns it; `move` and `turn` do not carry notes. `note circle(x, y, radius)` is a true circle, not a ring of short lines.
- `scale` is how many times smaller the note is being drawn: 50 on the screen, and the scale of its view on paper. `size 2.5 * scale` is 2.5 mm on paper in every view.
- `upright a to b { }` is `along` standing up: x runs towards `b`, y goes up and z comes out towards whoever sees `b` on the right. What is drawn flat for a plan is drawn the same way for a section.
- `fixed(2.5, 3)` is the text `2.500`. `where(point)` is that point measured from the zero of the drawing, whatever `along` or `level:` it is inside.
- What would never end is stopped and told, with its line: a piece of more than 400,000 steps or 50,000 solids, a list of more than 1,000,000 values, a text of more than 100,000 letters, a file of some 800,000 pieces.
- `first(point)` is true for one of the pieces of this kind that meet there, so a shared column is built once.

A line outside a piece places it, and `wall@north(...)` gives it a name others can stand on: `window(on: face(@north, 0, 1500, 0))` is on side 0, 1500 along and 0 up. A name has letters, digits and `_`; the plain numbers of older files, like `wall@12`, are names too. A piece placed without one gets a short name of its own, like `wall@k7f3qd`, made from what its line says. Studio and `hemaform set` keep it when they change the piece, and write it in the file; a line changed by hand gets another, so write the name in it first. `hemaform rename` changes a name everywhere it is said. Two pieces cannot share a name, not even of different kinds: the file is not read until one of them changes, and the mistake says both lines. So a piece placed in a `for` cannot have one, and nothing can stand on it: write the walls that have doors on lines of their own. Only a `for` over levels gives names, one for each floor: [Floors that are the same](levels.md#floors-that-are-the-same). Any piece that stands on the ground takes `level: 2900` to stand higher. A piece knows its own values and what it stands on, not what is around it: a stair is told the thickness of the slab it opens. The saved file is this same text.

A corner that several lines use gets a name with `let`, so moving an axis is one change: `let A1 = (0, 0)` and `let C1 = (8m, 0)` above, then `wall@south(A1, C1)`, `concrete_beam(A1, C1)` and `concrete_column(A1)` of [Pieces](pieces.md). It pays from the third time a point is written.

A rule of the project is a piece that draws nothing, and its warning comes out in `hemaform check` like any other:

```
piece rules() {
    for w in all("wall") { check w.high <= 2.7m, "the walls of this house are 2.7 m high at most, not " + w.high }
}

rules@house()
```

The short names are made so that two copies of a file do not give the same one to different pieces, so copies that grew apart can be joined line by line. With `*.hema merge=union` in `.gitattributes`, git does it alone. A piece changed in both copies comes out twice under one name, and that is the mistake that says both lines.

Side 0 of a wall is the one on your right going from `a` to `b`, side 2 the one on your left, and both are measured from the point `a` that was given, not from the outer corner; side 0 of an outline goes from its first point to the second, side 1 from there to the third. A lying `rod` of `rect` has side 0 on the right and side 1 on the left; an upright one counts them like its outline. The sides are those of the first solid that the piece adds, and so is how thick a door or a window finds it. That is why a wall made with `box` counts them round its outline, and its side 2 is measured from `b`: make it with `prism(band(a, b, thick), 0, high)`, or stand things on its side 0. A piece stands on an upright side: one that faces up or down holds nothing, and says so.

## Versions

```
hema 1
```

A line like this outside the pieces says which version of the language a file is written in. New files carry it. There is only version 1 so far.

- A file without the line is read as always, and Hemaform does not add it. Write it by hand to have its version checked. Said twice, as when two copies are joined, it is still fine.
- The number goes up when the language gains or changes something that an earlier `hemaform` cannot read.
- A file with a higher number than `hemaform` knows is not opened, and the mistake says to update it. Studio does not write over such a file.
- A lower number opens the same while `hemaform` still reads that version. When it no longer does, the mistake says so, and this section will say what to change in the file.
