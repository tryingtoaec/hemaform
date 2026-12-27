# The window: looking, drawing and approving

The bar has four places, and Tab goes to the next one. Each shows only what it needs.

- **Land** is the ground as a survey sheet: contours, slopes, profiles, areas and volumes. A file with land and nothing built on it opens there.
- **Existing** is for drawing what already stands, with the cloud under the pointer. What is drawn there is written with `existing: true`.
- **Project** is for what will be built. What exists is grey in it, and the cloud is put away.
- **Sheets** are the drawings to print.

Beside them are the views, and Show opens the rest with their keys: the inside of the pieces (X), a cut at the plan (K), Daylight (.), Quantities (Q), Sun (4), Loads (O), Cloud (8), Code (C) and Fit (F). In a narrow window the views fold into a menu of their own. Quantities count what exists too.

The name of the file opens a menu with the last projects. Ctrl+O shows them all, with the day each was last written by the clock of this computer, and looks for others in the folders; Ctrl+N makes a new one. `hemaform view` alone starts there. In a browser a page is one file, so there is no list.

On a land, From ground (9) makes the floor being drawn start at the height of the ground that is clicked.

Plan, 3D, or both side by side. Front (5) looks at the building from the front, and again from the right, the back and the left. Section (6) asks for a line on the plan and shows the building cut there, looking to the left of the line, as a `section` on paper does: what is cut is heavy and has the colour of its material. Drag the line to move the cut, its ends to turn it, and click its middle to look the other way.

Pieces are picked and moved in these views too, with their height. The program tries the sizes, points and outlines of a piece to find which ones lift it, and changes those: `base` and `top` in one, `sill` in another. When none does, it writes `level`. Each size that moves an end up or down has a dot on that end, and a dot dragged close to a corner of another piece takes its exact place.

With more than eighteen kinds of piece the shelf keeps twelve at hand, the last ones used and the ones there are most of. All (/) opens the rest in groups, and typing part of a name finds one.

## Daylight

The 3D is lit like a day outside: the sun with its shadows, the light that comes from every part of the sky, and materials that look like what they are. Corners, eaves and rooms get darker as they do in a building, and the cut at the plan (K) lets the day into the rooms. Daylight in Show, or a point, goes back to the drawn lines, and again to the day.

- With a `place` in the file the light follows the hour of Sun (4), and evening light is low and warm.
- The look comes from the name of the material: see `guide/materials.md`.
- The ground around and the hills far away are only a background, as the sky is: they are not the land of the project.
- It is for Project, where land shows its own colour under this light. Land and Existing keep the drawn lines, and so does Project while it shows Loads, hours of sun or changes to approve.
- The plan, the front, the section and the sheets are always drawn with lines.
- After a change the light of the sky is counted again over a few frames, so it settles just after the piece does. Pictures wait for it.
- `hemaform view FILE --pace 1600 1000` turns once around the building and says how long a frame takes on this computer. Under 16 ms it moves without a jump.

## A picture without the window

`--clean` at the end leaves the building alone in the picture, without bars, buttons, hints or the grid of the ground, and as large as it fits. In 3D it has no writing either: names of rooms, labels and marks stay in the plan and the section, and in daylight the land has no height lines. These are the views of `examples/shed/shed.hema`; where six numbers follow `from`, they are places in that shed, so each building needs its own:

```sh
hemaform view examples/shed/shed.hema --picture outside.png 1600 1000 --keys 3 --clean
hemaform view examples/shed/shed.hema --picture back.png 1600 1000 --keys 3 --view "from 235 30" --clean
hemaform view examples/shed/shed.hema --picture street.png 1600 1000 --keys 3 --view "from 6 3 1 18 60 2" --clean
hemaform view examples/shed/shed.hema --picture inside.png 1600 1000 --keys 3 --view "from 9 3 1.4 5 20 5" --clean
hemaform view examples/shed/shed.hema --picture front.png 1600 1000 --keys 5 --clean
hemaform view examples/shed/shed.hema --picture section.png 1600 1000 --keys 6 --clean
hemaform view examples/shed/shed.hema --picture plan.png 1600 1000 --keys 1 --clean
```

