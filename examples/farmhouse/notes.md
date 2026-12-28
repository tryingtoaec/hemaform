# Choices and assumptions

In the gallery: `farmhouse.pdf`, with 15 sheets of 594 x 420 mm, and the pictures. The drawings in DXF, the page for a phone, the amounts in CSV, the IFC and the GLB come out of the same text with `hemaform export`.

**There is no code of the United States in the program.** Nothing here was checked against one, and nothing here says that it complies with one: not the structure, the stairs, the exits, the energy, the plumbing nor the electricity. The architect, the engineer and the trades of the place have to do it, with its own snow, wind, earthquake and frost.

## Chosen because the client left it open

- Three roofs in a row with a low flat link between them: the bedrooms (7.32 x 12.80 m), the great room (12.19 x 7.32 m) and the garage (7.32 x 6.71 m), measured by the middle of their studs. The bedrooms and the garage shed part of their snow and water onto the low roofs, which have to take it to their outer edge.
- 0.00 is the finished floor. The meadow falls about 2 % to the road, so the floor is about 0.42 over the ground in front, and the porch is reached by two steps. The garage is 150 lower.
- Roofs at 40 degrees, of standing seam on boards. The ridge of the great room is at +6.86 and those of the others at +6.51.
- The two cars fit in the garage beside the work bench, and there is a door from it to the mudroom, so nobody gets wet. The porch has room for four chairs in front of its windows.
- The great room is open up to the slope, under two trusses of timber in sight. So is the main bedroom, without truss. The other rooms have a flat ceiling.
- Garage door of 4.88 x 2.25 m. The range, the dryer and the water heater burn gas; its pipe is not drawn.
- The drains go to a box on the west side, and from there to a septic tank that others design. The water comes in on the east.

## Structure

- Outside studs of 38 x 140 every 406 and inside of 38 x 89, one plate under and two over, footings of 450 x 250 at 1.05 m.
- Two ways to hold the rafters. Over the great room and the main bedroom there is no ceiling to tie them, so a ridge beam of 140 x 300 takes half of the roof to the trusses and the posts, and the walls are not pushed out. Over the other bedrooms and the garage a joist beside each pair of rafters ties them.
- `hemaform loads` follows the weight of the rafters of the ridge beams, the trusses, the posts and the porch: the most used is a post under a ridge, at 0.77. It does not follow studs, tied rafters, low roofs nor footings, so sheet S-03 has a first calculation by hand of the worst of each. It is of weight and snow alone.
- Assumed: 95 kg/m² of roof and 120 kg/m² of snow on plan, 45 and the same snow on the porch, timber that bends to 18 N/mm² before it breaks and is used at 1/1.67 of that, 9,000 N/mm² of stiffness. The place may ask for much more snow.
- Not worked out: wind and earthquake, the plywood as bracing, the wall beside the garage door, which is short for that, anchors, straps, hangers, nails and the steel at the joints of the trusses. Nor the snow that slides from a steep roof onto a low one, the 330 mm of each ridge past its last post, the splice of the ties that are longer than a piece of timber, and the joint between the studs of a gable and the triangle over them where no ceiling holds it. Nor the soil: the footings press 36 to 45 kN/m² on it.

## Not drawn

- Heating, cooling and fresh air, gas, the flue of the hearth, the septic tank, gutters and where the rain goes, smoke alarms, the opener of the garage door, and as many outlets as a code there may ask for.
- Where to clean the main drain, 25 m long, and a vent of its own for each toilet: they lean on those of the basins beside them. Outdoors, between the bedrooms and the great room, that drain has only 0.18 m of earth over it and wants a cover against the cold.
- Sheet that sheds water, tape and flashing. Where the porch meets the wall, and at the low roofs, the builder needs them.
- The low roofs are drawn flat, with 60 mm of wool on top that is to be cut to a fall. Where that water leaves is for the architect to say.
- The electricity is drawn as one line of 120 V, because a panel in the program has one voltage. A service there has two lines, of 120 and 240 V.
- The tables of water and drains give sizes, lengths, falls and units. What each pipe can carry is not judged, since the units come from no code of there.

## The land, the pictures and the amounts

- The survey in `meadow.xyz` is made up, and so are the trees, the fence and the drive.
- The pictures are what the program draws, without touching them up. By day and cut in two it is `--real`, and at dusk and inside `--night`, with the lamps of `services.hema`. The cut is the view "Cut in two" with `--keys 3X`, and what it goes through is dark in places. `section-drawing.jpg` is the same cut as an ordinary section, trimmed at its sides.
- The amounts are net. Wool, wood of the finishes and drywall go by area, without offcuts. The garage has open joists and no wool over it.
