# The window: looking, drawing and approving

The bar has six places, and Tab goes to the next one. The project is the same in all of them: what changes is the tools at the left and what is seen clearly.

- **Land** is the ground: its plan as a survey sheet and its 3D, with contours, slopes, profiles, areas and volumes, and the tools that dig and fill. What is built stays grey behind it. A file with land and nothing built on it opens there. More in [the ground](ground.md).
- **Architecture**, **Structure**, **Water** and **Electricity** are the specialties. Each has the tools that draw its pieces, and shows its own pieces whole. The rest stays behind to draw against: solid and grey in Architecture, and like a veil in the others, where a click goes through it to what is behind. A tool that asks for a wall still finds it.
- **Coordination** shows everything in its colours. Any other file opens there. The window starts with the pipes and the wires of a building put away, so that they do not cover the plan, and with them their signs: the symbols of lamps and outlets, the levels written on a drain, the boxes under the ground. Pipes and wires, at the foot of the tree, brings all of it back and puts it away. A window with no tree has it in Visible. What a person sees in the building, like a basin, a tank or a lamp, is there from the start, and Water, Electricity and the sheets always have their signs.

### Specialties

What says the specialty of a piece is told in [Exporting](export.md). Dimensions, labels and tables are of all of them.

At the foot of the tree is the rest, with how many pieces each specialty has. A click on one hides it, and again shows it; each place of the bar remembers its own. Coordination has all of them there, and Pipes and wires apart. In Structure and Water the ground starts hidden, because footings and drains are under it. A window under 1080 wide has no tree, and there they are in Visible. What is hidden is not picked, and nothing drawn holds on to it, but it still counts in the quantities, the checks and the sheets. Going to a hidden piece, from a warning or by its name, shows its specialty again, and so does drawing one.

In a picture, each tab goes to the next place: `hemaform view FILE --picture OUT.png --keys $'\t\t\t3'` is the structure in 3D.

### Hiding pieces and leaving some alone

With the pointer on a row of the tree that has pieces (a floor, a family, a kind or one piece) two marks come out at its right. The eye hides what the row has, and the frame with a dot leaves only that. A row that is hidden stays in the tree, faint and with its eye crossed out, and a click on that eye shows it again. A wall goes with its doors and windows.

- **Ctrl+H** hides what is picked in the drawing and **Ctrl+Shift+H** leaves only that; again, and the rest is back. They are in Visible too, as Hide this and Only this.
- While something is hidden, the foot of the tree says how many pieces and has **Show all**. A window with no tree has it in Visible, and the line under the drawing says so.

What is hidden is not drawn in any view, throws no shadow and is not picked, and nothing drawn holds on to it. It still counts in the quantities, the checks and the sheets. Only the review of changes and a problem that is being looked at show it, in their colours. It is hidden in every place of the bar until it is shown or the project is closed: nothing of this is written in the file, and Undo has nothing to do with it. Going to a hidden piece, from a warning, by its name or by a click on its row, shows it again. A piece just drawn, or one that comes from outside, is always seen.

### What already stands

Draw what exists, in Visible, writes what is drawn with `existing: true`, with the cloud under the pointer, until it is chosen again. Meanwhile what will be built is pale. The rest of the time what exists is grey, and the cloud is put away.

Around the drawing:

- **The strip** at the left has the tools, each with its name, in groups: Change is for what is already there and Draw for what is new; Land has Measure too. Rest the pointer on one to read its key and, when the name does not say it, what it does. In a window under 1600 wide or 820 high there are only the icons. A larger interface counts as a smaller window. Names of the tools, in Settings, puts the names away in a large one. First come picking (V), deleting, measuring (H) and push and pull (Shift+U), and then trimming (J), splitting (Z), cutting a corner (Shift+C), rounding it (Shift+F), making alike (Shift+E) and stretching a side (Shift+M); after them what is drawn: room (M), wall (W), door (D), window (I), opening (Shift+O), slab (S), roof (R), stair (T), ramp (Shift+R), railing (G), column (L), beam (B), footing (U), axis (Shift+A), dimension (E) and text (A). It changes with the place:

| Place | Tools |
|---|---|
| Architecture | room (M), wall (W), door (D), window (I), opening (Shift+O), slab (S), roof (R), stair (T), ramp (Shift+R), railing (G), pool (P), furniture (N), axis (Shift+A) |
| Structure | column (L), beam (B), slab (S), wall (W), stair (T), opening (Shift+O), footing (U), pile (P), truss (R), brace (Y), steel bars (N), axis (Shift+A) |
| Water | water pipe (P), drain (D), vent (N), valve (Y), water meter (M), tank (T), water heater (R), floor drain (U), inspection box (B), toilet (I), basin (L), shower (S), sink (W) |
| Land | height (H), distance (D), profile (P), area (A), volume (V), platform (B), trench (N) |
| Electricity | conduit (N), outlet (U), switch (S), lamp (L), junction box (B), breaker panel (P), energy meter (M), earth rod (G) |

A sheet has what turns the pages and saves them. A tool is there when the project, or the folder `pieces`, has a piece for it. Water and Electricity leave out what is only for walls and slabs, like Cut a corner and Stretch a side; their keys still work there.
- **The type** is chosen over the drawing once a tool is in hand: with Wall, each kind of wall that the project has, and after them the ready ones. The tool comes back to the last one used. A kind belongs to a tool by the last word of its name, as in `sliding_door`; in Structure only the walls that carry do, like `concrete_wall`.
- **Opening** (Shift+O) makes holes. Floor opening is a hole in the floor or the flat roof of the plan in hand: click its corners and end on the first one. Wall opening is a passage without a door, and Niche a hollow in one face: one click on the wall, on the side where the niche goes. In the plan a click inside a hole picks it. Its corners are dragged like those of a slab, and Delete gives the slab or the wall back what it had. Drawn where there is a sloping roof and no slab, it goes up through the roof. One that finds nothing to open says so at the click, and is in Problems.
- **Pipes, drains, vents, conduits** and every piece drawn by its `way`, `line` or `path` go from point to point: click where one starts, each turn and where it ends, or type how far and press Enter. Two points are enough. The last point again, or Enter, finishes it.
- **Ramp** (Shift+R) goes from its low end to its high end, with two clicks or one and its length. Beside its length is its slope, like "4.000 m  7.5 %", also while it is drawn. Type its Rise in the panel and the slope follows.
- **The tree** beside it has the views and what is already placed, floor by floor, with the one in hand open by families: rooms, walls, doors and windows, structure and so on, told apart by the last word of the name of the kind, as in `sliding_door`. In a specialty it has only the pieces of that one, and in Land it starts with where the ground comes from. The sheets, and the notes and tables, are after the pieces: a click opens them. A piece is called by its `name`, by what follows its `@`, or by its kind and length. Keep this 3D view, the last of the views, keeps how the 3D is looked at now, with a name that its panel changes; a click on that name goes back to it, and undo or Delete take it out. It is a line of the project, so it is saved with it and an agent can write one: see below. A click opens a view or a sheet, or picks a piece and goes to it; a piece picked in the drawing is found in the tree too. Type at its top to find a view, a sheet or a piece by its name. Esc leaves that line and keeps what is picked. Ctrl+B closes the tree and opens it again. The code (C) and the changes to approve take its place while they are open, and a window under 1080 wide shows only a list of the floors.
- **The library** (/) is the other tab of the tree, with a picture of every piece there is. The buttons at its top part it by what you are doing: Architecture, Structure, Water, Electricity, Furniture, Land and My pieces. It opens in the specialty you are in, and in Furniture when you are in Coordination. A piece that serves two is in both, as a basin is in Water and in Furniture, and those that you or an agent wrote are with the rest. The ready ones of the folder `pieces` are there from the start, and the tools offer theirs as types: a brick wall, a hinged door, a concrete column. The first time one is placed, its text and the materials it takes are written in the file, which goes on needing no other, and one undo takes it all out; one that was only looked at leaves nothing. In a browser there are only those of the project and the plain ones that every new project starts with. Drag one to the plan or to the 3D, or click it and then click where it goes. Pressing / also starts a search by name, which looks in all the parts at once; Enter takes the first one.
- A piece is not placed until it has all it asks for. When it has a size with no usual value, like `high: number`, the line below says which: write it in Sizes first. Each point it asks for is one click, in their order, but four are the bay of a brace, drawn by its two feet. One drawn by its outline goes through its first corner. What only the code can give is said too.
- **Undo** with something half done takes back only that: the last corner of an outline, the first end of a wall, the ends of a curve that waits for its middle, the last point of a measure, also when it is finished and still in view, the box of Stretch a side or the point it is held by, the piece that Offset goes from, or a Move, a turn or a push that has not ended. What was finished stays until the next Undo. In a line of walls it takes back the last wall, and with Copy, Repeat, Trim or Split on, the last thing they did.
- **My pieces** is the last button of the library. Pick a piece, or several with Shift+click, press "Keep the picked piece" there, type a name and press Enter.
  - One piece becomes a new kind, with the sizes it has now: a door kept as `blue_door` is placed as any other door, and its sizes can be changed. End its name with what it is, as in `blue_door`, and it goes with the doors in the tree.
  - Several become a group, each with its place and height, and what stands on a wall that is kept goes with it. A click places the group on the floor that is seen, and another click one more. Each piece of it can then be changed alone.
  - They are there for every project, and the first time one is placed its text is written in the file: the project opens anywhere, without your pieces. Where the project already has another piece called the same, yours comes under a second name, like `dining_set_table`. A material called the same is the one of the project.
  - Each is a `.hema` of its own in `~/.local/share/hemaform/pieces`, so one can be copied to another computer, with its name as it is. "Take out of My pieces", over the drawing while one is in hand, moves it to `old` in that folder, and so does keeping another under its name. The projects that have it keep it, and saying no to what an agent wrote leaves the ones you placed. A file there that cannot be read says so when the library opens. In a browser there are none.
