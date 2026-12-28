# Wiring: circuits, panels and their sheet

The electricity of a building: outlets, switches, lamps, a panel and the conduits between them, with their wires. The program follows each circuit from its points to its breaker: what it takes, what its wires and its breaker stand and how much voltage it loses on the way. `pieces/wiring.hema` has the pieces; copy that folder as `hemaform help pieces` says. A room with its lamp, its outlets and an air conditioner is this:

```
hema 1
include "all.hema"
norms = "peru" for "house"

ground_slab([(0, 0), (5320, 0), (5320, 3520), (0, 3520)])
brick_wall@front((0, 80), (5320, 80))
brick_wall@right((5240, 160), (5240, 3360))
brick_wall@back((5320, 3440), (0, 3440))
brick_wall@left((80, 3360), (80, 160))
solid_slab([(0, 0), (5320, 0), (5320, 3520), (0, 3520)], top: 2800, thick: 200)
hinged_door(on: face(@front, 2, 1200, 0), wide: 1000, into: "entrance")

energy_meter@meter((3000, 0), amps: 32)
breaker_panel@panel((160, 1600), way: 0, circuits: ["C1", "C2", "C3"], amps: [16, 20, 20], main: 32, demand: 4300)
earth_rod@rod((-900, 1600))
lamp@lamp((2600, 1760, 2600), watts: 100)
light_switch@switch((2000, 160), way: 90)
outlet@one((5160, 800), circuit: "C2", way: 180)
outlet@two((5160, 2600), circuit: "C2", way: 180)
outlet@three((3400, 3360), circuit: "C2")
outlet@cooler((1200, 3360), circuit: "C3", high: 2100, watts: 1800, mark: "AC", what: "outlet, 20 A")

conduit@feed([(3000, 60, 1300), (125, 1520, 1450)], circuit: "feeder", by: -150, wide: 25, wire: 6)
conduit@ground([(125, 1680, 1450), (-900, 1600, -250)], circuit: "earth", by: -250, wires: 0, wire: 10)
conduit@lights([(125, 1560, 1450), (2600, 1760, 2625)], by: 2700)
conduit@down([(2600, 1760, 2625), (2000, 135, 1200)], by: 2700)
conduit@outlets([(125, 1600, 1450), (3400, 3385, 400), (5185, 2600, 400), (5185, 800, 400)], circuit: "C2", by: -150, wire: 4)
conduit@cooling([(125, 1640, 1450), (1200, 3385, 2100)], circuit: "C3", by: 2700, wire: 4)
```

- Every point is the middle of a box: 25 inside the wall for an outlet, a switch and a wall lamp, 25 over the ceiling for a lamp, 45 inside for a panel and 60 for a meter. `at` is on the face of the wall and `way` is where the piece looks. **Place the boxes first and run `hemaform flows FILE`: it lists each circuit with the point where it begins and those it has to reach**, to copy into `conduit`. Its heights are from the 0 of the project: in a conduit with `level: 2800`, write them 2800 lower. `check` says nothing of a circuit until it has its first conduit; `flows` calls it `no conduit yet`.
- A `conduit` goes from point to point and carries one circuit. With `by` it goes at that height and comes up or down to each box: `by: 2700` in the slab of the ceiling, `by: -150` under that of the floor. A point between its ends that lies at that same height is only a turn; any other is a box it goes through. Without `by` it goes straight, as from one floor to another: `conduit([(115, 1500, 2700), (115, 1500, 5600)])`. It is joined where one of its ends is within 10 mm of a point or of another conduit; a branch in the middle has a `junction_box`, whose point is its middle.
- `wires` are the live ones, 2 unless you say it, `wire` the section of all of them in mm² and `earth` adds the green one: with a conduit of PVC, rule 060-404(1) wants it in every point and every metal box. Count those that come back from a switch: from a lamp to a switch of two lamps go 3, `wires: 3`.
- A lamp worked from two places has two switches with `ways: 3` and the same `lights`, and a conduit of `wires: 3` from the lamp to each: two of the three go from one switch to the other, through the box of the lamp, and the third brings the current to the first or takes it back from the second.
- `breaker_panel` says its `circuits`, the `amps` of each one's breaker and `main`. Its conduits begin side by side, 40 apart: seen from the front, the feeder on the left, then the circuits in their turn and the earth. It draws a residual-current breaker of 30 mA for each three circuits, of 4 poles where one of them has three phases. A name in `circuits` with no conduit is a spare: write the spares before the conduits, since one more name moves the points of all of them. `circuit: "feeder"` is the conduit that brings the current from the `energy_meter`, and `"earth"` the one that goes to the `earth_rod`, with `wires: 0`.
- `watts` is what a point takes. 0 is the same as not saying it, and `check` refuses less. Say it in all the points of a circuit or in none: with one that does not say it, the circuit counts as four fifths of its breaker, which is what rule 050-102 of Peru asks where the load is not known, or as what the others say if that is more. A sheet writes `assumed` after such a figure.
- `demand` is what the panel takes at once, in watts, since not everything is on together: work it out as the norm says. Rule 050-200(1) counts, for a house:
  - 2500 W for its first 90 m² and 1000 W for each 90 m² more, or part of them;
  - heating as section 270 says, and all the air conditioning;
  - 6000 W for an electric cooker, and 40 % of what it takes over 12 kW;
  - all that water heaters of baths and pools take;
  - of anything else that takes over 1500 W, a quarter where there is an electric cooker; where there is none, all of it up to 6000 W and a quarter of the rest.

  The wires of that feeder stand that and 40 A at least. Here it is 2500 + 1800. Without `demand` the feeder carries the sum of its circuits, and when one of them does not say its watts, four fifths of the breaker where it begins if that is more. `main` is looked at with the same figure.
