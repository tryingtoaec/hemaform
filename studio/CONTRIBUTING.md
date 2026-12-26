# Contributing

Studio is a separate workspace. Run every command here from the folder that holds this file, not from the repository root.

Write in English. Use sentence case and plain verbs.

- Keep the README to one sentence. Add a short video once the demo works.
- Describe what works. Label proposals. Publish performance numbers with a reproducible workload.
- Name things by what they do. Include units where a number could be ambiguous.
- No comments in code. Explain trade-offs in commit messages.
- Keep each commit to one change and its tests. Use a short imperative subject without a trailing period.

## Run the two-storey example

Use Blood 0.0.20. Run `blood toolchain install 0.0.20` if needed. The workspace selects it without changing the default for other projects. Dimensions are whole millimetres. Preview and edit take a base revision followed by one or more `ID FIELD VALUE` triples.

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
./hemaform building house.json step 40 > part.step
```

`pdf Y` starts with an index (G-01), then draws the site plan, one plan per populated level, the roof plan, four elevations and two sections: A-A at Y, moved off a wall it would run along, and B-B across the stair. Print on A3 landscape at actual size. Each sheet lists its scale, project and revision.

DXF uses millimetres at 1:1. Elevations accept `north`, `south`, `east` or `west`. The room schedule counts all enclosed spaces, including shafts and courtyards. Doors and windows preserve the boundary; a wall gap opens it. Room numbers are local to each plan, not persistent IDs. The limit is 4,096 walls per level.

## Render Umbral House

```sh
./hemaform building examples/umbral.json render examples/umbral.scene.json 1920 96 > umbral.png
```

The last two arguments are width in pixels (64–4096) and samples per pixel (1–256). Use `640 4` to frame a shot. Output is a 16:9 PNG.

Set `eye` and `target` in millimetres, `lens` in 35 mm equivalent focal length, and `sun` to a direction above the horizon. The camera keeps vertical lines straight. `finishes` assigns materials by element ID. `site` adds boxes and `rails` adds glass guards to the image only. These do not change the building or its quantities.

## Generate the Burj Khalifa

```sh
./hemaform example burj > examples/burj.json
./hemaform example burj scene lake > examples/burj.scene.json
./hemaform building examples/burj.json render examples/burj.scene.json 2560 40 > burj.png
```

Sources and inferred dimensions are in [examples/burj.md](examples/burj.md). Other scenes are `base`, `scale`, `street` and `section`; `section` renders the cut model from `./hemaform example burj section`. Run from the Studio folder.

## Export IFC4

```sh
./hemaform building house.json ifc courtyard-01 > house.ifc
./hemaform building house.json ifc courtyard-01 20000 -6000 1 Concrete > rotated.ifc
```

Keep the project key stable across revisions and distinct across projects. The optional site transform is X and Y in millimetres followed by 0–3 counterclockwise quarter turns. The optional material applies to every wall and slab. Use plain ASCII without quotes, colons or backslashes.

The file contains storeys, typed walls, slabs, roofs, stairs and furniture, quantities, hosted openings and named spaces. A property set carries the editable design. **Keep the native JSON to retain the construction records.** IFC export and web publication of native models omit those records, including costs and site logs. An existing IFC passed to the web publisher is copied as supplied.

## Building rules

Rules are data. Hemaform measures the model and compares it with limits from packs; `rules/general.json` is Hemaform's own advice and applies, blocking nothing, until a project chooses packs in the Codes panel. Chosen packs are copied into the model, so a file is judged the same everywhere; untick and tick a pack to take a newer copy. A finding can be waived with a written reason that stays in the model. Hemaform is a design aid, not a legal review.

A waiver covers one finding. Each stair landing is checked separately. For an unnamed room the waiver follows the room label position, so changing its outline can bring the finding back. Older waivers that did not identify the room or landing need review.

To write a pack for another country, save a JSON file like this as `rules/NAME.json` next to the program, or as `NAME.rules.json` next to a model and press Load pack:

```json
{
  "id": "nz",
  "name": "Example dwellings",
  "country": "NZ",
  "edition": "2026 amendment 1",
  "read": "2026-12-23",
  "documents": [{ "id": "B1", "title": "Acceptable solution B1", "edition": "2026", "link": "https://example.org/b1" }],
  "rules": [
    { "id": "stair-riser", "name": "Stair riser", "check": "stair_riser", "max": "190", "source": { "document": "B1", "section": "4.1" } },
    { "id": "bathroom-door", "name": "Bathroom door", "check": "door_width", "use": "bathroom|toilet", "min": "760",
      "severity": "advice", "source": { "document": "B1", "section": "7.2" } },
    { "id": "upper-sill", "name": "Sill above 3 m", "check": "window_sill", "where": { "above": 3000 }, "when": { "storeys_min": 2 },
      "min": "800", "source": { "document": "B1", "section": "9.3" } }
  ]
}
```

Take every limit from the official text and name the article. Leave out what you cannot measure or cannot read.

- `check` is one of `RULE_CHECKS` in `pkg/hemaform/architecture/rules/rules.blood`. `min` and `max` are in that check's unit: mm, m2, %, degrees or a count. A count with `max` 0 flags each offender.
- `use` selects rooms, or openings with such a room on either side, by the ids in `room_use.blood`; join several with `|`.
- `where` narrows further: `kind` (`entrance`, `exterior`, `interior`, `blind`, `upper_exterior`, `glazed`, `hinged`; `opening` makes `window_ratio` count every outside opening), `to` (the use on the other side of a door), `except` (uses to leave out), `level` (`ground`, `upper`), `scope` (`level` to count per storey), `having` (only storeys with that use), `per` (the second use of `room_per`, or the private uses of `room_through`), `min_width`, `min_height`, `min_area` (square centimetres), `max_sill`, `above` (height of the sill over the ground), `min_turn`, `max_through`. A count of openings of a minimum size is judged once an opening of that kind exists.
- `where.guardable: true` accepts a guard or fixed lower panels up to the minimum sill height. `where.operable: true` excludes fully fixed openings. Opening sizes are overall dimensions, not measured clearances through an open sash.
- `when` applies the rule only to some projects: `dwelling`, `public`, `accessible`, `storeys_min`, `storeys_max`, `units_min`, `units_max`, `occupants_min`, `occupants_max`.
- `severity` is `required` or `advice`. Required findings from chosen packs stop agents and never people.

## Room uses

A room has a use besides its name: bedroom, living room, kitchen, corridor and so on. Hemaform reads it from the name in English or Spanish ("Bedroom 2", "Dormitorio") until you choose one in the room's card or write `room "Sala" 2000,2000 use=study`. IFC files carry it as a classification reference on each space, and files from other tools are read back the same way.

The codes are from the Spaces/locations table of [Uniclass](https://uniclass.thenbs.com/), © NBS, [CC BY-ND 4.0](https://creativecommons.org/licenses/by-nd/4.0/). The list is in `pkg/hemaform/architecture/elements/room_use.blood`. Uniclass was chosen because its licence allows use in any product without fees and it covers dwellings room by room; IFC itself defines no room uses and OmniClass is licensed commercially.

## Exchange and schedules

```sh
./hemaform import model.ifc > house.json
./hemaform building house.json glb > model.glb
./hemaform building house.json schedule > openings.csv
./hemaform building house.json spaces > spaces.csv
./hemaform building house.json layers > layers.csv
```

Hemaform reads back the design embedded in its IFC files. For other files, import keeps what fits the model exactly, approximates the rest with straight walls, plates and boxes, and lists every loss on stderr. Pipes, ducts and rebar are not imported. Add `--round` to move faces that fall between millimetres by up to 0.5 mm.

Studio opens IFC files over 50 MB, or any IFC as `./studio model.ifc reference`, in a read-only reference view with 3D, plan, section and picking. It draws pipes, ducts and BREP geometry, never writes the source file and caches the tessellated model under `$XDG_CACHE_HOME/hemaform/ifc`. `./hemaform reference model.ifc` prints load and frame times with everything it could not draw; `./hemaform reference bench` checks them against budgets on a generated 300 MB file.

### Check reference coverage before comparing speed

Run `./hemaform reference FILE.ifc` to see which products appeared and which representations were skipped. This measures the read-only viewer, not editable import. Orbit is the mean of 24 views at 1280 × 720. One Linux release run on a Ryzen 5 9600X, in milliseconds:

| Public model | Products shown | Load | Orbit | Plan | Section |
|---|---:|---:|---:|---:|---:|
| [buildingSMART Simple Scene](https://github.com/buildingSMART/Sample-Test-Files/blob/HEAD/IFC%204.0.2.1%20%28IFC%204%20ADD2%20TC1%29/Simple-Scene/Building-Architecture.ifc) | 12/12 | 1 | 1 | <1 | 2 |
| [Duplex Architecture](https://github.com/youshengCode/IfcSampleFiles/blob/HEAD/Ifc2x3_Duplex_Architecture.ifc) | 215/215 | 22 | 11 | 5 | 7 |
| [FZK House](https://github.com/opensourceBIM/TestFiles/blob/HEAD/TestData/data/AC11-FZK-Haus-IFC.ifc) | 111/113 | 56 | 10 | 12 | 13 |

A full product count does not mean an exact reconstruction. For instance, Duplex reports all 215 products but lists 21 spaces and 50 openings separately under `gap`.

## Coordinate services

In **Library → Services**, place a run or fixture in plan or 3D. Press R to rotate. The run length is its local width, except for a riser, which uses height. Set the elevation above the level before checking clearances.

```sh
./hemaform run house.json -e 'item cold_pipe 2000,212 width=3000 z=500'
./hemaform building house.json work clashes
```

Use `cold_pipe`, `hot_pipe`, `drain_pipe`, `duct`, `conduit`, `riser`, `socket`, `switch` and `distribution_board`. These are editable elements, not connected networks. Horizontal drains do not represent a designed fall. Check penetrations separately. Hemaform does not size circuits or calculate flow or pressure.

## Manage construction

In Studio, press Ctrl+K and search for **Construction**. The records belong to this project. Apply a change to include it in Undo, then save the project as usual.

1. **Overview → Project settings.** Choose the currency, start and report dates. Enter percentages, not fractions. Set the currency before prices.
2. **Measure model.** Check the quantities under Estimate. Repeat after adding new types: existing items follow geometry and keep their rates. Use `m`, `m2`, `m3` or `ea` with a model kind, or leave Kind blank for a manual quantity.
3. **Price each item.** Enter a fixed unit rate or leave it blank and add Resources and Unit prices. A blank price is not zero. Freeze a priced estimate under Changes to compare it with later edits.
4. **Schedule.** Enter calendar days and predecessor codes. Assign items to tasks. A Daily log records the cumulative percentage complete. Planned and earned amounts use direct costs, not sales prices.
5. **Orders and Expenses.** Set the resource pack size to 1 for whole pieces, 42.5 for 42.5 kg bags, or leave it blank. Only the remaining order quantity rounds up. Rates and quantities use the resource unit, not packs. Record cumulative receipts: they count as spent, so do not enter them again as expenses. These records never send a purchase order.
6. **Coordination.** Inspect a finding with Show, or create an Issue with an owner and due date. Closing it requires a resolution. These geometric checks do not certify the design.

Under Export, select the construction PDF or CSV tables explicitly. **All** excludes both: they can contain prices, supplier names and personnel details.

```sh
cp examples/first-house.json site.json
./hemaform run site.json -e 'work measure' --apply
./hemaform building site.json work items > estimate.csv
./hemaform building site.json work summary
./hemaform building site.json work pdf > site.pdf
```

Other tables: `project`, `resources`, `inputs`, `orders`, `expenses`, `tasks`, `logs`, `issues`, `clashes`, `changes`. Ask the agent to read `help work` for field names and examples.

## Connect an agent

`./hemaform mcp house.json` serves the model over MCP on stdio with five tools: `read`, `run`, `render`, `check` and `export`. An agent changes the model by sending a program to `run`, which is atomic and answers with what changed and the rule findings it added; `preview` writes nothing. An edit that adds a required finding from the project's rules is refused unless it passes `waive` with the reason, which is saved in the model. The language is also the resource `hemaform://language`. Pass `revision` to have a write refused if the file has changed.

