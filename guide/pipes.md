# Pipes: drains, vents and water

A piece can say that something flows through it, and the program follows it from where it is taken to where it ends: which pipe joins which, how much each one carries, whether a drain falls and with how much height the water comes. `drain`, `vent`, `water_pipe` and the fixtures of `pieces/` already say it. Copy that folder as `hemaform help pieces` says. A bath with its drains, its vents and its water is this:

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
- A pipe makes its own hole in a `brick_wall`, which is taken as one that bears nothing, and in slabs and a `flat_roof` where it goes up through them, bars and all, as the hole left for it does: article 6.3.12 of E.060 of Peru wants no bar cut for a pipe, so an engineer says what goes round it. A pipe that goes up also opens a `truss_roof`, a `slope_roof`, a `gable_roof` and a `hip_roof`, but not their purlins, rafters nor battens. Through the stem of a `strip_footing` write a `chase` with `through: ["strip_footing"]`: it leaves the footing under it whole. A `floor_drain`, a `cleanout`, an `inspection_box` and an `earth_rod` do the same in slabs, and open no wall: that hole is a `pit`, for any other box set in a floor, like `pit([(2m, 1m, -400), (2m, 1m, 0)], rect(500, 500))`. One that lies in a slab does too when it is 33 or less outside, a third of a slab of 100, and leaves its bars whole. The `wall` and the `slab` of files without the folder are opened the same. `hemaform clashes FILE` names every other place, to look at one by one: beams, columns and footings, a wider pipe that lies in a slab, a `ribbed_slab`, the studs of a framed wall, and the walls that bear, since article 2 of E.070 of Peru keeps water and drains out of them.
- Move that pipe, or say that the hole is meant with a `chase`, a line through its middle and its shape: `chase([(3m, -200, 500), (3m, 200, 500)], circle(60))` opens the walls and slabs of the folder that it goes through, and `through: ["my_wall"]` those of that name. `rect(200, 300)` is 200 wide and 300 high in a wall. It leaves whole the columns, the studs and the bars, or cuts the bars too with `steel: true`, and in a `ribbed_slab` it opens only the blocks. It opens the beam over a `confined_wall`, which says so when the hole is thicker than a third of it, and no other beam or footing unless `through` names them.

## The points and the sizes

Pipes begin at the points where a fixture says that it is connected, with `at` against the wall and seen from the front. `hemaform flows FILE` lists them all.

| Fixture | Drain | Cold water | Hot water |
|---|---|---|---|
| `toilet` | 305 out of the wall, on the floor, 100 | 150 to the left, 200 high | |
| `basin` | on the wall, 500 high, 40 | 100 to the right, 550 high | 100 to the left |
| `shower` | under its middle, on the floor, 50 | 75 to the right, 1000 high | 75 to the left |
| `bathtub` | under its middle, on the floor, 50 | 75 to the right, 150 over its edge | 75 to the left |
| `worktop` with `sink` | on the wall, 500 high, 50 | 100 to the right, 550 high | 100 to the left |
| `laundry_sink` | on the wall, 400 high, 40 | 75 to the right, 1100 high | 75 to the left, with `hot: true` |

The points of a `shower` are at the face of its wall, so its pipes come up inside the wall. Where that wall bears and may not be cut, `out: 60` brings the mixer and both points 60 off it, and the pipes come up in front.

- `hot: false` is for a fixture with cold water alone, and `public: true` for one that anyone uses, which counts for more. A `floor_drain` begins `drop` under the floor, 200.
- `wide` of a pipe is the size it is called by: 40, 50, 75, 100 or 150 for drains, 15, 20, 25, 32, 40 or 50 for water, and up to 25 for hot water. What it measures outside is that of PVC of NTP 399.003 and 399.002, and of CPVC. `into: 100` in a drain counts the wye where it joins one of 100, and elbows are counted alone. `label: false` leaves the name and the size out of the plan where it does not fit. `outside: false` is for a `vent` that ends in another one, and opens it there.
- `inspection_box` has the pipe that leaves at `low`, to `way`, and lets others in at the back and the sides, 20 mm higher for each metre. The drains of the building end in it: say `last: false` in all but the last one, and go on with a `drain` from its front. `water_tank` gives water at `way` and is filled from the other side with a pipe of `what: "mains water"`, which begins in a `water_meter` with `feeds: "mains water"`, or in a pump.