- **Over the drawing** are the name of what is picked or being drawn, what can be done with the floor, and how many windows there are. In a narrow window, More has what does not fit.
- **What a click takes** has an outline before you click. On a plan it is what stands there first: walls, doors, windows, columns and furniture; then sizes and texts, and what lies under, like a rug or a floor; and pipes and cables last, unless you are in Water or Electricity, where they come first. In the 3D and the elevations it is what is in front. A click on the ground lets go of what was picked, and a second one there picks the ground.
- **Under it** is what a click does now, and the length of what is picked or being drawn. When there is more than one piece where you clicked, click again in the same place, or press minus (-), to pick what is under it: each time goes to the next one, and after the last to the first. It works on a plan, a front, a section and the 3D.
- **The panel** at the right has the sizes, the materials and the sheets. The next part tells it.

A project opens on what is built: a house on a plot of 100 m fills the drawing, and not its land. Fit (F) goes back there, and F once more shows all of it, with its land and trees.

How a drawing is seen is in the corner of that drawing, and the rest is at the top right, each with its key:

- **3D** and **Whole**, in the corner, say what is drawn: which kind of drawing, which floor or side, the 3D cut at the plan (K) or anywhere (Shift+X), and its lens.
- **Work**, in the corner of a 3D, is the name of its [style](#style-of-the-3d), and opens the six there are, each with its picture. Under them are the sun of a day and an hour (4) and, in Realistic, the night (;) and the weather. In a plan, a section or an elevation that button says **Colour** or **Technical**, and an elevation in Colour has the sun under them.
- **Visible**: Roofs (Shift+K), Floor below, Dimensions and notes, the pieces part by part (X), what exists, the cloud (8), and Hide this and Only this for what is picked. With something hidden the button says how many, and Show all brings it back.
- **Sheets** (7), **Quantities** (Q) and **Code** (C) are one click, at the top, and another click goes back. Quantities count what exists too.
- **Panels** has every panel: the tree, the sizes, those three, Loads (O), Rooms and Problems (!).
- **Search** (Ctrl+K), **Help** (?) and **Settings**: dark, the size of the interface and what goes in its own window.

A narrow window leaves the pictures without their words, and those three only in Panels. The wheel rolls a menu that does not fit.

Roofs takes the roof off every view and leaves the walls whole, to look inside from above; again puts it back, and the file does not change. A roof is a piece with roof, roofing, rooflight, skylight, rafter, purlin, truss, ridge, gutter or vault in the name of its kind, what stands in one, and a slab, ceiling or finish with a door more than 1.5 m below it and nothing of these over it, or going on beside one like that: the top of the building, also when it is a terrace.

### Finding a command, and the shortcuts

- **Ctrl+K** opens a field over the drawing. Type part of a name, with its accents or without them, and what is called that comes in rows: tools, views, floors, sheets, the styles, what is in Light, Visible, Panels and Settings and in the menu of the project, what can be done with what is picked, and every piece of the library, by its name in either language. The arrows walk the rows, Enter does the one that is lit, and so does a click. Each row says its key, when it has one. Esc closes it, and what was half drawn is still there.
- **?** opens the sheet of shortcuts: the keys of the place you are in, and what the mouse does. ?, Esc or a click outside closes it.

Both are at the top right too, as Search and Help. What cannot be done now, like Paste with nothing copied, is left out of the rows.

The floors of the tree are the levels that the file names. Where it names none, the heights less than 2 m apart make one floor, with the height that has more pieces. They are called Floor 1, Floor 2 and on from the ground up, or Below ground, until they get a name. The height being drawn on is always there.

The … at the end of a floor in the tree opens its card, and so does "Name and height of the floor" in the finder. Each thing it does is one step of Undo.

- **New floor over it** puts an empty floor there, as high as this one, and opens its card to name it. New floor, over the drawing with nothing picked, does the same. The floors over it go up, and a wall that ended at one of them, like `high: roof - upper - 200`, now ends at the new one. A wall or a column that goes through several floors and ends right at a level gets longer by the new floor, and so does what carries something that goes up. Both have their height back when that floor is deleted. A tree, a chimney or a mast stays as it was, and so does a tall piece of your own whose name says neither wall nor column, unless it has `as "IfcColumn"` after its brackets: change its `high` by hand. The line below says how many pieces got another height.
- **Name**, **Starts at** and **Height** are typed and given with Enter. Where a floor starts moves it with all that is over it, and its height moves only what is over it. A piece of the floor below that reached the one that moved, like a wall under its slab or a column that comes up from its footing, takes the new height in its `high` and its foot stays. So does a wall or a column that goes through it and ends right at a higher level. A level written under the one that moves, like `level pit = low - 2800`, stays at its height.
- **Move this floor up** and **Move this floor down** change it with its neighbour, and each keeps its height and what is on it. A wall that ended at the floor over it, like `high: roof - upper - 200`, ends at the one that is over it now. The highest floor has no height to give, so nothing changes places with it. What stands outside at the height of a floor, like a tree or a step, is on it too and goes along.
- **Delete it, lower the rest** takes out the floor, its line and what is on it, holes and plans of that floor too, and brings down the ones over it. The line below says how many pieces went and names the first three: a floor made a moment ago can have some, like what a `for` places at its height. **Delete it, leave the rest** leaves them where they are. Where its name was said, now it says the floor that took its place, or the height. A `for` over a list of levels loses that word from its list when what stays comes out the same. Any other that also places pieces of other floors is written out for those, without its comments: one that counts its turns, or one left with a single level when its pieces have [a name for each floor](levels.md). With another level less than half a metre from the floor, like a raw one under a finished one, only this second way works, and the floor does not move: change those levels in the file. The land stays, and so do the footings that say no `level:`, also one outside at the height of a cellar.

What goes with a floor is what is on it: the pieces with its `level`, those that stand on them, and those that start there because of the heights in their points, holes too: the height in each point changes when it is a plain number, and the rest of the point stays as it was written, and if not the piece gets a `level:` that moves it. A piece that reads the heights of other floors inside may not go whole: it is left where the levels put it, and it says how many. What is under the lowest floor goes with it when it starts less than half a metre below, like the beams that carry it; what starts deeper, like its footings or the pipe from the street, stays with the land. A pipe, or anything without a `high`, that goes through several floors goes with the one where it starts and does not get longer, so look at the problems afterwards. The views and sheets that say a height with a number still say that one.

It is written in the lines of the levels and in those of the pieces that need it, in the file where each one is, and the comments stay. A file without levels first gets a line for each of its floors. It cannot be done, and the line below says why, when it would change a locked piece. A call inside a `for` is changed when all it places needs the same change. If not, like with `level: i * 2900`, those pieces stay as they are, and it says how many. When a floor changes its height, the line below also says how many pieces it moved or stretched. Lowering a floor and raising it again may not give back what it reached on the way, like a wall outside, a footing or a lamp near its ceiling, because by then it is part of that floor. The line below then says how many pieces the old number would not give back: use Undo. A change that would make an `if` or a `for` take a piece out is refused.

Hemaform opens on **Your projects**: a picture of each, with its folder and the day it was last written by the clock of this computer. A click opens one. New project (N, or Ctrl+N from a project) makes an empty one and opens it, in a folder of its own in `~/Hemaform`; Save as makes a copy with the name you want. Open a file (O) looks in the folders, where New project here asks for a name.

Press **E** to jump to **Examples** and the Home key to return to your projects. Try **Corner building** for a shop and two flats, **Hill chapel** for a sloping site or **Shed** for a small first project. Click an example to open your own copy in `~/Hemaform`. The original stays as it was; the next time the same copy opens. Arrows, Enter and the wheel work too.

**First steps** shows how to draw a wall, turn the 3D view, pick a piece and move it. Do them in any order. Each step gets a check mark, and the wall tool has a red frame until you draw a wall. The guide opens on first use if there is room to draw beside it. In a small window, or after you close it, choose **Help → First steps** or search for it with Ctrl+K. It stays out of the way on terrain and sheets.

Home shows the first saved 3D view of each project, or the whole project if there is no saved view. You can open a project while its preview is still being drawn. Hemaform reuses previews until the project changes. You can safely delete the preview cache in `~/.local/share/hemaform/looks`.

Several projects can be open at once. Each has its name at the top, after **Home**: a click on a name goes to that project, and its cross closes it. Ctrl+Tab goes round them, and Ctrl+W closes the one in sight. Each comes back as you left it, with its view, what was picked and its Undo. Names that do not fit are under **+2**, and two of the same name say their folder. Going to another project or closing one saves it first. If what you did is not in its file, because the file has an error, was taken away or cannot be written, it stays open and asks: Keep it open, or Close without saving. Home (Ctrl+O) goes to the start with the projects still open.

The name of the project in sight opens a menu with the last projects. Save as (Ctrl+Shift+S) writes a copy with another name or in another folder, and goes on in it: the first stays as it is. In another folder it takes along the files the project uses, like those it includes, its land and its drawings; in the same one, both share them. It never writes over a file, and the copy cannot take the name of one the project uses. If the file of the project was moved or deleted while it was open, it writes what the window has, with the files it includes. `hemaform view` alone starts there. In an [installed](install.md) program, New version (U) at its foot looks for a newer one, checks it and installs it. In a browser a page is one file, so there is no list.

The plan of an upper floor has the walls and columns of the floor under it in faint dashes, cut at the height of that floor's plan and open at its doors, to draw the new walls over them: what is drawn holds on to their corners and faces. The floor under it is the first level at least 2 m lower, so a half level is passed over, and only what reaches up to a metre or less from this floor has dashes: a half level over the ground floor does not have those of the basement. The dashes go where something covers those walls, a slab or a roof without its holes, and no wall of the floor stands on them. They are only in the plans of the window, never in a sheet, on the land or in a picture with `--clean`, and Floor below, in Visible, puts them away.

### Exporting and importing

The same menu, the one of the name of the file, has Export and Import.

- **Export** writes the PDF or the DXF of the sheets, the IFC, the GLB, the HTML for the phone or the CSV, beside the project and with its name. `hemaform export` writes them, so they are the same files: a project without sheets gets the set made for it, and exporting again writes over the last one the window made, if nobody changed it since. Any other file with that name, like one made by another program or a CSV you worked on, is never written over: the new one is then `house-2.csv`. A card says where the file is, and what could not be counted or read. You can keep drawing while it is made.
- **PNG, this view** saves the view in hand, with its camera and nothing around it, at twice the size it has in the window. It never writes over another: the next is `house-2.png`.
- **PNG, realistic by day** and **at night** follow the light in the 3D and save `house-day.png` or `house-night.png`. You can go on working meanwhile: see [real](real.md).
- **Import IFC, DXF or DWG** shows the files of those kinds in the folders. An IFC becomes a project of its own beside it, `house-2.hema` for `house.ifc`, so that exporting it leaves the first alone, and the card says how many pieces came in and what did not. A drawing goes under the project that is open, as an `underlay`, and the card says what is not shown. It is copied beside the project when it is not there. A drawing made more than a kilometre from its zero comes with its lower left corner at (0, 0), and any other keeps its place, so that several of one site match.

Open a file (Ctrl+O) opens these three too, each as a new project. A DWG needs `dwg2dxf`, as [Drawings to draw over](underlay.md) tells. In a browser the menu has none of this.

Copy this floor up repeats a floor on top of itself, and New floor puts an empty one there. When its walls close round and nothing lies under them, the copy also gets a slab up to their outer face, resting on the walls below, and the line below says so. The file needs a piece called `slab` or `solid_slab` for that. When the walls below leave no height for it, none is put and the line says why. A slab goes over a stair and a courtyard too: open it with a hole. In a file with levels it does what [`hemaform repeat`](levels.md#one-floor-more) does: the copy gets a level of its own, what is over it goes up, and the line below names what was not copied, like a pipe that goes through several floors, a stair that starts below or a plan on a sheet with others, and what went up with the roof. A height with no level gets one first, and nothing is copied when a locked piece would move. It is one step of Undo. In a large building it takes a while: the line below says that it is working, and the window waits. On a land, Floor from the ground (9) makes the floor being drawn start at the height of the ground that is clicked.

### Drawing faster

What a tool can do besides one piece at a time is over the drawing, after its types, and stays as it was left until it is clicked again.

- **Rectangle** is for walls, beams, footings and railings, which come four at a time, and for whatever is drawn by its corners, like a slab, a roof or a room. Click a corner and then the opposite one, or type the size and press Enter: `10000x8000`, `60x40` and `10,5x8` are across and then up the plan, to the side where the pointer is. A number under 200, or with a point, is in metres. One alone, like `10000`, is only how wide it is, and `x8000` only how deep. The four walls are one step for undo. A pool (P) starts with it on: two corners draw it, and with it off any other shape, corner by corner.
- **By its middle** is where a wall runs from the points that are clicked. Click it to draw by the **outer face** or the **inner face** instead: a lot or a room as it was measured, whatever the wall is thick. The program tells outside from inside by the way the walls go round. One wall alone does not say it, so by its outer face it goes to the left of the way it is drawn, and by its inner face to the right, and moves when a corner shows that it was the other way. Click a corner of a wall that was already there to go on along that face of it, or to end there: that wall is trimmed at the corner with the footing or the beam on the same ends, and stays on its side. A rectangle drawn like that is as large as it is typed, from face to face, and undo takes back the last wall without leaving the line.
- **A curved wall** takes three clicks: where it starts, where it ends and a point that it passes by. Instead of the third one, type how far its middle is from the straight line and press Enter; the pointer says to which side. Half a circle is the most that one wall bends. The next one starts where that one ends. To change it, pick it and drag the dot in its middle, or type another Bow in the panel. Whatever piece has two points and a number called `bow` is drawn like that.
- **Fill the wall** is for doors, windows and whatever stands on the foot of a wall. A click puts as many as fit, each as far from the next as from the ends, with half its width or more between them. It keeps clear of the corners, the walls that meet that one, its doors and windows, and its columns, and fills each stretch between them. With the pointer on the wall, type how many you want in each stretch, like `3`, and click or press Enter; they can then be closer. They are one step for undo.

- **By the walls** is for slabs and roofs. Click inside a building and the slab takes the outer face of its walls, also in an L or a U, through doors and windows; a roof starts at the top of the walls. Click a courtyard after that and it is left open, up to its walls; a pitched roof opens too, with its eaves over the courtyard, and a curved one, which cannot, says so. The walls have to close and be higher than 1.80 m. What it writes is a plain outline, to change as any other.
- **A roof of one side**, like Slope roof, asks for one more click once its outline is closed, drawn by any of these ways: the side where the water runs off. An arrow shows it, and the roof is seen falling to the side nearest the pointer. It starts there at the top of the walls inside its outline, or at 2.60 m when they do not close.
- **A brace** (Y in Structure), like Cross brace, takes the two feet of its bay, one click at the face of each column. It goes up to the top of the lower of the two, or to 2.60 m where nothing stands.

### Sizes and materials

The panel at the right says what is picked, or what the tool in hand is about to draw, in words and with units: a wall is "Length 9.00 m", "Thickness 13 cm" and "Height 2.70 m". It is in groups with a title: the sizes, what it is made of, where it is, what is on it and the sheets where it is drawn. The program knows what each number measures by what the piece does with it, so the pieces that you or an agent wrote say metres, degrees or a percentage too, in whatever language their names are.

- **Click a number and type another.** The piece changes while you type, and beside it is what was understood, like "= 15 cm". Tab goes to the next size and Enter ends: the next key is a tool again. A size of 0 or under with which the piece cannot be made, like a wall 0 high, is not kept, and the bar says so; one that only leaves it without one of its parts is kept, and the bar says it, except of what is only seen with See it part by part, like the bricks under a plaster. One without a unit takes the one that was shown: `3` over "2.70 m" is three metres, and `15` over "13 cm" is fifteen centimetres. Where that would be far from what it was, it is read in millimetres, centimetres or metres, whichever stays nearer: `150` over "13 cm" is 15 cm, `2850` over "2.70 m" is 2.85 m, and `1.2` over "90 cm" is 1.20 m. With its unit, as in `150 mm` or `1.5 m`, there is nothing to guess. In Spanish a size that takes one of a few words, like the rails of a stair, shows it as "ambas" or "ninguna"; it can be typed in either language and the file keeps "both" or "none".
- A list of numbers, like the gaps of a grid of axes, is one text: `3x6, 4.5` is three of 6 m and one of 4.5 m. Commas, semicolons or spaces go between them, a unit after them all is for all of them, like `3x60, 45 cm`. Without one they are all in the unit that the list shows, so `0.9, 3x6` is in metres, and whole numbers from 200 on are millimetres. The gaps of a grid are above zero.
- The first sizes are in sight and "more sizes" opens the rest under them. A click on Yes makes it No, and the materials and the floor open a list, which the wheel rolls.
- **Locked** (Ctrl+L) is for a piece you decided. The commands and the tools that an agent uses refuse to change it and say why, and so does the window, until Ctrl+L or No unlocks it. It is `locked: true` on the line of the piece, it goes for all that is picked at once, and a copy comes without it. Undo works as always. A piece of an included file is locked in that file, and locking one that a `for` places gives it a line of its own, as any change to it does.
- **What it is made of** has the materials, to change them, and **See it part by part** (X), for a piece that has parts: it is drawn with each board, brick or bar, and the pointer says which one is under it. The same button goes back to the whole piece.
- **Where it is** has the floor and the lock.
- **What is on it** are the doors, windows and whatever else stands on the piece: click one to pick it.
- **How much of each** (Q), under the materials, is what the pieces picked take, or the whole project when nothing is. When they do not all fit, the wheel rolls them. Copy leaves it ready to paste in a spreadsheet, and Parts opens the list of cuts, of that piece or of the whole project. When the file has prices, the last line is what it costs: `hemaform help materials`.
- **Sheets where it is drawn** opens the one that is clicked. With nothing picked, the panel says how large the project is, its materials and the values of the file.
- **Values of the file**, with nothing picked, are at the end, for whoever writes it, and open with a click. They are the `let` written outside the pieces, in the file and in the ones it includes, with their names. Type another number or text over one, and with Enter, Tab or a click elsewhere everything that takes it changes at once, in one step for Undo, as `hemaform set FILE NAME=VALUE` does. Escape leaves it as it was. A 0 or under with which a piece can no longer be made, like the height of a wall, is not kept, and the bar says so; one that leaves a piece without one of its parts, like a column with its steel and no concrete, is kept, and the bar says it. One that is worked out, like `back = long + 2m`, has its formula under it and is only to read: change the ones it is made of, or the formula in the file. So are a name with two `let`, and in a browser the ones of an included file, with that file under them.
- At its foot are Delete and, for a drawing on a sheet, its size.

Ctrl+I, or Sizes in Panels, folds the panel, and the drawing takes its place. Then, and in a window too narrow for it, the sizes of what is picked float over the drawing.

### A panel or a drawing in its own window

The small square with an arrow, at the top of the tree, at the top of the sizes and at the end of the tabs of each drawing, takes that part out to a window of its own, and the rest takes its place. Settings has the two panels too. The library goes with the tree, because they are two tabs of one panel, and in a wide window it has more pieces in a row.

- It is the same project: a piece picked in one window is picked in the others, and a size typed there changes the drawing at once. The keys work from any of them.
- The same square puts it back, and so does closing its window, or Ctrl+B for the tree and Ctrl+I for the sizes.
- A plan, the 3D, an elevation, a section or a sheet works the same out there: it is moved, picked, drawn on and changed in its own window, with its tabs and the two buttons of its corner. The tools and the sizes stay where they are. One drawing always stays beside the tools.
- The five small pictures count every drawing, also those out: with four and two of them out, two share the first window. Land has its own drawings, and the windows that are out show them while it is open.
- To place a piece of the library, click it and then click where it goes: it cannot be dragged from one window to another.
- For the rules of a desktop that tiles its windows, like niri, sway or Hyprland, they are called `Hemaform Project`, `Hemaform Sizes` and, for a drawing, what it shows, like `Hemaform 3D`. On Wayland their app ids are `hemaform-project`, `hemaform-sizes` and `hemaform-view`.

The next time the program starts, everything is in one window again. In a browser there is one page, so all of it stays there.

### Larger or smaller

Ctrl and + makes the interface larger, Ctrl and - smaller, and Ctrl and 0 leaves it at 100 %. They are in Settings too, and work while something is being written. It goes from 80 % to 175 % in steps, and text, icons, panels and drawings change together, also in the windows taken out. It adds to the scale that the screen already has.

- The interface needs 720 x 480 to have room for its panels, so in a small window it does not grow past what fits. If the window is made smaller later, the interface shrinks until there is room again.
- The size is kept for the next time, in `~/.local/share/hemaform/taste` on this computer and in the browser itself for a page. What cannot be read there is left out.
- A picture made with `--picture` is always at 100 %.

### Dark or light

Dark, in Settings, or `*`, makes the panels, the plan, the elevations and the section dark with light lines, and again light. It is kept as the size is, and the windows taken out change too.

- The 3D stays as it is, because its light is that of the day, and so do the sheets, which are the white paper that is printed.
- Land keeps its paper, and so does a plan while it shows hours of sun: their colours are read against a legend.
- A picture is light whatever this computer keeps. `hemaform view FILE --picture OUT.png --keys '*1'` is the plan in dark.

### In Spanish or in English

A project that says its `language` ([sheets](sheets.md)) is shown in it. Any other is shown as the computer speaks: in Spanish when `LC_ALL`, `LC_MESSAGES` or `LANG` starts with `es`, or when the browser is in Spanish, and in English if not. `LANG=en hemaform view FILE` opens it in English that once, and a picture made with `--picture` follows the same rule.

- The names of kinds, sizes, materials and parts change too, and a piece of the library is found by either name, with its accents or without them. The file stays as it is: nothing in it is translated.
- What the file calls a piece is shown as it is written. So is a kind, a size or a material whose name is not one of those of the ready pieces.
- Three things stay in English: the warnings, the faults of the code and why a file could not be read or what of it did not come in, which are those of `hemaform check` and an agent reads too; what is told to the agent; and the window that follows a video, with its film.
- `Hemaform Project` and `Hemaform Sizes`, the titles of the windows that are taken out, do not change, so the rules of the desktop still find them.

### Windows and what each shows

The five small pictures over the drawing choose the windows: one, two side by side, two one over the other, a big one and two, or four. Drag the border between them to give one more room. Land keeps windows of its own, a plan and a 3D to begin with, and coming back to the project finds those that were there.

What each window shows is chosen in it, whatever the others show. The first two buttons in its corner say what it is (a plan, the 3D, an elevation, a section or a sheet) and which: the floor of a plan, the side of an elevation, the sheet, or whether the 3D is whole or cut at the floor. So two floors, the 3D and a sheet can be in sight at once. Each window keeps its own floor, its own camera and its own tabs: + adds one, x closes it. The window in hand has a red line on its tab. It is the last one clicked, and what is drawn on a plan goes to the floor of that plan. A tool that only passes over another plan shows there how it would be, and nothing changes until the click.

- A click on a view in the tree goes to the window that already has it. When none does, it opens where there is one like it: a floor in a window with a plan, a side in the one that has the 3D.
- 1 leaves the plan alone and 3 the 3D; 2 brings all the windows back.
- Front (5) is the elevation, and again the right, the back and the left.
- Section (6) shows the building cut through its middle, with the line of the cut in red on the plan, and looks to the left of the line, as a `section` on paper does: what is cut is heavy and has the colour of its material. Drag the line to move the cut, its ends to turn it, and click its middle to look the other way. Press 6 again to draw another line with two clicks; Esc keeps the one there was. Two windows with a section have a line each.
- **Cut anywhere** (Shift+X) opens the 3D through the middle, across the side you look at. Drag the red arrows to move the cut, and the white dots at its ends to turn it, 5° at a time; a click on the arrows keeps the other side. It is a red line on the plan too, and is moved there the same way. Shift+X again cuts at any height, and once more leaves the 3D whole; the second button of the window has the same. What is cut away is not picked either. It goes together with the cut at the plan (K), each 3D has its own, and it is not kept in the file. The flat ground around the building and the clouds of points stay whole; land that was measured is cut like the rest.
- The second button of a 3D says too how it is seen. **Perspective** is how an eye sees. **Walls upright** is perspective in which a wall does not lean, as photographs of buildings are taken: from high up, more than 40° down, they lean a little again. **Parallel** (Shift+P) draws what is the same size as large far away as near, without a vanishing point. **Axonometric** is parallel too, from a corner and with the three directions equally short: again, it goes to the next corner. All three can be drawn on, measured and cut at the plan. Walking keeps the walls upright, if they were, and is never parallel.
- **Move views together** (Shift+L), in Settings, takes the others along when one is moved, brought closer or turned: a plan and the 3D over the same place, or two floors one beside the other. When it is turned on, the windows that show the same kind of drawing as the one in hand go to its place. Closer and farther stop where one of them can go no more. Fit (F) still fits each one. Sheets stay where they are.
- Sheets (7) puts a sheet alone, and Esc goes back. From the tree, or from the button of a window, the sheet stays beside the model. "Make sheets to present", under the sheets of the tree and in Ctrl+K, adds [the ones that show the project to a client](sheets.md), with a cover for a picture of the building: Export, "PNG, realistic by day", with the 3D open, makes that picture beside the project, and the cover takes it by itself. Export writes over nothing, so to change the picture delete the one before, `house-day.png` for `house.hema`, and make it again. In a large building it stops the window some seconds. Undo takes them all away. One window at a time shows sheets. A click on a drawing of the sheet opens that section or that floor.
- With a sheet in hand, "Project data" in the bar writes once, for every sheet, the project, the client, the place, who drew and checked it and the date, and keeps the revisions: its mark, its date, what changes and in which sheets. Save writes the [lines](sheets.md#the-data-of-the-project-and-its-revisions) in the file, as one step for undo. A box left empty adds nothing, and what follows a line, like a note after `//`, stays. "Revisions here" puts their table on that sheet, in a clear place when there is one. While a sheet is drawn the row at the bottom says so, and after a change it says that you still see the one before.

Pieces are picked and moved in these views too, with their height. The program tries the sizes, points and outlines of a piece to find which ones lift it, and changes those: `base` and `top` in one, `sill` in another. When none does, it writes `level`. Each size that moves an end up or down has a dot on that end, and a dot dragged close to a corner of another piece takes its exact place. The end of a wall takes along what meets it there; the corner of a slab or a roof moves alone.

### Axes

Axis (Shift+A) draws one axis with two clicks. Over the drawing it changes to **Axis grid**, which one click places by the point where its first two axes cross.

- An axis takes its name by itself: the next letter when it goes up the plan, the next number when it goes across, and the same sort as the axes beside it that run the same way. There is no I and no O, and AA comes after Z. One drawn between A and B is A'. Over an axis that is there, on any floor, it has the name of that one. Another name is written at the right, before the clicks or after. A copy gets a name of its own too.
- The grid has its gaps at the right, *Across* and *Up*, typed like `3x6, 4.5`, how much it turns, and the names it starts from: with `1` in *First across* and `A` in *First up*, the numbers go across. *Both ends* writes them at the two ends.
- What is drawn or moved holds on to the crossing of two axes first, then to the line of one, up to where the line ends. Walls go on from one crossing to the next, with or without a column there, and a wall that is dragged lies on an axis that runs its way. A corner of what is built counts too when it is nearer. An axis shows on the plan of its own floor and holds on all of them; Copy this floor up takes it to the next.
- **Columns at crossings**, over the drawing when a grid or some axes that cross are picked, puts a column where there is none, also counting those inside another piece, like the ones of a frame: the last one used, or the one the project has more of, with the sizes it would be drawn with. They are one step for undo.

### Walking through it

Shift+V, or Walk through it over the drawing, stands you in the 3D with your eyes 1.60 m above the floor. The same key, or Esc, brings back the view that was there. With the pointer over a plan you start at that place, on the floor of that plan. With the pointer on the land, or on a floor of a 3D that is cut, you start there. Otherwise you start outside, in front of the side that the 3D was looking at.

- **W A S D** or the arrows walk while they are held: W and S ahead and back, A and D to the sides. The left and right arrows turn. A tap is one step, of 0.30 m. With Shift it goes three times faster.
- **Drag** to look around, up too. The wheel goes ahead and back. A click still picks a piece, to read its sizes.
- Walls, glass, railings and furniture stop you, and you slide along them. A door lets you through, open or shut, and so does a piece of your own, such as a gate, that has a measure whose name starts with `door `. A way in is wide enough from 0.40 m, and high enough from 1.75 m.
- You go up and down stairs, ramps and steps of up to 0.25 m. You stop at an edge where the fall is more than 1 m. A piece that is hidden stops nobody. Where no land was measured the ground is flat, and only a stair or a ramp that goes more than 1 m down leads through it, to a basement: a piece with a measure whose name starts with `stair ` or `ramp `.
- On the plan of the floor where you are, a red dot says where you stand and which way you look. While you walk, 3 leaves the 3D alone, 2 brings the other windows back, and a dot (.) changes the style of the 3D. The letters of the tools do nothing. Taking a tool with a click, or another view, ends the walk.

In a picture, `--keys '@X,Y V'` stands at the point of the plan that is clicked, `w` is one step ahead and `d` one to the right: `hemaform view examples/house/house.hema --picture OUT.png --keys '@520,560 Vwww' --clean`. X and Y are pixels of that picture without `--clean`.

### What a drawing says by itself

A plan, an elevation and a section say what anyone asks first, without drawing it:

- A door or a window that stands open has the arc of its swing.
- Around a floor go the length of all that is built there and, on each side with openings, where they start and end. They measure to the outer faces. A side measured in the file over more than half of it has none of these, and a shorter dimension leaves them outside it. A floor with two sides measured in the file, with a piece of your own that writes sizes, or with a wall that does not run across or up the plan, has none.
- On a floor without a `room` and with up to 80 walls, a closed space says its area. One that goes all round another, or round a wall that stands free, says none.
- An elevation and a section have the height and the name of each floor at the right, and from one to the next at the left. Of two less than 60 cm apart, only the upper one.

They follow each change, the areas when it is let go, are in no file and on no sheet, and leave a drawing where the building is too small to read them. Dimensions and notes, in Visible, puts them away with the rest of what is written. A picture with `--clean` has none.

### Names, dimensions and marks

On a plan and in the 3D, what a drawing says is dragged off what it covers, and what it names stays where it is.

- **The name of a room** is dragged by its letters. Near the middle of the room it goes back to it. The room is moved with the walls round it: Shift and a drag draws a box over them all.
- **A label or a tag** is dragged by its text, and the point of its arrow stays. Dragged by its line, all of it moves.
- **A dimension** is dragged by its line, nearer to what it measures or farther from it. Its ends change what it measures. While it is drawn, point straight across or up from its first end and it goes straight, even beside a corner; point at a corner and it goes to that corner.
- **Dimensions and notes**, in Visible, hides the dimensions, labels, tags, axes and whatever else is drawn and not built, like the outline of a lot, in every window until it is chosen again. They leave the tree meanwhile, and the names of the rooms stay. It writes nothing in the file, the sheets keep them all, and drawing a new one brings them back.

Move, over the drawing, takes all of any of them somewhere else. What is dragged is written in the sizes `right` and `up` of the piece, or in `off` for a dimension. A piece of your own that writes a text and has sizes with those names is dragged the same way.

### Several pieces at once

Shift and a click adds a piece to what is picked, or takes it out. Shift and a drag draws a box over the drawing: to the right it takes what is whole inside, to the left everything that it touches. All like this, over the drawing, takes every piece of that kind on the same floor, and Ctrl+A the whole floor. In a specialty the box and Ctrl+A take only its own pieces. In the 3D the box works too, and Shift with the right button moves the view.

- **Drag** one of them and they all go; with Ctrl they stay and a copy goes. The doors and windows of a wall go with it, and a door or a window alone, or its copy, goes to the wall under the pointer. It opens to the same side until the pointer leaves the wall by the other face, and on the front an open door is taken by its gap too, where nothing but a wall shows through it.
- **Move** and **Copy** are exact: click the point to hold by, like a corner, and then where it goes, or type how far and press Enter. A length can carry its unit here and wherever one is typed while drawing or moving: `900mm`, `90cm`, `1.5m`. What is not a measure, like `2c`, places and moves nothing, with Enter or with a click: the line below says so, and it waits to be corrected with Backspace. In the panel the size stays as it was. Copy goes on giving one more with each click until Esc.
- **Duplicate** (Ctrl+D) needs no point: it leaves a copy beside what is picked, 100 mm away or a little more, and picks it. Press it again for the next one, or drag the copy where it goes. A door or a window goes along its wall to the next free place.
- **Repeat** leaves several at the same distance, in one of three ways. [The next part](#repeating-them) tells it.
- **Turn**, **Mirror** and **Align** open a small menu. The turns of 45°, a quarter and a half, and Mirror, go around the middle of what is picked.
- **Any angle** (Shift+T), in Turn: click the point to turn around, like a corner, or press Enter for the middle of what is picked.
  - Then type the degrees and press Enter: `30` is to the left, `-22.5` to the right.
  - Or click where to turn from, like the end of a wall, and then where that goes. It holds on to the ends and the middles of the other pieces, so a wall can be left looking exactly at a corner. Away from them it goes by whole degrees, and stops easily at every 15.
  - What is picked is seen turned before the last click. It works on a plan and in 3D, and the doors and windows of a wall go with it.
- **Ctrl+C** and **Ctrl+V** place a copy where the next click goes, on the floor of the plan that is clicked. A door or a window alone needs a wall there. **Delete** removes them all.
- **Ctrl+X** cuts: with Ctrl+V and a click the pieces themselves go there, to another floor too. Until then they stay in the file and are drawn faint where they were; Esc leaves them there. They keep their name and their line, the doors and windows of a wall go with it, and so does a dimension that measures only them. One that also measures something that stays does not move. A door alone goes to the wall that is clicked. Ctrl+V again places a copy. When what is picked cannot be cut, the bar says why and Ctrl+V has nothing to place.
- When they are all of one kind, the sizes at the right are for all of them: one that says "varies" is not the same in each, and writing there makes it the same.

Each of these is one step for undo. A piece that cannot be drawn exactly the way it was turned or mirrored is named under the drawing, to look at it. What an included file has is written in that file, but a link to another folder is left as it is. Tables on a sheet stay where they are.

### Grouping them

**Group** (Ctrl+G), over the drawing, makes one of all that is picked: a table and its chairs, a bathroom, the posts of a frame. From then on a click on any of them picks them all, and they are moved, copied, turned, repeated and deleted together. A box, Shift+click and Ctrl+A take the whole group too, and Align keeps it as it is beside other pieces.

- **One of them alone**: click it again once the group is picked. Then it moves alone, its sizes are at the right, and Shift+click on another of them brings the rest. In the tree a click picks one alone from the start.
- **Ungroup** (Ctrl+Shift+G) takes what is picked out of its group: the whole group, or that one piece.
- **To add a piece**, pick the group, Shift+click the piece and press Group again: the group keeps its name. Two groups picked together become a new one.
- What is hidden is not picked, in a group either: the line under the drawing says how many of its pieces are, and they stay as they are when the rest is moved or deleted.
- A copy of a whole group is another group. Pasted, a group of several floors starts with its lowest piece on the floor of the plan. A copy of one of its pieces is in none.

In the file it is `group: "1"` on the line of each piece, and a name like `"dining"` can be written there instead. It changes no amount and no drawing. A group is written in the file of each piece, and a locked piece has to be unlocked first. A kind of piece that has a size of its own called `group` keeps it for that, and stays out.

### Sizes on the piece itself

A piece that is picked shows its sizes on it, in the plan and in the 3D: the length, the height, the thickness or the width, each one with its line.

- **Click a figure** and type the new one, then press Enter. It is seen changed while you type. Tab goes to the next figure, Shift+Tab to the one before, and Esc leaves the size as it was. It reads what you type like the panel does.
- **Drag a red arrow** to make the piece taller, wider or thicker on that side. A door or a window is made wider like that in its wall.
- **Drag a white dot** to move an end or a corner.
- **Click a grey figure** to say how much room is left beside the piece. A wall shows how far it is from what faces it on each side, a door or a window how far it is from the ends of its wall or from the next opening, and a piece of furniture what is nearest on each side. Type the new distance and the piece moves; a wall takes with it what is joined to it, as when it is dragged.

The sizes are those that the kind of piece has and that change how far it reaches; when one is only a part of what is seen, like the stud of a wall with boards, the figure says its name. A locked piece, or one of a file in another folder, shows none.

### What is done most often

Beside a picked piece, in the window where it was picked, there is a small bar: move, duplicate, turn a quarter to the right, mirror left to right, and delete. Rest the pointer on one to read what it does. Move asks for two points, from where and to where. The bar keeps off the dots and the figures of the piece, and goes away while a tool is in hand or a size is being typed. The row at the top of the drawing has these and the rest. A locked piece has no bar, nor one of a file in another folder.

### Moving a wall

A wall dragged sideways, in the plan or in 3D, stays straight and what is joined to it gets longer or shorter. So does one moved by typing the length of a wall that meets it. With it goes what was drawn to it:

- The side of a slab, a roof or a room that lies along the wall, from its inner face to 1 m outside, so eaves and overhangs keep their size. It works on whatever is drawn by its outline, `edge`. A floor goes with the wall under it, and the boards or tiles laid between walls with those walls. A corner cut or rounded in less than 1 m keeps its shape.
- A step, a terrace or a canopy that only touches the wall from outside, whole, with what stands on it. When another wall, a railing, a beam or a column holds it past its middle, it gets longer or shorter instead.
- Furniture, kitchen and bathroom pieces that stand against it, on either side. A counter that ends on it gets longer. They are the ones that go to an IFC as furniture, sanitary or electric appliance.

What stands on the walls, slabs and roofs that get longer or shorter stays where it was, and so do the `columns` of `confined_wall`. A door or a window that would be left out is pushed in up to the corner, one that no longer fits stays out with a warning, and a column that would be left out goes away.

A side stays when the wall takes only part of it, when another wall or a railing is nearer to it, or when it would leave less than 50 mm of slab. So do the walls, beams and footings above and below, columns, pipes and conduits, the lot, and what is locked. A slab that counts places from its edge, like `over` of `ribbed_slab`, goes on counting them from the new one: look at them. Several pieces picked together move alone.

### Repeating them

Esc after placing a piece with one click, like a chair or a door, leaves that piece picked, ready to duplicate, repeat or change.

Pick a piece, or several, and press Repeat over the drawing. How many more, and how many in all with what was picked, is said there, and One more (+) and One fewer (-) change it. What will be placed is seen before the click, and what is typed is under the drawing. There is room for 200 at once.

- **In a row**: click where the next one goes, counted from the middle of what is picked. To be exact from a corner, click that corner first. In the 3D the first click is always that point. The rest follow at that same distance. Windows and doors picked without their wall go along it, as many as fit whole.
- **Around a point**: click the middle of the circle, like a table for its chairs. They share the whole turn. With Turn them too off, they all keep looking the same way.
- **Along a line**: click where the line starts, beside what is picked, then each corner, and the last one again to finish, or the first one to close it. They are spread over all of it, from end to end. With Turn them too they follow the line at its corners. Windows and doors without their wall take from the line only how far it goes along the wall.

Type how many go in all, an `x` and how far apart they are, and press Enter: `6x1200` is six, 1.20 m from one to the next. `6x` is only how many and `1200` only how far, which along a line places as many as fit. Around a point the second number is degrees, against the clock: `5x15`. Distances are read as in the rest of the window: under 50, or with a point, they are in metres.

They all stay picked, so Repeat again makes a row of rows. Each one is a line of its own in the file, and can be changed alone.

### A parallel one at a distance

**Offset** (Shift+D), an icon of the strip, leaves another piece like the one that is picked, parallel to it. With none picked, the first click picks it. Point to the side where it goes and click, or type the distance and press Enter.

- A wall, a beam, an axis and whatever else goes from one point to another: the distance is from line to line, along the middle of the wall. Its sizes go with it, and its doors, windows and lock do not.
- A slab, a roof and whatever else is drawn by its outline: every side goes that far out, or in when the pointer is inside. When it does not fit inside, nothing changes and the line below says so. It has to be drawn with `edge`, all at one height and without passing twice by a point, so pipes and slabs with a courtyard in their outline are left out.

It works in the plan and in the 3D, and holds on to the ends and lines of the other pieces. It goes on from the new one until Esc, so typing `1200` and Enter again leaves another 1.20 m farther. Each is one line in the file and one step for undo, and what was there does not change.

### Cutting, lengthening and splitting

Trim, Split and Cut a corner are icons of the strip, under Measure, and work in the plan and in 3D: the first two on walls, beams and whatever else goes from one point to another, and the last one on walls. Before each click the drawing shows how it comes out. They go on until Esc, and each click is one step for undo.

- **Trim or extend** (J): click the piece to reach, and then each wall or beam that has to get there, on the part that stays. The other end gets longer or shorter up to it, always along its own line. A wall or a beam is reached at its axis, so the corner closes as a drawn one does; the line of its axis counts beyond its ends too. A slab or a roof is reached at its edge, and a column at its centre.
- **Split** (Z): click where to cut. It holds on to the middle and to where other walls meet it. A number and Enter cut that far from the nearest end. The first part keeps the name, and what stands on the wall goes on standing on the part that is under it.
- **Cut a corner** (Shift+C): point near the corner of two walls, or at the end of one that would meet another if both went on. The drawing shows it cut at 60 cm from where their lines cross. A number changes that, like `900`, `0.9` or `90cm`, a click or Enter leaves it, and the size stays for the next corner while the window is open. Both walls get shorter, or longer where they do not touch, and a new one goes between them, as the one pointed at in everything but its name and what it counts from its start, like `columns`: it places its own. The footing or the beam on the same ends goes along, and where both walls have the same kind of it, so does the cut. A room made with a click follows the walls; a slab, a column and a room drawn by its corners stay as they are. When a third wall ends there or stands between the two, or the two are not on one floor, or one is too short, nothing changes and the line below says why.
- **Round a corner** (Shift+F) joins the two walls with a curve instead, tangent to both. The number is its radius, by the middle of the wall: it starts at 1 m, and stays for the next one. The curve is a `curved_wall` with the thickness, the height, the base and the main material of the wall pointed at, all of it one material, and comes into the project the first time that a corner is rounded. The rest is as when it is cut: the footing or the beam goes straight between the two walls, so draw it again where the curve leaves it. A wall whose top slopes, or with more on one side than on the other, is not rounded, nor any in a project with a `curved_wall` of its own that does not take the same sizes.

Doors, windows and the rest stay where they were, except what is on the very end that moves. When one would be cut in two or left without its wall nothing changes, and the line below names it. What the wall was joined to, like a slab or another wall, stays too, and so do rooms and notes: only a dimension from one end of the wall to the other goes with it. What the piece counts from its start, like the `columns` of `confined_wall` or the `sink` of `worktop`, is counted again from the new one, so it stays too. A list with none left, `columns: []`, is as if it were not written: the wall places its own. A piece that would not come out as the same one cut there, like a stair, a ramp or a worktop with its sink in two, is left as it is, and the line below says so.

### Making pieces alike

**Make alike** (Shift+E), the icon after Split, copies the sizes and the finish of one piece to others, in the plan and in 3D. With a piece picked, click each one that has to be like it; with none, click first the one to copy from. With several picked, click the one that they all have to be like. The drawing shows how each comes out before the click, each click is one step for undo, and Esc stops.

A piece of the same kind takes every size, color and material and every yes or no. What says where it is stays its own: its points, its wall and its level, and the sizes called `way`, `turn`, `base`, `top`, `bottom`, `low`, `climb`, `rise`, `left`, `hand`, `right`, `up`, `x`, `y` and `z`. So do its names, its other words and its lists, and the `people` of a room. A piece of another kind takes only the finish that both have by the same name, like the `finish` of a wall and of a slab. A piece from another file does not change, and the line below says so. Neither does a locked one, and when it is one of several picked, none of them changes until it is unlocked or left out.

### Painting

**Paint** (Shift+B) is over the drawing, beside Move and Copy, and in Ctrl+K. It opens the materials of the project, the most used first, and the ones that do not fit in More, at the end of the row. Pick one and click each face that has to be of it, of any kind of piece, in the plan and in 3D. The face is seen changed before the click, each click is one step for undo, Shift and drag a box paints many at once, and Esc stops. If the material leaves the project meanwhile, nothing is painted until you pick another.

- In a piece with several materials, like a wall with one inside and another outside, only the one of that face changes. Where the face does not tell, and in a box, it is the one that covers the most.
- With pieces already picked, choosing the material paints them all at once, in one step.
- It writes a size of the piece that is a material, like `finish: oak`. A piece without one has its material fixed in its text, and the line below says so. A locked piece, or one from another file, stays as it is.

### Stretching a side of the building

**Stretch a side** (Shift+M) is under Make alike, and makes a whole building wider or narrower at once, on a plan. Box the side that has to move, with a click on each corner or a drag, reaching well past the building. Then click a point to hold by, like a corner of that side, and click where it goes, or point that way, type how far and press Enter. The drawing shows how it comes out before that last click, Esc leaves all as it was, and it is one step for undo. It goes only across or only up the plan, whichever is more.

What is in the box moves, and what crosses its edge gets longer or shorter: walls, beams, slabs, roofs, rooms, pipes, dimensions, the gaps of an `axis_grid`, and what the drawings of the sheets take in. Doors, windows, columns, furniture and stairs keep their size, and move when their middle is in the box. A box that ends inside a wall takes the whole wall when its middle is in. It goes through all the floors; This floor, over the drawing, does only the one in sight. The land and tables stay.

What a piece counts from its start is counted again, as in cutting. Some do not follow all by themselves: one that says where it is or how long it is with a number, like `x: 500` or `long: 8000`, and a slab with a list of numbers, like the `over` of `ribbed_slab`; a drawing with its place written inside its piece; and a door with a point of its own. What comes from a link to another folder stays. The line below says how many, so look at them. Pieces up to 2.5 m long are taken as furniture and not named. Draw the edge of the box clear of a stair: its opening stretches and the stair does not. Nothing changes, and the line says why, when the box takes only part of the length of a wall that has to move, when a piece would be shorter than 5 cm, or when a door would not fit in its wall. Loads and slopes are other ones in a wider building, so look at the check again.

### Sheets

With a sheet in sight, over the drawing are Add a drawing, New sheet, Copy it, Delete it and Number them all. A new sheet goes after the last one, with the next number, and takes the paper, the scale and the strip of titles of the one in sight, without its title. A copy takes its drawings and its tables too. What is deleted takes its drawings with it, and the marks that other sheets had of its sections. Number them all counts each series from 1 in the order of the file: `A-01`, `A-02`, then `S-01`. The last two digits are the number, so `A-101` and `A-201` are two series, and a name without a number stays.

A click where the paper is bare picks the sheet, and its name, title, project, date, size and scale are at the right. When its name changes, also by Number them all, its drawings and the revisions that name it follow it, and two sheets cannot have the same one. Its paper, from A4 to A0, and its scale can also be chosen over the drawing. Delete takes it away, and Esc lets it go. A sheet that comes from a link to another folder is changed in its own file, but a new one can be made like it in the file that is open. A sheet whose piece also builds something, or makes other sheets, is taken away in the code, and a name written inside a piece is changed there.

Add a drawing lists what the project can show: the plan of each floor, the roof, the sections, the four sides, the details of a wall, the overview and the tables. Beside each one is the sheet that already has it. The drawings share the sheet with it, or it goes beside them where there is room, with a smaller scale if it does not fit, and a section leaves its mark on the plans. When the sheet is full it stays over the others, and the line below says so. The pieces that it needs go in the file if they were not there.

A click on the title under a drawing, or anywhere on a table, picks it, and dragging it from there moves it. It holds on to the edges of the others, to line up with them. The others stay where they were, so moving one writes the place of all the ones that had none. Over the sheet are the Scale of the drawing, Take it off, and Share the sheet evenly, which forgets the places of the drawings and spreads them as at the start: the tables stay. A drawing with a lock stays where it is, unless another is added and there is no room beside it, and one that takes its place inside its piece is moved in the code.

Measure (H) says how far apart two points are, and how much of that is across and how much is up. On the plan it holds on to the corners and faces of the walls that are drawn, and to their axes, as a dimension does; in the 3D, a front or a section, to the corners and edges of the piece under the pointer. It writes nothing in the file: a dimension does.

Over the drawing it offers two more, that write nothing either. They hold on to the same points, in any view.

- **Angle** (Shift+H) takes a point on one side, the corner and a point on the other side, and reads from 0 to 180 degrees. In a front it gives the slope of a roof.
- **Area** goes round an outline, corner by corner, and ends on the first one or with Enter. It says its m² and how long it is around, and in the 3D it is the area along the slope; a plan, a front or a section measure it flat, as they draw it. When its corners are more than 1 cm off one plane the line below says by how much: one of them is likely on something behind. An outline that crosses itself has no area. In the 3D, one click on a face gives the area of that face without its holes.

Backspace takes the last point back, a click after the end starts again, and Esc stops.

### Push and pull a face

Push and pull (Shift+U) moves one face of a piece in the 3D. The face under the pointer lights up, and the line under the drawing says what it would change, in the words of the panel: "Height 2.70 m: drag it, or click and type how far".

- **Drag** the face, or click it and click again where it goes, or click it, type how far and press Enter. `250` is 25 cm out and `-250` is 25 cm in; `1.2`, `1.2m` and `20cm` work too, and under 50 without a unit it is metres, as when drawing.
- It goes in round steps, and holds on to a face of another piece that is level with it and to the corner under the pointer, so two walls end at the same height.
- **The side of a wall** takes the wall along, with what meets it, and with Ctrl it changes the thickness. Its end changes the length, and its top the height of that wall alone. The doors stay where they are.
- **The side of a slab, a roof or a room** moves between the two beside it. The sides, the top and the sill of a hole are those of its door or its window.
- It stops while the piece is still 1 cm thick there, and before a door is left out of its wall, and the line says so. A face that would change a locked piece says it at once and is not taken.
- A change from outside of the code, or of the piece that is pushed or of what holds it, or a size typed in the panel, lets go of the face and leaves the tool on.
- A second click in the same place repeats the last distance, for one face after another.
- The right button turns the view meanwhile. Esc puts the face back, and once more leaves. Each face is one step for undo.

The program moves each size, point and outline of the piece by a millimetre to find which one moves that face and leaves the most of the others still, so it works with the pieces that you or an agent wrote, whatever their names are. When nothing does, as in a piece without sizes or in the branches of a tree, it says so and changes nothing. A piece of an included file is written in that file. When that file is a link to another folder it stays, and the line says which.

In a picture a capital letter is that key with Shift: `--keys '3U@700,400--250'` clicks a face and types 250, where the two dashes only keep the number apart from the place.

## What it writes in the file

Opening a project, looking at it and closing it writes nothing. When you change something, only that is written, and the rest of the file stays letter by letter: comments, empty lines, `let`, `for` and the order of the pieces.

- A piece that changes keeps its line, and in it only the number that changed is another. One that you delete takes its line with it, with the comment at the end of that line.
- A new piece goes after the last one of its kind, or at the end.
- A piece without a name gets one the first time it changes, or when something is put on it.
- A size written with a `let`, like `(length, 0)`, becomes a plain number when you change it, and a line says so: "wall@south no longer follows length". The `let` stays for the others. To change them all, change the `let` itself in the values of the file: only its line is written, in the file where it is.
- When someone else writes the project's file just before a new value is saved, both changes go in it. Where they wrote in the same place, what they wrote stays, and a line says so. It is the same in an included file.
- A piece of an included file moves, turns, changes, is copied and is deleted like any other, and is written in its own file, in one step for undo. A copy goes in the file that is open. Only what is locked, or in a file that is a link to another folder, stays as it is, since other projects may use it, and the line below says which file. In a browser no included file can be written, so all of them stay. Undo takes back only your change, and leaves what someone else has written in that file since; when both are in the same line that step stays as it is, and the line below says so.
- When you change one piece that a `for` places, it leaves the `for` and gets a line of its own: `for i in 0..9 { if i != 5 { paver(...) } }` and, below it, that paver. The line below the drawing says so.
- When you change more than half of them, or what an `if` places or a `let` holds, like `let base = post((0, 0))`, or when a `for` holds another `for` or counts over a named list, **Not saved yet** opens at the bottom and says which line and how many pieces it has. **Save it** takes that `for` apart, with one line for each piece. Until you answer nothing is saved, not even what you change after that. **Go back to the file** leaves the building as the file has it, without all that was not saved, and a line says if Undo or Redo brings it back. In an included file it is done at once and the line below the drawing says so; Undo brings the `for` back.
- When a change cannot be written that way at all, the same card says that saving leaves one line for each piece, without the `let`, the `for` and the comments beside them. It is rare, like a `for` that counts with a `let` written below it.
- Closing the window without an answer saves the change, and the file as it was before stays in the menu as "Open earlier", `for` included. When the file cannot be read or written at that moment, what you had is kept there instead. A browser cannot keep it, so the page asks before it closes.
- Undo in the window brings back the file as it was, with its `for` and its `let`. So does Reject all, with what you drew in the meantime added to it.
- When something on the drawing is a piece that nothing in the file says how to build, because its text was deleted there, nothing is saved: the file would not open again. The top bar says which piece, and on closing what you had is kept as "Open earlier".
- What you write in the code goes to the same line of the file, also while it cannot be read yet, and what is placed around it stays where it was.

## Style of the 3D

Each 3D window has its own style, and the button at its corner with the name of the style opens a gallery with a small picture of each. Click one after another: the gallery stays until you click outside it. In a small window they are rows with their names. Two 3D windows side by side can each have their own.

- **Work** is where it starts, to model in: soft colours of each material, thin lines, a shadow where things touch and a plain ground, with height lines where the land slopes.
- **Realistic** is for looking at the building, as below. A dot (.) goes from any style to Work, and from Work to Realistic.
- **White model** is all white, like one of card: only shape, light and shadow.
- **Lines** has no colour and no shadow, and what is cut is black.
- **Presentation** is pale and warm, on the paper of a sheet, to show it.
- **Dark** has light lines on a dark ground.

What is picked, dimensions and warnings are drawn the same in all of them. What is seen, like the roofs, a cut or a specialty, is chosen apart and stays when the style changes. The sun of a day and an hour is offered where there are shadows, and night and weather in Realistic, the only one that has them; `Ctrl+K` finds all of them from any style. Land, Loads, hours of sun, a clash and changes to approve have colours of their own, so they keep the drawing with lines, and an empty project has its grid.

A plan, a section and an elevation have two: **Colour**, where they start, with the materials, and **Technical**, black on white: what is cut is solid, the rest is lines, and there is no grid. It is only how the window draws them: sheets and what is exported stay as they are.

Realistic is lit like a day outside: the sun with its shadows, the light that comes from every part of the sky, and materials that look like what they are. Corners, eaves and rooms get darker as they do in a building, and the cut at the plan (K) lets the day into the rooms. With it on, an elevation draws the shadows of eaves, canopies and recesses too, with the light over the left shoulder at 45 degrees as on a sheet, so a shadow is as high as the eave is deep. Nothing is shaded under the ground.

- With a `place` in the file the light follows the hour of Sun (4), and evening light is low and warm.
- The look comes from the name of the material: see `guide/materials.md`.
- The ground goes on to the horizon in the colour of the land, from its edge, or as plain lawn where the project has no land or it is hidden: a piece is land when the last word of its kind is `land`. That ground and the hills far away are only a background, as the sky is: they are not the land of the project.
- The height lines of the land and the notes are not drawn in it. The others have them, but for what the plan draws level, at any height, like the circuits, the arc of a door, the ring of a tree or a dimension along a floor: that stays in the plan, and a click in the 3D goes through to what is under it.
- With a cut in the 3D (Shift X) the ground is plain, in the colour of the land, and what is under it is not seen.
- It is for Coordination and Architecture, where land shows its own colour under this light. The other places show Work in its place, and these do while they show what exists being drawn, and the drawing with lines in Loads, hours of sun, a clash or changes to approve.
- A comma (,) goes from the clear sky to some clouds, overcast, rain, fog and snow, and back. Under an overcast sky there are no shadows; rain wets what has no roof over it and snow lies there. It is only for looking: nothing in the file, the loads or the hours of sun changes, and the drops and the flakes stand still. The menu of the style has each by its name. In a picture, `--keys 3,,,` is the 3D in the rain.
- A semicolon (;), or Night in the menu of the style, is the 3D at night with its lamps on, and again the day. A piece shines when its name or its material ends in `lamp`, by its `watts`, as in [the realistic picture](real.md), and its light stops at walls and floors, so it leaves a building by the windows. It leaves a lamp from just under it, so one that stands on something else, like a table, belongs in the piece of what holds it, or it stays dark. The 40 lamps nearest to the eye are lit, and with the plan cut those of that floor go first. After the sun sets at the hour of Sun (4) they are on by themselves. It goes with any weather and with the cut at the plan: in a picture, `--keys '3;'` is the 3D at night and `--keys '3;k'` shows the rooms lit from above.
- The plan, the front, the section and the sheets are always drawn with lines.
- After a change the light of the sky is counted again over a few frames, so it settles just after the piece does. Pictures wait for it.
- `hemaform view FILE --pace 1600 1000` turns once around the building and says how long a frame takes on this computer. Under 16 ms it moves without a jump.

## A picture without the window

`--clean` at the end leaves the building alone in the picture, without bars, buttons, hints or the grid of the ground, and as large as it fits. In 3D it has no writing either: names of rooms, labels and marks stay in the plan and the section, and in daylight the land has no height lines. These are the views of `examples/shed/shed.hema`; where six numbers follow `from`, they are places in that shed, so each building needs its own:

```sh
hemaform view examples/shed/shed.hema --picture outside.png 1600 1000 --keys 3 --clean
hemaform view examples/shed/shed.hema --picture back.png 1600 1000 --keys 3 --view "from 235 30" --clean
hemaform view examples/shed/shed.hema --picture street.png 1600 1000 --keys 3 --view "from 6 3 1 18 60 2" --clean
hemaform view examples/shed/shed.hema --picture inside.png 1600 1000 --keys 3 --view "from 9 3 1.4 5 20 5" --clean
hemaform view examples/shed/shed.hema --picture front.png 1600 1000 --keys 5 --clean
hemaform view examples/shed/shed.hema --picture section.png 1600 1000 --keys 6 --clean
hemaform view examples/shed/shed.hema --picture plan.png 1600 1000 --keys 1 --clean
```

- `--real` or `--night` at the end follows the light as it goes, for a realistic picture: see [real](real.md).
- A big building without a graphics card takes its time: one of 1500 pieces, about 20 seconds for a plan or a section and 50 for 3D, with 4 cores. Give the command two minutes, and ask for several pictures one after another, not at once.
- The name of a view kept in the project goes to it: `--view "The street"`. If two views have the same name it goes to the first; the tree then shows each with what follows its `@`, which `--view` also takes. It is a piece that builds nothing, `viewpoint(eye: (4m, -8m, 1.6m), at: (4m, 0, 1.5m), name: "The street")`: `eye` is who looks `at` what they look at, and `angle`, which can be left out, how tall they see in degrees, with 0 for a parallel view. One kept while walking has the eye and the angle of who walks. Walls upright is of the window and not of the view. It is in `drawings.hema` of the [ready pieces](pieces.md), and the window brings it when it keeps the first one.
- `from TURN TILT` turns the 3D view and keeps the whole building in it: `270 30` is the back seen from above, and `235 30` one of its corners. On Land the view is closer, and leaves out the edges of the land unless the line ends with `--clean`.
- `from X Y Z DISTANCE TURN TILT` places the camera of the 3D view. X, Y and Z are the point it looks at, in metres. DISTANCE is how far from that point it stands. TURN is where it looks: 0 along x, 90 along y, 180 against x, 270 against y. TILT is how many degrees it looks down, from 2 to 88: it cannot look up.
- The camera stands at X - DISTANCE cos TURN, Y - DISTANCE sin TURN, and at the height Z + DISTANCE sin TILT: about 1.6 above the floor is the eye of a person. From there a tall building leaves the bottom of the picture empty, and with Z at half its height it fills it, seen from higher up.
- Inside a room keep the camera between the walls. What is between it and the point hides the room, and a picture of one plain colour is a camera inside a wall, or outside and looking away.
- `--keys 5` is the front, `55` the right, `555` the back and `5555` the left.
- `--keys 6` cuts through the middle of everything along x, the land included, so a building in a corner of its land needs a cut of its own. `6@X,Y@X,Y` clicks both ends of another cut on the plan at the left of the window, and it looks to the left of that line. Look first at the same command without `--clean`: the clicks are the pixels of that picture, of the same size.
- `--keys '1@X,Y'` is the plan of another floor: click its height in the list at the left, in the same way.
- `from` places only the 3D view. The others always show the whole building.
- `parallel` or `upright` in `--view` draws the 3D without a vanishing point, or in perspective with its walls upright, alone or with a `from`: `--view "parallel, from 225 35.26"` is the axonometric of one corner, and `--view "upright, from 6 3 1 18 60 2"` the street with no wall leaning.
- A file that opens on Land, like `examples/platform`, gives the 3D of the land with `--keys 3`, its sheets with `7` and the survey map with `1`.

## Problems and rooms

`!` and a number in the bar say that something is to be mended. That, the key `!`, or Problems in Panels, opens the list in the place of the tree. It says what `hemaform check` and `hemaform clashes` say, and is made again when you stop editing. Loads and sheets take longer, so they wait for you to press "Look at the loads too", which turns Loads on, and "Look at the sheets too", which draws them all once. Until then the count at the top says that they are apart: "Nothing to mend, loads and sheets apart".

A red `!` on the drawing marks each piece with a warning. Rest the pointer on it to read what is wrong. Click it and the same is said beside the piece, with the size that would mend it and "Mend it like this" when one size is enough. "Let it pass, or see all the problems" goes to it in the list. Esc, or a click elsewhere, closes it.

A warning that goes away by changing one size of its piece says it when you open it: "Height 88 cm → 1 m", with **Mend it like this** below, and a second way when there is one. They are the sizes that `hemaform check` says "would do", without those that would give the piece another warning, like a window that goes past the edge of its wall. A length carries what meets that end, as in the sizes. What it does to the pieces around is looked at right after. With two warnings or more, **See what can be mended at once** lists each piece with what would change, the nearest size for each, and only then offers to mend them all. Lengths are not in that list: they are mended one by one. Either way is one step of Undo. What is locked, or comes from a link to another folder, is counted and left as it is, and a warning with no size to answer it offers nothing.

- **In the same place** are the pieces that clash, each pair with how deep one goes into the other. Click it: the building turns to a veil, one piece is orange and the other blue, and a red box is the room that both take. Click one of the two under it to take it and mend it. The list is the same from every specialty, and both pieces show even where one of them is in grey or hidden. From Land, what is not of the land opens in Coordination.
- **Warnings** say what is wrong with a piece: click to go to it and read the whole text. So are the pipes that run inside the structure, what was left in the air over the opening of another piece and what counts twice. Falls, rooms without a way in and walls that stop short are there too, and need rooms to be looked at: see [walk](walk.md). In a building so big that looking takes long, they wait for you to press "Look for falls and ways in again" after a change.
- **Let it pass**, under the text of an open warning, takes it out of the count for good: write why it can pass and press Enter. Those that pass are at the end of the list with their reason, and **Warn of it again** brings one back. It is `passed` on the line of the piece, so it is saved, undone and approved like any change: see [the commands](commands.md). When a figure of the warning changes, it warns again. A locked piece, or one that comes from a link to another folder, is left as it is.
- A mistake in the text of a file comes first, in red. A line that does nothing where it is written is a warning of the project.

**Rooms** is the other tab: every room by floor, with its area, and the area of each floor and of all of them, those without a ceiling apart, as `hemaform rooms` tells them. Click one to see its outline, its height, what goes round it and its finishes; the 3D opens at that floor, to look inside, and is whole again when you close the list.

The arrows go from one line to the next, and Esc lets go of it. For a picture, `--keys '!3'` has the list open beside the 3D, and `--keys '!3@206,61'` the rooms.

## Approving what someone else did

While a project is open, Studio follows its file, and what an agent or another program writes there shows at once. It is also kept apart until you say yes: "5 to approve" appears in the bar, and that or `=` opens the list. What you draw yourself in the window is yours and does not wait. What you have in hand goes on when the file changes: a piece you drag, a wall half drawn, a size half typed. Only when what you hold is taken out of the file is it let go.

Undo takes back what was done to the project's own file, by you or by an agent, and reads it with what the included files say now. What an included file changed is no step of its own and stays, because that file is still as it was written: reject it to put it back. Sizes come back as plain numbers only when that moment was never written in the file, when it needs something that the included files no longer have, or when an agent has since changed a note or something else that moves no piece; that change of the agent stays. When something moved from the project to an included file, or back, the step before that would not open with the file of today: Undo stops there, says so and leaves everything as it is. While an included file cannot be read, what you draw is saved all the same, with the last sizes that could be read. The bar says "What you draw is not saved until that is mended" when the project itself cannot be read either, and once it is mended what you drew is still there and is saved.

An agent can still write in the file by itself. When what it changed had a lock, the bar says so, like "5 to approve, 1 locked", also the next time you open the project; the list names those pieces before anything else, and each one has "locked" on its line. The first time that a project is opened on a computer there is nothing to compare it with, so that starts then.

With the list open the building turns to a pale veil and only the difference has colour:

- **Green** is new.
- **Red** is gone. It is drawn where it was.
- **Orange** is changed, with its old place in pale red.
- **Pale orange** did not change in the text and came out different all the same, like a wall that lost its corner. It is listed as "Affected by them".

Click a line of the list, or a piece in any view, to go to it and read what it was and what it is, its warnings and what it takes; the arrows go from one to the next. "In the text" are the pieces, materials and settings that are written another way, and "What the project takes" the quantities that move. A plan shows only what is under its cut, and ground that was measured has no colour of its own: the list has them all.

- **Approve all** takes the project as it is now: what comes later is compared with this.
- **Reject this** puts one piece back as it was and leaves the rest. A door brings back the wall it stood on, and a new wall leaves with its doors. A piece of an included file, or one that came out of it, goes back with that whole file, and the button says which. One that changed because its `piece` is written another way goes back only with everything, and so does what something else needs as it is now.
- **Reject all** puts back everything that came from outside, and keeps what you drew. If you raised a wall whose length an included file had changed, the length goes back and the height stays.

What you draw or change while something waits is yours: it counts as approved, also when it is a piece that the agent had changed. The one exception is what cannot be there without what waits, like a door in a new wall, a piece of a new kind, or a wall that came out of an included file: it waits with it, and is in the list. So is the code, when you write in it while other lines of it wait.

When an included file is deleted or broken while the project is open, the list says why, and Reject all writes it back as it was approved. A mistake in the main file is only shown in the bar: the project stays as it was until the file is mended. A project that is already broken when it is opened shows only why in the bar: once the file is mended, what changed since you approved is waiting.

Nothing is lost either way. A rejection is copied before anything is written: when the copy cannot be kept, nothing changes and the line below says so. A file that is a link stays a link, and the file it leads to is written. Undo takes a rejection back, and the changes wait again; a file that was missing or was not even text stays as it was put back. After you approve a piece that went from one file to another, undoing further back than that asks before the piece goes away. A version is also kept in `~/.local/share/hemaform/versions`, twenty for each project: what there was before each approval, and all that an agent had brought before the first rejection. The menu with the name of the file has the last four as "Open earlier" and "Open rejected", and opening one shows it as changes to approve. Older ones stay in that folder, with the text of every file. An included file that was not even text is kept there as it came. What is approved is remembered there too, so what an agent did while the window was closed is waiting when it opens. The first time a project is opened, what it holds counts as approved. Undo stops at what the file had when it was first read; what was drawn before, over a file that could not be read, is kept as "Open earlier".

In a browser the answers last while the page is open, there are no earlier versions, and included files cannot be put back, since a page cannot write them.

`--against OLD.hema` at the end of `hemaform view FILE` opens the same list for any two files, and with `--picture` an agent can look at what it changed:

```sh
hemaform view house.hema --picture changes.png 1280 800 --keys 3 --against before.hema
```

With `--clean` after it the list is left out, and only the coloured building stays.