Several `mcp FILE` processes can share a project. Read before editing. Independent edits combine; an edit to the same record changed since your last read is refused. Read again and decide whether the change still makes sense. The model and scene settings are separate files, not a single transaction.

`./hemaform mcp --live` connects to the open Studio through `$XDG_RUNTIME_DIR/hemaform/live.sock` as the same user. Allow each client separately. Up to eight clients can use the same project. `read` includes the view and selection, and `selected()` refers to selected elements. Each client sees its own proposal, not another client's preview.

Use **Show** to review a waiting proposal. Escape hides it; **Discard** rejects it. **Auto accept** applies only to that connection and waits while another preview is visible. Independent edits merge; a conflict names the element to read again. Each accepted proposal is one undo step. Opening another project requires fresh approval. After refusal or **Disconnect**, restart that MCP client to ask again.

`bench agent OLD_BINARY NEW_BINARY` runs editing tasks on a two-storey house, Umbral House and the Burj Khalifa against two `hemaform` builds and reports tokens, calls, time and whether each result is right.

## Program the model

The same programs run from the command line. Without `--apply` they only show what would change.

These examples run through `hemaform run`, MCP or AI chat:

- `house bedrooms=2 area=90; upper` starts an empty project with two connected floors. The area is per floor. `upper to=6` extends the building to six storeys including ground when the stair and landings fit.
- `expand width_pct=20` makes every floor 20% wider without changing depth. `expand depth=50000` sets the outside length to 50 m. `expand 25` grows **both** dimensions by 25%, not the floor area. This stretches the existing plan, not the number of rooms or windows.
- `window auto n=2` adds two windows to free exterior spans on the active floor. Use `window selected() n=2` to restrict placement to selected walls.
- `house count=24 columns=6 gap=6000` adds rows of furnished homes east of any existing building. Each defaults to one bedroom and 55 m². Columns and wall spacing are optional. The 20,000 element limit fits 500 of these homes or 400 two-bedroom homes per program.
- `house bedrooms=2 area=90 at=-32m,15m` places one home on an existing site. In `house` and `towers`, `at=x,y` sets the southwest corner of the first slab. Columns extend east and rows north. Leave space for overhangs and access.

