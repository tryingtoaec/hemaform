# Chapel on the hill: notes for the village

**What you get.** One nave for 60 people on 12 benches, with two places for wheelchairs in front; an altar in front of a brick screen; a wall of glass behind it; a sacristy of 13 m²; a covered porch of 32 m². The roof climbs from 2.60 m at the porch to 5.40 m at the altar (underside of the ties).

## What we decided, and why
- **The chapel lies along the hill**, with the porch and the altar at nearly the same height of ground. It halves the digging and lets wheels come in without a long ramp. Across it the land falls about 1.8 m.
- **The curve is made of straight wood.** Nine frames, 2 m apart, each higher than the one before. Between two frames the roof is flat, so nobody has to bend wood.
- **No crane.** Frames are planks bolted together. Rafter planks weigh about 28 kg; the heaviest piece, a post of 5.20 m, about 86 kg; a tie of 7.40 m about 92 kg. Raise the posts first, propped and tied, then bolt the rest above from a scaffold. Never leave a frame without props before its purlins and eave beams are on.
- **Stone** to 1 m, **wood** above, **brick** for the floor, the sacristy and the screen.
- **Light**: glass behind the altar, nine side windows that open, and a strip of glass under the roof on both sides.
- **Way in for the wheelchair**: two ramps of 5 m at 6 % with a flat rest of 1.50 m, handrails on both sides, no step at the door, and rails that do not stop at the rest. A second door of 1.00 m, on the hill side beside the altar, opens to the outside; a slope of 2 m at 7.5 % takes it down to the paving. There are also 5 steps of 16 cm on the side of the square. The path from the square up to the foot of the ramp is outside the points you measured: it still has to be measured and drawn.
- **Water**: gutters to two pipes at the porch, a drain in gravel on the uphill side, a pipe of the hill side that stands against the bank and leaves 1.08 m free on the way out, and two pits with stone below the building, 3.5 m and 4.7 m from the nearest footing.

## Earth
| | m³, measured in the ground |
|---|---|
| Dug in all | 147 (80 for the level place, the rest for footings, path, drains and pits) |
| Rammed under the floors | 14 |
| Put back beside footings and pipes | 20 |
| Left over, to spread or carry away | about 112 |

Loose earth takes more room than in the ground. Keep the black topsoil apart, and do not ram it under the floor.

## For the donations
The list is on sheet A-01, the wood of the frames and the order of work on A-08, the bolts and bars on A-10, every part in the list that `hemaform export project.hema parts.csv` writes. The amounts have **no waste added**: add what your builders are used to losing. The gutters are drawn 3 mm thick, so their real weight will be much less. "Concrete", "mortar" and "small stone and mortar" are finished volumes: the mason turns them into cement, lime, sand and stone. Order 36 m of gutter. Not listed: electricity, paint, wood treatment, nails, scaffold, membrane, and most of the folded sheet of the edges.

## What we assumed: please confirm
- The country is not said. We used the rules for Peru, as a community building. If you are elsewhere, they have to be checked again.
- Nobody measured north. Morning or evening sun behind the altar depends on it.
- Soil that holds 1 kg/cm² (100 kN/m²). It is a guess until a soil study.
- Snow or people on the roof 40 kg/m²; wind 40 kg/m² pushing and 30 pulling on the walls; wind lifting the roof with 45 kg/m². These are our figures, to be replaced with those of the place.
- Dry, treated structural wood with a stiffness of 5500 N/mm² and a safe bending stress of 10 N/mm². An engineer checks it against the wood you are given.

- Concrete of 21 N/mm², bars of 420 N/mm², mortar 1 : 1 : 5, laminated glass of 8 and 10 mm. All assumed: sheet A-10 lists them.

## What an engineer must sign before anyone digs
1. **Earthquake.** No code calculation was made. A trial push of 220 kg on each of the 18 post heads, about 0.3 of the weight of roof, frames and boards, moves the building 9 mm across. Along it, the footings under the crosses, now poured as one with a ground beam between them, have 1.7 or more against tipping. A front brace footing has 1.27 across when each half stands alone, so both halves are poured as one, with bars through the middle. The ground beams and their bars (A-10, B16 and B17) are a start: the engineer calculates and signs them. The stone walls, the screen and the sacristy were not in that trial.
2. The bolts: sheet A-10 gives number, size and distances for every joint. Their strength was not calculated.
3. The splice of the tie, if no wood of 7.40 m is found.
4. Lift: with the 45 kg/m² assumed the roof almost weighs nothing. A windier place asks for more: shoes, bars and angles are drawn for it, not calculated.
5. Pads (at most 44 kN/m² in the first check, without the stone wall that also stands on them), strips, and the steel in all the concrete.
6. The bank uphill, 1 up for 1.25 out and about 1 m high.
7. The glass and its posts, and the roof of the sacristy (rafters 50 x 150 every 600 mm).
8. The size of the gutters, pipes and pits, once the rain and the soil are known.

With 40 kg/m² of wind the building now moves 8 mm. It was 44 before the braces.

## Still open
A toilet and electric light are not drawn. Ask the municipality if it demands them for 60 people. The survey points S1 to S4 of sheet A-02 come from your file: ask the surveyor to mark them on the ground again before setting out.

## Files
`project.hema` places the pieces, the other `.hema` files hold them, and `plot.xyz` has the points you measured. `hill-chapel.pdf` has the 10 sheets and `hill-chapel.html` opens on a phone. `hemaform export project.hema FOLDER` writes the PDF and the DXF, and `hemaform export project.hema NAME.csv`, `.ifc` or `.glb` the rest.
