# Export and import: phone, IFC, GLB, spreadsheets

## A page for the phone

`hemaform export FILE OUT.html` writes the whole project in one page that opens in the browser of a phone or a computer. It asks for nothing else: no program, no network, no other file. Its words are in Spanish or in English, as the browser is.

- *3D* is the building with everything it is made of. One finger turns it, two move it and bring it closer, a tap says what a piece is, how big it is and what it takes, and two taps go to that place. With a mouse, the right button moves it and the wheel brings it closer. When it stops moving, the shadows and the light of the sky are drawn little by little.
- The slider cuts the building at any height, and each `level` has a button that cuts it 1.1 m above, like a plan. It says its name, as in [Levels and rooms](levels.md), or its height when the file has no `level` lines. What is cut is dark. The ground is cut too, so a basement shows. *Ground* hides it.
- Under the levels there is a button for each specialty that the building has: architecture, structure, water and drains, and electricity. It hides its pieces or shows them again. What decides it is what a piece goes as in an IFC, by its `as` or by its name: beams, columns, slabs, trusses, footings and piles are structure; pipes, valves, tanks and what is in a bathroom, water and drains; conduits, outlets, switches, lamps and panels, electricity. Any other piece goes by what flows through it, but for furniture, and then by whether it says that it carries, as in [Loads](loads.md). Walls of concrete, of blocks with bars and of bricks between columns are structure too. The rest is architecture.
- *Sheets* are the pages of the file, as they are printed, at any zoom. A file without sheets shows the set that `hemaform sheets` would write.
- *Quantities* are the amounts of `hemaform check` and the sizes of `hemaform parts`. From there the CSV and the GLB are saved. It also names the pieces that could not be counted.

A building whose GLB would pass 40 MB is shown with its pieces closed, as `detailed` false draws them, so that a phone can hold it, and the GLB saved from it is that one. Its quantities are the same.

In 3D a material that is more than 55 % solid is shown as if it were all solid. It needs a browser of 2023 or later. An iPhone shows a file from the Files app without running it: open it from a link, or in a browser.

`hemaform export FILE OUT.glb` writes only the building in 3D, in metres, for other viewers and for augmented reality. It has one object for each piece, called as in the file, with what it takes, and stands on the zero with its middle there. Glass stays see-through; concrete is solid. Notes, drawings under the model and clouds go in neither of the two.

Sheets (7) shows the pages in the app as they will be printed, at any zoom. They follow the model as it changes. Pointing at something says what it is, a click goes to it in the model, in a section through the same place, and a piece that is picked says which sheets show it. S saves the PDF and D the DXF, the same files as `hemaform export`: beside the building in the window, as a download in the browser. A file without pages offers a first sheet. A page of the land comes from *Make its sheet* in Land.

The letters of a sheet on the screen are the outlines of Liberation Sans, under the SIL Open Font License in `app/sans.license`.

## For other programs

`hemaform export FILE OUT.ifc` writes the building as IFC4, the open format that Revit, ArchiCAD, BlenderBIM and the free viewers read. What goes in it is what is built, with its openings already cut and everything it is made of inside, in millimetres.

