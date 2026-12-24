# Hemaform

A small building modeller for the browser, written in Blood.

- `model` holds the building. One list of elements, one way to change it: an `Edit`. Drawing, typing, undo and files all go through it. A change marks only the elements it touches.
- `app` draws it. Plan and 3D are two cameras over the same geometry, and only the changed walls are sent to the graphics card.
- `app/page` is the browser: a generic bridge, text and the interface painter.

## Rules

- A frame stays under 16 ms with 5,000 walls. `?walls=5000` opens that model.
- The first version stays under 10,000 lines.
- Nothing joins until what is already there is fast and pleasant.

## Build

```sh
blood test model
blood build app --release --opt z --target wasm32-unknown-unknown --emit cdylib -o dist/hemaform.wasm
```

Serve `app/page/index.html`, `app/page/boot.js` and the module as raw deflate, named `hemaform.wasm.deflate`.
