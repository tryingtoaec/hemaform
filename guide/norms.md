# Norms: the rules of a country, a city or a client

```
norms = "peru" for "house"
```

With a line like this outside the pieces, `hemaform check` and the app also warn about what breaks the norms of that country. Each warning says the norm, the article, what it asks and what there is: `A.010 art. 23.2.c: stair riser at most 180 mm, and here it is 200 mm`. From the terminal it also says which size to change, and where it is measured when no size alone was found to mend it. A file without the line hears of no norm.

The program has `"peru"` and, for places open to the public in the United States, `"ada"`: `hemaform help us-norms`. `"peru"` has rules of A.010, A.020, A.120, A.130 and IS.010 of its building code, the RNE, and what `hemaform help pipes` tells of, with E.060 and E.070 for the pipes inside the structure, and those of its electrical code in `hemaform help wiring`. The use is `"house"` for one family, `"apartments"` for two or more, `"hotel"`, `"office"`, `"shop"`, `"school"`, `"health"`, `"community"`, `"industry"`, `"recreation"` or `"transport"`. A file has one use.

- `hemaform norms` lists every rule with its article, the uses it is for, the words of the norm in Spanish and the link to its official text.
- `hemaform norms FILE` says which rules of its use are met, which are broken, which are out of range, like the one for a drop of 11 m in a house of 3 m, and which found nothing to measure. `check` ends with the count, and names the measures that no rule asks for or that miss the one they need.
- A thing that is missing breaks no rule: without a railing, the rules of guards are only not measured. With rooms drawn, `check` does say where one can fall and which room has no door: `hemaform help walk`. Read what `hemaform norms FILE` could not measure before you call a project done.

