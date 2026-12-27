# Loads: what carries and what it stands on

A piece can say that its solids carry load. Each of these gives back the same solid, so they go inside `add` and can hold one another:

- `member(solid, a, b)` carries from one point to the other: `add member(rod(a, b, rect(100, 100), wall: 3), a, b) in steel`. Its section is what a cut through its middle shows, so it always is what is drawn. Its ends are rigid, like a weld; `member(solid, a, b, "pinned")` is free to bend where it meets others, like a bolt, though it cannot spin.
- `support(solid, at)` is held by the ground at that point and cannot turn there. With `"pinned"` it holds the member by its middle line, and the member can bend there but not roll over.
- `load(solid, 30)` rests on the members it touches, with its own weight and 30 kg on each square metre of its largest side. `load(solid, 0)` is only its weight. What lies between two members that run about the same way goes to both, the more to the nearer; the rest goes whole to the nearest. What hangs past the last one weighs on it with its lever, and lifts another further in, at least as far back as it hangs when there is one: a floor that goes 1 m past two beams 2 m apart gives the last one half as much again of what hangs, and takes that half off the other. So the floor has to be tied to the one it lifts. What goes past the end of a member, with nothing beyond to rest on, turns that end the same way. Under a stiff floor, joists closer than it hangs share it less evenly: the last one takes more than this says and the next can lift. There is no lever where no other member runs within 25 degrees of the last one, nor where a post holds the floor nearer than the beam: the last one takes more than this says, so judge what hangs by hand. Where another piece takes it out with `open` it carries and weighs nothing, and where some of its thickness stays it still carries all its load. A hole of another piece takes its weight from a `member` too, right where it is, but not its strength: the section is still the one drawn without the hole, so judge a beam with a big hole by hand. What fills the hole counts when it says that it carries, and not otherwise. A part that they open away whole weighs nothing and warns: take it out of the file, since it is still taken as if it held.
- `push(solid, at, (100, 0, 0))` is a force of 100 kg on the member it touches, or on itself when it is one.

```
material timber = #c08a4e weighs 550 stiff 9000 strong 18

piece beam(a: point, b: point, wide = 90, deep = 200, finish = timber) {
    let long = length(b - a)
    along a to b { add member(box(0, -wide / 2, -deep / 2, long, wide, deep), (0, 0, 0), (long, 0, 0)) in finish }
}
```

A load or a push is `"live"` unless it ends with another name: `load(solid, (0, 0, 40), "wind")`. Three numbers instead of one are a push in any direction, turned with `along` like everything inside it. `"dead"` joins the weight of the pieces. The combinations are dead, dead and live, and each other name with dead and with both.

A wall carries nothing on its own, but it weighs and the wind pushes it. This one stands on a beam, inside a frame, and gives both:

```
piece panel_wall(a: point, b: point, base = 200, top = 2700, inset = 100, thick = 150, wind = 40) {
    along a to b {
        let panel = box(inset, -thick / 2, base, length(b - a) - 2 * inset, thick, top - base)
        add load(load(load(panel, 0), (0, wind, 0), "wind"), (0, -wind, 0), "wind back") in brick as "wall"
    }
}
```

`load(panel, 0)` is its weight, with a brick that says `weighs`. `(0, wind, 0)` is kg/m² across it, to the left going from `a` to `b`, and `"wind back"` is the same from the other side: two names, because they never blow together. When members lie against its face, like rails or posts, they take all of it. When none does, its weight goes to the member under it and its wind to the nearest of those that touch its edges. So `base` is the top of the beam, `top` the underside of the next, and `inset` half the width of the posts. With a gap of more than 5 mm it touches nothing, and if it goes into a post, the posts take its weight and the beam none: `hemaform loads FILE NAME` of the wall says who got it. A wall on the ground needs no `load`, unless a frame has to hold its wind.

Members join where their solids touch, within 5 mm, and nowhere else: a tube drawn 30 mm short of the next is not joined to it, and warns when nothing else holds it. A piece that says none of this is not counted, and `hemaform loads` tells how many there are and what they weigh.

A piece weighs what it is made of. When it draws one block while `detailed` is false and its joists, boards or bars when it is true, the block is what touches, carries and takes the kg/m², so `load` and `member` go on it, and the parts are only what it weighs: a floor of joists weighs its joists. Each part weighs where it is, on the solid of the closed piece it lies in or nearest to. What `use` counts, also outside `if detailed`, is shared among the members and the loads. It never adds to a footing, which it could seem to hold down. If one of them has a material that does not say what it weighs, or `use` counts one by area or by piece, the block counts instead while it weighs more than the rest together. `hemaform loads` then names those materials: write `weighs` on them.

