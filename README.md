# Hemaform

A small building modeller for the browser, written in Blood.

- `model` holds the building. One list of elements, one way to change it: an `Edit`. Drawing, typing, undo and files all go through it. A change marks only the elements it touches.
- `app` is the program: tools, cameras, interface, geometry for the graphics card and the shader. It knows nothing about where it runs. Plan and 3D are two cameras over the same geometry.
- `web` puts it in a browser: events, WebGPU calls and text. A native window is another folder next to it, over the same `app`.

## Rules

- A frame stays under 16 ms with 5,000 walls. `?walls=5000` opens that model.
- The first version stays under 10,000 lines.
- Nothing joins until what is already there is fast and pleasant.

## Build

```sh
blood test --engine vm
blood build web --release --opt z --target wasm32-unknown-unknown --emit cdylib -o dist/hemaform.wasm
```

Serve `web/page/index.html`, `web/page/boot.js` and the module as raw deflate, named `hemaform.wasm.deflate`.
