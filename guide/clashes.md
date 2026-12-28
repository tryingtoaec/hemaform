# Clashes: pieces in the same place

`hemaform clashes FILE` says which pieces take the same room, the largest first:

```
clash  beam@b1 in beams.hema and drain@d1 in pipes.hema: 111 x 250 x 114 mm from (945, 3875, 2798)

7 pieces, 1 clash
```

The size is that of the box around what the two share, along x, y and z, and the point is its lowest corner. A name in brackets, `gate@g (hinge plate)`, is the part that is hit.

`hemaform check FILE` says at the end how many clashes there are, if any. They are not warnings, so it can still end with 0.

- Pieces that touch do not clash, nor do those that go up to 5 mm into one another. For what is thinner than 12 mm, like a sheet or the wall of a tube, it is two fifths of its thickness.
- What goes into another piece on purpose makes its own room with `open`, and then it does not clash: a window in its wall, a drain in a sleeve, a post set in its footing. `open rod(a, b, circle(60)) from slab` is the hole for a pipe, and the pipes and boxes of the folder `pieces` make theirs where `hemaform help pipes` says. Without it the material that both take is also counted twice.
- Two pipes that carry the same, as their `flow` says, are no clash within 150 mm of where they join. Others clash when one goes into the other: end one at the face of the other, or draw both in one piece. `rod(a, b, 110)` has six sides and its corners stand out up to a tenth of the radius more than a pipe of 110: draw pipes with `circle(55)`.
- So two pieces of concrete that are poured together clash while one is drawn inside the other. End the beam at the face of its column, and a wall that meets the middle of another at its face.
- What a piece draws only while `detailed` is true can go into others: the bars of a beam that end inside its column do not clash. Two pieces whose outsides meet are looked at with all their parts, so a pipe between the studs of a wall does not clash and one through a stud does.
- It does not look at the ground, which `open SOLID from land` digs, at the solids of one piece among themselves, nor at two pieces that both have `existing: true`.
- A roof that clashes with the wall under it most often has its `edge` in the middle of that wall and not on its outside, or its `base` under the top of the wall.
- A stair that clashes with the very slab it reaches wants the thickness of that slab in `floor`: it opens that much and no more, and starts at 200. A `joist_floor` is `deep` and `board` together, 208.
- Room that a piece needs empty is said with `free`, and what goes into it clashes with the `free room` of that piece. The usual `stair` and those of the folder `pieces` keep their headroom, `head` over every step and 600 mm before the first and past the last, so a slab that closes the way up is told even if it does not touch the stair: that slab needs the `climb` of the stair as its `top`. `spiral_stair` and `concrete_ramp` keep 2 m over themselves and nothing at their ends. Doors keep 600 mm on each side of their wall: `clear` changes it in those of the folder, and `clear: 0` is for a cupboard or a railing right behind a door. Nothing looks for the way from one door to another.
- Write a `free` where someone has to pass, open a drawer or read a meter, and not inside `if detailed`, where it is not seen. `hemaform check FILE NAME` says which room a piece keeps free. Two free rooms can be in the same place, and when the pieces themselves clash their rooms are not told until that is mended.
- What has to stay inside a plot is the same thing the other way round, with the room outside it free. Here it is free for 100 m around, above and below. With `existing: true` it lets the houses next door be, when they have it too:

```
piece plot(edge: ring) { free prism(inset(edge, -100m), -100m, 100m) - prism(edge, -100m, 100m) }

plot@lot([(0, 0), (8m, 0), (8m, 20m), (0, 20m)], existing: true)
```

`hemaform clashes FILE drain@d1` says only those of that piece, and `hemaform clashes FILE drain` those of every drain. Without a name it prints the 20 largest, how many more there are and, when there are more, how many there are of each two kinds of piece, so that what is one same thing many times over is mended once: `812  concrete_beam (beam) and ribbed_slab (slab)` is a beam as high as its slab, and stopping the slab at the beam or giving the beam the `top` of the underside of the slab clears them all; `--json` gives them all in `clashes`, for each one its two `pieces`, its `size` and where it is `from`; `count` is how many pieces were looked at. When a project is in several files, ask about the one that includes them all.

`2 pieces not drawn whole` at the end means that something in them is wrong, and a `warning` line says what for each: what they could not draw was not looked at, so mend that and ask again. `--json` has them in `warnings`. It ends with 0 when there are no clashes and every piece is drawn whole, 1 when not or when there is a mistake in the text of the file, and 2 when there is no such file or piece.
