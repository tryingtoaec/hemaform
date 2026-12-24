# Changelog

## 0.1.0

The first release, for Linux on x86-64.

### Draw and edit

- A docked frame: tool rail, project and library panels, a permanent properties column and a status bar with the current step. Panels never cover the drawing, and opening one keeps the plan's scale.
- Every floor plan is framed on the whole building, so switching floors keeps the scale and the walls stay where they were. The walls of the floor below show through as dashed lines.
- Walls, doors, windows, slabs, roofs, stairs, columns, beams, structural grids, rooms, dimensions and parametric components.
- Draw walls one after another or as a rectangle, on their centreline, exterior face or interior face, at any height. The options stay in the Properties column, and the Auto type gives 250 mm outside and 150 mm inside closed walls.
- The move and rotate gizmo in 3D sits at the foot of the selection with a round rotate handle that reads from any angle; hold Alt to rotate a wall without its joins. In Layout the sheet list lives in the project browser.
- The project browser lists floor plans, 3D, section and elevations, sheets and schedules above the model tree, and highlights the view you are in.
- A Help menu, a warnings list and floor stack that open from the status bar, suggestions that never cover the drawing, and settings that are saved as you change them.
- `slab` and `roof` follow L, U and courtyard walls instead of covering the patio; pitched roofs on them are hipped.
- Click a selected room name, double-click it or use its card to rename it. Drag room names and dimension lines and watch them move; Reset position puts them back. Names and dimensions are picked over the walls and floor under them.
- Drag a door or window tag clear of what it covers; it keeps its place relative to the opening, prints there and resets from the card. Plan tags on screen keep one readable size.
- A second name in an open room offers a separation line, so each zone gets its own area. Drag the line to adjust the zones.
- A dimension shows its line, witness lines and value at the cursor before you place it.
- Moving an exterior wall takes the slabs and roofs that end on it, on the same storey, keeping the roof's pitch and overhang. Furniture standing against a moved wall goes with it, and furniture in its way is pushed clear. When a wall above or below lines up with it, one click moves that one too.
- Stretch (Shift+M): box one side of the building in plan, then drag it or type a distance, on this level or all levels. Walls, slabs and roofs that cross the box stretch; openings, stairs and furniture keep their size. `stretch` does the same in programs.
- A new level over closed walls, from Add level or the stair tool, gets its floor slab between the storeys, with the stairwell open.
- Copy floor up fills the empty storey above, such as the one the stair tool made, instead of pushing it higher. Standing on that empty storey, the floor stack offers to copy the floor below into it.
- The furniture list stays put while you pick and place pieces; the selected piece's card sits under it.
- A rectangle's size can be typed as 10000x8000 as well as width, Tab, depth.
- Furniture that would overlap previews in orange and names what it hits before you place it.
- Undo history names floor copies, floor reorders and program removal instead of calling them assistant edits.
- An assistant read can ask several things at once, and an unnamed room can be named by its place in the list.
- A proposal outlines only what belongs to the storey on screen in plan, not the floor above drawn over it, outlines new doors and windows, and moves the plan to the changed storey when nothing on screen changes.
- A pitched roof picked on wall centrelines or room faces starts at the outer faces, and walls that reach into the roof are cut under it. Changing the eaves moves the roof edge and keeps it on the walls.
- The facade finish runs past upper floor edges in 3D, elevation and section; only open slab edges keep their trim. Skirting stays inside rooms. Downpipes follow the walls down to the ground.
- Edit in plan, section, elevation or 3D: drag handles, push and pull faces, type exact lengths, or type commands in English or Spanish.
- Offset, copy, array, move and align preview their result before the click, and a refused one names and highlights the element in the way.
- The assistant retries a busy service and says what failed, offers the steps that worked as a labelled partial proposal that Auto never applies, refines a waiting proposal when you keep typing, and shows its reply in full. A proposal you do not accept leaves the view as it was.
- Ctrl-click or Ctrl-drag to add to a selection in plan or 3D. Shift-click toggles membership. A mixed selection offers each kind on its own, and 3D outlines only what you can see. Press U in 3D, click a face, type a signed distance and press Enter.
- Drag right to left across part of a 3D face to select it, even if the box touches no edges. Drag left to right to select only fully enclosed elements.
- Drag doors and windows to the nearest free stretch of wall, clear of corners, junctions and openings at the same height.
- Filter the door and window schedule by type. Show locates an instance in plan and Next steps through matching openings in split view.
- New views on a sheet use free space first. If none is left, Studio warns about the overlap.
- Views, sheets and quantities follow the same model as you edit it.
- Plans, sections and elevations use one graphic standard on screen and on paper: walls cut solid with a clear outline, material tones and overhang shadows in elevation, quiet grids and annotation, and a light drawing mode that matches the print.
- Inspect door landings, narrow ledges and unguarded drops on the plan.
- Add pipe runs, ducts, conduit, risers, outlets, switches and distribution boards from Library → Services. Exchange them as typed IFC elements.
- Run `furnish all fill=true` to complete partly furnished rooms across floors without replacing existing furniture. Guest toilets get a basin rather than a shower.
- Orbit and pan without resetting the lighting at each mouse move. The middle-button pan with Shift follows the surface under the cursor.
- Check balcony landings and edge protection before flagging upper doors. Interior glazing no longer counts as daylight by default.
- Balanced 3D sharpens when the camera stops. You can keep navigating while the view changes.
- A busy graphics card drops Auto quality to Balanced, never to the fast preview, and Studio goes back to Full or reopens a lost card by itself.
- Orbiting no longer carries the camera through walls, planting that would hide the building after an orbit is seen through, and site hedges are leafy mounds instead of boxes.
- Shaded, Hidden line, X-ray and Wireframe are working views: neutral light on the light or dark theme background, soft shadows and ambient occlusion, heavier silhouettes than joints, faint planting and faded hidden lines, at full resolution while orbiting.
- Cut (Shift+K) in those views shows hatched poché by material, a strip of soil where the ground is cut, and no edges from the removed side.
- A cut or floor peek in the rendered view stays photoreal: sun, sky and lamps light the opened rooms, cut solids show flat poché by material and cut ground an earth strip. A floor cut names the storey it opens.
- Light the rendered view from a physically based sky with real sun, sky and lamp units. Exposure and white balance follow the hour, the weather and whether you stand indoors, never what is in the frame, so the picture holds while you orbit and each view keeps its own.
- Leaves let the sky through and shadows keep their detail, so backlit trees and lawns stay readable without brightening the sunny side.
- Shade at noon reads mid grey, night views keep the shapes of unlit walls, lamps cast soft pools without clipping walls, and Golden hour lights the side you are looking at with a warmer, slightly darker exposure and long shadows over a glowing lawn. Sunsets expose a stop darker than day, Clay is a neutral white model, and Top and other parallel views stay outside tall buildings. Right-dragging never opens a menu, the plan-to-3D transition fades softly into the rendered picture and the sun chip shows the time of the light preset.

