# Point clouds beside the building

```
cloud field = "field.ply" from (12m, 3.5m, -1.2m) turn 15
```

A cloud of points, like the one `hemaform scan cloud` makes, can lie where the building will stand. It stays in its own file, in the same folder, and this line outside the pieces puts it there. `from` is the place of the cloud where the building has its (0, 0, 0), and `turn` turns the cloud around that place, in degrees; both can be left out. The file is a binary little endian PLY in metres with z up, with `x`, `y` and `z` and, if it has them, `red`, `green` and `blue`. When it changes, the cloud does too.

`hemaform view field.ply` opens a cloud in a window with no more to do. It writes `field.hema` beside it, with that line and the usual pieces, and never touches the PLY. `hemaform view one.ply two.ply` opens several clouds of one folder together, in `takes.hema`, each with its name.

- It shows in its colours in plan, in 3D and in the views from the side. In plan it lies under the pieces; in 3D it hides what is behind it. Cut (K) opens it at the height of the plan.
- Hollows are shaded, so a bank or a tree stands out without lights.
- Click a point to read its x, y and height in the building. A second click gives the distance between the two, how much of it is level and how much is height. Esc clears them.
- The wheel goes towards the point under the pointer. Cloud (8) hides and shows it. Where there is ground, Land shows the cloud only as much as its slider says, and going from there to another place puts it away.

Cloud view (0, also in Visible) says how clouds look. What is chosen there is kept for the next time in `~/.local/share/hemaform/view`, or by the browser, except hidden clouds and cuts.

- The list shows or hides each cloud, and adds others from the same folder. While one is picked in it, brightness, contrast and warmth change only that one.
- Points grow as you come closer or keep one size on the screen. *Fill gaps* blends points of one surface and closes the holes between them. Ground seen almost edge on still shows some points as discs.
- *How many* is automatic: fewer points while the view moves late, all that count when it stops.
- Colour is the photo, the height, the slope of the surface where the PLY has normals (`nx`, `ny`, `nz`), one colour for each cloud, or none.
- *Loose points* hides those that are alone in the air and small groups more than some metres from the rest.
- *Keep only* leaves a band of heights or a box, to look under trees and inside a roof. The pointer does not take what is cut.

`--view "colour height, dark yes"` at the end of `hemaform view FILE --picture OUT.png` sets the same things with the words of that file, and also `heights LOW HIGH`, `box X Y Z SIDE` and `from X Y Z DISTANCE TURN TILT`, in metres and degrees.

The points are sorted into blocks of 8,192, each one mixed so that any part of it covers it all. For each frame it chooses the blocks in view and how many points their pixels can hold, and the card keeps those, 64 MB at a time, while 512 MB stay free. When it is full it drops what was not looked at lately, thins what is far, and says so. Sorting uses every core and needs 16 bytes for each point, then 8 while it is open; a cloud of 100 million was opened with 2.7 GB. In the browser the card holds 64 million points at once. `hemaform view FILE --pace WIDE TALL` turns once around a file from three distances, or zooms over the plan of a land, without a window, and says how long a frame takes.

A cloud is only looked at: it is not printed on the sheets and the pointer does not draw on it. `hemaform scan land` makes a survey of its ground.