```sh
./hemaform run house.json -e 'set windows("bed") width+=200'
./hemaform run house.json design.hfp --apply
cp examples/umbral.json house.json
./hemaform run house.json examples/procedures/fins.hfp face=123.north sun=300deg --keep fins --apply
./hemaform run house.json fins spacing=900 --apply
./hemaform run house.json --list
```

Lengths are millimetres or carry a unit, `x` is east and `y` north, and `#` starts a comment. This builds two storeys:

```
level 3000
let ground = rect 10000 8000
slab
wall ground.south@6000 ground.north@6000
room "Living" 2000,4000
room "Kitchen" 8000,4000
door "Living" "Kitchen"
door ground.south at=2000 w=1000
window ground.north n=3 w=1500
level 3000
rect 10000 8000
slab
window south n=2 w=1600
roof gable
on 1
stair 6500,500 w=900 shape=straight
```

A command is a name followed by values and `key=value` pairs. A wall is named by a variable, by `name`, or by the side it faces. Queries take a level number, a room pattern, a side or a wall, and can be edited as a whole:

```
set walls(1) finish="stone"
set doors("bath") width=800 finish="wood"
del windows(south, 2)
for r in rooms() { if r.area < 6m2 { print(r.name, r.area) } }
```

A stored procedure declares typed inputs and only creates. It reruns when an input or something it reads changes, keeping the id of every key (the command and its loop indices, or `key=`). A hand edit of a generated element stays as an exception, listed by `--list`; the command `rerun` changes inputs and `drop` removes a procedure.

```
input spacing: length = 1200 in 300..4000
input face: face = "south"
let f = face
for i in 0..floor(f.length / spacing) {
    box f.x+i*spacing,f.y-300,0 60 300 f.height level=f.level finish="wood"
}
```

