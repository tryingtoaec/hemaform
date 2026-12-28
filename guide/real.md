# A realistic picture

```sh
hemaform view house.hema --picture day.png 1600 1000 --keys 3 --clean --real
hemaform view house.hema --picture night.png 1600 1000 --keys 3 --clean --night
```

`--real` draws the 3D by following the light: the sun and its soft shadows, the light of the sky, what one wall throws on the next, glass, and metal that mirrors what is around it. `--night` does the same after sunset, with the lamps on. Everything else is as in any picture: `--view` places the camera, also parallel or with the walls upright, `--clean` takes away the bars, and materials look like what their name says. `hemaform help window` tells about the first, `hemaform help materials` about the last.

In the window it is in the menu of the name of the file: Export, and then **PNG, realistic by day** or **at night**. It is of the 3D in hand or, with a plan in hand, of the first 3D that is open, as it was when it was asked for: its camera, its cut and what is hidden. A card says how far it is, and Stop leaves it. You can go on working meanwhile, and ask for the next, which waits for its turn. It is saved beside the project, at twice the size that the view has in the window, or at that size when it is larger than about 1900 x 1100, and never over another. Closing the window leaves it undone.

- It works with a graphics card or without one. Without one a picture of 1600 x 1000 takes from one to ten minutes with 4 cores: about one for a house from outside, five to eight for a big hall, and ten for a room. Nothing is printed meanwhile, so give the command fifteen. Ask first for a small one, 480 x 300, to see that the camera is where it should be.
- Behind glass, along edges and in the darkest corners a fine grain can be left.
- It is for the 3D of a building in daylight. With a plan, a section, the land alone, loads, a comparison or the hours of a whole day of sun, it says so and draws nothing.
- With a `place` in the file, `--sun 2026-06-21T18:10` puts the sun where it is at that hour. Once it is down it is night by itself, without `--night`.
- It keeps the weather of the 3D: `--keys 3,` is with some clouds, and each comma more goes on to overcast, rain, fog and snow. The rain and the snow stay out of what has a roof, and the hour or `--night` go with any of them.
- With the cut of the plan (K) or the one anywhere (Shift+X) on, light comes in through the cut, and the cut itself is dark. `--keys 3X --view "from 270 15"`, or the name of a view of the project, cuts the building through its middle, across the side that it looks at.
- Clouds of points, drawings laid under the building, marks and dimensions are left out.

To put it on a sheet, `photo(file: "day.png", on_sheet: "A-01")`: `hemaform help sheets` tells about it.

## Lamps

A part is a lamp when its name, or the name of its material, ends in `lamp`: `in lamp`, `as "wall lamp"`, `as "outside lamp, 50 W"`. The lamps of `wiring.hema` already are. It shines from all its faces, with its own colour made a little warmer.

```
material lamp = #fff1d6 weighs 100

piece panel_lamp(at: point, base = 2740, watts = 40) {
    add box(at.x - 600, at.y - 150, base, 1200, 300, 60) in lamp as "panel lamp"
}
```

- Its light comes from the `watts` of the piece, taken as those of an LED: 100 lumens for each watt. Without `watts`, or with 0, it shines like one of 10 W. The `watts` are those of the piece that is written in the file: when it places a lamp inside, give them to it too, and several lamps in one piece share them. It is to see how a place looks, not to work out its lighting.
- Lamps are on by day too, and then they hardly show under the sun, as in life.
- The picture opens its eyes as a camera does: a dark room comes out as bright as it needs to be seen.
- A lamp inside a closed box, a wall or a ceiling lights only what is in there with it: leave it under the ceiling.
- The name is read as it is written: `lamps` and `Lamp` are not lamps.

`examples/farm-hall` has them all: high ones under the trusses, panels in the office and two outside over the platform.