### Construction

- Measure the model, price items from resources and waste, and compare against saved estimates.
- Track orders, receipts, expenses, activity dependencies, progress and site issues. Inspect clearance and overlap findings in the model.
- Export construction records separately as an A4 report or CSV tables. Native JSON keeps the records; IFC and web exports of native projects omit them.
- Print a drawing index, project and revision with the standard PDF set. Long schedules continue on following pages.
- The standard set includes a site plan, a roof plan with slopes and levels, and sections A-A and B-B marked on every plan. Layout adds Roof and Site views.
- It opens with a cover sheet (index, project data, rooms and an isometric view), prints plans at the largest scale that fits and flows schedules into columns. Elevation tags on screen match the plan's and furniture stays faint in front of the facade.
- Count wall quantities up to sloping roofs and deduct openings.

### Exchange

- Import and export IFC4. Export DXF, PDF, SVG, GLB, OBJ, CSV and PNG.
- Open IFC files too large to edit in a read-only reference view.

### Agents and scripts

- Place furnished homes and tower groups at exact site coordinates. Towers share levels but have their own walls, stairs and roofs.
- Read `check` to inspect rule findings on the current proposal before accepting it.
- The assistant keeps working until the job is done: it can inspect the model freely, fixes blocked doors, overlaps and missing kitchen or bathroom fixtures before saying it has finished, and lists what it could not fix.
- Furnishing gives a combined living and kitchen room a kitchen along one wall and a dining table, and keeps bathtubs out of public toilets.
- Follow-up requests include recent answers and outcomes. The assistant can check its work against the model and retry unfinished steps without repeating earlier edits.
- Accepting a proposal reuses its preview. Saving after Undo or Redo keeps the file revision moving forward.

- Save, replace or remove your DeepSeek key in AI chat. Studio, `ask` and `design` share the key. Exporting settings leaves it out.
- Opening AI chat puts the cursor in the message box, so typing never runs a tool shortcut. `rooms("Bedroom")` in a program also finds Bedroom 2 and Bedroom 3.
- See changes on the canvas while the assistant works, and keep editing: your edits are merged with its proposal, and only a change to the same element asks you to try again. Stop keeps the finished steps as a proposal. If a request stalls after making changes, review the partial proposal.
- Ask for edits at the bottom of the canvas. Expand the latest reply to see the project conversation, program, API response count and wait time.
- Turn on Team in the expanded chat or use `--team` to let two agents work on separate elements in parallel. Review and undo their combined proposal as one edit.
- Chat sits just above the bottom toolbar. Turn on Auto to apply proposals without a confirmation, complete or not, as one undo step. Choose Off, Low, High or Max reasoning in the expanded chat.
- Connect up to eight MCP clients to an open project. Review or automatically accept proposals per connection. Escape hides a proposal without discarding it.
- Copy a storey with its actual floor thickness. The assistant checks the declared floor count and connecting stairs before reporting success.
- Grow either axis across floors, extend the stairs to a target floor count, add windows to available spans or place rows of furnished homes.
- Inspect rejected programs and their model errors in expanded chat. Multiple MCP clients can work on the same file and see conflicts instead of overwriting intervening edits.
- Pick a face with U and ask about it in chat. The assistant receives its position, direction, owning element and floor. Element edits still affect the whole element.
- After a rejected edit repeats, the assistant replans from the current proposal. Conflicting team edits are discarded together and any replacement needs your review.
- Every change can be made from the command line or over MCP, and reviewed before it is saved.

### On your computer

- Install and uninstall under your home folder, with a menu entry and file associations.
- Optional daily update check with checksummed downloads and one click rollback. No telemetry.
- Unsaved work is kept and offered back after a crash, with a report you can read before sending.
- Export, import and reset settings, or keep everything next to the program with `--portable`.

### Known limits

- Linux on x86-64 only. Windows and macOS builds do not exist yet.
- The 3D view is ray traced on the GPU; without a usable GPU it is a shaded preview.
- A model is one file; two people cannot edit it at the same time.