Input types are `length`, `angle`, `count`, `number`, `flag`, `text`, `choice ... of "a" "b"`, `element` and `face`. A run stops after two million steps, 400 000 list and text cells or 20 000 elements. There are no files, clock, network or recursion. The full command list is in `read q=help`; [examples/procedures](examples/procedures) has facade fins, a stair and bedroom furniture.

## Start from a layout

Use `layout` for a local single-storey model or `design` with DeepSeek for a model with one or more storeys. Redirect to a new file and open it in Studio.

```sh
./hemaform layout '{"width":8400,"height":2800,"rows":[{"depth":3600,"cuts":[]},{"depth":3200,"cuts":[4140]}]}' > cabin.json
./studio cabin.json plan
./hemaform design "An 8.4 m wide house with an open room to the south and two rooms to the north" > draft.json
```

Rows run south to north. Width includes two 250 mm outside walls. Depth is clear space. Cuts are the west edges of 150 mm partitions, measured from the building's west face. Each room needs 1600 mm clear in both directions. Doors, windows, floor and flat roof are generated automatically. This is a geometric layout, not a code check.

## Review a change

In **AI chat → DeepSeek key**, paste your key and choose **Save key**. Replace or remove it in the same panel. Studio, `ask` and `design` use `/usr/bin/curl` and read the key from `~/.config/hemaform/deepseek.key` (or `$XDG_CONFIG_HOME/hemaform/deepseek.key`). It is a local plain text file with permissions `600`, not part of the project or settings export. Never put the key in a command argument. `DEEPSEEK_API_KEY` takes precedence. For local replays at `HEMAFORM_ASSISTANT_URL=http://127.0.0.1:…`, set a dummy key in the environment. Replays never read the key file.

`ask` sends your prompt and an outline of the building to DeepSeek Flash. The model can `read` and `run` programs. It can send several changes and its answer in one call. A request may take up to 40 calls; reading the model does not use up the room for edits. It stops after six calls in a row with no new information and no change, or when the assistant says what blocks it. `ask` never saves your file: it prints the proposed model and the programs that made it. Review any partial proposal before accepting it.

For a group of buildings use `towers count=8 storeys=12 columns=4 gap=6000`. This adds editable shells beside the existing buildings, with walls, openings, slabs, stairs and flat roofs. It does not lay out apartments, structure or services. The buildings share levels. `upper` extends a single building instead.

An assistant can declare a final `verify` condition such as `len(windows()) == 8`. Studio checks the proposed model, not the reply. For tower groups, declare the total `buildings` and `storeys` in `run`, even on smaller batches. A failed batch leaves the accepted steps in the proposal. An unmet target goes back to the assistant; it cannot mark the proposal complete by answering in prose. So do physical faults in what the request built or touched: blocked doors or stairs, overlapping elements, unreachable rooms, rooms without a floor or roof, and kitchens, bathrooms or bedrooms without their fixtures. After four attempts the reply lists what is still to fix.

```sh
./hemaform ask house.json "Make door 302 one metre wide" > offer.json
./hemaform ask house.json "Have two agents work on the north windows and the south doors separately" --team > offer.json
```

**Auto off** beside Send switches on automatic acceptance for this project session. It applies finished edits without saving the file. Undo reverts the whole edit. Partial proposals still need review. This setting is separate from MCP permissions.

**Expand → Reasoning** selects Off (default), Low, High or Max for `deepseek-flash` and its subagents. More reasoning can take longer and use more tokens. In `ask` or `design`, add `--reasoning low`, `--reasoning high` or `--reasoning max`.

**Expand → Team off** enables delegation. In `ask` or `design`, add `--team`. The assistant can split one request into two independent assignments. Each agent gets its own conversation with the same model summary, active level and selection, not the chat history. Each gets up to two responses within the shared call limit. Each response is limited to 1,024 output tokens with reasoning off or 8,192 with it on. This can cost more than one agent. Agents can read or propose an element edit, not waive rules or delegate again.

Review the combined proposal and its programs before accepting. If the agents conflict, neither edit is applied. The coordinator can propose a replacement against the unchanged model. After a conflict, even Auto waits for your review. An accepted proposal is one undo step. **Stop** discards the preview.

**Expand → Rejected attempts** shows failed programs and their errors, even after a successful retry. If the assistant repeats a rejected edit or stalls, it gets a fresh summary of the current proposal, the original request, recent successful edits and the remaining checks instead of replaying the failed conversation. The response limit stays the same. Rejected attempts stay in memory, not in the project file.

For a local preview without a key, use `./hemaform propose house.json '{"changes":[{"id":302,"field":"width","value":1000}]}' > review.json`. Use a separate output file: shell redirection truncates it before launch. Studio rejects reviews if the source file has changed. Choose Save to commit the preview or Discard to return to the original.

## Model in Studio

`./studio` opens recent projects, templates and examples. `./studio house.json` opens one file. A file inside an `examples` folder opens as a copy, so Save asks where to put it. Studio autosaves unsaved work two seconds after the last edit and offers it back after a crash.

