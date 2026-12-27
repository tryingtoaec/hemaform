# Compare: what changed between two versions

```sh
cp -r house before
hemaform compare before/house.hema house/house.hema
```

`hemaform compare OLD NEW` says what NEW changes in OLD, to read before approving what someone else did. Copy the whole folder before the work begins, since what a file includes and its survey are read beside each version, and name the `.hema` file in each. With git, `git worktree add ../before HEAD` puts the last commit in a folder of its own.

```
warning  door@back: it goes past the edge of wall@south: 150 mm too far along it
text  piece slab is written another way
came  door@back  900 x 992 x 2100 mm from (-250, 3900, 0), on wall@south, wood 0.068 m³, metal 1 u
went  window@w2  1200 x 70 x 1200 mm from (3900, -35, 900), on wall@north, glass 1.21 m², metal 1 u
changed  window@w1  wide 1200 -> 1800, size 1200 x 70 x 1200 -> 1800 x 70 x 1200 mm, moved (-300, 0, 0), glass 1.21 -> 1.87 m²
affected  wall@north  plaster 13.86 -> 14.58 m²
affected  wall@south  plaster 16.74 -> 15.17 m²

1 came, 1 went, 1 changed, 2 affected, 3 the same, 1 new warning
takes  plaster 53.28 -> 52.43 m², 0.86 less
takes  wood 0 -> 0.068 m³, 0.068 more
takes  glass 2.42 -> 1.87 m², 0.55 less
```

- `came` and `went` are the pieces that only one version has. `changed` ones have another value, written in their line or given by their piece when the line leaves it out. `affected` ones have the same values and still come out another way: a window went into that wall, its neighbour moved, the ground is another, or its piece is written another way. When no figure moves, it says which piece on it came, went or changed: `comes out another way, with window@two on it`. `moved` is how far the lowest corner of its box went.
- `takes` at the end is what the whole building takes, only the materials that are not the same.
- `warning` is one that was not there before, `still` one that was and now gives other figures, and `mended` one that is gone. One that says the new name of a piece where it said the old one is the same. `text` is a line that defines something and is written another way: a material, a piece, an `include`, a survey, the ground, the norms. A sheet is a piece like the others. The lines that place pieces, and a `let`, `for` or `if` outside a piece, show only by the pieces they change.
- `sheet` is one that will not print the same, with the drawings and tables on it that are another: `sheet  A-01 General  changed Overview, Quantities`. The section below says how they are compared. Files without sheets, like these, show none unless a PDF is asked for.
- Pieces that change in the same way share a line, and `came`, `went`, `changed` and `affected` show 20 lines each at most. `hemaform compare OLD NEW wall` prints every wall that is not the same one by one, with where it was and is when it moved, and `wall@north` only that one. Then there is no `text` but the names that changed, no `sheet`, nor what the whole building takes.
- Pieces are compared by name. One without a name in the file gets it from what its line says, so it is another one after changing the line by hand. It is followed all the same when it fills the same place, or when only one thing of its line changed; if not, it shows as one that went and one that came. To be sure, write in the new file the name that `hemaform check` gives it in the old one. One that has a name and gets another, as with `hemaform rename`, is followed when it fills the same place, when its line says the same, or when it was only moved on the piece it stands on and no other like it came or went there: it shows as `text  door@study -> door@office`, and those that stand on it do not show.
- Comments, spaces and the order of the lines are not compared, though sheets are printed in that order. Where the order changes a piece, as with `first`, that piece shows. An opening that overlaps several names only two of them in its warnings, so the order can change which ones it names.
- A label or a dimension that is written the same shows in its sheet and not as a piece, though what it says is another. Drawings to draw over and clouds are not opened: only their lines are compared.
- `--json` at the end writes `came`, `went`, `changed`, `affected`, `sheets`, `text`, `takes`, `warnings`, `still` and `mended` as lists, `same` as a number and `unseen` when the project is [too wide to walk](walk.md). What changed has `was` and `now`, and `before` is the name a piece had when it is another. When a file cannot be read as a building it writes `mistake` instead, as `check` does, with its `file`.

It ends with 0 when there is nothing to tell, 1 when something is not the same, and 2 when a file cannot be read, the PDF cannot be made or no piece has that name.

`hemaform view NEW --against OLD` shows the same difference on the building, green for what is new, red for what is gone and orange for what changed: see `hemaform help window`.

## The sheets, before and after

```sh
hemaform compare before/house.hema house/house.hema changes.pdf
```

```
sheet  A-01 General  changed Overview, Quantities
sheet  A-02 Floor plan and Roof plan  changed Floor plan
sheet  A-03 Sections and elevations  changed Section A, Section B, Front elevation, Right elevation
sheet  A-04 Elevations  changed Back elevation, Left elevation
sheet  A-05 Schedules  changed Doors and windows

Neither file has sheets: these are the ones that hemaform sheets would make.

changes.pdf  5 sheets, each before at the left and after at the right
```

A name that ends in `.pdf` after the two files says the same and writes there each sheet that changed: a page with the old one at the left and the new one at the right, at their size and scale. What is gone is marked in red on the old one, and what is new in green on the new one, so a door that moved has both. When no sheet changed it says so and writes nothing.

- In a drawing, a line, a filling or a text counts when it is not the same or not in the same place of the building: a dimension that says the same and had to make room for another is marked too. A drawing without `at` that only sits elsewhere on the paper does not count.
- In a table, the whole row is marked when one of its values is another. The `strip of titles` is what goes at the bottom, like the date.
- What cannot be marked line by line has a frame round the whole of it: a drawing or a table that came or went or has another place on the paper, a drawing with another scale, seen from another side, with another north or named by other sheets, and a table with its rows in another order. The line says the scales, `Overview 1:25 -> 1:50`, and the `paper` when its size is another.
- A sheet is the same one when it has the same name, or when it has another number and the same title, or the same drawings and tables: then the line says `was A-02`. Any other `came` or `went`.
- When neither file has sheets, for the PDF both are drawn on the ones that `hemaform sheets` would make for the one that takes more room, so a floor that came or went is seen in the same views; a line says so, and nothing is written in the files. When each one goes over a metre outside the other, or only one has a piece of its own called like one of those sheets, as `plan`, each is drawn on its own, and more is marked. When such sheets cannot be made it says why, as `hemaform sheets` does, and ends with 2. When only NEW has sheets, all `came`.
- It takes as long as `check` on both files. Drawing the sheets of files without them adds about 3 seconds for 5000 pieces and half a minute for 50,000, and many minutes when a piece has hundreds of round bars through each other, as `hemaform sheets` does. Asking for a piece by its name does not draw any.
- In `--json`, each one of `sheets` has its `name`, its `title`, `is`, which is `came`, `went` or `changed`, and the lists `changed`, `came` and `went` with its drawings and tables. `before` is the number it had, and `was` and `now` the scales.
