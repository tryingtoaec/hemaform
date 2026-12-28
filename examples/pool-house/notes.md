# House with a pool: notes for the client

It is the house of the picture that opens this repository, `assets/maquette.png`, drawn as one that could be built.

## What you get
- One floor of 17.00 x 9.80 m, 155 m² inside: living room, kitchen with an island and dining table in one space, two bedrooms and a bath. The garden side, to the south, is glass from the floor to the roof.
- A roof that goes 1.80 m past the glass over the terrace. Posts and beams stay in sight every 2.40 m, and the boards of the roof are the ceiling.
- A terrace of wood with steps to the grass, and a pool of 10 x 3 m, 1.10 to 1.80 m deep, with red water.
- 14 sheets in `pool-house.pdf` and 4 pictures. `hemaform export pool-house.hema FOLDER` writes the PDF and the DXF, and `hemaform export pool-house.hema NAME.html`, `.csv`, `.ifc` or `.glb` the rest.

## No code of the United States
The program has no code of the United States in it, so nothing here was checked against one, and nothing here says that it meets one. That goes for the frame, the wind, the earthquake, the energy, the glass, the pipes, the wires, the fence of the pool and the ways out. The people who sign and the city do that.

## Decisions
- The picture has a stair, and you asked for one floor: a hall with a screen of slats takes its place.
- Frame: fir posts of 90 x 140 mm and beams of 90 x 285, each beam in two lengths that meet over the middle post. The two ends have posts and beams of 140. The walls are studs of 38 x 140 every 406 mm, 2x6 at 16 inches, on a slab. They carry no roof: they close the house and brace it.
- The boards of the roof are 64 mm thick. The insulation goes over them and is cut to fall 2 % to a gutter on each long side. Four chains take the rain to beds of stones.
- The ground is 0.20 m under the floor at the back, where a shallow dip takes the rain round both ends of the house, and 0.45 m under it in front. The slab goes on earth brought and compacted. The terrace and the border of the pool end up to 0.70 m over the grass.
- Lamps have their conduits in the insulation of the roof, and outlets under the slab. No wire crosses a beam.
- The water heater stands in a cupboard of the bath.
- Two panels, one of 240 V and one of 120 V, because the program gives each panel one voltage. An electrician can make them one.

## Assumed: please confirm
| What | We used |
|---|---|
| Land | falls some 2.6 % to the garden. The survey is made up for this example, and shows the land as it is left: what is moved to make the dip at the back is not counted |
| Soil | holds 100 kN/m² and grips 0.35. Nobody has measured it: a soil study decides |
| Roof | 100 kg/m² of live load, 20 of what lies on it, wind that lifts 70 |
| Timber | stiffness of 11,000 N/mm² and 15 N/mm² in bending. The grade that is bought decides |
| Water | 28 m of head at the meter |
| Sewer | in the street, more than 0.70 m under the floor. If it is higher, a pump |
| Power | 240/120 V, 100 A, hob and water heater electric |

## An engineer must sign
- The first check of the program looks at weight and at wind that lifts. Each beam is worked out as resting, not joined, on the middle post, and uses at most 0.85 of what was assumed it takes, or some 0.92 by hand with the load only between the posts. Under the wind the pads count on their weight alone.
- Not worked out: earthquake, which in California decides, and wind from the side. Both go through the boards of the roof to the walls with plywood. The garden side is nearly all glass, with only 2.3 m of wall, so expect more: a steel frame there, or longer walls.
- The plates that hold posts, beams and roof together. They are not drawn.
- The bars of the pads, the edge beam and the slab: they are usual ones, not designed.
- The terrace: its beams and small pads are drawn on S-04 and were not worked out.
- The pool. Only its shape is drawn: no steel, no drain, no pump and no pipes. Its shell stands partly out of the ground, with water on one side alone.

## Not solved here
- A fence or a cover that keeps children away from the pool. It is needed before there is water in it.
- A rail or planting where the terrace is highest over the grass.
- A place for the washer and the dryer.
- The lines of the lot, the drive and where the car stays.
- An outlet on the island. Its conduit goes under the slab, so say it before the slab is poured.
- Heating, cooling and fresh air. The panel has a breaker with no conduit for them, and another for the pump of the pool. Once they are chosen, the 100 A are looked at again.
- A hood over the hob, which stands before a window: one that takes the air down, or the hob moves to the island.
- What gives the water its red. Ask who treats the pool: red lining under clear water does it with no dye.
- Sun on the glass: the roof shades it at noon in summer, and not in the afternoon.
- Sheets of metal round the roof, glass and doors against rain, and membranes behind the boards. The builder shows them before starting.
- The gutters are drawn level. The builder gives them a fall to the chains; two slots in each front board let the water over if a chain is blocked.
- Quantities have no waste, nails, screws or prices, and count cupboards and tables as solid wood.

## Change it
`pool-house.hema` places the pieces, `parts.hema` has those of this house, `services.hema` its pipes and wires, and `sheets.hema` the drawings. `hemaform check pool-house.hema` after any change.
