# Compare: what changed between two versions

```sh
cp -r house before
hemaform compare before/house.hema house/house.hema
```

`hemaform compare OLD NEW` says what NEW changes in OLD, to read before approving what someone else did. Copy the whole folder before the work begins, since what a file includes and its survey are read beside each version, and name the `.hema` file in each. With git, `git worktree add ../before HEAD` puts the last commit in a folder of its own.

```
warning  door@back: it goes past the edge of what it stands on: 250 mm before its start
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

- `came` and `went` are the pieces that only one version has. `changed` ones have another value, written in their line or given by their piece when the line leaves it out. `affected` ones have the same values and still come out another way: a window went into that wall, its neighbour moved, the ground is another, or its piece is written another way. `moved` is how far the lowest corner of its box went.
- `takes` at the end is what the whole building takes, only the materials that are not the same.
- `warning` is one that was not there before, `still` one that was and now gives other figures, and `mended` one that is gone. `text` is a line that defines something and is written another way: a material, a piece, an `include`, a survey, the ground, the norms. A sheet is a piece like the others. The lines that place pieces, and a `let`, `for` or `if` outside a piece, show only by the pieces they change.
- Pieces that change in the same way share a line, and `came`, `went`, `changed` and `affected` show 20 lines each at most. `hemaform compare OLD NEW wall` prints every wall that is not the same one by one, with where it was and is when it moved, and `wall@north` only that one. Then there is no `text` but the names that changed, nor what the whole building takes.
- Pieces are compared by name. One without a name in the file gets it from what its line says, so it is another one after changing the line by hand. It is followed all the same when it fills the same place, or when only one thing of its line changed; if not, it shows as one that went and one that came. To be sure, write in the new file the name that `hemaform check` gives it in the old one. One that has a name and gets another, as with `hemaform rename`, is followed when it fills the same place or its line says the same: it shows as `text  door@study -> door@office`, and those that stand on it do not show.
- Comments, spaces and the order of the lines are not compared, though sheets are printed in that order. Where the order changes a piece, as with `first`, that piece shows. An opening that overlaps several names only two of them in its warnings, so the order can change which ones it names.
- A sheet, a table or a label that is written the same does not show, though what it draws or counts is another. Drawings to draw over and clouds are not opened: only their lines are compared.
- `--json` at the end writes `came`, `went`, `changed`, `affected`, `text`, `takes`, `warnings`, `still` and `mended` as lists, and `same` as a number. What changed has `was` and `now`, and `before` is the name a piece had when it is another. When a file cannot be read as a building it writes `mistake` instead, as `check` does, with its `file`.

It ends with 0 when there is nothing to tell, 1 when something is not the same, and 2 when a file cannot be read or no piece has that name.

`hemaform view NEW --against OLD` shows the same difference on the building, green for what is new, red for what is gone and orange for what changed: see `hemaform help window`.
