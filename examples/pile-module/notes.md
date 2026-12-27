# Weekend module on piles: choices and assumptions

**What the client left open, and what was chosen**
- 6.10 x 3.66 m is the closed module; the covered deck (6.10 x 1.88 m) is added in front. These sizes use whole 1.22 x 2.44 sheets.
- One room 17.2 m², bathroom 2.9 m² at the back right, wardrobe between them. No kitchen: not asked for.
- Floor 0.60 over the ground, taken level. The deck looks to the valley; the plot, its north and its slope are unknown.
- The "piles" are nine hand-dug concrete piers 350 x 350 on pads 900 x 900, 1.00 m deep, and one strip under the steps. See "Tell the client".
- Steel tubes, welded and painted in a workshop, bolted on site; only the nine saddles are welded there. Heaviest piece 44 kg; roof panels about 70 kg.
- No diagonals, so windows stay free: columns are fixed at the base and joined at the top by stiff eaves beams and rafters. Floor beams turn freely on their bolts.
- Roof falls 8 % to the back, with gutter. Railing 1.00 over the deck, although it is only 0.55 up.
- Steps have a handrail on one side; there is no ramp.

**Loads, by judgement and not taken from a code (kg/m² unless said)**
- Floor and deck 200; roof 50; wind on walls 65 in all, on every face; wind lifting the roof 70.
- Outer walls 110 kg/m and bathroom partition 60 kg/m on their beams. Earthquake: 0.35 of the dead weight (about 4500 kg), sideways, shared by the nine columns at floor and roof.
- Wind and earthquake act in both senses, along x and along y. Steel is worked at 250 N/mm².

**What `loads` says:** nothing over 0.85 (joist J1x, sag); floor beam FB4 0.84, rafters 0.73, purlins 0.60, columns 0.48, eaves beams 0.20. With `soil = 100` kN/m², **assumed, no soil study exists**, the nine pads press 47 to 68 and the strip of the steps 21; none tips or lifts.

**By hand, outside the program:** footings again (table on S-01: worst e 0.23 of 0.30, worst pressure 68, the same as the program) and joints (table on S-05).

**For the engineer to settle:** soil, salts, official wind and earthquake values, the limit for sideways movement (about 12 mm elastic, feet taken as fixed), bars of the pads, welds. The drawings are not signed.

**Tell the client first:** these are not slim piles. They are nine pads of 0.90 x 0.90 and about 7.8 m³ of digging, by hand, with the steps and the rain pit. If touching the ground lightly matters most, price screw piles after the soil test.

**Tell the client too:** no kitchen and no hot water (a circuit is left ready); the bed is reached from one side only; no ramp; a site plan has to wait for the real plot.

**Not designed:** septic system, water tank or pump, power supply to the plot, permits.

**Drawn simply:** the roof panel is flat, without ribs; screws are counted in boxes; traps, wires and shower lining are not drawn.

**Files:** `project.hema` is what is built; it includes `base.hema` (materials and pieces) and `sheets.hema` (drawings and lists). The steel, plate, bolt, concrete and board lists are counted from the model.
