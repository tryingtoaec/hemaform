# Agreement (settled after the objections)

All in mm. x right along the front street, y back, z up. Names in `code` are values of `base.hema`: **outside a piece** write them as they are; **inside a piece** a `let` is not seen, so hand it over as an argument (level names are seen everywhere). Do not use these words for a `let` of your own.

## Heights

| Level (finished floor) | z | Clear under slab | Clear under beams |
|---|---|---|---|
| `ground` | 0 (pavement and patio -50) | 3300 | 3050 |
| `first` | 3500 | 2600 | 2350 |
| `second` | 6300 | 2600 | 2350 |
| `roof` (landing of the stair) | 9100 | 2650 in stair head | 2400 |
| `tower_top` (slab over stair head) | 11 900 | | |

From each level down: finish 50 (`fin`), slab 150, beam 250 more. So slab top is -50, its underside -200, beam underside -450. A beam is drawn 250 high with its `top` at -200.

## Grid

20 columns, the same from footing to roof, 300 x 300 but for five: (`x4`; `yb yc yd`) 300 x 1100 along y, and on the front at `x2` 700 x 300 from x 2760 to 3460, at `x3` 700 x 300. Middles: x 150, 2910, 6230, 9850 (`x1`..`x4`); y 150, 5350, 8550, 12 550, 15 850 (`ya`..`ye`). Only the four at `x1 x2` by `ya yb` go on to the stair head, 300 x 300. Beams 250 wide on every line both ways; middles along y at x 125, 2885, 6205, 9875 (`bx1`..`bx4`), along x at y 125, 5350, 8550, 12 550, 15 875 (`by1`..`by5`). Two more: 200 wide under the brick wall x 4900 (x 4820..5020, y 5475..15 750), slabs of `first` and `second`; 250 wide at y 885..1135, x 250..2760, for the stair landing, slabs of `first`, `second` and `roof`. Both underside -450. Slab 150. Footings stay inside 0..10 000 by 0..16 000, edge ones off centre and tied by the foundation beams.

## Concrete walls for the earthquake

160 thick, from the footing to the roof slab, in place of the brick, on every floor: SW1 x 0..160, y 5500..8400; SW2 y 15 840..16 000, x 300..2760. Structure draws them (`s_wall_1_*`, `s_wall_2_*`) and their footings. The faces of the rooms do not move: architecture counts a skim of plaster of 2 and does not draw it. Their footings are x 0..3600 by y 4200..9200 (top -700, and -850 from y 7900 back) and x 0..4400 by y 11 875..16 000 (top -700): no drain or box in there, but the kitchen drain at (1540, 8750), over -845. Nothing is sunk in them; a hole only as named to structure in notes/structure.md.

## Stair (0..2920 by 0..5430)

`return_stair(stair_a, stair_b, climb, wide: 1250, well: 100, tread: 280, waist: 170, left: false, floor: 200)`. All flights begin and end at y 1420, risers 175. First flight x 160..1410 going back, second x 1510..2760 coming forward, floor landing y 160..1420.

| From | Steps | Run | Half landing |
|---|---|---|---|
| ground | 10 + 10 | 2520 | y 3940..5190, z 1750 |
| first, second | 8 + 8 | 1960 | y 3380..4630, z +1400 |

Structure carries every half landing on to y 5270, onto a beam 160 x 300 in the wall y 5350 (x 320..2600, top at the landing) on two posts 160 x 160 at x 400 and 2520; architecture leaves them out of that wall. It also leaves out of the slabs, x 160..2760, what the piece does not open: y 5190..5225 on `first`, y 4630..5225 on `second` and `roof`. Head 2100 or more. Under the ground half landing: 1550 high, kept for a cistern and pump if the street pressure does not reach the roof.

## Rooms (inner faces)

Outside walls and those on the grid 160 face to face (`wall`), middles in `wx_*`, `wy_*`; the two walls of the shaft 130 (`thin`).

**Ground**
| Room | x | y |
|---|---|---|
| Stair hall | 160..2760 | 160..5270 |
| Shop, one space with column (6230, 5350) free | 2920..9840; 160..9840; 4980..9840 | 160..5270; 5430..8470; 8630..15 840 |
| Patio, open to the sky | 160..2760 | 8630..12 470 |
| Shop toilet | 2920..4820 | 8630..10 270 |
| Cleaning | 2920..4820 | 10 830..12 470 |
| Shop store | 160..4820 | 12 630..15 840 |

