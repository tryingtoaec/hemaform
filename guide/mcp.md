# An agent without a terminal: hemaform mcp

`hemaform mcp FOLDER` lets an agent that has no terminal build in the files of that folder. It speaks the Model Context Protocol over its input and output, so it is not run by hand: the program of the agent starts it. In Claude Code:

```sh
claude mcp add hemaform -- /path/to/hemaform mcp /path/to/project
```

Others, like Claude Desktop, take the same in a file:

```json
{ "mcpServers": { "hemaform": { "command": "/path/to/hemaform", "args": ["mcp", "/path/to/project"] } } }
```

The folder can be empty. Both paths go whole, from `/`, since nobody knows from which folder that program starts it. The agent gets six tools:

- `hemaform` runs an action and answers what the terminal would. What this guide writes as `hemaform check house.hema wall` is `["check", "house.hema", "wall"]`, and a value goes without the quotes that a shell needs: `["set", "house.hema", "wall@south", "b=(9m, 0)"]`. Each operation of `change` is one text of the list: `["change", "house.hema", "remove door@back", "set wall@south high=3m"]`. In a building of a thousand pieces or more each operation takes some seconds, so send ten or twenty at a time. With `["help", "start"]` it reads this guide, and `["pieces", "."]` puts in the folder the ready pieces to include.
- `read` gives the text of a file, or with `find` only the lines that hold a text, with their numbers: `piece ` shows what each piece takes. The file `.` lists what is in the folder.
- `write` writes a whole `.hema` file, and `edit` changes one place of it, or adds lines at its end when `old` is empty. Both answer what `check` finds afterwards. A piece with `locked: true` stays as it is: see `set` in [the commands](commands.md).
- `copy` copies a `.hema` file under another name, or, to a folder like `before/`, the file with every other that it includes. It does not change a file of another folder through a link, because other projects may use it: when only what the building includes is such a link, `before/house.hema` to `a/house.hema` copies the building alone. An older copy with a piece that was locked and is not the same any more is not written over: copy to a new name, like `before-2/`. Before a change, copy `house.hema` to `before/`; `["compare", "before/house.hema", "house.hema"]` says afterwards what the change did. The clouds, surveys and drawings that a file names are not copied: copy a building that has them beside it, as `before.hema`, or all that stands on them comes out as changed. What a copy beside it includes is the same file, so a change there does not show.
- `picture` draws the building or its sheets and shows it to the agent. `keys` says what: `3` is 3D, `1` the plan, `5` the front and `555` the back, `6` a section, `7` the first sheet and `7n` the second, and an `x` after them opens the pieces to see their bricks and bars. A sheet is easy to read at 2400 wide and 1700 tall. `from` turns the 3D: `270 30` is the back seen from above, and `235 30` one of its corners, in degrees, as in [the window](window.md). `against` an older copy shows in green what is new, in red what is gone and in orange what changed. It needs `hemaform-view` beside the program.

It uses only what is in the folder, by its name in it, nothing whose name begins with a dot, and no link that leads out of it. A file that a person linked there and a building uses is read, and never written. It writes only `.hema` files, and what `export`, `import` and `compare` make, and deletes nothing. `ask`, `serve`, `view` and `scan` are not for it. An answer longer than 60 KB is cut and says so, and `read` goes on `from` a line, and an action that takes over five minutes is stopped.

A person can follow the same files meanwhile with `hemaform view` or `hemaform serve`. Several agents can work on one folder, each in its file: two changes of one file wait for each other.
