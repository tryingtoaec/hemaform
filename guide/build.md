# Building Hemaform itself: its parts, rules and commands

- `model` holds the pieces, the elements and one way to change them, an `Edit`. Drawing, typing, code, undo and files all go through it. `model/dxf` reads drawings, and `model/cloud` point clouds and the progress of a run.
- `app` is the program: tools, cameras, interface and shader. It does not know where it runs. `mist` paints clouds with compute shaders, `replay` and `live` show a run. A file that sits beside the building comes through `Beside`: add its name in `State.siblings`, and `beside.take(name)` gives its bytes once, each time they arrive or change. Each host only answers `beside.next()`. In the window clouds do not come that way: `native/takes` sorts them on every core and hands over each piece as it is ready, with the same `model/cloud/sorting` the browser runs a step at a time.
- `cli` is `hemaform`, for agents, scripts and people. It does what needs only the file, and hands `scan` and `view` to the programs beside it.
- `scan` is `hemaform scan`: from a recording to measured land, and what receives it from the phone. It knows nothing of buildings.
- `web` puts it in a browser.
- `phone` is the page of `hemaform scan bridge`.
- `take` is what the camera and a PC agree on: the format, exposure, warnings and sending. `camera` is the Android app over it.
- `native` is `hemaform view`: it puts it in a Linux window, over the same `app`.

## Rules

- A frame stays under 16 ms with 5,000 elements. `?walls=5000` opens that model.
- Every thing that is built is its own piece, with its real size: a board, a stud, a sheet.
- Nothing joins until what is already there is fast and pleasant.

## Build

On Ubuntu 24.04, `./setup.sh` installs what is missing, Blood included, builds `hemaform`, `hemaform-view` and the page of `hemaform serve` in `dist` and draws `dist/ready.png` with them, without a graphics card. Run it again after a pull.

Run these commands from the repository root with [Blood 0.0.25](https://github.com/anomalyco/blood/releases/tag/v0.0.25).

```sh
blood pkg fetch
mkdir -p dist
blood test model
blood test scan --release --timeout 180
native/build.sh test
blood test take
blood build cli.main --release -o dist/hemaform
web/build.sh
scan/build.sh
native/build.sh
phone/build.sh
camera/build.sh
```

`./pack.sh` does what `setup.sh` does and leaves in `dist` what is handed out: `hemaform-VERSION-linux-x86_64.tar.gz` and `SHA256SUMS`. The same folder is there unpacked, to try it with [`hemaform install`](install.md).

To publish a version:

1. Raise `VERSION` in `cli/install.blood`. It is three numbers, and a computer takes only a higher one than its own.
2. Write in `notes.md` what this version does and does not do, with the name of its package.
3. Push a tag `vVERSION`, like `v0.1.0`. GitHub runs the tests, makes the package with `./pack.sh` on Ubuntu 24.04 and leaves a draft of the release with it, `SHA256SUMS` and the notes. A package made on a newer system may not start on an older one.
4. Look at the draft, install its package, and publish it, marked as the latest. Until then nobody sees it and `hemaform update` does not find it.

`web/build.sh` leaves in `dist/page` what `hemaform serve` opens: `index.html`, `boot.js` and the module as raw deflate, named `hemaform.wasm.deflate`. `serve` looks for it beside the program, or in the folder that `HEMAFORM_PAGES` names.

`native/build.sh` makes `dist/hemaform-view`. It builds its own copy of the `ui` toolkit with `native/ui.patch`, which adds sideways scrolling, dragging out of an X11 window with any button, drawing under the interface, and several windows that wait for each other, share what is copied and draw with one device of the graphics card. It needs the headers of Wayland, xcb, xkbcommon, HarfBuzz, FreeType and Fontconfig, and `$WGPU` naming the `wgpu-linux-x86_64-release.zip` of wgpu-native 29.0.1.1. `native/build.sh test` runs the tests of `app` over that same copy.
