# Levels and rooms

```
level ground_floor = 0 as "Ground floor"
level upper = 2900 as "First floor"

for l in levels() {
    slab([(0, 0), (8m, 0), (8m, 5m), (0, 5m)], level: l[1])
    wall((100, 100), (7900, 100), level: l[1])
}
wall@middle((5m, 200), (5m, 4900), level: upper)
room@bed([(200, 200), (4900, 200), (4900, 4800), (200, 4800)], name: "Bedroom", level: upper, floor: "boards")
```

`level WORD = HEIGHT as "NAME"` outside the pieces names a floor of the building, by the height of its finished floor. The name in quotes is what drawings write, and without it the name is the word.

- The word is a number in what is placed below that line, inside the pieces and in the levels over it: `level: upper`, `base: upper - 200`, `upper + 900`. `ground`, `north`, `soil` and `place` take their own numbers.
- To raise a floor, change the height in its line: everything written with the word goes with it, and nothing else does. So write a level over the one below, `level roof = upper + 2800`, and a wall as high as its storey leaves, `high: upper - ground_floor - 200` under a slab of 200. A height typed as a number stays where it was, and `check` cannot tell that you did not want it there. In Studio the card of the floor raises it and takes along what is on it with a number too: [the window](window.md).
- In Studio, a piece that you put on a floor is saved with its word, and one whose `level:` was typed as a number keeps the number. Any other size or point written with a word becomes a number there. When you take out the whole line of a level, or give it another word, what stood on it stays at its height. The same goes for what someone else put on it, when Studio joins two copies of the file. Erased letter by letter it goes through 290 and 29 on the way, and what stands on it with it, until the line is gone: then it is back at the height it had when you began to erase there. Putting the line back does not tie to it what stood there; undoing does.
- The top of the last storey can be a level too, like `roof`, to write the walls under it. It is then one more storey, the one with `l[2] == 0`: leave it out where you want only the floors, `if l[2] > 0`.
- With levels, the building has those and no others: they are the storeys of the IFC and what `levels()` lists. A slab at `level: 2850` belongs to the level at 2900, since a piece goes in the highest one that starts no more than 500 mm above it. Without any, each height that some piece has as its `level:`, and each one with the floor of a room, counts as one, called `Level 2900`.
- Two levels cannot have the same height or name, and a level cannot be called like a material, a survey or a `let` outside the pieces.
- `level(at, high: 620)`, the piece that writes a height, is another thing and stays as it was.

## Floors that are the same

Floors that are the same are written once, in a `for` over their levels:

```
for l in [first, second, third] {
    wall@north((0, 0), (8m, 0), level: l)
    window@bed(on: face(@north, 0, 1500, 0))
    if l == third { window@high(on: face(@north, 0, 5m, 0)) }
}
door@terrace(on: face(@north_third, 0, 3m, 0))
```

- Each name takes the word of its floor: `north_first`, `north_second`, `north_third`. Inside the `for`, `@north` is the one of the same floor; outside it, write `@north_third`.
- What is different on a floor goes in an `if`, or on a line of its own outside. A name inside an `if` or another `for` stays as it is written, `@high`, so it can only be on one floor.
- One more floor like them is one more word in the list, and `hemaform repeat building.hema third fourth` puts it there, with the level and what is written outside. What stands outside on a wall of the `for`, like `door@terrace`, it only names: write the one of the new floor.
- The list has the words of two levels or more, written above it: with one alone, or with numbers, names stay as they are written.
- `hemaform set`, `rename` and `remove` do not change what is inside: it is changed by hand, on all its floors at once.

## One floor more

```sh
hemaform repeat building.hema second third a_2_=a_3_ F-2=F-3
```

It writes the floor of the level `second` again over it, on a new level `third`, in the files where its pieces are, and raises the levels over it. The new floor is as high as the one it copies: up to the next level, or to the finish of the next floor when its slab has a level of its own, up to 150 mm lower. When another level is less than 500 over the one it is measured to, like a roof over its ceiling, the output says to which. A level measured down from another, like `level ceiling = roof - 300`, is no floor. Take a floor that has another like it below and the roof over it, when there is one. Give it the file that includes all the others: one beside it that shares the levels and is not part of `FILE` is only named.

