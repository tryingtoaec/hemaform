# Pieces ready to use: walls, slabs, stairs, roofs, doors, furniture

`pieces/` has pieces ready to use, each built of what a builder buys: bricks, bars, studs, boards. `hemaform pieces .` puts their files in the folder of the project, since `include` reads from the same folder, and leaves as it is one of them that you changed, while it keeps half of its pieces. Give other names to the files of the project: when one is called like a file of the table below, such as `structure.hema`, nothing is written until it has another. Include them all or only what is needed:

```
hema 1
include "all.hema"

ground_slab([(0, 0), (6m, 0), (6m, 4m), (0, 4m)])
brick_wall@front((80, 80), (5920, 80))
gable_wall((80, 4m), (80, 0), base: 2600, coat: 15)
gable_fill((80, 4m), (80, 0), base: 2600, coat: 15)
gable_roof([(0, 0), (6m, 0), (6m, 4m), (0, 4m)], base: 2600)
```

Change their sizes where they are placed. Those of `structure.hema` say it when a size that has to be there, like the thickness of a footing or the width of a column, is 0 or under. To change one inside, copy it into the project under another name. A file that already has a material or a piece of the same name, has to drop its own: from one that `hemaform new` started, take away its `material` lines and the pieces `room` and `room_at`.

For a few pieces, or in a project that already has its own, `hemaform pieces house.hema hinged_door railing` writes only those at the end of the file, with the pieces and the materials they use, and says how each one is written. It also has those of `hemaform new`, like `wall`, `paper` or `plan`.

- What the file or what it includes already has stays and is used: a door made of `wood` takes your `wood`, measured as you say. When you have another piece of the same name that lacks something, the ready one comes as `ready_plan`.
- They are a copy, yours to change. Those of an included file are the same for all who include it.
- A file that does not open because it places a piece it lacks takes it too, and the answer ends with what still stops it.
- In a project of several files, write them in the one that the others include, like `base.hema`. When a file beside it includes it and would have two of the same name, nothing is changed.

| File | Pieces |
|---|---|
| `materials.hema` | the materials all the others use |
| `structure.hema` | `concrete_column` `round_column` `concrete_beam` `rebar_cage` `pad_footing` `strip_footing` `pile` `solid_slab` `ribbed_slab` `ground_slab` `retaining_wall` `steel_beam` `steel_column` `cross_brace` `timber_post` `timber_beam` `joist_floor` `stud_frame` `raft_footing` `bearing_plate` `pool` |
| `walls.hema` | `brick_wall` `confined_wall` `block_wall` `stud_wall` `partition` `concrete_wall` `curved_wall` `sandwich_wall` `gable_wall` `gable_fill` `vault_wall` `vault_fill` `vault_face` `stud_gable` `brick_face` `brick_panel` `cover_strip` |
| `stairs.hema` | `straight_stair` `corner_stair` `return_stair` `open_stair` `spiral_stair` `concrete_ramp` `railing` `timber_railing` `glass_railing` `edge_railing` `flight` `headroom` |
| `roofs.hema` | `slope_roof` `gable_roof` `hip_roof` `vault_roof` `flat_roof` `skylight` `scupper` `truss` `truss_roof` `gutter` |
| `openings.hema` | `hinged_door` `double_door` `sliding_door` `garage_door` `industrial_door` `fixed_window` `sliding_window` `casement_window` `floor_opening` `wall_opening` `niche` `lintel` `framed_opening` `curtain_wall` `glass_screen` |
| `fixtures.hema` | `toilet` `basin` `shower` `bathtub` `laundry_sink` `cabinet` `worktop` `fridge` `cooker` |
| `pipes.hema` | `drain` `vent` `water_pipe` `chase` `pit` `floor_drain` `cleanout` `inspection_box` `water_meter` `water_tank` `cistern` `pump` `water_heater` `valve`, told in `hemaform help pipes` |
| `wiring.hema` | `conduit` `outlet` `light_switch` `lamp` `wall_lamp` `junction_box` `breaker_panel` `energy_meter` `earth_rod` `wiring_plan` `wiring_legend` `one_line`, told in `hemaform help wiring` |
| `rooms.hema` | `room` `room_at` `home` `light_well` `floor_finish` `hung_ceiling` `parking_space` `lift` |
| `furniture.hema` | `bed` `table` `chair` `desk` `sofa` `tree` `person` `car` |
| `all.hema` | includes the ones above |
| `drawings.hema` | `paper` `plan` `section` `detail` `cut_names` `elevation` `around` `through` `opening_tags` `rises` `cut_mark` `overview` `sheet_list` `opening_table` `room_table` `description_table` `specification_table` `structure_table` `load_table` `revision_table` `budget_table` `quantities` `dimension` `chain` `axis` `axis_grid` `label` `tag` `level`: those of `hemaform help sheets`, for a file that did not start with `hemaform new`. It is not in `all.hema`: write `include "drawings.hema"` too |

