# A project in several files, and pieces that several projects share

```
hema 1

include "base.hema"
include "walls.hema"

window(on: face(@north, 0, 1500, 0))
```

`include` outside the pieces reads another `.hema` as if it were written there: its materials, its pieces, what it places and its survey. That is how a big project is split, and how several projects share the same pieces.

- The file has to be in the same folder. An included file can include others, and each one is read once however many ask for it.
- It can be a link to a `.hema` of another folder, as `examples/house` has. `hemaform serve` follows a link out of the folder only for a `.hema` that the saved project includes: a land, a drawing or a picture has to be in the folder itself.
- To split a project, put the materials and pieces in one file, `base.hema`, and begin each of the others with `include "base.hema"`. Each part then opens and is checked by itself, and a file that includes them all is the whole project: `hemaform check`, `clashes`, `parts`, `loads` and `export` on that one count everything. A part alone can warn that nothing holds it, or that a window has lost what it was placed on, when that is in another file: check the whole before mending it.
- To share pieces between projects of one folder, include the same file in each. A change in it reaches all of them.
- A material goes above what starts with it, so its `include` does too.
- An included file does not see a `let` written outside the pieces of the file that includes it.
- Names are shared. `@north` can be in another file, and one name in two files is a mistake that says both places. Two pieces or two materials called the same are a mistake too: to have your own version of a shared piece, give it another name.
- A mistake in an included file says which one: `walls.hema, line 12: ...`. `hemaform check FILE NAME` says which file a piece is in, `wall@north in walls.hema`.
- What a file includes is written in that file. Studio moves, changes and deletes it like the rest and writes it there, except what comes from a link to another folder, which it only shows. When the included file changes, the building does too. Name a piece, like `wall@north`, before something in another file stands on it.
- Studio writes the file only when something changes in the window, and then only what changed: comments, empty lines, `let`, `for` and the order of the pieces stay letter by letter. `guide/window.md` says what it does with a piece that comes out of a `for`.
- `hema 1` and the `include` lines are kept as they are when Studio saves, and what is included is never copied in.
- When you undo a deletion in Studio and an included file has taken that name since, the piece comes back under a new short name.