**First and second, the same**
| Room | x | y | Light |
|---|---|---|---|
| Living | 2920..9840 | 160..5270 | both streets |
| Dining, open to it, with passage x 4980..6080 | 4980..9840 | 5430..8470 | right street |
| Kitchen | 1620..4820 | 5430..8470 | patio |
| Laundry | 160..1460 | 5430..8470 | patio |
| Corridor | 4980..6080 | 8470..13 660 | from dining |
| Bath 1 | 2920..4820 | 8630..10 270 | patio |
| Bath 2, of bedroom 1 | 2920..4820 | 10 830..12 470 | patio |
| Bedroom 1 | 160..4820 | 12 630..15 840 | patio |
| Its wardrobe | 4980..6080 | 13 820..15 840 | none |
| Bedroom 2 | 6240..9840 | 8630..12 470 | right street |
| Bedroom 3 | 6240..9840 | 12 630..15 840 | right street |

**Roof**: stair head, tanks on top of it, the rest free to walk. Parapets 1100 over the finished roof at streets and patio, 2100 at the neighbours.

## Doors (middle, width; 2100 high)

- Ground: street to hall, y 0, x 1430, 1200. Shop, y 0, x 4570, 1800, glass that slides, 2950 high. Toilet, x 4900, y 9130, 800. Cleaning, x 4900, y 11 650, 800. Store, x 4900, y 13 180, 900. Store to patio, y 12 550, x 800, 800. Shop to patio, y 8550, x 2150, 900, glass that slides.
- Flats: entrance, x 2840, y 850, 900. Kitchen opening, x 4900, y 6800, 1400. Laundry, x 1540, y 6150, 800. Bath 1, x 4900, y 9130, 750. Bath 2, y 12 550, x 4350, 750. Bedroom 1, x 4900, y 13 180, 800. Wardrobe opening, x 4900, y 14 800, 1400. Bedroom 2, x 6160, y 9250, 800. Bedroom 3, x 6160, y 13 180, 800. Leaves open into the rooms; hinges of bedroom 2 at y 8850, of bedroom 3 at y 12 780.
- Stair head to roof: x 2840, y 850, 900, foot 150 over `roof` (`roof_door`).

## Windows (middle, width x height, sill). Heads touch the beam

- Ground: front x 8040, 2800 x 2550, sill 500, fixed. Right side y 2750, 3000 x 2550, sill 500, fixed; y 6950, 2000 and y 10 550, 2400, and y 14 200, 2000, all x 1350, sill 1700, opening. Patio: y 8550, x 900, 1000 x 1350; y 12 550, x 2000, 1200 x 1350, both sill 1000. Toilet x 2840, y 9130, 600 x 850, sill 1500; cleaning, the same at y 11 970.
- Flats, sill 1000, 1350 high: front x 4620, 2200 and x 8040, 2400. Right side y 2750, 2400; y 6950, 2000; y 10 550, 1800; y 14 200, 1800. Patio: laundry x 830, 900; kitchen x 2200, 1000; bedroom 1 x 1530, 2000. Baths, x 2840, y 9130 and y 11 970, 600 x 850, sill 1500.
- Stair, first, second and roof: y 0, x 1430, 1200 x 1350, sill 1000.

## Wet places

- `shaft`: 2920..4820 by 10 400..10 700, floor to roof. Hole `shaft_hole` (x 3060..4820) in the slabs of `first` and `second`; roof slab whole, services has 6 sleeves in it, x 3100..4750 by y 10 420..10 680. Door to it from the corridor (x 4900, y 10 550, 300 x 2100).
- Bath 1: all against the wall y 10 270, `way` 270: shower x 3320 (800 x 1200), basin x 3960 (450 x 400), toilet x 4500. Bath 2 mirrored, wall y 10 830, `way` 90. Shop toilet: basin and toilet at the same x as bath 1.
- Kitchen: worktop with its back at y 8400 (column and beam behind), x 1620..4080, sink at x 2200, electric hob at x 3400 (32 A), fridge at x 4450. Sheets closes the 70 behind the top with stone at z 870..900; pipes there stay lower. Laundry: tub at x 830, back at y 8400; washer on the left wall, y 7000. Heater on the left wall, y 6300.
- `kitchen_stack` (1540, 8750) stands in the patio for sink and tub of both flats. `rain_pipe` (2690, 10 550) in the patio; gully in its middle.
- `cold_riser` (320, 5550), laundry corner. The left wall of the laundry is now concrete: pipes go on its face. Cold and hot for the baths, 20 mm, run in the 50 of the floor finish (middle z -37) by laundry, kitchen, passage and corridor to the shaft; tile there 12 at most. Services opens finish and walls. `mains_riser` (340, 360), hall corner, up to the tanks, boxed by architecture x 160..400 by y 160..420 from ground to `second` (`a_mains_box`); the board that looks to the stair comes off.
- Two tanks of 1500 litres on the stair head, 1250 wide, (1460, 1650) and (1460, 3650), 1700 kg each.
- Buried drains: sewer x 4500 with its last box at (4500, 900); kitchen line y 9900 with a box at (1540, 9900); rain apart, x 3950, box at (3950, 2100) and on to the street, y -600: the city has to confirm a rain pipe there below -1.00. All between z -700 and -1050. No footing in x 1450..4600 by y 9700..10 700, x 3800..5000 by y 0..10 700, nor x 1450..1650 by y 8650..9950.