## Walls, columns, beams, slabs and footings

- Walls go from `a` to `b` along their middle, stand from `base` up `high`, and meet in corners: start and end them half their thickness inside the outline of the house, 80 for a `brick_wall`. Where one ends against the side of another, end it at that face and not at its middle.
- `top` is the upper face of a slab or a beam, `bottom` the underside of a footing. Both are heights, so what is under the ground is negative. The stem of a `strip_footing` goes up to 150: give its wall `base: 150`, or the footing `top: 0`, and end the `ground_slab` at the inner face of the stem.
- `pool([(0, 0), (8m, 0), (8m, 4m), (0, 4m)], shallow: 900, deep: 1800)` is a pool: its `edge` is the inside of its walls, of any shape, `top` the finished ground round it, and `way` where its floor falls from `shallow` to `deep`. It opens the slabs it goes into, and counts its concrete, its tiles, its border and what is dug. The water reaches the border unless `free` leaves it lower, and `water: #1f6f78` gives it another colour. It has no bars: who designs it says which.
- `concrete_beam` goes between the middles of two columns; `start` and `end` are how much of it is inside them, and only its bars go in there. With `held: true` its ends rest in walls that bear, and `hemaform loads` says [whether its steel is enough](steel.md). With `framed: true` it is joined to the columns that have it too, and their bars are looked at as well. The concrete of a beam and a slab is counted twice where they are drawn in the same place: give the beam the `top` of the underside of the slab.
- `stud_frame((0, 0), (6m, 0), high: 2600, holes: [[1500, 900, 0, 2100], [4m, 1800, 900, 1200]])` is the timber of a framed wall and nothing else, 2 x 6 unless `stud` and `wide` say another, so that the structure is seen whole. Each hole is its middle from `a`, its width, its sill and its height, and gets double studs, a header and a sill. What covers it is another piece, which leaves free half of `stud` to each side of the line. It goes from `a` to `b` and no further, so in a corner end one at the face of the other. `loads` does not see it: posts and beams, or a wall that says `bearing`, are what carries. `stud_wall` has its studs, boards and lining in one piece.
- `raft_footing([(0, 0), (8m, 0), (8m, 6m), (0, 6m)], top: -300)` is one footing under the whole building, with bars both ways below and above. They run along x and y, also in a raft that is turned. The walls that stand on its `top` hand it what they carry, and `loads` says what it presses on the soil as if it were stiff. A column does not, as on a `pad_footing`: `loads` ends each column in its own foot, so add by hand what they bring. It does not look at how it bends nor at its bars: that is for who designs it. `dug` is the ground over it.
- `bearing_plate((x, y, top))` is the plate and anchors where a `truss` or a beam rests, with its upper face at the height given. It draws and counts them; who holds the truss is still told by a `support`.
- `floor_finish(edge, top: 50)` lays tiles and their bed on a slab, up to the height that is walked on. `hung_ceiling(edge, bottom: 2400)` hangs boards and channels, its lower face at `bottom`, with rods `hung` long that have to reach the slab: 300 with a slab 353 over that face.
- `lift(at, way: 90, stops: [0, 2800, 5600])` draws the car at the first stop, its rails, its counterweight and a door at each stop, from the lowest up. The shaft is yours, of `concrete_wall` or others, and so is its hole in each slab, a `floor_opening`: it takes about 200 from its doors to the car, `wide` and 200 more to each side, `long` and 250 more behind, down to `pit` and up to `above` over the last stop. The maker of the lift says the sizes that count.
- `parking_space(at, way: 90, name: "P-1")` paints the lines of a place to park, from the middle of its open side. For cars, a `concrete_ramp` with its `wide` and `thick`, and the slope that your norm lets.
- `cover_strip(a, b)` covers the joint between two buildings in a floor or a roof.
- `curved_wall(a, b, bow: 1200)` goes from `a` to `b` round an arc. `bow` is how far the middle of the wall is from the straight line between them: to the left going from `a` to `b`, or to the right under 0, up to half the distance, which is half a circle, and no longer than some kilometres. It meets the straight walls at its ends, and doors and windows stand on it by their distance along it, like `hinged_door(face(@front, 0, 1500, 0), casing: 0)`. A casing is flat: with one, the door runs into the inside of the curve, and `clashes` says so. It is all of one material, `finish`, with no bars drawn in it, and `loads` does not judge a curved wall.
- `brick_wall(a, b, thick: 400, long: 400, tall: 100, joint: 20, finish: adobe)` is a wall of adobe. `coat: 0` leaves bricks bare. The plaster goes outside `thick`: a wall of 130 with `coat: 15` is 160 from face to face, and the outline of a room goes along that face.
- `coat: 15` in a `confined_wall` plasters both of its faces outside its `thick`, as `brick_wall` does: a wall that ends against it ends at the plaster, and doors go through it whole. `loads` judges the wall by its bricks and does not count the weight of its plaster on what is under it, 60 kg/m² of wall with 15 on each side: it says so among what it did not look at. The earthquake does count it.
- `confined_wall` has a column at each end and one every `spacing` or less. `columns: [2m, 4500]` says instead where the ones between its ends have their middle, from `a`: put one where another wall meets it. That other wall stops at its face and leaves its own out with `post_a: false`, or `post_b` when it is its `b` that touches. In a corner both change nothing: one of the two walls always has the column.
- `concrete_column` and `confined_wall` send their bars down by `root` into what is under them, and do not know how thick it is: for a column on a `pad_footing` 500 thick `root: 400`, and for a `confined_wall` over a `strip_footing` the height of its stem and 300 more. On an upper floor use `root: 0`, and `lap` in the column or the wall below.
- `confined_wall`, `lintel`, `strip_footing`, `solid_slab` and `ribbed_slab` say how they carry, for `hemaform loads`. A `concrete_wall` with `bears: true` hands down the floor on it, and `loads` counts what comes down on it without judging it, nor the earthquake of a house that it helps to carry. Give the slabs `live` and `laid`, in kg/m²: `hemaform help loads`.
- `concrete_column`, `round_column`, `steel_column` and `timber_post` open the `ground_slab` they go through. For another slab, or one inside a piece of your own, write that opening: `open box(...) from floor`.
- Where a `strip_footing` ends against the side of another, `reach_a` or `reach_b` takes its stem on to the stem of the other: 175 with the sizes it has. In a corner leave them at 0, or the concrete there is counted twice.
- `shift` in `ribbed_slab` moves the ribs to the left of `way`, so that a pipe goes down through a block and cuts no rib. `over: [65, 4565]` puts bars at the top of the ribs where they cross a wall or a beam, counted along them from the edge where they start. They go `reach` to each side, 1000, with the size of `top_bar`, or of `bar` when it is not said: `hemaform loads` says [whether they are enough](steel.md). And `solid: [[(1m, 1m), (2m, 1m), (2m, 2m), (1m, 2m)]]` lays no blocks inside that outline, as under a tank.

