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

- `add` puts material in, `cut` takes it from this piece, `open` takes it from the piece it stands on.
- `prism(outline, from, to)`, `box(x, y, z, wide, deep, high)`, and the outlines `rect`, `circle`, `inset` and `band`. A band is a line with a width that joins its neighbours.
- `+`, `-` and `*` join, subtract and intersect solids. `move`, `turn`, `trim` and `paint` change them.
- `let`, `for i in 0..5 step 2`, `if` and `else`, and any other piece by its name.

A line outside a piece places it. The saved file is this same text.

## Parts

- `model` holds the pieces, the elements and one way to change them, an `Edit`. Drawing, typing, code, undo and files all go through it.
- `app` is the program: tools, cameras, interface and shader. It does not know where it runs.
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
```

Serve `web/page/index.html`, `web/page/boot.js` and the module as raw deflate, named `hemaform.wasm.deflate`.
