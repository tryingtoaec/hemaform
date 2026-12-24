# Hemaform

A building modeller for the browser, written in Blood. It knows no walls, doors or windows. Those are pieces, written in a few lines of its own language, and a person or an agent can change them, delete them or write others.

```
piece wall(a: point, b: point, thick = 200, high = 2700, base = 0, finish = #f2eee4) {
    add prism(band(a, b, thick), base, base + high) in finish
}

wall((0, 0), (4m, 0))
```

A piece written this way appears on the shelf with an icon drawn from its own code. It is placed with the pointer, shows its sizes, joins, moves and undoes like any other.

## The language

A piece asks for places and has sizes. What it asks for decides how it is drawn:

| Asks for | Placed by |
|---|---|
| two `point`s | drawing a line |
| one `point` | a click |
| a `ring` | drawing an outline |
| a `foot` | a click along the base of another piece |
| a `face` | a click anywhere on another piece |

Sizes are millimetres; `2.7m` and `15cm` also work. Inside a piece placed on another, x runs along it, y goes up, z comes out, and `deep` is how thick it is there.

- `add SOLID in MATERIAL` puts material in, `cut SOLID` takes it from this piece, `open SOLID` takes it from the piece it stands on, or from every piece it goes through when it stands on none.
- Outlines: `rect(x, y, wide, tall)`, `circle(x, y, radius)`, `inset(outline, by)`, `band(a, b, wide)`, or a list of points. A band is a line with a width that joins its neighbours.
- Solids: `prism(outline, from, to)` stands an outline up between two heights. `box(x, y, z, wide, deep, high)`. `rod(a, b, wide)` or `rod([a, b, c], wide)` is a round bar through points.
- `+`, `-` and `*` join, subtract and intersect solids. `move(solid, (x, y, z))`, `turn(solid, degrees, (x, y))`, `trim(solid, point, direction)` keeps what is behind a plane, `paint(solid, material)`.
- `along a to b { }` works from `a`: inside it x runs towards `b`, y to its left and z up.
- `let`, `name = value`, `for i in 0..5 step 2 { }`, `if`, `else`, `and`, `or`, `not`, and any other piece by its name.
- `move` and `turn` also take an outline, `inset` works on any shape, and `low(outline)` and `high(outline)` give its corners. A `ring` is a list of points, so `for p in edge` goes through it.
- `min max abs floor ceil round sqrt sin cos tan length unit count`. Angles are degrees. A point has `.x .y .z`; a list is read with `[i]`.
- `check CONDITION, "text"` warns when it is false. `guard SOLID, "text"` warns when an opening cuts into it. Text and numbers join with `+`.
- `first(point)` is true for one of the pieces of this kind that meet there, so a shared column is built once.

A line outside a piece places it, and `wall@12(...)` gives it a number others can stand on: `window(on: face(@12, 0, 1500, 0))` is on side 0, 1500 along and 0 up. Any piece that stands on the ground takes `level: 2900` to stand higher. The saved file is this same text.

## Materials and quantities

```
material brick = #b5614a by piece
material concrete = #b9b5aa90
material steel = #4a5058 by weight 7850
```

A material is measured by `volume` unless it says `piece`, `area` or `weight` with its kilograms in a cubic metre. A colour has six digits; eight make it see-through. Quantities come from the solids, after openings are taken out; each `add` or `prism` is one piece, even when it is cut. `use 0.02 of mortar` counts what is not drawn, with the last solid added.

`detailed` is true when someone looks inside a piece and when quantities are counted. A piece draws one block while it is false and everything it is made of when it is true.

`hema FILE` reads a building and prints each piece, its size, every mistake with its line, and what each one and all of them take to build. `hema open FILE` opens it in the browser and follows it: what an agent writes in the file appears in the drawing, and what a person draws is written to the file.

## Parts

- `model` holds the pieces, the elements and one way to change them, an `Edit`. Drawing, typing, code, undo and files all go through it.
- `app` is the program: tools, cameras, interface and shader. It does not know where it runs.
- `cli` is `hema`, for agents and scripts.
- `web` puts it in a browser. A native window is another folder next to it, over the same `app`.

## Rules

- A frame stays under 16 ms with 5,000 elements. `?walls=5000` opens that model.
- The first version stays under 10,000 lines.
- Nothing joins until what is already there is fast and pleasant.

## Build

```sh
blood test model
blood test --engine vm app
blood build web --release --opt z --target wasm32-unknown-unknown --emit cdylib -o dist/hemaform.wasm
blood build cli.main --release -o dist/hema
```

Serve `web/page/index.html`, `web/page/boot.js` and the module as raw deflate, named `hemaform.wasm.deflate`.
