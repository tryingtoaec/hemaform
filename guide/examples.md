# Projects to read, copy and change

The folder `examples`, beside `guide.md`, has whole projects to read, copy and change, each in a folder of its own. Each one passes `hemaform check` without a warning, and `blood test model` keeps its figures from changing unseen. `examples/README.md` is the gallery, with their pictures, what each one takes and how to open it.

- `shed/shed.hema` is a timber shed of 6 x 12 m: footings, posts, trusses, braces, purlins, sheets, boards and a gate, all as separate parts for `hemaform parts`. `hemaform loads` works it out under its weight, the load of the roof and wind from two sides. It prints two sheets.
- `platform/platform.hema` is a level platform on the slope of `slope.xyz`, beside it, with banks instead of walls, gravel, a slab and a ditch above it. Its `terrace` counts what is dug and what is filled, banks included: change `high` and say `hemaform check platform/platform.hema terrace` until they balance. It prints a plan with contours, a section and the corners to stake in the coordinates of the survey.
- `house/house.hema` is a house of two floors, of brick held by concrete columns, with its footings, slabs, stair, flat roof, doors, windows, rooms, furniture, water and drains. Its levels have names and its pieces are those of `pieces`. `house/sheets.hema` has what it prints, on nine sheets: plans, sections, elevations, tables, foundations, columns, slabs, details and pipes. Its library files are links to `pieces`: copy the folder with `cp -rL`, and on Windows, where links may come out as short texts, copy the files of `pieces` over them, all but `materials.hema`.

The strength of the timber, the loads and the slopes of the banks are ordinary values to begin with, not those of a place: put yours.
