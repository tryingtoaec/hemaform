# Walk: rooms without a way in and edges to fall off

`hemaform check FILE` walks through every project that has rooms, as a person would, and warns of two things:

```
warning  room@bed: no door, gap or stair leads into Bedroom
warning  slab@upper: one can fall 2.90 m off its edge, along some 28.0 m between (-150, -150, 2700) and (8100, 6150, 2900): put a railing or a wall there
```

- The first is a room that nobody can enter. Rooms that only lead into one another are told together, `leads from outside into Bedroom and Bath`, and so is a whole floor that no stair reaches.
- The second says which piece one stands on, how far down it is, about how long the open edge is and the two corners of the box around it, to some 150 mm. It also finds the open side of a stair, the hole it goes through and the end of a stair that arrives nowhere. Edges less than 450 mm apart are told as one: after you mend one, run `check` again.

The walk begins in each room of `hemaform rooms FILE` and on every stair that has a `measure "stair riser"`, and takes steps of up to 250 mm. So a project without a `room` gets no such warning, and one with rooms on one floor only is looked at from there: draw them all, as [Levels and rooms](levels.md) says, before you trust the silence.

- **Doors.** One goes through a door, open or shut. It is a door when it hangs on a wall and keeps some room `free`, like the usual `door` and those of the folder `pieces`, or when it has a measure whose name starts with `door`. Without either, a gate drawn from wall to wall closes the way like one more wall. A lid over a hatch is a door too:

```
piece gate(a: point, b: point, high = 2200, finish = #8a6a4a) {
    open prism(band(a, b, 300), 0, high) from wall
    add prism(band(a, b, 60), 0, high) in finish
    measure "door width" = length(b - a)
}
```

- **Edges.** A drop of less than one metre is not told, and neither is one with something in the way that stands more than 250 mm over the floor: how high a railing has to be is for the [norms](norms.md). The drop goes down to what is under it: another piece, the survey, or the ground, which without a survey is at the height of the line `ground = -150`, or at 0 without that line when the project reaches down to there.
- **Open on purpose.** Give `use: "open edge"` to the room of a loading dock, a stage or a pool: none of its edges is told, on either side, so look at the ones that do want a railing yourself. A room has one use, so one that needs another for the norms keeps its warning.
- **Not expected to have a door:** a room with `high: 0`, like a patio, one for `"light well"` or `"kitchen light well"`, and one of less than 1 m².

When it is not sure it says nothing:

- A window, whatever else hangs on a wall and a small thin piece do not close a room, and a gap of some 200 mm already counts as a way out. So a wall that ends a little short of the next one is not told.
- A hole in the floor counts as a way up and down between two rooms, also without a ladder.
- A door that opens on a drop is not told, as it can be the one of a lift, and a narrow door in a house turned on the plan can hide the edge right behind it.
- Ground floor with no room drawn over it counts as outside.
- Of a project with more than some 25 000 m² of rooms it looks at the first ones only.

Studio does not show these warnings.
