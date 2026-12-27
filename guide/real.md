# A realistic picture

```sh
hemaform view house.hema --picture day.png 1600 1000 --keys 3 --clean --real
hemaform view house.hema --picture night.png 1600 1000 --keys 3 --clean --night
```

`--real` draws the 3D by following the light: the sun and its soft shadows, the light of the sky, what one wall throws on the next, glass, and metal that mirrors what is around it. `--night` does the same after sunset, with the lamps on. Everything else is as in any picture: `--view` places the camera, `--clean` takes away the bars, and materials look like what their name says. `hemaform help window` tells about the first, `hemaform help materials` about the last.

- It works with a graphics card or without one. Without one it takes minutes: TIMES. Ask first for a small one, 480 x 300, to see that the camera is where it should be.
- The picture has a fine grain, more in a dark room than under the sun.
- It is for the 3D in daylight. With a plan, a section or loads on, it says so and draws nothing.
- With a `place` in the file, `--sun 2026-06-21T18:10` puts the sun where it is at that hour. Once it is down it is night by itself, without `--night`.
- With the cut of the plan (K) on, light comes in through the cut, and the cut itself is dark.
- Clouds of points, marks and dimensions are left out.

## Lamps

A part is a lamp when its name, or the name of its material, ends in `lamp`: `in lamp`, `as "wall lamp"`, `as "outside lamp, 50 W"`. The lamps of `wiring.hema` already are. It shines from all its faces, with its own colour.

```
material lamp = #fff1d6 weighs 100

piece panel_lamp(at: point, base = 2740, watts = 40) {
    add box(at.x - 600, at.y - 150, base, 1200, 300, 60) in lamp as "panel lamp"
}
```

- Its light comes from the `watts` of the piece, taken as those of an LED: 100 lumens for each watt. Without `watts`, or with 0, it shines like one of 10 W. It is to see how a place looks, not to work out its lighting.
- Lamps are on by day too, and then they hardly show, as in life.
- The picture opens its eyes as a camera does: a dark room comes out as bright as it needs to be seen.
- A lamp that nothing holds in a closed box lights only that box. Leave it under the ceiling, not inside.

`examples/farm-hall` has them all: high ones under the trusses, panels in the office and two outside over the platform.