- Each piece is one element, called like `wall@north`, with its colours, its materials and, under *Hemaform amounts*, what it takes to build. It carries `Existing` when it was written with `existing: true`.
- The program knows no walls: a piece says what it is, with `as` after its brackets: `piece masonry(a: point, b: point) as "IfcWall" { ... }`. It changes only the IFC. The pieces of `pieces/` that need it have it.
- Without `as`, the last word of the name of the piece says it: `wall` and `partition`, `slab` and `floor`, `roof`, `ceiling`, `beam`, `girder`, `joist`, `rafter`, `purlin` and `lintel`, `truss`, `column` and `post`, `door`, `window`, `stair` and `stairs`, `railing`, `pile`, `footing` and `foundation`, `pipe`, `drain`, `vent`, `valve`, `tank` and `floor_drain`, `toilet`, `basin`, `sink`, `shower` and `bathtub`, `conduit`, `outlet`, `switch`, `lamp`, `meter`, `junction_box` and `breaker_panel`, and any of the names of below without its `Ifc`, like `ramp` or `chimney`. A `stud_wall` is a wall. Any other is an `IfcBuildingElementProxy`, which programs show just the same but do not count among their walls or doors: give it an `as`. So do with one that its last word takes for something else.
- What a piece can go as: `IfcActuator`, `IfcAirTerminal`, `IfcAirTerminalBox`, `IfcAirToAirHeatRecovery`, `IfcAlarm`, `IfcAudioVisualAppliance`, `IfcBeam`, `IfcBoiler`, `IfcBuildingElementPart`, `IfcBuildingElementProxy`, `IfcBurner`, `IfcCableCarrierFitting`, `IfcCableCarrierSegment`, `IfcCableFitting`, `IfcCableSegment`, `IfcChiller`, `IfcChimney`, `IfcCoil`, `IfcColumn`, `IfcCommunicationsAppliance`, `IfcCompressor`, `IfcCondenser`, `IfcController`, `IfcCooledBeam`, `IfcCoolingTower`, `IfcCovering`, `IfcCurtainWall`, `IfcDamper`, `IfcDiscreteAccessory`, `IfcDistributionChamberElement`, `IfcDoor`, `IfcDuctFitting`, `IfcDuctSegment`, `IfcDuctSilencer`, `IfcElectricAppliance`, `IfcElectricDistributionBoard`, `IfcElectricFlowStorageDevice`, `IfcElectricGenerator`, `IfcElectricMotor`, `IfcElectricTimeControl`, `IfcElementAssembly`, `IfcEngine`, `IfcEvaporativeCooler`, `IfcEvaporator`, `IfcFan`, `IfcFastener`, `IfcFilter`, `IfcFireSuppressionTerminal`, `IfcFlowInstrument`, `IfcFlowMeter`, `IfcFooting`, `IfcFurniture`, `IfcHeatExchanger`, `IfcHumidifier`, `IfcInterceptor`, `IfcJunctionBox`, `IfcLamp`, `IfcLightFixture`, `IfcMedicalDevice`, `IfcMember`, `IfcMotorConnection`, `IfcOutlet`, `IfcPile`, `IfcPipeFitting`, `IfcPipeSegment`, `IfcPlate`, `IfcProtectiveDevice`, `IfcProtectiveDeviceTrippingUnit`, `IfcPump`, `IfcRailing`, `IfcRamp`, `IfcRampFlight`, `IfcRoof`, `IfcSanitaryTerminal`, `IfcSensor`, `IfcShadingDevice`, `IfcSlab`, `IfcSolarDevice`, `IfcSpaceHeater`, `IfcStackTerminal`, `IfcStair`, `IfcStairFlight`, `IfcSwitchingDevice`, `IfcSystemFurnitureElement`, `IfcTank`, `IfcTransformer`, `IfcTransportElement`, `IfcTubeBundle`, `IfcUnitaryControlElement`, `IfcUnitaryEquipment`, `IfcValve`, `IfcVibrationIsolator`, `IfcWall`, `IfcWasteTerminal`, `IfcWindow`.
- There is a storey for each level, with its name, as [Levels and rooms](levels.md) says. A named one keeps its identity when its height changes. The ground goes in the site as a terrain. `place` gives the latitude, the longitude and the north.
- Each room is an `IfcSpace` in the storey its floor is at, with its name, its outline up to its ceiling, `GrossFloorArea`, `GrossPerimeter` and `Height`, and its finishes under *Hemaform*. One with no ceiling, like a patio, is only its outline, and external.
- An element keeps its identity from one export to the next while the name of the file and of the piece stay the same, so another program can tell what changed.

Notes, sheets, loads, clouds and drawings to draw over do not go, and neither does a piece that draws nothing, even if it counts something with `use`. The shapes are finished surfaces: other programs measure and place them, but do not stretch them as their own walls. A wall of loose bricks takes about 0.3 MB, so a large building drawn brick by brick makes a file of more than 100 MB.

## From other programs

`hemaform import FILE.ifc` says what is built in an IFC of Revit, ArchiCAD or any other program: how many walls, slabs, doors, and what will not be brought. A file that was cut short, by a copy or an export that did not finish, is refused. `hemaform import FILE.ifc NEW.hema` starts a project with it, in millimetres whatever the unit of the file, with its levels, materials, colours, place on Earth and north. It never writes over a file that is there.

Each element is one line of text, to read, move or change like any other:

- `wall(edge: [...], high: 2800, base: 0, finish: brick, name: "W-01", level: upper)` is what stands straight up from an outline: most walls, slabs and columns. Give it another height or another edge and it follows. An opening keeps the depth of the wall it came with, so a thicker wall needs a deeper one.
- `level upper = 2900 as "First floor"` is a storey, with a word made from its name. What stands in it says `level: upper`, so it goes up and down with that line. Two storeys at the same height come as one.
- `tilted_beam(corners: [...], thick: 3000, ...)` is an outline pushed in any other direction, thick being how far.
- `shaped_window(at: ..., parts: [...])` is everything else, as the solids it is made of, one `hull` each. It moves with `at`, but to change its shape write a piece of your own and take this one away.
- `opening_in_wall(...)` cuts what a door or a window opens in its wall. Move it together with the door.

What was called `wall@north` when Hemaform wrote the IFC comes back as `shaped_wall@north`, since Hemaform writes the faces of what is built: the name is kept and the sizes are not. A building drawn thousands of kilometres from its zero is brought near, and `import` says how far it was: its survey needs the same shift.

It brings what is built, not how: a wall of layers comes whole, in the material of its thickest layer. A window of several materials takes each from the colour or the style of its parts, and stays in a plain colour when the file does not say which is which: `import` counts those. Materials are measured in m³ until you say `by weight` or `by piece`. The slope of the flanges of a rolled section is left out. Rooms, grids, notes, terrain, reinforcement given only as data, and surfaces that do not close a solid stay out. Compare a volume or two with the program it came from before relying on it.
