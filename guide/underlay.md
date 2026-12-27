# Drawings, scans and photos to draw over

A DXF, a DWG, a scanned plan or an aerial photo can lie under the model. It stays in its own file, in the same folder as the building, and one line puts it there:

```
underlay(at: (0, 0), file: "plan.dxf", x: 2684372.672, y: 1839965.144, scale: 1000)
```

- The point `(x, y)` of the drawing goes at `at`. `x`, `y`, `left`, `bottom`, `wide` and `tall` are real millimetres, after the scale.
- `scale: 1` trusts the unit the DXF names. A drawing made in metres in a file that says millimetres needs `scale: 1000`. In a picture, `scale` is the millimetres of one pixel, and `(0, 0)` is its lower left corner.
- `turn` is in degrees. `stands: true` stands it up, x along `turn` and y up, to follow an elevation in 3D.
- `layers: "walls, axes"` shows only those. Left empty, it shows the ones that are on in the drawing.
- With `wide` and `tall` only that part shows, from `(left, bottom)`: one elevation out of a file with twenty drawings.

The pointer takes its ends, middles, centres and crossings as it takes those of a piece. Pick it with a click on one of its lines, or anywhere on a picture. *Set its size* asks for two points and the real distance between them. When the file changes, the drawing does too.

`hemaform import FILE` says what is in a DXF or DWG: its unit, its layers, each part that stands apart with its corner and size, and what is not shown. `hemaform import FILE.dwg OUT.dxf` writes it as DXF. A DWG is read through `dwg2dxf`, from [LibreDWG](https://www.gnu.org/software/libredwg/), beside `hemaform` or on the `PATH`. Text is drawn with one plain stroke, a hatch as its outline, and every line as a continuous one.

`underlay` is a piece like the others. What it is made of is `trace(file, corner, right, up, layers, low, high)`: `corner` is where the zero of the drawing goes, `right` and `up` are where one of its millimetres points, and the last three can be left out. `low` and `high` are two corners of the part to show, in the millimetres of the file.
