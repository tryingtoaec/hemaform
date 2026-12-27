# An agent without a terminal: hemaform mcp

`hemaform mcp FOLDER` lets an agent that has no terminal build in the files of that folder. It speaks the Model Context Protocol over its input and output, so it is not run by hand: the program of the agent starts it. In Claude Code:

```sh
claude mcp add hemaform -- /path/to/hemaform mcp /path/to/project
```

Others, like Claude Desktop, take the same in a file:

```json
{ "mcpServers": { "hemaform": { "command": "/path/to/hemaform", "args": ["mcp", "/path/to/project"] } } }
```

The folder can be empty. Both paths go whole, from `/`, since nobody knows from which folder that program starts it. The agent gets five tools:

- `hemaform` runs an action and answers what the terminal would. What this guide writes as `hemaform check house.hema wall` is `["check", "house.hema", "wall"]`, and a value goes without the quotes that a shell needs: `["set", "house.hema", "wall@south", "b=(9m, 0)"]`. With `["help", "start"]` it reads this guide.
- `read` gives the text of a file, or with `find` only the lines that hold a text, with their numbers: `piece ` shows what each piece takes. The file `.` lists what is in the folder.
- `write` writes a whole `.hema` file, and `edit` changes one place of it, or adds lines at its end when `old` is empty. Both answer what `check` finds afterwards.
- `picture` draws the building or its sheets and shows it to the agent: `keys` is what `--keys` takes, `3` for 3D, `7` for the first sheet, `7n` for the second. It needs `hemaform-view` beside the program.

It uses only what is in the folder, by its name in it, and nothing whose name begins with a dot. It writes only `.hema` files, and what `export`, `import` and `land` make. `ask`, `serve`, `view` and `scan` are not for it. An answer longer than 60,000 characters is cut and says so.

A person can follow the same files meanwhile with `hemaform view` or `hemaform serve`. Several agents can work on one folder, each in its file: two changes of one file wait for each other.
