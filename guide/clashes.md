# Clashes: pieces in the same place

`hemaform clashes FILE` says which pieces take the same room, the largest first:

```
clash  beam@b1 in beams.hema and drain@d1 in pipes.hema: 111 x 250 x 114 mm from (945, 3875, 2798)

7 pieces, 1 clash
```

The size is that of the box around what the two share, along x, y and z, and the point is its lowest corner. A name in brackets, `gate@g (hinge plate)`, is the part that is hit.

`hemaform check FILE` says at the end how many clashes there are, if any. They are not warnings, so it can still end with 0.

- Pieces that touch do not clash, nor do those that go up to 5 mm into one another. For what is thinner than 12 mm, like a sheet or the wall of a tube, it is two fifths of its thickness.
- What goes into another piece on purpose makes its own room with `open`, and then it does not clash: a window in its wall, a drain in a sleeve, a post set in its footing. `open rod(a, b, circle(60)) from slab` is the hole for a pipe. Without it the material that both take is also counted twice.
- Two pipes that join clash when one goes into the other: end one at the face of the other, or draw both in one piece. `rod(a, b, 110)` has six sides and its corners stand out up to a tenth of the radius more than a pipe of 110: draw pipes with `circle(55)`.
- So two pieces of concrete that are poured together clash while one is drawn inside the other. End the beam at the face of its column, and a wall that meets the middle of another at its face.
- What a piece draws only while `detailed` is true can go into others: the bars of a beam that end inside its column do not clash. Two pieces whose outsides meet are looked at with all their parts, so a pipe between the studs of a wall does not clash and one through a stud does.
- It does not look at the ground, which `open SOLID from land` digs, at the solids of one piece among themselves, nor at two pieces that both have `existing: true`.
- Only what is drawn is looked at. A piece that leaves no way to pass, or stands outside the plot, is not a clash.

`hemaform clashes FILE drain@d1` says only those of that piece, and `hemaform clashes FILE drain` those of every drain. Without a name it prints the 20 largest and how many more there are; `--json` gives them all, with `count`, and for each one its two `pieces`, its `size` and where it is `from`. When a project is in several files, ask about the one that includes them all.

`2 pieces not drawn whole` at the end means that something in them is wrong, and a `warning` line says what for each: what they could not draw was not looked at, so mend that and ask again. `--json` has them in `warnings`. It ends with 0 when there are no clashes and every piece is drawn whole, 1 when not or when there is a mistake in the text of the file, and 2 when there is no such file or piece.