- **What is copied**: every piece with `second` in its line, what stands on those, and what is on that floor by its heights without saying `second`, which gets `level: third - second`. A piece belongs to the floor of its own `level`, also when that is a number or comes from another floor, like `level: 5600` or `level: first + 2800`, and also when it hangs under it, like a beam. A level up to 150 mm under a floor is that floor before its finish: `level: first + 2750`. What says a level less than 500 mm lower, like a yard or the slab of `second` before its finish, stays there and is named. A stair from the floor below whose line says `second` is copied one floor up, unless another goes up from there in the same place. A `let` of a height on that floor is copied when a copy uses it.
- **What is not**: a wall, a column or a pipe that starts on a floor below, also when it says `second`. It is named, and so are what goes through the floor and what reaches it from below by its heights alone, like a deep beam drawn between two points, unless the floor that is copied has its like.
- **What was there** keeps its size: in a line that measures `roof - second`, `roof` becomes `third`, and `roof - third` is the copy.
- **What goes up**: all that is written with the levels over it. A ceiling at `roof - 300` goes with the roof and leaves `second` without one: it is named, and `second` needs its own. What is over the roof with plain heights gets `level: third - second` too.
- **Names**: `a_2_=a_3_` changes that wherever it is in the names and the texts of the copies, and several can be given. A name that stays the same gets `_third` at its end. When that name is for the copy of another piece, like that of `beam_second` when `beam` is copied too, it is `beam_third_2`. `second` becomes `third` in names, texts and comments, also inside `"Second floor"`. Give each circuit its new name too, `21=31 22=32`, since two panels cannot begin the same one: `"2100"` stays as it is.
- **Once more**: the new floor can be copied in its turn, `hemaform repeat building.hema third fourth a_3_=a_4_`, as many times as there are floors to add. Copy the highest one each time: `second`, which now has its copy over it, is refused when a line says how far it was lifted from `second`. A floor under it can be copied, and what was already copied goes one floor up. Write a level by its word, `level: second`: a piece that says `level: second - ground` is taken for one that was lifted. No copy is written over what is there: a line that says `second` only in a size, like a beam of the floor below with `top: second - first - 200`, stays as it is.
- **Lists**: `[first, second]` becomes `[first, second, third]`, so a `for` over it goes through the new floor, and so do `[second - 150, roof - 150]` and `heights: [first, second, roof]` of a section. A `for` with a line for `second` and another for what stands on the next floor is named and not copied: add the lines of `third` to it. Inside a `for l in` such a list, `if l == roof` stays as it is. In a list of lists each one that speaks of `second` and of no level under it is written again for `third`.
- **Sheets**: a sheet whose views are all of that floor is copied with the next free number, and it is named. A plan on a sheet with others is only named: write the new one where it fits.

Then it says what is left, and that is by hand:

- What goes through the floor and ends where it ended, like stacks, risers, feeders, rain pipes and ladders: make them longer. `check` says which pipe goes nowhere.
- What was there and is not the same now, because its line measures from the level over `second` and does not say `second`: a column from the ground to the roof should, a wall of the floor below should not. Every piece is compared with what it was by the box it fills, so look inside a rack or a stair that measures the height of a floor.
- A height written down from the roof, like `let eave = roof - 300`: what uses it stays on the old floor and its copy goes to the new one. Take out the old gutter.
- What the floor under a roof has and one under another floor does not, on the old floor and on the new one: the tops of walls, vents, a beam in place of a parapet. `hemaform clashes FILE` finds them, and the floor below is the one to copy from.
- What a beam carries when its `dead` and `live` are numbers in its line, and the footings: `hemaform loads FILE` says which do not hold. It looks at [earthquakes](quake.md) only in regular buildings of brick walls, when a line asks.
- The water: a tank one floor higher may need a pump. `check` says so.
- Elevations and sections whose height is a number, texts like `"+5.70"`, and pieces that say `second` inside.

## Rooms

`room` of the usual pieces is a room: its outline, its name and its height from floor to ceiling. It takes no material. It writes its name and its area lying on its floor, so a plan shows the rooms of its own level; `right` and `up` move that text, off a table or a toilet. `floor`, `walls` and `ceiling` are its finishes, as text for a table.