- `from TURN TILT` turns the 3D view and keeps the whole building in it: `270 30` is the back seen from above, and `235 30` one of its corners. On Land the view is closer, and leaves out the edges of the land unless the line ends with `--clean`.
- `from X Y Z DISTANCE TURN TILT` places the camera of the 3D view. X, Y and Z are the point it looks at, in metres. DISTANCE is how far from that point it stands. TURN is where it looks: 0 along x, 90 along y, 180 against x, 270 against y. TILT is how many degrees it looks down, from 2 to 88: it cannot look up.
- The camera stands at X - DISTANCE cos TURN, Y - DISTANCE sin TURN, and at the height Z + DISTANCE sin TILT: about 1.6 above the floor is the eye of a person. From there a tall building leaves the bottom of the picture empty, and with Z at half its height it fills it, seen from higher up.
- Inside a room keep the camera between the walls. What is between it and the point hides the room, and a picture of one plain colour is a camera inside a wall, or outside and looking away.
- `--keys 5` is the front, `55` the right, `555` the back and `5555` the left.
- `--keys 6` cuts through the middle of everything along x, the land included, so a building in a corner of its land needs a cut of its own. `6@X,Y@X,Y` clicks both ends of another cut on the plan at the left of the window, and it looks to the left of that line. Look first at the same command without `--clean`: the clicks are the pixels of that picture, of the same size.
- `--keys '1@X,Y'` is the plan of another floor: click its height in the list at the left, in the same way.
- `from` places only the 3D view. The others always show the whole building.
- A file that opens on Land, like `examples/platform`, gives the 3D of the land with `--keys 3`, its sheets with `7` and the survey map with `1`, `5` or `6`.

## Approving what someone else did

While a project is open, Studio follows its file, and what an agent or another program writes there shows at once. It is also kept apart until you say yes: "5 to approve" appears in the bar, and that or `=` opens the list. What you draw yourself in the window is yours and does not wait.

With the list open the building turns to a pale veil and only the difference has colour:

- **Green** is new.
- **Red** is gone. It is drawn where it was.
- **Orange** is changed, with its old place in pale red.
- **Pale orange** did not change in the text and came out different all the same, like a wall that lost its corner. It is listed as "Affected by them".

Click a line of the list, or a piece in any view, to go to it and read what it was and what it is, its warnings and what it takes; the arrows go from one to the next. "In the text" are the pieces, materials and settings that are written another way, and "What the project takes" the quantities that move. A plan shows only what is under its cut, and ground that was measured has no colour of its own: the list has them all.

- **Approve all** takes the project as it is now: what comes later is compared with this.
- **Reject this** puts one piece back as it was and leaves the rest. A door brings back the wall it stood on, and a new wall leaves with its doors. A piece of an included file, or one that came out of it, goes back with that whole file, and the button says which. One that changed because its `piece` is written another way goes back only with everything, and so does what something else needs as it is now.
- **Reject all** puts back everything that came from outside, and keeps what you drew.

What you draw or change while something waits is yours: it counts as approved, also when it is a piece that the agent had changed. The one exception is what cannot be there without what waits, like a door in a new wall, a piece of a new kind, or a wall that came out of an included file: it waits with it, and is in the list. So is the code, when you write in it while other lines of it wait.

When an included file is deleted or broken while the project is open, the list says why, and Reject all writes it back as it was approved. A mistake in the main file is only shown in the bar: the project stays as it was until the file is mended. A project that is already broken when it is opened shows only why in the bar: once the file is mended, what changed since you approved is waiting.

Nothing is lost either way. A rejection is copied before anything is written: when the copy cannot be kept, nothing changes and the line below says so. A file that is a link stays a link, and the file it leads to is written. Undo takes a rejection back, and the changes wait again; a file that was missing or was not even text stays as it was put back. After you approve a piece that went from one file to another, undoing further back than that asks before the piece goes away. A version is also kept in `~/.local/share/hemaform/versions`, twenty for each project: what there was before each approval, and all that an agent had brought before the first rejection. The menu with the name of the file has the last four as "Open earlier" and "Open rejected", and opening one shows it as changes to approve. Older ones stay in that folder, with the text of every file. An included file that was not even text is kept there as it came. What is approved is remembered there too, so what an agent did while the window was closed is waiting when it opens. The first time a project is opened, what it holds counts as approved.

In a browser the answers last while the page is open, there are no earlier versions, and included files cannot be put back, since a page cannot write them.

`--against OLD.hema` at the end of `hemaform view FILE` opens the same list for any two files, and with `--picture` an agent can look at what it changed:

```sh
hemaform view house.hema --picture changes.png 1280 800 --keys 3 --against before.hema
```

With `--clean` after it the list is left out, and only the coloured building stays.
