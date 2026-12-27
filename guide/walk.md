# Walk: rooms without a way in, edges to fall off, walls too low and railings in the air

`hemaform check FILE` walks through every project that has rooms, as a person would, and warns of five things:

```
warning  room@bed: no door, gap or stair leads into Bedroom
warning  slab@upper: one can fall 2.90 m off its edge, along some 28.0 m between (-150, -150, 2700) and (8100, 6150, 2900): put a railing or a wall there
warning  door@back: the door at (3000, 0, 2900) opens on a drop of 2.90 m: put a floor or a railing behind it, or a room with use: "open edge" if it is a lift
warning  wall@south: it stops 200 mm under slab@upper: make it reach, or draw what goes between
warning  edge_railing@guard: it stands on nothing in 6 of 10 spots, the first near (3000, 2400, 2900), where straight_stair@stair opens solid_slab@upper: move one of the two, or draw a room with use: "open edge" there if it is meant to hang
```

- The first is a room that nobody can enter. Rooms that only lead into one another are told together, `leads from outside into Bedroom and Bath`, and so is a whole floor that no stair reaches.
- The second says which piece one stands on, how far down it is, about how long the open edge is and the two corners of the box around it, to some 150 mm. It also finds the open side of a stair, the hole it goes through and the end of a stair that arrives nowhere. Edges less than 450 mm apart are told as one: after you mend one, run `check` again.
- The third is a door of an upper floor with nothing behind it. Of a piece with several doors only the worst is told. A railing drawn inside the piece of the door looks like its leaf: make it a piece of its own.
- The fourth is a wall along the outline of a room that touches nothing over it, 30 to 400 mm short of the slab, the beam or the roof it should reach. Rafters or a beam that rest on it are enough, and so is a ceiling at its height or lower. A higher wall that crosses over it hides the gap. A wall lower than 2200, or thicker than some 500, is not told.
- The fifth is a railing, a wall or a piece of furniture that would stand on a floor if another piece did not open it there, as when a stair is made wider and the railing round its hole stays where it was. A spot is a post, a leg or some 600 mm of a wall, at the lowest height of the piece. One spot alone is not told unless it is half of them, and neither is what is lower than 600, what hangs on a wall with `on: face(…)`, what carries water or current, what a slab, a beam or a wall holds by the side no more than 60 mm away, or a stretch of less than two metres held at both ends. The hole has to go down one metre or more to the ground: over a cellar it is told when what opens it goes down too, as a stair does, and not when it only opens the slab. A lamp, the cabin of a lift or a bridge over the hole is told too: a room with `use: "open edge"` there says that it is meant, and says it for every floor above that room. This one needs no `room`, and looks at a project of any size.

The walk begins in each room of `hemaform rooms FILE` and on every stair that has a `measure "stair riser"`, and takes steps of up to 250 mm. So a project without a `room` gets none of the first four warnings, and `check` says in its last lines that it did not look. One with rooms on one floor only is looked at from there: draw them all, as [Levels and rooms](levels.md) says, before you trust the silence.

- **Doors.** One goes through a door, open or shut. It is a door when it hangs on a wall and keeps some room `free`, like the usual `door`, those of the folder `pieces` and its `wall_opening`, or when it has a measure whose name starts with `door`. Without either, a gate drawn from wall to wall closes the way like one more wall. A lid over a hatch is a door too:

```
piece gate(a: point, b: point, high = 2200, finish = #8a6a4a) {
    open prism(band(a, b, 300), 0, high) from wall
    add prism(band(a, b, 60), 0, high) in finish
    measure "door width" = length(b - a)
}
```

- **Edges.** A drop of less than one metre is not told, and neither is one with something in the way that stands more than 250 mm over the floor: how high a railing has to be is for the [norms](norms.md). The drop goes down to what is under it: another piece, the survey, or the ground, which without a survey is at the height of the line `ground = -150`, or at 0 without that line when the project reaches down to there.
- **Open on purpose.** Give `use: "open edge"` to the room of a loading dock, a stage, a pool or a carport: none of its edges is told, on either side, nor the walls round it that stop short unless another room touches them, so look at the ones that do want a railing yourself. A room has one use, so one that needs another for the norms keeps its warning. A lift is said the same way, once for all its floors:

```
room@lift([(2000, -1800), (3600, -1800), (3600, -100), (2000, -100)], name: "Lift", use: "open edge")
```

- **Not expected to have a door:** a room with `high: 0`, like a patio, one for `"light well"` or `"kitchen light well"`, one for `"open edge"` and one of less than 1 m².

When it is not sure it says nothing:

- A window, whatever else hangs on a wall and a small thin piece do not close a room, and a gap of some 200 mm already counts as a way out. So a wall that ends a little short of the next one is not told.
- A hole in the floor counts as a way up and down between two rooms, also without a ladder.
- In a house turned on the plan, a door narrower than some 800 can hide the edge right behind it, or the drop it opens on.
- Ground floor with no room drawn over it counts as outside.
- A project whose rooms add up to more than 12 000 m², without counting those with `high: 0`, gets none of the first four warnings, since the walk would take long. `check FILE` says so in its last lines. `set`, `add`, `remove`, `rename` and `compare` leave them out on both sides when one of the two passes that size, and say so under the changes they list. Check each building in a file of its own.

Studio does not show these warnings.