## Doors, windows and other openings

- An opening takes the bricks, studs and bars in its way and puts nothing round itself. `beam: 200` in a door or a window brings its `lintel`, that high, with the `coat` below. Or place another piece on the same point: `lintel` in a wall of bricks or blocks, `framed_opening` in one of studs, both with the `wide` of the door or window. `high` of a `lintel` is its underside, so for a window it is `sill` and `high` together, for a `garage_door` 2300, and `coat` the plaster it leaves on each face: 0 in `block_wall`, `confined_wall` and bare bricks. `framed_opening` takes the `sill` and `high` of the window, `sill: 0` and `high: 2100` for a door, the height of the wall as `wall`, and as `out` what covers the studs: 26 on side 0 of a `stud_wall` and 12 on side 2.
- `floor_opening` is a hole drawn in a floor or a flat roof, on the level of that floor: `floor_opening([(1m, 1m), (3m, 1m), (3m, 2m), (1m, 2m)], level: upper)`. It takes the concrete, the bars, the blocks, the finish and the ceiling of whatever goes in an IFC as a slab, a roof or a covering, also one drawn from the floor below, and leaves beams, walls and stairs whole. `top` is the height of the floor over the level, and it opens from `below`, 450, under it to `above`, 300, over it, and a `flat_roof` up to 1500, for its screed climbs along it. A sloping roof over a slab stays whole. Over no slab the hole is meant for the roof, and `check` says how much higher it has to reach: add that to `above`. Where something of what it opens still closes it, `check` says from which side. Put an `edge_railing` round it. A stair needs none: it opens its own. Over nothing, or with no ground or no height, it is told. If your own slab is not found, write `as "IfcSlab"` in its first line.
- `wall_opening` is a passage without a door, 900 by 2100, or a hole of any height with its `sill`. From the floor it is a way in for [walks](walk.md), and the rooms of both sides keep their outline and their area. `niche` is a hollow that does not go through: 600 by 600 at 1000 from the floor and `depth` 60 into the face that its `face(@wall, side, u, v)` says, 0 or 2. The bars it meets are cut: `hemaform check FILE WALL` says what is left.
- Doors take `into` as in `hemaform help norms`. `swing` is how far open a leaf is drawn, and `left: false` puts the hinges of `hinged_door` on the other side. The norms hear `wide`, the hole: a `sliding_door` of two leaves frees a little less than half of it. Stand a door on the face its leaf opens towards, and leave the 70 of its `casing` between its hole and a corner.
- `industrial_door` hangs outside, on a rail as long as its open leaves: leave that wall free, `wide / 2` and 100 more to each side with two leaves, `wide` and 200 more to the right with one, and 230 over the hole.
- Windows have their `sill` at 1000, as the norm of Peru asks in dwellings. `fixed_window` does not measure it, since what does not open may go lower: its glass then has to be safety glass.