## Electricity (services)

- Four meters in the front wall, x 2280 and 2500, z 1000 and 1500; x 2150..2740 of that wall holds nothing else.
- `power_riser`: x 2450..2690, y 285, boxed by architecture x 2400..2760 by y 160..330, ground to `second`.
- Panels, 900 free before each: flats on the kitchen side of the laundry wall (1620, 7100), looking right; shop on the dry wall of the shop, x 4980, y 13 700, looking right (or the nearest place that works); common in the hall (160, 750), fed from the floor.
- Conduits in the slabs, middle z -125.

## Who does what where parts meet

| Where | Who and what |
|---|---|
| Walls | architecture. They stand on the slab (-50) and stop under the beam: 3100 high on ground, 2400 above; with no beam, under the slab. They end at column faces, never inside. In street and patio walls with windows the brick ends 25 before the column, with a soft joint and a small concrete post at that end |
| Face heights | on a wall, `face(@w, 0, x, 50)` is the finished floor |
| Slabs | structure: outline 0..10 000 by 0..16 000, less `patio_hole`, stair strip, `shaft_hole` (not in the roof). Top at level -50, roof too |
| Holes for single pipes | services, with `open ... from` the slab or wall, 20 wider than the pipe; never in a column, nor in a beam but for one upright conduit of 20 mm per place, 500 or more from a column, each one listed |
| Floor finish | architecture, 50, walls to walls. Structure sets a 50 step of concrete under the first riser of the ground flight |
| Ground | structure: slab top -50, 100 thick, gravel 100; foundation beams top -250, bottom -650, but the straps along y in bays A-B and D-E bottom -700, cast with the footings; footings bottom -1200 (top -700). Services pass under the beams, away from footings; architecture leaves the lids of boxes in the floor, sheets puts nothing on them |
| Roof finish | architecture: 40 at the outlet to at most 145. It falls 0.6 % along x and 0.6 % along y, 0.85 % where both add up, to the scupper `a_r_outlet` by `rain_pipe`. Overflow `a_r_overflow` 300 x 100 through the patio parapet at y 10 000, 100 over the outlet and 60 under the sill of the roof door. Stair head roof: 0.8 % along x. Services the downpipe |
| Tank stand | structure, 150 high on the stair head slab; tanks services; railing round it architecture, with a gate that shuts itself and opens only inwards at the top of the ladder (`a_t_gate`, x 3000, y 4270..4930) |
| Lintels, windows, doors | architecture; keep columns and beams out of them |
| Railings | stair's own by its piece (structure); edge of the hole at `roof` and parapets architecture |
| Ceilings | architecture: baths at 2350, shop toilet and cleaning at 2700 over the floor, to hide drains of the floor above |
| Rooms | only architecture writes `room`, its name clear of the furniture that sheets listed. Kitchen cabinets, worktops and their sinks: sheets draws the worktop **with** its sink; services only joins it |
| Fixtures | services: toilets, basins, showers, laundry tub, heater, tanks. Fridge, cooker, washer: sheets |
| Party lines | `@party_lines` in base makes `clashes` name whatever goes over them |
| Axis marks, dimensions, sheet pieces (`paper`, `plan`, `section`...) | sheets alone |

Names start with who writes them: `s_`, `a_`, `p_` (services), `d_` (sheets), since a name is one for all the files.

## Settled in the second round

Decided by FIX.md: concrete walls, deeper straps, rain to the street, the real falls of the roof, shop panel on a dry wall, a water meter for the shop and for each flat, overflow and washout of the tanks, codes for all the steel. The canopy hangs from 14 steel brackets whose plates are cast in the edge beams of `first` (`a_arms` in architecture.hema has their places).

## Settled

| From | Taken | Changed or refused, and why |
|---|---|---|
| structure | 2 to 9 | 5: beam 35 nearer the front, since the flight of `waist: 170` goes 281 under the landing. 1: taken, but the column at `x2` grows only to the right: to the left it stood in the meters and the riser. For it the living window is x 4620, 2200 |
| services | 1 to 6, 8, 10 | 7: taken; hall door and the windows over it go 100 left to clear the meters. 9: flat and shop panels moved, since their wall now has a beam over it |
| sheets | 1 to 7, A1 sheets | nothing refused |

Open, for the engineer: soil (200 kN/m2 assumed), sizes and steel of the frame, street water pressure (about 15 m needed, or cistern and pump), where the city takes the rain.