- Draw it along the inner faces of its walls: the area is that of the outline. When all the walls round it have one thickness and their middles are known, `inset(edge, thick / 2)` is that outline, with their plaster counted in `thick`.
- Under a ceiling that slopes give the mean height, or the one the norm asks for. `high: 0` is for what has none, like a patio or a terrace: `hemaform rooms` adds those apart.
- `use` is what the room is for, like `"room"`, `"bath"` or `"passage"`: with a line of `norms`, its height, its width and its windows are looked at. See [Norms](norms.md).
- With rooms, `hemaform check` also says which of them nobody can enter, where one can fall and which wall stops short of its slab: see [Walk](walk.md).
- A room is on the level its floor is at, by the same 500 mm.
- `hemaform rooms FILE` lists the levels and the rooms of each, with area, height and finishes, and says where a floor is not at the height of its level. `--json` adds the outline and the perimeter.
- `hemaform check` warns when a wall stands on the outline along most of one side, when three quarters of the room are lower than its height or have a slab over their floor, and when two rooms are in the same place. Columns, furniture, wardrobes and walls that end inside a room are no mistake, and their area is not taken off; only in a passage, with a line of `norms`, does `check` tell of what takes more of its width than the norm lets. A side of less than 500 mm gives no warning.
- It warns too when the walls round a room that you drew close another outline, because one was moved by 60 mm or more, and says the area they close. Then draw it again or change it for a `room_at`. A part of an open space is no mistake when the rest of it is a room too, or is bigger than half of it, and neither is an outline that leaves out a niche or the hole of a stair, or that takes in a wardrobe from wall to wall. A side cut off by glass, by boards of less than 50 mm or by a wall of more than 500 mm is not told, and a wall that was moved almost to the other end of the room may not be either, so look at the areas after a big change.

`room_at` is the same room from a point of its floor. It finds the inner faces of the walls round that point, and when you move a wall its outline, its area and everything that reads them follow:

```
wall@south((0, 0), (8m, 0))
wall@east((8m, 0), (8m, 5m))
wall@north((8m, 5m), (0, 5m))
wall@west((0, 5m), (0, 0))
wall@between((5m, 100), (5m, 4900))
room_at@living((2m, 2m), name: "Living", high: 2700)
room_at@kitchen((6500, 2m), name: "Kitchen", high: 2700)
```

- A wall is what stands from the floor to the ceiling, `high` over the point, up to 60 m from it: `high` greater than the walls leaves the room without any. So low walls, railings and furniture are not seen, and a column against a wall or a wardrobe up to the ceiling take their place off the room. What stands free inside, like a column, is not taken off.
- Doors, windows and what another piece opens in a wall do not open the outline. A doorway left as a gap between two walls, or cut inside the piece of the wall, does: make it one whole wall with a door in it.
- When the walls do not close, there is no room and `check` says why: how wide the gap is, where and between which walls, or which wall does not reach the ceiling. A gap of 10 mm or less counts as closed, and so does a wall that misses the ceiling by a twentieth of the height or less.
- When a gap or a low wall joins two rooms, both take the whole space and `check` says which wall or gap it was. With a point in only one of them, it says when more than 1 m² of the room is behind a wall that misses the ceiling by up to a tenth of the height.
- In Studio, a room follows the wall when you let go of it, not while you drag it.
- For a part of an open space, or a terrace without walls, draw the outline with `room`.

In a piece of your own, `room OUTLINE to HIGH as NAME from LOW with ROWS` makes one. `HIGH` and `from`, where its floor is, are measured from the `level` of the piece, and `ROWS` is a list of pairs like `[["Floor", "tile"], ["Walls", "paint"]]`; both can be left out, and `for USE` says what it is for, as `use` does. So a flat can bring its rooms with it:

```
piece flat(at: point) {
    along at to at + (1m, 0) {
        room rect(0, 0, 4m, 3m) to 2400 as "Bedroom"
        room rect(4100, 0, 2m, 3m) to 2400 as "Bathroom" with [["Floor", "tile"]]
    }
}
```

`walls_round(point, high)` is the outline that `room_at` finds, for a piece that writes its room its own way or counts with it. Nothing can be built with it, because the walls come first:

```
piece tiled_room(at: point, name = "Bathroom", high = 2400) {
    let edge = walls_round(at, high)
    room edge to high as name with [["Floor", "tile"]]
    measure "floor to tile" = area_of(edge)
}
```

`area_of(outline)` is its area in m² and `middle(outline)` a point well inside it, also in an L, to write something there. `levels()` and `rooms()` are lists to draw and to make tables with: see [Sheets](sheets.md).