| Key | View | Key | Tool |
|---|---|---|---|
| 1 | 3D | V, P, M | Select, pan, measure |
| 2 | Plan | W, D, N | Wall, door, window |
| 3 | Section | S, O, T | Slab, roof, stair |
| 4 | Split | C, B | Column, beam |
| 5, 6 | Clay, parallel | U | Push and pull a face in 3D |
| 7 | Elevation | G, K, Q, X | Move, copy, rotate, mirror |
| 8 | Sheet layout | A, E, J, Y | Array, offset, trim, split wall |
| F, Home | Fit keeping the view direction, reset the camera | L, H | Room name, dimension |
| Shift+V | Walk through: W A S D, drag to look, Escape leaves | | |

Ctrl+K searches every command. `?` or F1 shows the shortcut sheet.

Settings has keyboard presets (Hemaform, Revit, Archicad, AutoCAD, SketchUp, Blender) and mouse presets (those CAD styles, FreeCAD, Rhino and a laptop trackpad), chosen separately. All controls records new shortcuts, warns about conflicts, and imports or exports them as JSON. The choice is kept in `keys.json` beside `studio.json`. Letter shortcuts follow the key position, so they also work with a Russian, Ukrainian or Greek layout. The table above shows the Hemaform preset.

- Switching between 3D, plan, section and elevation animates the camera and the cut into the drawing. "Animate view changes" turns it off; a GTK setting `gtk-enable-animations=false` does too.
- Cut: press Cut or Shift+K, then drag across the 3D view, starting anywhere or at an edge. Sideways cuts a wall plane, downwards a floor. The dot moves it; the bar opens it as a section or plan, or marks the section on the plan.
- The frame is docked: header, tool rail (or a bar under the drawing), an optional left panel, the properties column and the status bar. Nothing covers the drawing, which keeps its scale and centre when a panel opens or closes. The column shows the selection, the active tool's options, or the project; I hides it. Drag a panel's inner edge to resize it.
- The selection toolbar sits at the top centre of the drawing, clear of the selection. It hides while you drag or orbit. The status bar lists warnings and offers suggestions such as closing a room.
- Hold Shift+X over the 3D view to see through the wall, window or roof under the pointer and everything in front of it; floors and the ground stay. The wheel goes one layer deeper and a click picks inside.
- Drag the sun button, or press Shift+S and move: sideways changes the hour, up and down the date. Escape puts it back.
- The floor name in the status bar opens the floor stack: it previews a floor on hover, goes there on click, reorders heights by dragging, isolates on Shift+click and copies a floor upwards.
- Space opens a command line at the pointer: commands, `window 120x150`, `muro 4 m`, `copy up 3`, `sol 18:00`, `select all windows level 2`, and one line programs such as `set windows() width+=200`. Anything else goes to the assistant.
- Code (the Programs panel) lists stored procedures with their inputs as fields and sliders, adds examples, and has an editor with completion (Tab) that previews as you type: added elements in blue, changed in amber, removed in orange. "Run once" or "Add as procedure", then Accept or Discard. Studio reruns procedures inside every edit, during drags too unless a rerun is slow. A generated element says which procedure made it, jumps to its source line, and keeps your hand edits until you reset it.
- Walls chain until Escape or a click on the first point, or are drawn as a rectangle from two corners. The Properties column keeps the type, height, shape and location line in reach during a chain; the location line is the centreline, the exterior face or the interior face. Escape ends the chain or step in progress and keeps the tool; a second Escape returns to Select. Switching view keeps the tool if it works there. With the type on Auto a wall inside closed walls is 150 mm and any other 250 mm; a type you pick stays. Type a length such as `5000`, `3.5m`, `11'6"` or `4200<30` and press Enter. F8 frees walls from the axes.
- The plan marks blocked door swings, door landings less than 900 mm deep on either side, and stairs without a stair width of floor at either end. Without terrain, ground beside the lowest storey counts as floor. The General pack advises about narrow ledges and treats a door opening directly onto a drop greater than 600 mm as a required finding. These are modelling checks, not certification of code compliance.
- "Wall, slab and roof types" (Build menu or Ctrl+K) edits layered types and materials, assigns them, and sets the selected wall's top (storey, level above, fixed or attached to a roof), base offset, location line, side and curve, or a slab's slope and edge beam.
- A curtain wall drawn along a solid wall opens it and moves the opening with itself; Keep the wall in the notice closes it again.
- Drag a wall's height arrow to change that wall, not the storey. Right-click a wall in plan to curve it through the clicked point or draw a room separator. Curved walls have a bulge handle; arcs are drawn with chords within 2 mm.
- Double-click inside closed walls with Slab or Roof to cover the whole outline.
- Grid (Ctrl+K "Grid axes") draws straight and arc axes, a rectangular grid from typed spacings such as `3x6000, 4500`, or a radial grid. Axes are numbered and lettered automatically, skipping I and O. Columns, walls and beams drawn near an axis or crossing stay on it: drag the axis, or type its distance to a neighbour, and they follow in one undo step. Select axes and choose Columns at crossings to fill a grid.
- "Types and components" holds parametric components: furniture, parts and building elements. Each has typed parameters with limits and rules; placed instances follow the definition unless you give one its own value in Properties (or drag its edge), and Reset takes it back. Lengths are millimetres or carry a unit (`1.2 m`); expressions are unit checked and evaluate in micrometres, while stored sizes stay whole millimetres.
- R turns a stair, F mirrors it and Tab changes its shape. A hole cut for a stair moves, resizes, copies and goes away with it. Tab also changes the door type.
- With Push and pull, drag a wall face to move the wall. Joined walls, slabs and roofs follow. Hold Ctrl to change its thickness. Digits set the distance while dragging.
- Drag with the middle button to orbit in 3D and pan in 2D. Right-click for actions. Shift+click adds to the selection.
- The left panel holds one of the project browser, furniture, time and weather, programs, parameters or settings. The browser lists views, sheets and schedules above the model tree and opens by itself on screens at least 1600 wide.
- **AI** opens a prompt at the bottom of the canvas. It shows the latest reply. **Expand** opens the project conversation, programs, suggestions and key settings. **Collapse** keeps your draft and × closes it.
- Ctrl+E exports PDF, DXF, SVG, IFC, GLB, OBJ, CSV and a PNG of the 3D view.