- A second panel hangs from the first: `breaker_panel@upper((160, 1500), way: 0, level: 2900, circuits: ["C4", "C5"], amps: [16, 20], feeder: "F2", name: "TD-2")`, with `"F2"` among the `circuits` of the first and a conduit of `circuit: "F2"` between them. It has no conduit of the earth: its earth is the green wire of F2. No two panels share the name of a circuit, and `check` says so when they do. Its `demand` is that of its floor alone, and that of the first panel counts it too. A panel of three phases has `phases: 3`, and `three: ["C6"]` are its circuits of three phases, at `three_volts`, 380 or, where the company brings no neutral, 220. A feeder of three phases is taken as evenly loaded, so `check` tells a panel of one phase that hangs from a circuit of three.
- `hemaform check FILE` says what is loose, `no conduit of "circuit C2" comes to it: from (5185, 800, 400) it is 60 mm to conduit@outlets, at (5185, 860, 400)`, and `hemaform clashes FILE` where a conduit goes through a beam, a column or a pipe. Boxes make their own hole in walls and slabs, and conduits in slabs and where they go up in a wall. Article 2 of E.070 of Peru lets into masonry only conduits of 55 mm or less, always upright and in a room left for them when the wall is built, never cut afterwards: one that lies in a wall is told too, and one over 33 outside, a third of 100, that lies in a slab or goes up a `concrete_wall`, as article 6.3.5 of E.060 says. `hemaform help pipes` says how to open another hole, with `chase`.
- **The hole leaves the steel, the columns and the studs whole**, since article 6.3.12 of E.060 lets no bar be cut, bent or moved for a pipe or a conduit: `conduit@lights (pipe) and solid_slab@roof (bar): 4 x 18 x 9 mm from (102, 1451, 2620)`. Move that box or that conduit a few centimetres, or say `by` higher or lower where it runs along the bars: `ground_slab` and `solid_slab` have one every 200, and the room above has all of its boxes between them. In a `ribbed_slab` a lamp goes in a block, and over the blocks, under the bars of a `topping` of 50, there is room for a conduit of 15: article 8.11.7 asks for 25 more than what goes in it. It also asks to strengthen or widen a rib that a conduit weakens, and one of 33 or less that lies along a rib is not told: cross it.
- A conduit goes up through the beam of a `confined_wall`, and the beam says `an opening cuts its beam` when it is thicker than a third of it. In a column it always clashes. `check` measures too those that run in a slab, a wall or a column, how thick they are and how close they go to one another: see `hemaform help pipes`, under Inside the structure.
- Two conduits that go up or down from the same box begin side by side, 16 mm to each side of its middle, or 19 those of 25: `(3605, 6384, 1100)` and `(3605, 6416, 1100)`. The box joins them. From the very same point both would be in the same place, and `clashes` says so.

## What hemaform flows writes

```
circuit C2                  mm       m     wires      W      A  lost %
conduit@outlets             20   11.83     3 x 4   3520   16.0    1.36
begins in breaker_panel@panel at (115, 1600, 1450), at 220 V with a breaker of 20 A, for 3520 W, counted by its breaker: not every point says its watts
outlet@one at (5185, 800, 400): says no watts, 11.83 m of conduit to where it begins, 1.36 % lost
```

A line for each conduit, with its size, its metres, its wires with the earth, and the most that goes through it. What is lost counts from the meter. The load table comes at the end, with a line for each circuit. `points` leaves out the switches.

`hemaform parts FILE` lists the conduit, its bends, the boxes and the wire of each section, `wire_2_5` the live ones and `earth_2_5` the green one. A wire is as long as its conduit from box to box, and 150 mm more at each end, those that rule 070-3002(4) wants free in a box, and 300 in each box that a conduit with `by` goes through. Those ends are not drawn, so buy by what `hemaform check FILE` says that all of it takes, which has them: `parts` and its list of what to buy are of what is drawn. What is cut and thrown away is in neither.

## What is checked

With `norms = "peru" for "house"`, or any other use, it is looked at by the electrical code of Peru, the CNE-U, to which EM.010 sends:

| It looks at | As in |
|---|---|
| wires of 2.5 mm² or more, and 1.5 where they only go to switches | 030-002 |
| the breaker is no larger than what its wires stand, or than the next size of table 13, 25 A for the 24 A of 2.5 mm², which the rule allows where no breaker of the exact value is sold. They are two or three live wires in a conduit in a wall, with PVC at 70 °C and the air at 30 °C | 080-104, tables 2 (method B1) and 13 |
| the amperes are 80 % at most of the least of the breaker and its wires, and of `main` in a panel; in the feeder of a dwelling, all of it | 050-104, 050-200(3), 050-202(2) |
| the voltage lost: 2.5 % in a circuit and 4 % from the meter to the last point | 050-102 |
| how many wires of type TW go in a conduit, with the earth: 6 of 2.5 mm² in one of 15 mm and 10 in one of 20. Of 1.5 mm², which table 6 does not have, as many as fill 40 % of it | 070-1014(5) and table 6; 070-1014(4) and tables 8, 9 and 10 |
| the handle of a breaker in a dwelling, 1700 high at most | 150-402(2) |
| the rod of the earth, 16 thick when it is steel clad in copper and 13 with `copper: true`, all of copper, 2 m long and 2.5 m deep or more | 060-702(3) |

The voltage lost is worked out with the resistance of copper of IEC 60228, taken from 20 to 70 °C with the 0.393 % for each degree of Circular 31 of the National Bureau of Standards, and without reactance, which counts little up to 25 mm². A wire that is not in the tables is told, and nothing is worked out for it. `hemaform norms` has the words of each article. Without the line of the norm the watts are added up, and no loss or limit is worked out.

It is a first check, not a signed design: the engineer who signs goes over it. It does not look at where outlets have to be and how many, which loads need a circuit of their own, how many circuits and spares a panel has, whether `demand` is well worked out and its feeder stands 40 A, whether the green wire goes to every point and its section, air hotter than 30 °C, several circuits in one conduit, short circuits, how well the ground takes the earth, or how much light there is.

## Its sheet

EM.010, article 8, asks for plans at 1:50 or 1:75 with their symbols, the one-line diagram and the load table. These draw them:

```
piece electric_sheet(name = "IE-01") {
    page "A3" as name by 50
    wiring_plan((0, 0), (5320, 3520), name: "Lights", circuits: ["C1", "C3"], on_sheet: name, at: (20, 180))
    wiring_plan((-900, 0), (5320, 3520), name: "Outlets", circuits: ["C2", "feeder", "earth"], on_sheet: name, at: (150, 180))
    wiring_legend(name, at: (300, 180))
    one_line(on_sheet: name, at: (20, 100))
    table [["Circuit", "Points", "Power", "Current", "Breaker", "Wires", "mm", "Long", "Lost"]] + flows("circuit") as "Load table" on name at (240, 140)
}
electric_sheet()
```

- `page` alone draws no strip of titles: `hemaform help sheets` tells how, and the files that `hemaform new` writes have a piece for it, `paper`.
- When `check` says that a text of `wiring_plan` is written over its own, two marks are too near each other for the scale, and the plan cannot part them. Switches side by side are one `light_switch` with `lights: "a b"`; two outlets are one with its `what`; a conduit leaves its name out with `label: false`; and what is of other `circuits` goes in a plan of its own, or in one of a larger scale with `by: 25`.
- `wiring_plan(a, b)` looks at one floor, with the rooms, slabs, walls, doors, windows and fixtures of `pieces/`, and only with what is in its `circuits`, so lights and outlets go apart. `level: 2800` is the plan of the floor at that height, with the pieces that have the same `level`. Where a conduit ends on another floor, an arrow says in both plans that it goes up or down. With none it draws them all. For pieces of your own, say in `of` the kinds that it draws under the circuits: `of: "wall door window"`. A conduit under the floor is dashed, and says its circuit, its wires with the earth, their mm² and its size; `label: false` leaves that out.
- `wiring_legend` writes only the symbols that the project has. Those of points, boxes and conduits are of section 093 of the Norma DGE, RM 091-2002-EM/VME, and that of the panel is its 09-91-17; it has none for the meter and the earth rod, and theirs are the usual ones. The letters beside a lamp and its switch are its `lights`.
- `one_line(panel: "TD")` is the diagram of the panel with that `name`, from its meter or from the panel it hangs from. The article also asks there for the installed power, the greatest demand, the contracted power and what current the breakers can cut: the load table has the first two as each circuit and `demand` say them, and the others are yours to write.
- `flows("circuit")` gives a `table` the rows of the load table, and `flows("circuit C2")` those of its conduits: name, size, metres, wires, watts, amperes and what is lost.

## A piece of yours

```
flow "circuit C1" at (0, -25, 400) units 1500
flow "circuit C1" through [(0, 0, 2700), (3m, 0, 2700)] size 20 across 26.5 wires 3 wire 2.5
flow "circuit C1" ends at (0, -45, 1450) volts 220 amps 20 phases 1
flow "circuit feeder" at (40, -45, 1450) units 4300 for "circuit C1" amps 32 volts 220 phases 1
```

A flow whose name begins with `circuit` is electric. `units` are watts, and 0 is a switch; a point without them is one that does not say. `wires` counts the earth, and `wire` is the section of each. `ends` is where the breaker is, with its `volts`, its `amps` and its `phases`. `for` takes what the circuit that ends in the same piece carries, or its `units` when it says them, and hands on the voltage lost until there; `amps`, `volts` and `phases` after it are those of the main breaker that all of it goes through.