```
brick_wall@front((80, 80), (5920, 80))
hinged_door(on: face(@front, 0, 1m, 0), wide: 1000, into: "entrance")
lintel(on: face(@front, 0, 1m, 0), wide: 1000)
sliding_window(on: face(@front, 0, 4m, 0), wide: 1500)
lintel(on: face(@front, 0, 4m, 0), wide: 1500, high: 2200)
stud_wall@side((8m, 0), (8m, 4m), high: 2600)
hinged_door(on: face(@side, 0, 2m, 0))
framed_opening(on: face(@side, 0, 2m, 0), wide: 900, sill: 0, high: 2100, wall: 2600)
```

## Stairs, ramps and railings

- A stair goes up from `a` towards `b` as long as it needs: `climb` is from floor to floor, `floor` the thickness of the slab it reaches, 200 unless you say another, and it opens that slab where a head would touch it. When `climb` ends on a floor finish, count it in `floor` and say it again in `laid`, as in `floor: 200, laid: 50` for 50 mm of tiles on a slab of 150: the bars of a concrete flight then turn inside the slab. `straight_stair` starts at the first step, `return_stair` ends beside where it began, and `corner_stair` and `return_stair` turn to the left unless `left: false`. One leaves `spiral_stair` outwards from its last step, whose tread the norms do not hear of. A stair puts no railing round the hole it opens: draw it with `edge_railing`. One of your own goes with `railing((0, 0, 170), (3m, 0, 1950), high: 900, drop: 2800, stair: true)`: both ends say the height of the step under them, and `drop` how far one can fall. After you make a stair wider or move it, `check` says which railing was left over the hole. `waist`, 150, is for short flights: a long one asks for more, and an engineer says how much. The railings of `open_stair` stand on its strings and come 14 out of its `wide`: leave that beside a wall, or draw only the other one with `rails: "left"` or `"right"`.
- `concrete_ramp` starts `thick` under `a`, so a `ground_slab` ends where the ramp begins and does not go under it. It leaves its underside empty: `fill: true` puts gravel under it, down to the height where it starts. `desk` is one of a school with its chairs, in the size of a child: `high` and `seat` are for the class to say.
- Stairs, ramps and railings say their sizes to the norms: the width of a stair is what its railings leave free. `high` of a railing is up to the middle of its handrail. The rails of a stair are at `rail_high`, 900. Inside a home the norm of Peru asks for 1000: `home: true` tells it that the stair is one of those. Two that meet in a square corner, or a gentler one, both want the same place: end one on the corner and start the other beyond it, 20 for `railing`, 55 for `timber_railing` and 30 for `glass_railing`. A sharper corner asks for more. `edge_railing` does it by itself round a whole outline: `edge_railing(inset(edge, 60), base: 2800, drop: 2800, kind: "glass")` for a terrace, and for the hole of a stair its outline 60 further out, `inset(hole, -60)`, with `skip` for the side where one comes out. That hole is as wide as the stair and, with its usual sizes, goes from 520 past the first step of a `straight_stair` to its last, at 4200: `straight_stair((1500, 4m), (6m, 4m))` takes `edge_railing([(1960, 3440), (5700, 3440), (5700, 4560), (1960, 4560)], base: 2800, drop: 2800, skip: [1])`. `kind` is `"steel"`, `"timber"` or `"glass"`, and `skip: [1]` leaves out the side from the second point to the third. For a railing say `drop`, how far one would fall; without it the norm is not looked at.

