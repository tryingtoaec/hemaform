# Coffee drying and packing hall: notes for the client

## What you get
- A hall of 15 x 30 m between column lines, 14.80 m clear from column to column, no columns in the middle, and 5.10 m free under the trusses. The lamps and cable trays hang to 5.03 m.
- Two gates of 4.70 x 4.70 m, one in each end wall and in line, so a truck can drive through. Two steel doors for people.
- A loading platform outside on the long south side: 8 x 4 m, its top 1.10 m over the yard. The forklift goes out by its own gate, P7, onto a landing level with the hall and up a ramp of 9.5 m at 10 %, all under one canopy. A stair, rails, rubber bumpers and a canopy over it.
- An office of 20 m² with two windows over the hall and one to the outside. Beside it a bathroom with toilet, basin and shower.
- A lantern of 20 m along the ridge: clear roof for light, louvres with bird mesh on both sides for air. Eight louvres low in the long walls let the air in.
- 15 sheets in `farm-hall.pdf`, a page for the phone in `farm-hall.html` and 6 pictures. `hemaform export project.hema FOLDER` writes the PDF and the DXF, and `hemaform export project.hema NAME.csv`, `.ifc` or `.glb` the rest.

## Decisions
- The truck side of the platform has posts that lift out and two chains. Take them off only while a truck is there, and put them back. They warn of the edge, 1.10 m high; they would not hold someone who falls against them.
- Structure of steel tubes, a frame each 5 m. Columns fixed in concrete pads and joined to both chords of the trusses hold the hall across; crosses in the roof and walls hold it along. About 21.5 t with the canopy.
- Block wall 1.20 m high all round, against knocks and splashes, and painted steel sheet over it.
- Concrete floor 18 cm on 20 cm of gravel, with a joint at each frame.
- The gates are in the end walls, where no roof water falls.
- Roof water: a gutter on each long side with a pipe at both ends, then buried pipes of 200 mm to two outlet boxes, R4 and R5, on the west side.

## Assumed: please confirm
| What | We used |
|---|---|
| Site | flat, yard 15 cm under the floor. No survey was given; north is assumed |
| Soil | holds 100 kN/m² at 1.30 m and grips 0.25, the value for sand in table 1806.2 of the IBC. Ground level at -0.15 m. A soil study decides |
| Roof live load | 30 kg/m² |
| Wind | 50 kg/m², about 100 km/h: 40 pushing and 30 pulling on walls, 70 lifting the roof, with the gates open, at the same time as the side wind |
| Earthquake | 0.3 of the weight, taken from the engineer's review, put on the roof |
| Concrete, bars | 21 and 420 N/mm² |
| Rain | 150 mm an hour |
| Forklift, lorry | not told. The review used a truck of 2.5 t with 2.9 t on a front wheel. Tell us the real one, the room it needs, loaded, to turn 90 degrees on the landing of 4.5 x 4 m, and the height of the truck bed |
| Power | 380/220 V, three machines of 7.5 kW, 32 kW in all |
| Water | 12 m of head at the meter. If there is less, a tank and pump |
| Country | not told. Some rules of Peru for industry were used as a yardstick, not as proof that it complies |

## An engineer must sign
- The steel, its joints on S-05 and anchors on S-06. They are drawn and counted, but the sizes are ours, to start from: no weld, bolt or plate was calculated. The program's first check gives at most 0.98 of what it takes as safe (the wall girts, by slenderness).
- Wind, lift and earthquake for the real place.
- Pads, pedestals, grade beams, platform and ramp walls: strength of concrete and its steel. The steel drawn is usual, not designed.
- The floor for the wheels of the forklift. 18 cm is a proposal; the office walls stand on it.
- Light, cables, breakers and earth. Drains and water. Fire: exits, extinguishers, and smoke or dust from drying.

## Not solved here
- Where the rain goes after R4 and R5 and where the sewer goes after its box: sewer, ditch, soakaway or septic tank, by the site. These lengths are not in the quantities.
- Dryers, their chimneys and fuel. Tell us which, before the roof is made.
- How many people work here: one bathroom may be too few.
- Quantities have no waste, laps of bars, wires or prices. Laps of sheet, screws, flashings and paint are estimated on G-01. Earth is measured in the ground, without swell. The tray, gate gear and board need a quote from their makers.
- Trusses come in two halves, bolted beside the ridge. Shop splices of tubes longer than the stock are for the maker to show.

## Change it
`project.hema` places the pieces, `parts.hema` has the pieces of this hall, and `sheets.hema` the drawings. `hemaform check project.hema` after any change.
