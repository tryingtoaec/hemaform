The first version of Hemaform: a program that makes building projects out of text.

An agent or a person writes a `.hema` file. The plans, the 3D, the sheets, the quantities and the checks come out of it, and a window shows it all and draws by hand on the same file.

## Install

On Linux with an x86-64 processor. It was made and tried on Ubuntu 24.04. Older systems may not start it, and others were not tried.

```sh
sha256sum -c SHA256SUMS
tar xzf hemaform-0.1.0-linux-x86_64.tar.gz
./hemaform-0.1.0-linux-x86_64/hemaform install
```

It goes in your own folder, without an administrator. `hemaform uninstall` takes it out and leaves your projects. `hemaform help` lists the commands and the manual.

## What it does

- Draws plans, sections, elevations, 3D and sheets, in PDF and DXF, in English or in Spanish.
- Counts materials and cuts, and says what they cost by the prices you write.
- Finds clashes, falls, rooms nobody can enter, and some rules of the building code of Peru.
- Follows water, drains and electricity through the building.
- Takes a first look at what carries the building, with timber, steel, concrete and brick walls.
- Keeps apart what an agent changed until you approve it. Its commands do not change the pieces you lock.
- Hands over IFC, GLB, CSV and a page for the phone, and brings an IFC in.

## What it does not do

- **It does not replace an engineer.** The checks of loads, steel and earthquakes are a first look, to be done again and signed by one. Nothing here is enough to build with.
- Earthquakes are only looked at in regular buildings of confined masonry, by the norms of Peru. Buildings of columns and beams are not.
- Peru is the only country with rules, and they are some and not the whole code: no broken rule does not mean that a project complies.
- There are no rules of the United States: nothing here says that a project meets a code of there.
- It has no prices of its own, and no purchases or schedule.
- There is no version for Windows or macOS.

## Not tried yet

- Opening its IFC in Revit or ArchiCAD. It passes the checks of IfcOpenShell.
- Bringing in a DWG.
- Updating from one published version to the next: this is the first.

## Known problems

- Copying a floor of a large building takes a while: half a minute in `examples/corner-building`, on a machine without a graphics card.
- After it, some work is left by hand: what goes through several floors, like a stair or the pipes that come from below, is not copied, and some pieces of the new floor clash. It names what it did not copy; look at the warnings and at `hemaform clashes`.
