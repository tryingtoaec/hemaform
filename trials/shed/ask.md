# A timber shed

Make the whole project of an open timber shed for storing hay. Write it in `project.hema`.

- It is 6 m long and 4 m wide, measured to the outside of the posts. One corner is at (0, 0), the long side runs along x and the short one along y.
- The front is the long side at y = 0. It is open. The roof falls from the front to the back: nothing under it is lower than 2.4 m at the back, and the top of the shed is no higher than 3.5 m.
- The roof is steel sheet and passes at least 300 mm over the posts on every side.
- Posts are pieces called `post`, and there are at least 6. The beams on top of them are pieces called `beam`, what lies on the beams is pieces called `rafter`, and the sheet is a piece called `roof`.
- All the timber is a material called `timber`. It weighs 550 kg/m³, its stiffness is 9000 N/mm² and its strength is 8 N/mm².
- The roof carries 50 kg on each square metre besides its own weight. Every member has to stand under it, by the first check that Hemaform makes.
- Deliver two sheets: one with the plan and its dimensions, another with a section across the shed. A table with what to buy goes on one of them.
