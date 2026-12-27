# The window: looking, drawing and approving

The bar has four places, and Tab goes to the next one. Each shows only what it needs.

- **Land** is the ground as a survey sheet: contours, slopes, profiles, areas and volumes. A file with land and nothing built on it opens there.
- **Existing** is for drawing what already stands, with the cloud under the pointer. What is drawn there is written with `existing: true`.
- **Project** is for what will be built. What exists is grey in it, and the cloud is put away.
- **Sheets** are the drawings to print.

Beside them are the views, and Show opens the rest with their keys: the inside of the pieces (X), a cut at the plan (K), Quantities (Q), Sun (4), Loads (O), Cloud (8), Code (C) and Fit (F). In a narrow window the views fold into a menu of their own. Quantities count what exists too.

The name of the file opens a menu with the last projects. Ctrl+O shows them all, with the day each was last written by the clock of this computer, and looks for others in the folders; Ctrl+N makes a new one. `hemaform view` alone starts there. In a browser a page is one file, so there is no list.

On a land, From ground (9) makes the floor being drawn start at the height of the ground that is clicked.

Plan, 3D, or both side by side. Front (5) looks at the building from the front, and again from the right, the back and the left. Section (6) asks for a line on the plan and shows the building cut there, looking to the left of the line, as a `section` on paper does: what is cut is heavy and has the colour of its material. Drag the line to move the cut, its ends to turn it, and click its middle to look the other way.

Pieces are picked and moved in these views too, with their height. The program tries the sizes, points and outlines of a piece to find which ones lift it, and changes those: `base` and `top` in one, `sill` in another. When none does, it writes `level`. Each size that moves an end up or down has a dot on that end, and a dot dragged close to a corner of another piece takes its exact place.

```
ground = -620
```

A line like this outside the pieces says how high the ground is when it was not measured; without it, it is at 0. A piece can read it as `ground`.

With more than seventeen kinds of piece the shelf keeps twelve at hand, the last ones used and the ones there are most of. All (/) opens the rest in groups, and typing part of a name finds one.
