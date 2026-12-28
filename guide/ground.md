# The ground: surveys, earthworks and the land on a sheet

When nobody measured it, `ground = -150`, a line outside the pieces, says how high it is: here, 150 under the floor. Without it the ground is at 0. A piece can read it as `ground`.

```
survey site = "plot.xyz" from (512300m, 8664100m, 3250m) every 500
material soil = #8a7a5c

piece land(finish = soil) { add under(site) in finish }
```

A survey is a file beside the building with one point on each line, `x y z` in metres with spaces between them; a line that starts with `#` is skipped. The building only says its name. `from` is the place of the survey where the building has its (0, 0, 0), and `every` is the distance between contour lines, one metre if it is left out. Its points are joined into a surface that keeps only the ones it needs: none of the others is more than 25 mm off it, until it has 40,000. A corner of the plot where nothing was measured is left open. When the file changes, the ground does too.

- `onto(site, point)` is that point on the ground, so `onto(site, at).z` is its height. `onto(site, [a, b])` is the line from `a` to `b` lying on the ground, with a point wherever it bends: a profile, or the way of a path.
- `under(site)` is everything under the surface. `solid * under(site)` is the part of a solid that is in the ground and `solid - under(site)` the part that stands out of it. `under(site, outline)` keeps the ground inside an outline.
- The ground stays where it was measured: `move`, `turn` and `level` do not change it, and `onto` and `under` always speak of it before anything was dug. That is why the order of the pieces does not matter.
- A piece digs with `open SOLID from land`, and counts what it dug with `use SOLID * under(site) of excavation`. The ground itself is not counted. For two solids that overlap it is `use (a + (b - a)) * under(site) of excavation`: `a + b` counts what they share twice.

```
piece pile(at: point, wide = 250, top = 500, deep = 1200, finish = concrete) {
    let ground = onto(site, at).z
    check top > ground, "the ground covers this pile"
    add prism(circle(at.x, at.y, wide / 2), ground - deep, top) in finish
}
```

`hemaform land plot.xyz` says how big a survey is, its lowest and highest points, and the line that uses it. `hemaform land plot.xyz house.hema` writes that line in a building with three pieces to begin with: `land`, a level `platform` that digs and fills, and a `trench` that follows the ground. It makes the building when there is none. The solid of a `platform` is only what it fills, so its box and its drawing leave out the part that is dug: draw its `edge` with `note` to see it all.

The ground of an IFC comes as a survey too, with `hemaform import FILE.ifc NEW.hema`: [From other programs](export.md).

## The ground in a cloud

`hemaform scan land field.ply field.land` finds the bare ground in a cloud of points in metres with z up, like the one `hemaform scan cloud` makes, and writes it as a survey. `hemaform land field.land house.hema` puts it under a building, where the cloud of that building already is. It looks at places of 25 cm; `10cm` at the end asks for finer ones, and `hemaform scan land` alone says how to write it all.

- In each place it takes the lowest points that agree with those around them. What stands on the ground goes: walls, posts, trunks, bushes, roofs and stray points, and so does the forest at the edge. A thing that rises more than 30 cm for each metre of its half width, and 7 cm more, is not ground, up to 12 m wide. A low bush with gentle sides can pass for a bump.
- `measured well` is right to 10 cm or better, 95 times in 100; `measured poorly` is worse. A gap up to 2 m with ground on both sides is bridged and stays marked, a larger one stays open. Loose pieces under 3 % of the whole are left out, and it says how much they were.
- Grass hides the soil. The height comes from the lowest points seen within half a metre, and the doubt grows by the height of what was seen over them. On made up land with grass of 5 to 20 cm the result stayed 3 cm too high in the middle and 10 cm at most in 95 of 100 places. Points that scatter for another reason look the same and get the same doubt.
- A cloud is written as the camera walked, so passes over the same place can be told apart. Where two differ by more than their own error the height lies between them, the doubt reaches both, the place counts as measured poorly, and the area and size of the difference are printed and kept in the file. A place seen in one pass has nothing to be compared with.
- Heights and doubt know nothing of an error in the whole cloud, such as a wrong scale or a tilt.
- A cloud of 10.7 million points takes 2 seconds and 300 MB; three hectares at 10 cm open in 1.4 seconds.

`hemaform scan land field.land shed.ply field.land` adds another cloud, in the same coordinates, to a land that is already made. Where they meet each weighs by how sure it is, and what they disagree on is told in the same way: also earth that was moved between the two.

On such ground:

- Contours are smoothed without going more than 3 cm from the measured height, and are printed broken where it was measured poorly or bridged.
- `under(site)` and `onto(site, [a, b])` leave the holes open. A platform that goes over one warns with how much of it was not measured, and does not count it.
- `works(site, edge, high)` is a list for level ground at `high` inside an outline: cubic metres to dig, to fill, square metres of ground, the same along the slope, the share of the outline that has ground, and how much the first two can be wrong, in cubic metres. That doubt is as if every place were wrong to the same side, so it is wide on purpose. To dig as much as is filled, try heights until both are alike: Platform (B) in the window finds that one by itself.

