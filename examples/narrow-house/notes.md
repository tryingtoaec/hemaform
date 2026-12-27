# Choices and assumptions

In the gallery: `narrow-house.pdf` (15 A1 sheets), `narrow-house.html` to open on a phone, and the pictures. The drawings in DXF, the amounts in CSV, the IFC and the GLB are made from the `.hema` from the terminal: `hemaform export FILE.hema FOLDER` for the PDF and the DXF, and `hemaform export FILE.hema FILE.csv`, `.ifc` or `.glb` for the others.

## Chosen because the client left it open
- House 7.90 x 11.60 m, 5.40 m back from the street (car and path) and 3.00 m from the back (terrace, lawn, tree). 50 mm are left free to each neighbour.
- Court 2.20 x 4.00 m on the left side. It lights the dining room, kitchen, laundry, lobby and both upper bathrooms, and carries the pipes. The guest toilet has a high window to the front yard.
- Ground floor: hall with study, guest toilet, laundry with door to the court, open kitchen with breakfast bar, living and dining to the garden.
- First floor: main bedroom with bathroom and wardrobe to the garden, two equal bedrooms to the street, bathroom, lobby. The stair also has a rooflight; a hatch beside it gives access to the roof.
- Stair: 2 flights of 8 risers of 175 and treads of 270, 1.00 m wide.
- Floor to floor 2.80 m, 2.54 m inside, 2.30 m under the frame beams.
- Benchmark: pavement at the front left corner of the lot, -0.150; the ground is taken as level with it.
- Structure: concrete frames across the lot (columns 500 x 300, beams 300 x 450), confined brick party walls along it, ribbed slabs of 200 with clay blocks, isolated footings tied by ground beams, strips under the party walls, L-shaped footings under the yard walls. Column and frame-beam bars are single 9 m bars, without laps. Cross walls stand 20 mm clear of the frame.
- Car gate in four folding leaves; it needs no swing over the pavement. Court 100 mm lower than the house. Rain goes to a soak pit under the lawn, apart from the sewer.
- Parapets 1.145 m over the highest roof finish; the roof is for maintenance only.
- Buried water tank of 1.3 m³ with a pressure pump, no tank on the roof. Showers stand on raised trays so that no drain crosses a beam.

## Assumed, to be confirmed
- Front setback, open area, heights, court size and car space against the rules of the district. The only rules used are those the program holds for a house in Peru (`norms = "peru" for "house"`): 20 met, none broken, 1 out of range; the other 22 were not measured. One of those not measured asks for a taller parapet beside a neighbour (`hemaform norms`); it has to be read by the architect, since this roof is not for use.
- Soil that carries 0.20 N/mm² at 1.50 m; a flat lot; no neighbour footing in the way. Needs a soil study.
- Sizes and bars are preliminary. Sheet C-01 has a first calculation by hand, earthquake included, with its assumptions. Its coefficients are from memory and no article is cited. A structural engineer has to replace and sign it. Drift across the lot is 0.31 % with full sections and 0.50 % with cracked ones, against an assumed limit of 0.7 %. Open: twisting, floor beside court and stair.
- Depth of the street sewer (house drain leaves with its invert at -0.66), water meter place, electrical supply. Sheets M-01 and E-01 are schemes to be completed by their engineers.
- North was not given, so no arrow is drawn.

## How the amounts were made
- Net, from the model. Bricks are counted one by one. Bars are also listed by 9 m bars to buy (S-04). Forms, wall tile and paint are worked out on Q-01. Waste, wiring and small pipes are not measured; Q-01 says what to add.
- Aluminium is weighed at a mean of 800 kg/m³ over the outline, for hollow profiles.
- A GLB made straight from the file carries every bar and brick. A copy with `if detailed` changed to `if false`, and `if not detailed` to `if true`, gives one of 13 MB with the pieces closed.
- Level names: Ground floor is the one at the street, 0.000; First floor +2.800; Roof +5.655.
- The slab of the yard footings is poured in pits of at most 1.50 m; lap of 600 assumed, for the engineer to confirm.
- Kitchen, stair, living and dining are one room for the norms, because the space is open; its windows serve all of it.