## A cistern, its pump and the tank on the roof

Where the water of the street does not get up to the roof, or comes only some hours, it is kept in a cistern and a pump lifts it:

```
hema 1
include "all.hema"
norms = "peru" for "house"
level ground = 0 as "Ground floor"
level roof = 2700 as "Roof"
ground_slab([(0, 0), (3400, 0), (3400, 3200), (0, 3200)])
brick_wall((3400, 3100), (0, 3100), high: 2550)
solid_slab([(0, 0), (3400, 0), (3400, 3200), (0, 3200)], top: 2700)
basin@basin((2200, 3000), hot: false)

water_meter@meter((7600, 1200, 300), way: 180, head: 12m, feeds: "mains water")
water_pipe@fill([(7600, 1200, 300), (7300, 1200, 300), (7300, 1200, -350), (6900, 1200, -350)], what: "mains water")
cistern@cistern((6000, 1200, 0), way: 180)
pump@pump((4300, 1200, 0), way: 0, head: 12m)
water_pipe@suction([(4550, 1200, 230), (5250, 1200, 230), (5250, 1200, -1900)], wide: 25, what: "mains water")
water_pipe@lift([(4400, 1200, 400), (4400, 1200, 600), (4400, 2000, 600), (4400, 2000, 3950), (3050, 2000, 3950)], wide: 20, what: "mains water")
valve@check_valve((4400, 1300, 600), way: 90, wide: 20, kind: "check")
valve@shut_valve((4400, 1600, 600), way: 90, wide: 20)
water_tank@tank((2500, 2000), way: 180, level: roof)
water_pipe@down([(1950, 2000, 2800), (1700, 2000, 2800), (1700, 3250, 2800), (1700, 3250, 550), (2300, 3250, 550), (2300, 3000, 550)], wide: 20)
```

- `cistern` is a tank of concrete in the ground, with its steel, its hatch, its float valve and its foot valve. `at` is the middle of the top of its roof and `way` the side of its pump: the water of the street comes in on the other side. `wide`, `long` and `deep` are measured inside, and the plan says the litres it can give. `hemaform flows FILE` has the point where each pipe has to end, as in `cistern@cistern at (6900, 1200, -350)`. Its walls and its bars are the same for any size, and nothing works them out: `hemaform check FILE`, the list of parts and the details say so, and who signs the structure sizes them. It says so too of a tank of concrete that you write, when its bars are of `rod` with their diameter, bought by weight, and its piece is `as "IfcTank"` or has a name that ends in `tank`.
- The heights of its pipes and the size of its overflow are those of IS.010, art. 2.4.i to 2.4.m.
- `pump` draws from `way`, 250 from its middle and 230 high, and gives upwards, 100 from its middle to the same side and 400 high. `head` is how high it lifts the water that is asked of it, as its maker says, and `power` is only written. When it does not get up to the tank `hemaform check` says how much it lacks. Nothing is taken off for what the water loses on the way to a tank: leave some to spare.
- `pull` of a cistern is how high over the foot of its pipe a pump can draw the water, 5 m, and less in the mountains.
- `kind: "check"` makes a `valve` a check valve, which lets the water go only to `way`. Art. 2.5.c asks for one right after the pump, with a gate valve, and for another in a pipe that draws from below: the foot valve of the cistern is that one.
- A pump straight to the fixtures, with no tank over them, says `feeds: "cold water"`. A plastic tank on the ground can take the place of the cistern: `water_tank(..., gives: "mains water")`, high enough for its outlet to be over the inlet of the pump, and with a gate valve between the two.
- What a day takes is not worked out, nor compared with the tanks. With a cistern, a pump and a tank, the cistern holds at least 3/4 of it and the tank 1/3 (art. 2.4.e). A cistern alone holds all of it, and 1000 l at least (art. 2.4.d).
- These are not checked either: the valves, the cistern 1 m or more from the walls of the neighbours and from drains (art. 2.4.h), and the two pumps of any building but the house of one family (art. 2.5.d). The waterproof plaster inside the cistern (art. 2.4.g) is not drawn or counted.

