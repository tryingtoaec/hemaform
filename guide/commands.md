# The commands: check, set and what they answer

`hemaform` is one command with an action after it, and `hemaform help` lists them, with the topics of this guide. `new`, `check`, `set`, `compare`, `rooms`, `clashes`, `norms`, `parts`, `loads`, `flows`, `sun`, `sheets`, `export`, `import` and `land` need only the file: no window, no graphics card and no network. `view` and `scan` are programs of their own, `hemaform-view` and `hemaform-scan`, that go beside it.

`hemaform check FILE` reads a building and prints only what is wrong, how many pieces there are, what all of them take to build and how many clashes there are, if any. Without a name it also draws the sheets, and warns of what cannot be read on them, as `export` does. A mistake in the text of the file is said with its line, and nothing else is.

What comes from a `check` or from a norm also says which size of the piece ends it: `Now high is 880, and 1000 would do`. It tries each size alone, nearest first, in steps of 10 mm from 100 up and of 1 below, and those of a list that the warning gives, like `40, 50 or 75 mm`, and leaves out one that brings another warning of the same piece. It ends the warning and does not say that it suits the building: a stair with short treads offers another `climb` too, and that one is given by the floors; the pieces around it, like the wall of a window, are not looked at. When it says nothing, more than one size may have to change. It stops after some work, so in a building with many warnings or very large pieces only the first ones say it: ask for the others by name.

A line like `add`, `page` or `note` outside a piece draws nothing, and gives a warning too: it goes inside a `piece`, and that piece is placed by its name.

- `hemaform check FILE wall@north` prints one piece: its size, the lowest corner of the box it fills, what its notes say, what is wrong with it and what it takes to build. `hemaform check FILE wall` prints the same for every wall. The name alone is enough: `north` or `@north`.
- `hemaform set FILE wall@north high=2.6m thick=150` changes a piece by its name and leaves the rest of the text as it is. It does not change a `level` line: that one is written by hand. It writes in the file where the piece is, also when `FILE` only includes it. Then it says where the piece is now, what each size was and is, and which warnings are new, which are `still` there with other figures and which were `mended`.
  - Several names, or a kind, change together: `hemaform set FILE wall@north wall@south high=2.6m`, `hemaform set FILE window sill=1m`. A word that is a kind and a name too is the kind: `@wall` is the piece.
  - A value is written as in the file, between quotes when it has brackets: `'a=(4m, 0)'`, `'on=face(@north, 0, 2300, 0)'`. A size that is a text gets its quotes alone, `into=entrance`. `level` and `existing` are given in the same way.
  - A piece without a name gets one in the file, the one `check` calls it by. What is placed inside a `for`, an `if` or a `let` is changed by hand, and it says on which line.
  - When a value does not fit, nothing is written. It ends with 0 when the change is written, even if it brings warnings.
- `hemaform clashes FILE` prints which pieces are in the same place. `check` only says how many clashes there are.
- `hemaform rooms FILE` prints the levels and the rooms of each, with area and height: [Levels and rooms](levels.md).
- `hemaform parts FILE` prints the cut list and what to buy.
- `hemaform sheets FILE` writes a set of sheets in a file that has none: [Sheets](sheets.md).
- `hemaform flows FILE` follows the pipes and the circuits, as `hemaform help pipes` and `hemaform help wiring` say, and ends with 1 when something is wrong in them.
- `--json` at the end of any `check` writes the answer for a program: `count` of pieces, `warnings`, `takes`, how many `clashes` and what the `norms` say, when the file asks for one, for the whole building, `pieces` when a name is asked for, and `mistake` with its `line` and `text` when the file cannot be read as a building. Sizes are in millimetres.

It ends with 0 when nothing is wrong in what it prints, 1 when something is, and 2 when there is no such file or piece. Volumes and weights under ten have three decimals, to compare with a calculation by hand. `hemaform serve FILE` opens it in the browser and follows it: what an agent writes in the file appears in the drawing, and what a person draws is written to the file.

`hemaform view FILE` opens it in its own window instead, with no server or browser. `hemaform view FILE --picture OUT.png [WIDE TALL]` draws the same view to a picture without opening anything, so an agent can look at what it built. `--keys 3o` at the end presses those keys first: 3 for 3D, 5 for the front, 7 for the sheets, O for loads. `@420,300` among them clicks there, so `--keys 'p@300,400@700,380'` draws a profile. `hemaform view` alone, or `--home` before `--picture`, is the list of projects. `--clean` at the end leaves only the building in the picture: `hemaform help window` has the views to ask for.

With `HEMAFORM_AGENT` set to the command of an agent, both show a row to ask it for changes. `hemaform ask FILE TEXT` does the same from a script. `HEMAFORM_PAGES` is the folder of the page that `serve` opens. The agent reads this guide with `hemaform help`.

`hemaform help TOPIC` prints a page of this guide. `hemaform help WORD` prints how a function, a piece or a command is written, the first lines of the guide that speak of it and the topics with more: `hemaform help rod`, `hemaform help brick_wall`. It reads `guide.md` and the folders `guide` and `pieces` beside the program, or one folder up: take them along when the program moves.