## Roofs, beams and trusses

- The `edge` of a roof is the outside of the walls, not their middle, and `over` its eaves. From the middle its rafters go down into the wall: 46 mm in a `brick_wall`, at 30 degrees. `base` is the height of the underside of the rafters, or of the arches, over that edge, and the arches are as thick as `deep` outwards from it: to rest them on a wall use `over`, or bring `edge` in. `slope_roof` is one side alone, over any outline, for roofs of other shapes. In the three, `pitch` goes from 0 to 85 degrees: outside that `check` warns and the roof is drawn flat. A courtyard goes in `edge`, there and back along the same line and round the other way than the outside, and stays open in every roof but `vault_roof`: a `gable_roof` keeps its two slopes round it, and a `hip_roof` slopes down to it. The eaves go over it too, so it has to be wider than twice `over`.
- `way`, in degrees, is the direction of the ridge in `gable_roof` and the straight one in `vault_roof`. In `slope_roof` and `flat_roof` it is where the water goes. `hip_roof` gives each side of `edge` its own slope, in an L, a U or with a bent wing too, with its ridges, hips and valleys. Over a rectangle its ridge goes along the longer side, and `way` only says how the rectangle is turned. It takes up to 32 sides, and draws nothing and warns when a skewed corner goes in too far for it to find them.
- `parapet` of `flat_roof` counts from the highest of the finished roof, so 1100 is what the norm hears. A courtyard goes in `edge`, there and back along the same line, and has its own parapet round it. It closes its low side with the parapet and leaves no outlet: put a `scupper` there, with `at` on that edge. `skylight` opens the roof and the slab, and its `base` is that of the roof. Say the thickness of what they go through when it is not the usual: `thick` of the parapet in one, `slab` in the other. `beside: [1, 3]` says which sides touch a neighbour, counted from 0 for the one that goes from the first point of `edge` to the second: their parapet is `beside_high`, 2100, or `parapet` if that is higher, and the norm hears it as such.
- `gable_wall` and `stud_gable` close the triangle between a wall and a `gable_roof`: the `high` of the wall as `base`, the `pitch` of the roof, and `a` and `b` on the middle of the wall but from outside to outside, where the `edge` of the roof is. Over a wall of 128 between two corners that is 64 more at each end. Over a plastered wall `coat: 15`. Under a `slope_roof` alone, `peak: 1` puts the highest point at `b`, or `peak: 0` at `a`. `vault_wall` closes an end of a `vault_roof`: give it the same `base`, `rise`, `over` and `row`. Both end at the underside of the rafters or arches, and under an eave that leaves a gap as high as those, which only a section shows. `gable_fill` and `vault_fill` close it, with the same sizes as the wall under them: they go up between the timber to the cover, and the roof opens them where it goes through. Their `fill` is `deep` and `batten` of the `gable_roof` together, 180, or `deep` and `purlin` of the `vault_roof`, 325. Of blocks: `gable_wall(a, b, thick: 190, wide: 390, tall: 190, joint: 10, shell: 30, finish: block)`.
- `a` and `b` of `timber_beam` and `steel_beam` are its middle line. Under a `gable_roof` with `base: 2700`, a purlin of `high: 190` that has its outer face on the `edge` goes at 2605, and one further in goes up with the slope.
- `base` of `truss` is the underside of its lower chord. It goes from `a` to `b` and no further: end it at the faces of its columns, or in their middle when it stands on them.
- `truss_roof` puts purlins and sheets over trusses: give it the same `base`, `high`, `side` and `chord`, and as `edge` the rectangle that their ends draw. `way` is the direction of the ridge, across the trusses. Without `live` its sheets weigh nothing to `hemaform loads`; `live: 35` is 30 kg/m² on the roof and 5 for sheets, and `check` goes on saying that their material does not say its own.
- `cross_brace` takes the four corners of a bay in order, on the faces of its columns, in a wall or in the plane of a roof. Bars of 16 only pull and `loads` leaves them out; `size: 60, wall: 3` is a tube that it counts.
- `gutter` goes from `a` to `b` with the roof on its left, so round a house as its walls do. It falls towards `b` by `fall`, half a percent, and its pipe goes down there. `a` is on the edge of the sheets and as high as its rim; the height of `b` does not count. The sheets of a `gable_roof` are there at `base - over * tan(pitch) + (deep + batten) / cos(pitch)`, 2519 with its usual sizes, and those of a `truss_roof` at `base + side + chord / 2 + (chord / 2 + purlin) * sqrt(1 + s * s) - over * s`, where `s` is `high - side` over half of its span: stay a little under. `back` brings the pipe to the wall and `from_b` past the end of the eave.