`hemaform loads FILE` prints each member with the share it uses of what is safe, its axial force, shear, bending and sag, and what each support takes. Above 1 it is a warning on its piece, also in `hemaform check FILE` and, in the app, while Loads is on. There O colours each member by its use, red above 1, draws how it moves many times larger and says the numbers under the pointer.

Then it follows the load down: what each kind of piece hands to the next, from the roof to the ground, under the combination that weighs most. `hemaform loads FILE post@a1`, or `post` for all of them, says it for one piece: its members, what it takes and from which piece, what it hands on and to which.

```
soil = 100 grips 0.35
```

A line like this outside the pieces says what the soil holds, in kN/m² (1 kg/cm² is 98), and which share of what presses it keeps it from sliding. Both are numbers of its soil study, not of Hemaform. `grips` can be left out, and then sliding is not judged. With a `soil` line, each solid that says `support` is judged as a footing, so say it of the one that touches the ground. It warns when it presses more than that, when it is pulled up with more than it weighs, when it tips over because its load falls outside its base, and when what keeps it from tipping or from sliding is less than 1.5 or 1.25 times what moves it. Without the line the same table is written and nothing is judged.

What comes down on a footing is what its supports take and its own weight. A push from the side turns it over the whole height down to its lowest point. Its base is its underside where it is flatter than 45 degrees and either reaches its lowest point or lies below `ground`, less the holes other pieces open through it, though not a hollow they leave under it; of two supports at one point, the lower one is on the ground. The pressure is the load over the part of the base that has it in its middle: in a rectangle, the length and the width less twice what the load is off, after Meyerhof (1953). In a base that is not the same turned around, like a triangle or an L, the whole base may take a share of it when that presses less. Give each pad a `support` of its own: several pads in one solid read as tipping before they do. It leaves out the earth on top and at the sides, settling and the steel of the concrete: the engineer who signs decides those.

The `tipping` and `sliding` of the table are how many times what keeps a footing in its place is what moves it, at the worst of all the combinations, so not always the one the row names; `-` is that nothing moves it. Articles 21 and 22 of Peru's E.020, whose words and link `hemaform norms` writes, ask for 1.5 against tipping and 1.25 against sliding, and article 20 lets only the dead load and anchors hold. So what holds is the weight of the footing and the dead load that stands on it, and no push is held by a live load that stands on the footing. What tips it is any push from the side, any pull up and any load past the edge, the dead ones too, about the edge of its base that gives way first. A live load that only weighs is taken with the push it makes itself, as in a sloping leg, and a wind with all it does to the footing at once. Every live weight is there at the same time: where a balcony hangs from a beam or an arm, the floor behind it helps to hold it down, so try the file again with that floor empty. What makes it slide is the push from the side and what is pulled up, against `grips` times what holds. Another norm may ask for more: section 1807.2.3 of the International Building Code asks a retaining wall for 1.5 on both. E.020 leaves the grip to the designer. Table 1806.2 of the same Code gives 0.35 for gravel and 0.25 for sand where there is no study.

A wall that stands alone is judged when it says that it carries, that it stands and what pushes it. Without that neither `loads` nor `check` knows that it could fall:

```
piece yard_wall(a: point, b: point, tall = 2350, thick = 150, wide = 500, deep = 750, wind = 100) {
    along a to b {
        let long = length(b - a)
        let middle = long / 2
        let wall = box(0, -thick / 2, 0, long, thick, tall)
        add member(load(load(wall, (0, wind, 0), "wind"), (0, -wind, 0), "wind back"), (middle, 0, 0), (middle, 0, tall)) in brick
        add support(box(0, -wide / 2, -deep, long, wide, deep), (middle, 0, 0)) in concrete
    }
}
```

The brick has to say `stiff` and `strong` too. With one that weighs 1800, a concrete that weighs 2300 and 100 kg/m² of wind it tips: what holds it is 0.82 times what turns it, and 4.08 on a strip 1500 wide and 400 deep.

It is a first check, not a signed design. It takes 1.67 off the strength, off buckling between joints and off the whole giving way sideways, 1 in 240 for sag and 200 for slenderness, with steel in mind. The sag is measured from the straight line between the joints that hold a member, and 1 in 240 of that length is what Table 1604.3 of the International Building Code gives floors under dead and live load, with a cantilever counted as twice its length. A member that ends in the air with others on its tip, like the arm of a canopy under its purlins, is a cantilever too: what it carries there does not hold it. That is not seen in an arm steeper than 53°, nor in one whose tip a beam ties to lighter neighbours that hold it up a little: look at the sag of those by hand. Here it is the same for every member and every combination: a roof with no ceiling may be allowed more, and a floor under a brittle finish less, so the engineer has the last word. It is linear, loads every floor at once, and does not look at joints, earthquakes, reinforced concrete, or the twist of open sections like angles. For timber write the strength for loads that stay, not the one of the laboratory.
