# Contributing

Write in English. Use sentence case and plain verbs.

- Keep the README to one sentence. Add a short video once the demo works.
- Describe what works. Label proposals. Publish performance numbers with a reproducible workload.
- Name things by what they do. Include units where a number could be ambiguous.
- No comments in code. Explain trade-offs in commit messages.
- Keep each commit to one change and its tests. Use a short imperative subject without a trailing period.

## Run the two-storey example

Use Blood 0.0.19. Dimensions are whole millimetres. Preview and edit take a base revision followed by one or more `ID FIELD VALUE` triples.

```sh
blood pkg fetch
blood build hf.main --release -o hemaform
cp examples/courtyard.json house.json
./hemaform building house.json preview 0 301 width 3200
./hemaform building house.json edit 0 301 width 3200
./hemaform building house.json plan 1 > ground.svg
./hemaform building house.json section 3700 > section.svg
./hemaform building house.json pdf 3700 > drawings.pdf
./hemaform building house.json dxf 1 > ground.dxf
./hemaform building house.json elevation south > south.svg
./hemaform building house.json rooms > rooms.csv
./hemaform building house.json csv > quantities.csv
./hemaform building house.json obj > house.obj
```

`pdf Y` draws one plan per populated level and a section at Y. Print on A3 landscape at actual size. Each sheet lists its own scale.

DXF uses millimetres at 1:1. Elevations accept `north`, `south`, `east` or `west`. The room schedule counts all enclosed spaces, including shafts and courtyards. Doors and windows preserve the boundary; a wall gap opens it. Room numbers are local to each plan, not persistent IDs. The limit is 4,096 walls per level.

## Render Umbral House

```sh
./hemaform building examples/umbral.json render examples/umbral.scene.json 1920 96 > umbral.png
```

The last two arguments are width in pixels (64–4096) and samples per pixel (1–256). Use `640 4` to frame a shot. Output is a 16:9 PNG.

Set `eye` and `target` in millimetres, `lens` in 35 mm equivalent focal length, and `sun` to a direction above the horizon. The camera keeps vertical lines straight. `finishes` assigns materials by element ID. `site` adds boxes and `rails` adds glass guards to the image only. These do not change the building or its quantities.

## Export IFC4

```sh
./hemaform building house.json ifc courtyard-01 > house.ifc
./hemaform building house.json ifc courtyard-01 20000 -6000 1 Concrete > rotated.ifc
```

Keep the project key stable across revisions and distinct across projects. The optional site transform is X and Y in millimetres followed by 0–3 counterclockwise quarter turns. The optional material applies to every wall and slab. Use plain ASCII without quotes, colons or backslashes.

The file contains storeys, typed walls and slabs, quantities and hosted openings. Doors and windows are simple panels. It does not carry edit history or constraints.

## Exchange and schedules

```sh
./hemaform import model.ifc > house.json
./hemaform building house.json glb > model.glb
./hemaform building house.json schedule > openings.csv
```

Import reads straight walls at any angle, polygon slabs, gable, hip and shed roofs and axis-aligned members. It lists everything it could not convert on stderr. Add `--round` to move faces that fall between millimetres by up to 0.5 mm.

## Connect an agent

`./hemaform mcp house.json` serves the model over MCP on stdio. Agents can inspect, preview, apply, create and delete. Writes require the current revision and are refused if the file has changed.

## Start from a layout

Use `layout` locally or `design` with DeepSeek. Redirect to a new file. Both produce a single-storey model you can open in Studio.

```sh
./hemaform layout '{"width":8400,"height":2800,"rows":[{"depth":3600,"cuts":[]},{"depth":3200,"cuts":[4140]}]}' > cabin.json
./studio cabin.json plan
./hemaform design "An 8.4 m wide house with an open room to the south and two rooms to the north" > draft.json
```

Rows run south to north. Width includes two 200 mm outside walls. Depth is clear space. Cuts are the west edges of 120 mm partitions, measured from the building's west face. Each room needs 1600 mm clear in both directions. Doors, windows, floor and flat roof are generated automatically. This is a geometric layout, not a code check.

## Review a change