The file is one line, `hema land 1`, and then binary, little endian: the places across and along (`u32`), the side of a place and the centre of the first one (`f64`, millimetres), then for every place its height over that (`f32`), its doubt and how far two passes are apart (`u16`, millimetres), how high the cover is (`u8`, centimetres), and 0 well, 1 poorly, 2 bridged or 3 nothing (`u8`).

Outside Land the plan shows the contour lines too, every fifth one heavier and with its height, also where the ground rises over the height of the cut. The row at the bottom reads the height and slope under the pointer. In 3D a piece is drawn where the pointer meets the slope. Click the ground to see spot heights over it.

## Bringing the land into a project

In Land, a project without ground offers two ways to bring it, also at the top of the tree:

- *Bring it from the phone* opens the list of what the phone filmed. *Process* works out the ground of a recording, and *Use it here* takes it. It is there when this computer receives recordings.
- *Bring a survey* looks in the folders for a file of points: `.land`, `.xyz` or `.txt`.

The file is copied beside the project, and the points of the film stay with the recording. The middle of the land goes under the middle of what is built, with the ground there at 0. That is a place to begin, not where the house stands on the lot: change the `from` of its line, or pick everything in another place of the bar and move it. In a project with nothing built it keeps its own coordinates when they are near, and starts at its corner when they are far.

## The land on a sheet

Land draws the ground as it will be printed, with its metres along the frame, a scale and the north, and beside it the same land as a block, whose sides are where the measuring ends, not cliffs. They are windows like the others: each can show the plan, the 3D, a side, a section or a sheet. What is built stays grey over it. The panel at the right says what is seen and changes it; L folds it away. With a piece picked, or a platform or a trench in hand, it has [its sizes](window.md) instead.

- *Surface* (T) colours it by height, in steps of one contour; by slope, over about a metre and a half; by its relief alone; or not at all. `+` and `-` change how far apart the contours are, which is the `every` of the file, so the printed sheet follows. The button in the corner of the plan and of the 3D chooses the same.
- *Earth to move* is what all the pieces dig and fill, by what they count as `excavation` and as `fill` or `backfill`, and what is left over or has to be brought. With a piece picked it is only of that one, under its sizes.
- *How sure* gives the area of each kind of ground. What was measured poorly is hatched and its contours are broken, what was bridged is pale, and what nobody measured is blank.
- *Cloud over it* (8) lets the cloud show through.

Heights are measured from the zero of the drawing, not above sea level, and the sheet says so.

The tools at the left are pieces too. Each measure is a line of the file, so it can be moved, undone and printed, and an agent can read it. The window writes these pieces in the file the first time they are used, and a file that was never measured there does not have them:

| Tool | Piece | Says |
|---|---|---|
| Height (H) | `spot(at)` | the height there, its slope, how sure it is, and how far two passes of the camera differ |
| Distance (D) | `distance(a, b)` | how far level and along the ground, how much it rises |
| Profile (P) | `profile(a, b, name: "A")` | the same, and the ground along the line, drawn under the plan |
| Area (A) | `area(edge)` | its size level and along the ground |
| Volume (V) | `volume(edge, high)` | how much to dig and to fill to leave it level at `high`, with the doubt of both |

Two more tools change the ground: Platform (B) asks for the corners and starts at the level where as much is dug as filled, which the panel calls "evens out" until you type a height, and Trench (N) for its two ends. They draw the kinds of the project that end in those words, like a `terrace` or a `ditch`, or bring the plain ones the first time. The profile then shows the ground as it will be left, with what is dug in red and what is filled in blue over the ground as it was.

A volume starts at the same level. It only measures: `platform` is the piece that digs. A profile is broken where there is no ground, and pointing along it (J folds it away) marks the place on the plan. Where it is drawn taller than it is, it says how many times.

A cloud without ground offers *Find the ground*, which is `hemaform scan land`.

```
north = -26
```

This line outside the pieces says how far north is turned from the top of the plan, as the one in `place` does, for a land whose place on Earth is not written.

*Make its sheet* (S) adds a page to the file with the land at a round scale, its key, a table of what was measured and each profile, and later adds the profiles that are missing. They are the pieces `land_plan`, `land_profile` and `land_table`, there to be changed. Two words of the language make them:

- `view ... shaded "height"` colours the ground of a plan; `"slope"` and `"relief"` are the others for land. The PDF carries it as a picture under the lines, the DXF only the lines.
- `measured(site, [a, b])` is a list of the points of the ground under a line, without the parts nobody measured. `onto` refuses a line that leaves the ground.