The overflow falls open, with 50 of air at least under its end (art. 2.4.l), so no `drain` goes from it. `hemaform flows` says where it leaves the cistern, in `overflow`. From there a `pipe_run`, which is a pipe that nothing is worked out for, takes it into a box over the pipe that leaves it, a `chase` opens the wall of the box and `pipe_mark` draws it on the plan. `flows` goes on saying that it has no pipe, and with a box in the file it asks for the drain of the basin:

```
inspection_box@spill_box((4600, 3600), way: 90, low: -700)
pipe_run@spill([(4700, 1750, -500), (4600, 1750, -501), (4600, 3350, -517)])
chase([(4600, 3100, -517), (4600, 3350, -517)], circle(35), through: ["inspection_box"])
pipe_mark([(4700, 1750, -500), (4600, 1750, -501), (4600, 3350, -517)], text: "Ø50")
```

## A piece of yours

To write one that takes, carries or ends something:

```
flow "drain" at (300, 0, 0) units 4 size 100
flow "drain" through [(0, 0, -300), (3m, 0, -330)] size 100 bore 99.8 across 105
flow "drain" ends at (3m, 0, -330)
flow "cold water" at (80, 0, 0) for "hot water"
flow "cold water" ends at (0, 0, 100) head 12m
```

The points are inside the piece, turned with `along` like its solids. `units` is what is taken there, and `size` the pipe that leaves it, so that none after it is narrower. `size` is the name of the pipe, 50 or 100, `bore` what it measures inside, for the speed of the water and the height it loses, and `across` what it measures outside, for the space between two that cross. `for` takes what another flow of the same piece gives out. `head` is the height of water at that end over the point, in millimetres: 0 in a tank that empties, and what the company that serves it assures in a meter. Without it no height is worked out. The name is yours. `"drain"` and `"rain"` have to fall, `"vent"` has to touch a drain, and what ends in `water` runs under pressure.

## What is checked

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

It is a first check, not a signed design: the engineer who signs goes over it. It does not look at how much a tank has to hold and how wide the pipe that fills it is, how much water a pump gives, rain and its gutters, fixtures with a flush valve, the least speed of 0.60 m/s, cleanouts, how far the boxes are from one another, how far water runs beside a drain, or how high and how near a window a vent ends. Cold and hot water of one fixture add up in a pipe that serves both, a little over what the norm counts.

## Inside the structure

`hemaform check FILE` and `hemaform flows FILE` also measure the pipes and the conduits that run inside what holds the building up, `drain@bath: E.060 6.3.5(a): thickness of a slab, a wall or a beam against the outside of a pipe that runs in it at least 3 times, and near (2500, 3000, 2690) solid_slab@roof has 150 mm for 105: one of 50 outside would do`:

| It looks at | As in |
|---|---|
| in a slab, a wall or a beam of concrete, a third of its thickness at most outside | E.060 6.3.5(a) |
| two side by side there, three times the widest from middle to middle | E.060 6.3.5(b) |
| in a `ribbed_slab`, 25 mm more of concrete where it runs than it measures outside | E.060 8.11.7 |
| in a column, 4 % of its section among all that run in it | E.060 6.3.4 |
| in the bricks of a `confined_wall`, conduits of 55 mm at most, upright, and no water, drain or vent | E.070 art. 2 |

- Only what **runs** inside is measured: along a side of the piece that is more than three times its thickness, and for longer than that thickness. What goes through is not: a stack through a slab, a drain through a wall, a conduit up through a beam. The thickness is the one before the pipe opens its hole.
- Article 6.3.5 lets wider and closer ones in where the structural engineer approves the plans. Until then take a wide drain under the slab or above it, and part two conduits as soon as they leave their box: two of 20, which measure 26.5, go 80 apart. Those of a `breaker_panel` go up 40 apart, so set it in a wall of bricks and not in a `concrete_wall`.
- What is of `concrete` is a column, a beam, a slab or a wall by the name of its part, `as "slab"`, or by the name of the piece. Masonry is what a piece adds with `bearing(...)` in `brick`, `block` or `clay`. A `block_wall` does not say whether it bears, so its pipes are not measured: when it does, keep water and drains out of it.
- It does not look at whether what runs in a slab lies between its two layers of bars, at the concrete that covers it (articles 6.3.9 and 6.3.10), at elbows and boxes, nor at two that cross. Two that slowly come together are measured halfway.

## Sheets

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