## Fixtures and furniture

- Fixtures and furniture have `at` in the middle of their back, on the floor, and `way` is where their front looks: 270, down in the plan, unless it says. `level` lifts them to another floor. A `glass_screen` that stands on the tray of a `shower` takes its `high` as `base`, 100. `worktop` runs from `a` to `b` with the wall on its left, 900 high over cabinets of 870, and `sink` and `hob` are how far from `a` their middles are, 300 or more from both ends. In a kitchen that turns, start the second one 600 away from the corner. What is higher than the cut of a plan, like a hanging cabinet, is not seen in it. `cabinet` is also a wardrobe, `high: 2300, doors: 4, shelves: 3`, a shelf, `doors: 0`, or one that hangs, `bottom: 1450, plinth: 0, high: 700, deep: 330`.
- `tree`, `person`, `car`, `sofa`, `fridge` and `cooker` are only colours: they are seen and take no material. In the plan on screen, a cut piece of several colours and no material keeps them, and so does what stands on another piece, like a door; the rest is cut in ink. `person` takes `high`, for a child too, and `car` takes `tint: #3a5a78`; its mirrors stand 90 out of its `wide` on each side.

## Steel that loads sees, and a shed

- `hemaform loads` sees `truss`, `steel_beam`, `steel_column`, `timber_beam` and `timber_post`. A floor, a roof or a wall says nothing to those who carry it, nor a footing that it holds them: wrap each in a piece of your own, `add` and all. `load` weighs what the piece is made of, and `loads` names the materials that do not say what they weigh: plywood, tiles and sheets do not, so what they add goes in the kilograms per square metre. A part with a colour and no material, like the core of `brick_wall`, has no name to say: the closed block counts then, when it weighs more. `concrete`, `lean`, `mortar`, `plaster`, `brick` and `adobe` weigh what annex 1 of E.020 of Peru says, also the ones that a new file starts with.

```
piece footing(at: point, top = -688) { add support(pad_footing(at), (at.x, at.y, top)) }
footing((0, 20m))
steel_column((0, 20m), base: -700, high: 3400, held: false)
```

A shed of steel, 6 m wide with a truss every 4 m:

```
for x in [0, 4m, 8m] {
    for y in [0, 6m] { steel_column((x, y), high: 3500) }
    truss((x, 50), (x, 5950), base: 3000, high: 1000, side: 300)
}
truss_roof([(-50, 50), (8050, 50), (8050, 5950), (-50, 5950)], base: 3000, high: 1000, side: 300)
for y in [0, 6m] { cross_brace((50, y, 100), (3950, y, 100), (3950, y, 2900), (50, y, 2900)) }
gutter((-350, -250, 3400), (8350, -250, 3400), back: 140, from_b: 300)
gutter((8350, 6250, 3400), (-350, 6250, 3400), back: 140, from_b: 300)
```

- `held: false` leaves the hold to the footing: a `steel_column` or a `timber_post` with its own is judged as if it stood on the ground by itself. `top` is where the post itself begins, over its plate or its shoe: 12 over `base` in `steel_column` and 100 in `timber_post`. A footing that holds with `"pinned"` leaves the post free to lean, so only a frame can stand on those.

## What is inside

- Bars, stirrups and boards are drawn and counted inside: X shows them, `hemaform parts` lists them.
- The steel in concrete is what is usual in small buildings, not a design. Its sizes are for an engineer to say.
