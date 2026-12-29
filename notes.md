Hemaform 0.1.1 lets you keep several projects open, edit dimensions directly on the drawing and return to recent sheets without drawing them again.

## Update from 0.1.0

Run `hemaform update`, then close and reopen Hemaform. `hemaform update back` restores your previous installation. Updating does not replace your projects or copies of examples you have already opened.

## What changed

- **Projects.** Ctrl+O opens Home, Ctrl+Tab switches projects and Ctrl+W closes the current one. Each project keeps its own view, selection and undo history. Close the last one to return to Home.
- **Examples.** Press E on Home to find ten examples. Open one to work on your own copy. You can open a project while previews are still loading.
- **Editing.** Click a dimension in plan or 3D and type a new value. Move, duplicate, turn, mirror or delete a piece from the toolbar beside it. The properties panel groups its sizes, materials and linked sheets.
- **Plans and 3D.** Pipes and wires start hidden so you can read the plan. Turn them on under Visible. Each 3D view has its own style gallery, with separate controls for sun and weather.
- **Finding things.** Browse the library by discipline. Click a warning on a piece to read it. For a short introduction, open Help → First steps.
- **Speed.** Zooming, selecting pieces, checking edits and opening sheets do less work. The first time you open a complex sheet still takes longer than switching back to it.

## New installation

Download `hemaform-0.1.1-linux-x86_64.tar.gz` and `SHA256SUMS` into the same folder. The package is for x86-64 Linux and is built on Ubuntu 24.04. Older systems may not run it.

```sh
sha256sum -c SHA256SUMS &&
tar xzf hemaform-0.1.1-linux-x86_64.tar.gz &&
./hemaform-0.1.1-linux-x86_64/hemaform install
```

It goes in your home folder without administrator access. `hemaform help` lists the commands and the manual. `hemaform uninstall` removes the program and leaves your projects.

## What it does not do

- **It does not replace an engineer.** The checks of loads, steel and earthquakes are a first look, to be done again and signed by one. Nothing here is enough to build with.
- Earthquakes are only looked at in regular buildings of confined masonry, by the norms of Peru. Buildings of columns and beams are not.
- Peru is the only country with rules, and they are some and not the whole code: no broken rule does not mean that a project complies.
- There are no rules of the United States: nothing here says that a project meets a code there.
- It has no prices of its own, and no purchases or schedule.
- There is no version for Windows or macOS.

## Not tried yet

- Opening its IFC in Revit or ArchiCAD. It passes the checks of IfcOpenShell.
- Bringing in a DWG.

## Known problems

- Copying a floor of a large building can take a while.
- After it, some work is left by hand: pipes that come from the floor below are not copied, and some pieces of the new floor clash. It names what it did not copy; look at the warnings and at `hemaform clashes`.