`ask` sends your prompt and a compact description of the building to DeepSeek Flash. It needs `/usr/bin/curl` and `DEEPSEEK_API_KEY` in the environment. Never put the key in a command argument or project file. Each invocation allows up to eight model calls. The model can inspect elements and preview batches of up to 64 changes. It cannot save files.

```sh
./hemaform ask house.json "Make door 302 one metre wide" > review.json
./studio house.json 3d review.json
```

For a local preview without a key, use `./hemaform propose house.json '{"changes":[{"id":302,"field":"width","value":1000}]}' > review.json`. Use a separate output file: shell redirection truncates it before launch. Studio rejects reviews if the source file has changed. Choose Save to commit the preview or Discard to return to the original.

Press 1 for 3D, 2 for plan, 3 for section or 4 for split. Split shows two views: click a view to make it active, then choose what it shows. In 3D, press 5 to switch between Rendered and Clay and 6 to switch between Perspective and Parallel. Run `./studio examples/umbral.json compare` to edit the plan beside a live perspective view. Studio reads camera and finishes from `umbral.scene.json` beside the model. Without a scene file, it frames the building automatically.

Drag the 3D view to orbit and change eye height. Scroll to zoom. Escape returns to selection. F fits, Home resets the camera, R toggles the roof and I toggles the inspector. Ctrl+K searches every command.

Select an element and drag its grips in any view to move or resize it. The construction tools draw in Plan: W wall, D door, N window, S slab, O roof, C column, B beam and T stair. F8 frees walls from the axes: each click continues the chain and clicking the first point closes the room. Roof offers flat, gable, hip and shed; Slab offers a rectangle or a polygon that Enter closes. P pans and M measures. Ctrl+D duplicates, Delete removes, Ctrl+Z undoes, Ctrl+Shift+Z redoes and Ctrl+S saves.

Click a dimension in Inspect to type it, or pick a material. Settings controls wall thickness, snap spacing, nudge distance and roof visibility. Studio reloads the file when another program changes it, unless you have unsaved edits.

Studio traces the 3D view on the GPU through wgpu and falls back to the CPU when no adapter is available.

AI chat runs `hemaform ask` from the same directory as Studio. Set `DEEPSEEK_API_KEY` before launch. Each message starts a separate request against the saved model. Preview a proposal to inspect it, then Save or Discard.

## Build Studio on Linux x86-64

Blood 0.0.19 rejects the Linux UI host's inline assembly in external packages. Build the pinned SDK as local workspace members in a temporary directory. Install Clang, Vulkan, Wayland, XKB, XCB, FreeType, HarfBuzz and Fontconfig development files first.

```sh
set -e
blood pkg fetch
dir=$(mktemp -d)
cp -r apps pkg examples tests "$dir/"
awk '/hash: / {hash=substr($2,9,64)} /path: / {gsub(/"/,"",$2); print hash,$2}' package.lock |
while read -r hash path; do
    mkdir -p "$dir/$path"
    cp -r ".blood/pkgs/$hash/." "$dir/$path/"
done
(
    cd "$dir"
    echo 'Workspace { members: ["apps/*", "pkg/*", "pkg/ui/*"] }' > workspace.blood
    sed -i 's/, source: \.Blood//; s/, allow_callbacks: \[[^]]*\]//' apps/studio/package.blood
    sed -i 's/name: "verify"/name: "verify", source: .Blood/; s/"linux\/third_party", "mac"\]/"linux\/third_party", "mac", "include"]\n            lib_dirs: ["lib"]/' pkg/ui/package.blood
    curl -fsSL https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-x86_64-release.zip -o wgpu.zip
    echo '95a4d90c071005a98d03eab348beaa6b07e16eb00d1dcdb9f8348f75eb97ec5a  wgpu.zip' | sha256sum -c -
    unzip -q wgpu.zip 'include/*' lib/libwgpu_native.a -d pkg/ui
    mkdir -p pkg/trace/lib
    cp pkg/ui/lib/libwgpu_native.a pkg/trace/lib/
    blood pkg lock
    blood test apps/studio/*_tests.blood
    blood build studio.main -o studio
)
cp "$dir/studio" ./studio
./studio house.json
```