A rule only sees what a piece says it measures. In the library `stair`, `door`, `window` and `room` do. A file keeps its own copy of those pieces: one made before has to get the `measure` lines, by copying the pieces from a new file. In a piece of yours, name the measure as `hemaform norms` writes it:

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
piece balcony_railing(a: point, b: point, high = 1020, gap = 100, drop = 3m) {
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

- `guard height` goes from the finished floor to the axis of the handrail, half its thickness below the top, as A.120 measures it; A.010 only says from the floor. `drop = 3m` is only where it starts: write how far one falls in each place, since the height asked for depends on it. `guard gap` is the clear space between bars. On the flight of a stair measure `"stair guard height"`, upright from the edge of a step. A stair inside a home needs a handrail at 1000 on one of its sides, by A.020: say `home: true` in those of `pieces/`, or measure `"handrail height inside a home"`. One with no rail measures nothing, and nothing tells. On a roof measure `"roof guard height"`.
- Lengths are in millimetres and slopes in percent. A name no rule asks for is not a mistake, but look at it: it may be misspelt, or belong to another use.
- Some rules hold only with another measure, like the height of a guard with its `guard drop`, how far one would fall. Write that one before, in the same piece. Without it the rule judges nothing, and `check` names the one that is missing. With `--json` that text is in `norms`.
- The width of a `door` is that of its opening, frame included. It takes `into`, what it is for: `"entrance"` is the door of a dwelling, `"building"` the main door of any other building, also of one with apartments. `"room"` is for bedrooms, living rooms and kitchens, `"bath"` and `"accessible bath"` for those, and `"shared inner"` for the inner doors apartments share. Without it only its height is looked at. A.010 lets a certified fire door be lower: take the `measure "door height"` line out of a piece for it.
- `window` takes `guarded: true` when its glass below one metre is fixed or has a rail. Its sill counts from the foot of the wall: `on.up` is how high on its face a piece was placed.
- A stair in a dwelling is taken as open on one side, or as two flights with no wall between. A flight between two walls, also one of two with a wall between them, should also measure `"stair width between walls"`.
- In `"apartments"` what the neighbours share has names of its own, like `"shared stair width between walls"`, `"shared guard height"` and `"shared ramp slope"`. Take them for the whole railing: `"shared guard drop"`, `"shared stair guard height"` and `"shared guard gap"`. The ramp ones are for the entrance hall, and for the rest where the building must have a lift; any other ramp uses the plain names. `"outside stair width between walls"` is for the one that only serves two dwellings.
- A ramp rises and runs from one landing to the next. The table of A.120 ends at 720 mm of rise, so split one that rises more in a building it covers; past that only the 12 % of A.010 is looked at.
- Do not measure a `guard` where the norm asks for none, as in a loading dock or a curtain wall.
- What has `existing: true` is not looked at, also inside another piece.

## Rooms, passages and windows

```
norms = "peru" for "house"

brick_wall@front((0, 0), (4m, 0), thick: 150)
sliding_window(on: face(@front, 0, 2m, 0), wide: 2000)
room@bed([(75, 75), (3925, 75), (3925, 3m), (75, 3m)], name: "Bedroom", use: "room")
```

A `room` is judged by its `use`, what it is for. Without one no rule looks at it, and `check` names those that do not say it, as it names, in dwellings, the doors without `into`. A door to a garden or a terrace stays in that list: no rule here asks for its width.

| `use` | What it is | What is looked at |
|---|---|---|
| `"room"` | where one sleeps, sits, cooks, eats, studies or works | height and fresh air; in dwellings, daylight too |
| `"inner room"` | outside dwellings, the same with mechanical air instead of windows | height |
| `"bath"` | a bathroom | height |
| `"utility"` | what the norm lets go without a window: laundry, hall, basement, control or pump room | height |
| `"store"` | a store, or a room for machines | height |
| `"passage"` | a passage inside a home, or any in another building | height and width |
| `"service passage"` | outside dwellings, one that leads to stores, machines or toilets | height and width |
| `"aisle"` | the way between the shelves of a shop | height and width |
| `"waiting"` | outside dwellings, a waiting room | height |
| `"passage to 2 homes"`, `"passage to 4 homes"`, `"shared passage"` | in `"apartments"`, what up to two or four homes share, and any other common way | height and width |
| `"light well"`, `"kitchen light well"` | in a `"house"`, the patio with `high: 0` that lights bedrooms and living rooms, or only kitchens and laundries | width |

- The height is the `high` of the room, so write the real one: `check` warns when what covers it is lower than that. Under a slope, a dwelling is judged by its mean height, and where the ceiling meets the wall it cannot go under 1.80 m, which is not looked at. For other buildings A.010 has no mean height: who signs the project gives the reason for the low part.
- A.010 lets a store have 2.00 m in every use, and A.020 does not repeat it for dwellings.
- In a shop or a place of recreation the 3.00 m are only looked at in `"room"`, `"inner room"`, `"aisle"` and `"waiting"`, and in transport only in `"waiting"`, because the article can be read in more than one way for the rest. In an industry the only height looked at is that of a `"store"`, and the width of a `"passage"` only when it says its `people`.
- The width is the narrowest place between two walls that face each other, as the outline has them, so draw it along their inner faces. An outline with no two walls face to face, as a triangle or a round hall, has no width to look at, and nothing tells. A recess less deep than wide is not counted, nor a narrow place between two corners or beside a round column. A box or a hose cabinet on the wall may take up to 150 mm of a passage: leave it out of the outline. `check` tells when a piece, a column too, stands in a passage farther than that from its walls, at 1200 mm over the floor or half its height. A wall with a door across the passage is told too when it leaves more than that beside the door. What has only colours, like a `person` or a `sofa`, is not looked at.
- Daylight is the holes of the windows to the outside, in percent of the floor, and fresh air the part of them that opens: half of a sliding window of two leaves, all of a casement, nothing of a fixed one or a skylight. The windows of a room are added up, though A.020 asks for one opening of 5 %. A window with `guarded: true` counts whole: if its lower glass is fixed, it opens less than that.
- A window counts for the room on one side of its hole, up to 600 mm from it, when there is no room with a ceiling on the other side; one along several rooms is shared among them. A window that starts over the `high` of a room, up to 500 mm, lights it as in a sloped room, when its wall starts lower than that `high` and it opens into no other room: nothing tells when the ceiling is flat and hides it. Between two rooms, both lower than the window, it goes to the taller one, as over a lower roof, and to neither when they are as tall: for a high window between two rooms, check it by eye. When rooms share a sliding window, its fresh air goes to those in front of the half that is drawn open. So a patio or a terrace is a room with `high: 0`, also under a clear roof open at its sides, or none at all. Nothing tells when a roof is built over a patio, or when a window looks into the land of a neighbour.
- Kitchen, dining and living in one open space are one room, with one outline: the norm lets one window serve them all. In a dwelling, a laundry, a hall or a bathroom without a window needs mechanical air or a duct, which is not looked at.
- Windows say their light themselves. One copied before they did, or made by you without these lines, lets in nothing for the rooms round it, and `check` says so when none in the file does. Write the hole, and the part of it that opens:

```
measure "daylight" = box(-wide / 2, sill, -deep, wide, high, deep)
measure "fresh air" = box(-wide / 2, sill, -deep, wide / 2, high, deep)
```

In a piece that makes its rooms, `room OUTLINE to HIGH as NAME for USE`.

## The area of a home, light wells and ways out

```
include "rooms.hema"
norms = "peru" for "apartments"

home@flat(rect(0, 0, 8m, 6m))
light_well@well((0, 6m), (4m, 6m), deep: 3200, high: 9m, sides: 4)
room@out(rect(0, 12m, 12m, 1200), name: "Way out", use: "shared passage", people: 60)
```

`home` and `light_well` are in `pieces/rooms.hema`, whose `room` takes the place of the one a new file brings: delete that one.

- `home` takes the roofed area of one home, along the outer faces of its walls and the middle of those it shares with the next one, as A.010 art. 9 counts it, and `others`, a list with the outlines of its other floors. In a `"house"` it is 25 m² or more, what A.020 asks of one that starts small and will grow. In `"apartments"` it is 40, or 16 with `single: true`, for one of collective use, made for single people and not for a family. Homes of a program of the State follow rules of their own. Leave out eaves, balconies with no roof and pergolas.
- `light_well` is the patio of a building of `"apartments"`. `a` and `b` are the ends of the wall with the windows and the patio is to its left. `deep` is how far the wall in front is, or the edge of the land. `high` goes from the sill of its lowest window to the top of the parapet of the lower of these two walls. Always say it: without it `check` only tells that it is missing. `sides` is how many of its four sides are walls of this building, `homes: 2` is for a building of two, and `kitchens: true` for a patio that only serves kitchens and laundries.
- Its depth grows with that height, by stretches of 18 m, and its other side is half of that or more. Neither goes under 2.10 m, or 2.00 and 1.80 in a building of two homes: the norm can be read as asking that of the depth alone, and here both sides are held to it. Where another wall has windows too, put a second `light_well` along it, with `name: ""`. The norm lets one side be up to 20 % short when the other makes up for the area: `check` warns all the same, and who signs says so.
- In a `"house"` the patio is a `room` for `"light well"`, as above.
- `people` in a `room` is how many leave by that passage. By A.130 art. 22 it needs 5 mm for each, 13 in `"health"`, up to the next 600, and 1200 at least; in an office, 900 where it leads to a way out inside the building and takes less than 50. Say it only in the passages that are a way out, never in those inside a home, and count everybody of the floor who goes that way. A.020 counts 2 people for a home of one bedroom, 3 for two, 4 for three and one more for each other bedroom, and 1 for each bedroom of collective use. In a piece of yours, `measure "people" = 60` goes before the `room` it is for, and holds for those after it. For other buildings the number is in the norm of the use, A.030 to A.110. The 13 are those of art. 24 for doors and ramps of a place of health or a home for the elderly without sprinklers, and art. 22 works out a passage as a door. `check` always counts them: with sprinklers 5 are enough, and who signs says so.

These are some rules and not the whole norm: `0 broken` does not mean that a project complies, and who signs it answers for the rest. The plan of the town, fire, exits, the space between the buildings of a group, how wide doors and stairs must be for the people who leave by them and the places to turn a wheelchair are not looked at. Nor are the norms of each use, A.030 to A.110, which may ask for more.

`hemaform help own-norms` says how to write others. In those of the program a rule goes in only with its article, read in the official text.