On Linux, right-click and middle drag need [blood#299](https://github.com/anomalyco/blood/pull/299). Until it is released, use the Edit menu and P to pan.

Studio traces the 3D view on the GPU through wgpu and draws Shaded, Hidden line, Wireframe and X-ray there too. A short measurement at first launch picks Full, Balanced or Light quality, and machines without a usable GPU get a shaded CPU view with sun shadows and edges. Settings overrides the choice. Set `HEMAFORM_WATCHDOG=report.txt` to record every action that takes longer than 50 ms. `HEMAFORM_WALK=1 blood test apps/studio/app/walk_tests.blood --release --timeout=600` fails if a palette command does. It reads camera, finishes and weather from `NAME.scene.json` beside the model. It reloads the model when another program changes it, unless you have unsaved edits.

Full and Balanced can render still views at display resolution up to 2,560 pixels wide. Balanced takes half as many samples. During navigation the image can be softer; let the camera settle to judge sharpness.

AI chat runs `hemaform ask` from the same directory as Studio. Each message reads the key again. Studio sends a model summary, the active level, selection details and short excerpts of up to three recent exchanges in this project, including replies, accepted programs and the last rejected attempt. Opening a different project resets this context. Chat shows the number of API responses, combined wait time including transport, and input and output tokens when reported by the provider. Choose **Show program** to inspect the changes, even after accepting them.

Studio can show intermediate changes while DeepSeek continues working. Stop removes the temporary preview. When the assistant declares a target floor count, Hemaform checks for walls, slabs and stairs between storeys. Review the final proposal on the canvas, then accept or dismiss it.

## Code map

Folders group files only: they share their package's namespace and need no manifest. Tests sit beside their subject.

`pkg/hemaform/architecture` is layered. A folder may use itself and the folders listed, never a higher one; `dev test` and the gate fail on a new upward reference (`apps/dev/layers.blood`).

| Folder | Holds | May use |
|---|---|---|
| `model` | The saved building and edits to it | `elements` |
| `elements` | One kind of thing each | `model` |
| `drawing` | Plan, section, elevation, sheets | `model`, `elements` |
| `rules` | Findings | `model`, `elements` |
| `plates` | Presentation sheets | `model`, `elements`, `rules`, `drawing` |
| `exchange` | IFC, STEP, OBJ, CSV | `model`, `elements`, `drawing` |
| `work` | Costs, schedule, reports | `model`, `elements`, `rules`, `drawing`, `plates`, `exchange` |
| `program`, `edit` | The agent language and the generators written in it | everything |

The saved `Building` also holds sheets, procedures, work records and chosen rule packs, whose types live higher up; those references are listed as debts in `layers.blood`. A paid debt must be removed from the list, and no new one added.

`apps/studio` keeps `main.blood` and `state.blood` at the top, then `app` (process, remote control, packaging), `commands` (palette, keys, menus, help), `ui` (chrome and widgets), `document` (edits, history, selection), `tools`, `direct` (handles and push and pull), `views`, `render`, `panels` and `files`.

## Add a command

Every command is one row in `COMMANDS` (`apps/studio/commands/registry.blood`). The menus, the search palette, the command line, keyboard shortcuts and their settings, the shortcut sheet, the toolbox, toolbar buttons, the right-click menu and tooltips all read that row.

```
Command { id: "build.ramp", title: "Ramp", keys: "Shift+P", group: "Build", does: .Send { msg: .Activate(.Extra { kit: .Ramp }) }, icon: .Some(.Ramp), help: "Draw a ramp from low to high" },
```

- `id` is `area.name` and never changes: saved shortcuts refer to it. `title` is the menu and search text. `group` is the menu that lists it.
- `does: .Send` carries a fixed message. Only a message that depends on the current state needs a `Computed` variant with its arm in `command_computed`.
- `when` greys the command out when it cannot run; add a `When` variant with its arm in `command_ready` if none fits.
- `keys` is the Hemaform preset. Other presets override by `id` in `commands/keymap.blood`.
- `icon`, `help`, `find` (extra search words), `button` (shorter label on buttons) and `word` (label under a toolbox icon) are optional. `context: true` adds it to the right-click menu.
- To place it in the toolbox add its id to `TOOLBOX` (`commands/toolbox.blood`). A button elsewhere is `command_button(s, mut v, key, id, active, ready)`, and a selection action that runs it is `command_act`. Never repeat a title, icon or shortcut, and never match on a title.

## Studio state

`Studio` in `apps/studio/state.blood` is a set of owned modules. `main.blood` routes each message to one of them. A change to the building is recorded with `commit` and a live preview calls `touch`, both in `document.blood`.

| Field | What it holds | Files |
|---|---|---|
| `doc` | Building, derived geometry, undo history, path, unsaved state | `document` |
| `picks` | Selection, clipboard, array and offset settings | `selection`, `transform`, `clipboard`, `wall_edit` |
| `tool`, `draw` | Active tool and what it has placed so far | `modeling`, `precise`, `ghosts`, `context`, `kit`, `terrain_tools` |
| `gesture` | Handle, note and section drags | `handles`, `handles_view`, `gizmo`, `annotate` |
| `sculpt` | Push and pull in 3D | `sculpt`, `sculpt_pick`, `sculpt_view` |
| `cam`, `panes`, `views` | Cameras, panes, saved layouts, drawn views | `panes`, `panes_view`, `panes_store`, `tiles`, `facades`, `layout` |
| `photo` | Traced and CPU pictures, quality | `preview`, `lens`, `tiers`, `pictures` |
| `chrome` | Header, rail, dock, menus, shortcuts, theme | `shell`, `palette`, `controls`, `keymap`, `theme` |
| `notices` | Status text, toasts, hints | `coach` |
| `editors` | Families, assemblies, parameters | `family_editor`, `assembly_editor`, `parameters_panel` |
| `files`, `exports` | Open, save, recovery, export dialog | `files`, `files_view`, `files_shots`, `exports`, `presentation` |
| `chat`, `library`, `browser`, `weather`, `jobs`, `prefs` | One panel or service each | files of the same name, `inspector`, `preferences` |
| `programs` | Programs panel, canvas previews, live agents | `programs`, `programs_view`, `programs_examples`, `live` |

## Build Studio on Linux x86-64

Build the pinned SDK as local workspace members in a temporary directory so the Linux UI host can use inline assembly. The recipe also fixes the keyboard on niri ([blood#745](https://github.com/anomalyco/blood/issues/745)) and Shift+click ([blood#561](https://github.com/anomalyco/blood/issues/561)). `./dev build` also makes the Linux host send key releases; without them holding Shift+X never lets go. The recipe below does not include that change. Install Clang, Vulkan, Wayland, XKB, XCB, FreeType, HarfBuzz and Fontconfig development files first.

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
    sed -i -e "s/if (memchr(str, '.0', (size_t)size) != NULL) {/{/" -e 's/xkb_keymap_new_from_string(s->xkb_ctx, str, /xkb_keymap_new_from_buffer(s->xkb_ctx, str, strnlen(str, (size_t)size), /' pkg/ui/linux/wayland_linux.c
    curl -fsSL https://github.com/anomalyco/blood/compare/021e3302e3bb1f4f415061eff9b15635bac7048b...1a83d96128ae1e6af56cc71faaab805f63843c99.diff | grep -v '^index ' > blood-299.diff
    echo '337f7f09c90f5db12a9b202cd2988955cee13b196611d755f21bcce6cf19dcaf  blood-299.diff' | sha256sum -c -
    git apply --include='pkg/ui/linux/*.c' --include='pkg/ui/linux/*.h' --include=pkg/ui/ui_host_abi.h --include=pkg/ui/field/host.blood blood-299.diff
    sed -i 's/\.kind = kind, \.mods = mods, \.a = clamp_fp16(x_pt)/.kind = kind, .mods = mods | (s->xkb_st ? xkb_mods(s->xkb_st) : 0u), .a = clamp_fp16(x_pt)/' pkg/ui/linux/shell_linux.c
    sed -i 's/btn << UI_BUTTON_SHIFT,/btn << UI_BUTTON_SHIFT | (bp->state \& XCB_MOD_MASK_SHIFT ? MOD_SHIFT : 0u) | (bp->state \& XCB_MOD_MASK_CONTROL ? MOD_PRIMARY : 0u) | (bp->state \& XCB_MOD_MASK_1 ? MOD_ALT : 0u),/' pkg/ui/linux/x11_linux.c
    awk '/^"##$/ {on=0} on; /^priv const COMPOSE_HEADER/ {on=1}' apps/dev/compose.blood > pkg/ui/linux/compose_linux.h
    sed -i -e 's/#include <xkbcommon\/xkbcommon-keysyms.h>/&\n#include <xkbcommon\/xkbcommon-compose.h>/' \
        -e 's/struct xkb_state     \*xkb_st;/&\n    struct xkb_compose_table *compose_tbl;\n    struct xkb_compose_state *compose;/' pkg/ui/linux/shell_linux.h
    sed -i -e 's/#include "shell_linux.h"/&\n#include "compose_linux.h"/' \
        -e 's/s->xkb_ctx = xkb_context_new(XKB_CONTEXT_NO_FLAGS);/&\n    compose_open(s);/' \
        -e 's/uint32_t mods = xkb_mods(s->xkb_st);/&\n    if (compose_key(s, sym, mods, is_repeat)) return;/' \
        -e 's/if (s->xkb_ctx) xkb_context_unref(s->xkb_ctx);/compose_close(s);\n    &/' \
        -e 's/s->focused = on;/&\n    if (!on) compose_reset(s);/' \
        -e 's/if (s->rep_active && now >= s->rep_next_ns) {/if (!s->dead \&\& s->kind == UI_SURFACE_WAYLAND \&\& s->rep_active \&\& now >= s->rep_next_ns) {\n        if (!wayland_wait(s, 0)) shell_die(s);\n        else wayland_dispatch_pending(s);\n    }\n    &/' pkg/ui/linux/shell_linux.c
    sed -i '/^uint64_t blood_linux_poll(/,/bool is_dead/ s/^    uint64_t now = mono_ns();$/    if (s->kind == UI_SURFACE_WAYLAND \&\& s->frame_cb \&\& !s->frame_skipped) (void)wayland_frame_ready(s);\n&/' pkg/ui/linux/shell_linux.c
    sed -i -E 's/^(#define MAX_QUADS +)4096u/\116384u/; s/^(#define MAX_TRIS +)4096u/\165536u/; s/^(#define MAX_STROKES +)4096u/\1131072u/' pkg/ui/linux/wgpu_linux.c
    curl -fsSL https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-x86_64-release.zip -o wgpu.zip
    echo '95a4d90c071005a98d03eab348beaa6b07e16eb00d1dcdb9f8348f75eb97ec5a  wgpu.zip' | sha256sum -c -
    unzip -q wgpu.zip 'include/*' lib/libwgpu_native.a -d pkg/ui
    mkdir -p pkg/trace/lib
    cp pkg/ui/lib/libwgpu_native.a pkg/trace/lib/
    blood pkg lock
    blood test apps/studio/*/*_tests.blood
    blood build studio.main -o studio
)
cp "$dir/studio" ./studio
./studio house.json
```

## Version, package and release

The version lives in `pkg/hemaform/release.blood`. Builds made with `dev` stamp the commit and its date into `--version` and the About dialog. `FORMAT` in the same file is the model format number every file carries; raise it only when an older Hemaform can no longer read a new file.

`./dev package` builds `studio` and `hemaform` for any x86-64 CPU (Blood targets Haswell and newer by default) and writes `dist/`: a tarball, `SHA256SUMS`, a `PKGBUILD` for the AUR and `notes.md` from the version's section of `CHANGELOG.md`. It prints the shared libraries and the oldest glibc the binaries accept, which is that of the build machine: publish the packages built by CI on Ubuntu 24.04, not local ones.

Unpacked, the tarball installs itself with `./studio --install` and `hemaform-studio --uninstall` removes it. The files under `packaging/linux` are the desktop entry, the MIME types and the AppStream description.

To release: update the version and `CHANGELOG.md`, push, wait for the build workflow, then push a `vX.Y.Z` tag. The workflow creates a draft release to review and publish. Updates read the latest published release; set `HEMAFORM_UPDATE_URL` to a local JSON file to rehearse one.

An AppImage is not built. It needs `appimagetool` and its runtime, pinned by checksum like wgpu-native, wrapping the same files under `AppDir/usr`, and the updater would have to replace the single AppImage file instead of switching the installed folder.

## Development tools

Build the tool once with `blood pkg fetch` and `blood build dev.main --release -o dev`, then:

- `./dev build [studio|hemaform] [--wip|--from REV]` runs the whole Linux recipe and installs the binaries. It needs curl, unzip, tar and git.
- `./dev package [--from REV|--wip]` writes the release files to `dist/`.
- `./dev build web [MODEL]` writes `dist/web`, a read-only browser viewer of a Hemaform model or IFC file, ready for any static host. It needs git only for `--from` and HEAD builds.
- `./dev test` runs the tests affected by your changes; `--all` runs every test in shards, then the engine tests under wasm when node is installed.
- `./dev gate start DIR` copies the tree. Edit there, then `./dev gate submit PATHS... --message TEXT` checks the change and writes it back, or reports a conflict. See also `gate rebase`, `gate log` and `gate undo ID`.
- `./dev drive [SCRIPT...]` plays `apps/dev/scripts` in process: the real Studio state, event routing and layout with a memory file system and a virtual clock, without a window or GPU. `dev test` and `dev watch` run them too. `--update` rewrites the text snapshots, one file each in `apps/dev/scripts/snapshots/SCRIPT/`.
- `./dev drive --smoke [SCRIPT...]` runs `apps/dev/scripts/smoke` against the real binary over its control socket, for timings, memory and the few golden images.
- `./dev explore [MINUTES]` walks the interface breadth first on six workers, over several models, window sizes, interface sizes and both themes. It reports crashes, controls that do nothing, traps Escape cannot leave, undo mismatches and layout faults, each with a script to paste. A gate runs five seconds of it and rejects crashes.

In a script, a point on the drawing is `~x,y` in model millimetres (`~x,y,z` in 3D) and anything else is found by name: `click "@Save as"`, `click @Width#2`. `snapshot NAME` compares the roles, names and values in the accessibility tree with the saved file, in any order, so moving a control does not fail it; `--check` below judges the layout. `studio --walk play --check FILE` also reports text that does not fit, overlapping surfaces, covered or tiny controls and low contrast after every step.
- `./dev watch` rebuilds on save and restarts a Studio started with `--control`.
- `./dev perf [--base REV]` prints only the benchmarks that moved, then measures Studio's frame times with `apps/dev/scripts/smoke/frames.drive` and fails when they are over budget. `-k frames` runs only the frame times. A running Studio answers `measure pan|zoom|hover|select|drag|orbit|type|switch|split|undo` on its control socket, and `HEMAFORM_FRAMES=report.txt` writes a frame time histogram of a real session on exit.
- Run `./dev perf -k frames` without other builds or GPU jobs. On Umbral at 2560 × 1440 the 95th percentile must stay within 7 ms for 2D hover, zoom and pan, 12 ms for 3D hover and orbit, 16 ms for dragging, and 33 ms for selection and typing. A single frame above 33 ms also fails. These measure input and drawing, not the time to finish refining a still image.
- `./dev status` shows tree health and recent results.
- `--from`, `--since` and `--base` also accept commits from when Studio was at the repository root.
