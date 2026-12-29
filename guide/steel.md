# Steel: whether the bars of a concrete beam, a column, a slab that spans one way or a footing are enough

`hemaform loads` works out how much steel a beam of reinforced concrete needs, each rib of a slab made with blocks and each metre of a solid slab that spans one way, and compares it with the bars and stirrups that are drawn. It does the same with the bars and ties of a column. It follows the E.060 of Peru, for weight only: no earthquake and no wind. In Peru the earthquake often decides, so a beam that passes here is not finished.

Say it with a number at the end of `member`: `member(solid, a, b, 21)` is reinforced concrete with an f'c of 21 MPa, which is 210 kg/cm². The material needs no `stiff` or `strong`: how much it gives comes from article 8.5.2, 4700 √f'c. `concrete_beam` of `pieces` writes it with `held: true`, when each end rests in a wall that bears:

```
include "all.hema"
strip_footing@under_left((0, 0), (0, 3m), top: 0)
strip_footing@under_right((4m, 0), (4m, 3m), top: 0)
confined_wall@left((0, 0), (0, 3m), high: 2700)
confined_wall@right((4m, 0), (4m, 3m), high: 2700)
concrete_beam@middle((0, 1500), (4m, 1500), start: 65, end: 65, held: true)
solid_slab@floor([(-65, -65), (4065, -65), (4065, 3065), (-65, 3065)], top: 2850, live: 200, laid: 200)
```

This one warns twice: it needs 514 mm² of steel and has 397, and its stirrups are 191 mm apart where 171 is the most. With `across: 3, every: 170` it passes, at 0.87.

Its other sizes are those of the bars: `bar`, `across` and `up` for the long ones, `tie`, `every`, `close` and `zone` for the stirrups, and `strong` for the concrete. When a frame of columns holds the beam instead, write `framed: true` in the beam and in its columns, `concrete_column` or `round_column`:

```
include "all.hema"
for x in [0, 4500] { for y in [0, 4000] { concrete_column((x, y), high: 2850, bar: 15.9, framed: true) } }
for y in [0, 4000] { concrete_beam((0, y), (4500, y), top: 2850, every: 170, framed: true) }
for x in [0, 4500] { concrete_beam((x, 0), (x, 4000), top: 2850, every: 170, framed: true) }
solid_slab@floor([(-125, -125), (4625, -125), (4625, 4125), (-125, 4125)], top: 2850, live: 200, laid: 100)
```

A column with `root` over 0 stands on the ground, and one with `root: 0` on the column under it: its `base` is the top of that one. The four bars of 12.7 that `concrete_column` has when nothing is said are 0.81 % of its 250 x 250, under the 1 % of 10.9.1, and it warns. In a piece of your own, the beams and columns are a `member` with the number, with a `support` under each column.

A ribbed slab says it with a third value in `spans`: `spans(solid, 90, 21)`. `ribbed_slab` of `pieces` writes it, with `strong` for the concrete, so its ribs are judged as soon as something holds it:

```
include "all.hema"
strip_footing@under_front((0, 0), (4m, 0), top: 0)
strip_footing@under_middle((0, 4m), (4m, 4m), top: 0)
strip_footing@under_back((0, 8m), (4m, 8m), top: 0)
confined_wall@front((0, 0), (4m, 0), high: 2700)
confined_wall@middle((0, 4m), (4m, 4m), high: 2700)
confined_wall@back((0, 8m), (4m, 8m), high: 2700)
ribbed_slab@floor([(0, 0), (4m, 0), (4m, 8m), (0, 8m)], top: 2900, over: [0, 4m, 8m], live: 200, laid: 200)
```

This one warns: past 1000 mm from the middle wall the load still pulls the top of the ribs and no bar is there. With `reach: 1200` the bars are long enough and still too thin over the wall, at 1.15: it needs 148 mm² and has 127. With `top_bar: 15.875` too, it passes at 0.82. `bar` is the size of the bars at the bottom.

A solid slab says it the same way, `spans(solid, 90, 21)`, and is judged as solid when what it draws in detail is all concrete and bars. `solid_slab` of `pieces` writes it when `strong` is given, with `way` for the way it spans, 90 when it is not said. Its bars run along x and y only, so give it a `way` of 0 or 90: at any other angle no bar runs along `spans`, and it warns:

```
include "all.hema"
strip_footing@under_front((0, 0), (4m, 0), top: 0)
strip_footing@under_middle((0, 4m), (4m, 4m), top: 0)
strip_footing@under_back((0, 8m), (4m, 8m), top: 0)
confined_wall@front((0, 0), (4m, 0), high: 2700)
confined_wall@middle((0, 4m), (4m, 4m), high: 2700)
confined_wall@back((0, 8m), (4m, 8m), high: 2700)
solid_slab@floor([(0, -65), (4m, -65), (4m, 8065), (0, 8065)], top: 2850, live: 200, laid: 200, strong: 21)
```

This one warns: over the middle wall it needs 540 mm² of steel in each metre and has 354. With `bar: 12.7` it passes, at 0.91. Without `strong` its load goes to the walls all around it and its steel is not looked at.

A footing says it with a third value in `support`: `support(solid, at, 21)`. `strip_footing` of `pieces` writes it. For a pad under a column write your own piece, with the neck that takes the column in the same solid, since that is how it knows where the load comes down:

```
soil = 200
material structural = #4a5058 by weight 7850 stiff 200000 strong 250
piece pad(at: point, wide = 1800, thick = 400, neck = 300, bar = 12.7, every = 160) {
    let foot = box(at.x - wide / 2, at.y - wide / 2, -1200, wide, wide, thick)
    let top = box(at.x - neck / 2, at.y - neck / 2, thick - 1200, neck, neck, 1200 - thick)
    add support(foot + top, at, 21) in concrete as "footing"
    if detailed { for i in 0..floor((wide - 160) / every) + 1 {
        let off = 80 + i * every - wide / 2
        add rod((at.x + off, at.y - wide / 2 + 75, -1119), (at.x + off, at.y + wide / 2 - 75, -1119), bar) in steel as "bar"
        add rod((at.x - wide / 2 + 75, at.y + off, -1106), (at.x + wide / 2 - 75, at.y + off, -1106), bar) in steel as "bar"
    } }
}
piece post(at: point, dead = 0, live = 0) {
    let column = member(box(at.x - 150, at.y - 150, 0, 300, 300, 3000), at, at + (0, 0, 3000))
    add push(push(column, at + (0, 0, 3000), (0, 0, -dead), "dead"), at + (0, 0, 3000), (0, 0, -live)) in structural
}
pad@one((0, 0))
post@above((0, 0), dead: 30000, live: 15000)
```

## What it prints

```
concrete that bends            at     kN m   needs     has    holds    use  under 1.4 dead + 1.7 live, at its worst
                               mm              mm²     mm²     kN m
beam@one bottom              2500    65.98     556     397    48.23   1.37
beam@one shear                325  45.51 kN of the 165.55 it holds, 56.29 of them without stirrups: 0.27
```

`at` is how far along from `a`. `bottom` is where the load pulls the underside and `top` where it pulls the top, as over a support in the middle or in a cantilever; each is there only when it happens. `needs` is the steel that moment asks for, and `-` when more steel would not do and the section has to grow. `has` is what a cut there goes through, on the side that is pulled. In a solid slab all of it is for one metre of its width where it is worst, and one more line, `across`, has the least steel it asks for the other way and what it has there:

```
solid_slab@floor bottom      1645    13.85     301     354    16.22   0.85
solid_slab@floor top         4065    22.34     540     354    14.95   1.49
solid_slab@floor across      1674              270     709
solid_slab@floor shear       3966  26.83 kN of the 76.65 it holds, 76.65 of them without stirrups: 0.35
```

In a ribbed slab each line is the worst of all its ribs, `at` is how far along that rib, and the warning says the place in the plan. Over 1 in `use`, or with anything below missing, the beam gets a warning with its article.

A column has its own table:

```
concrete column                at       kN       of     kN m    holds  grown   steel    use  under 1.4 dead + 1.7 live, at its worst
                               mm                                kN m  times     mm²
concrete_column@one          2650    63.59   803.61    16.94    27.60   1.00     794   0.61
```

`kN` is what presses it and `of` the most it may be pressed with. `kN m` is what bends it, both ways at once, and `holds` what it holds so pressed and bent that way. `grown` is how many times its bending grows because it is long and thin. `steel` is where it has the least.

A footing has a table of its own, with the worst of its sides in each metre of width:

```
footing that spreads        presses    arm     kN m   needs     has    holds   bent  sheared  punched  in each metre, under 1.4 dead + 1.7 live
                              kN/m²     mm              mm²     mm²     kN m
pad@one                         214    750    60.20     531     774    86.88   0.69     0.47     0.64
```

`arm` is how far it sticks out from the neck or the stem. `plain` in `needs` says that the concrete holds without steel.

## How it gets there

### Beams, ribs and slabs

- **The load** is 1.4 dead + 1.7 live, by 9.2.1, with every floor loaded at once. For a beam the frame is worked out again with the live load of each span by itself: at each point of the beam the spans whose live load makes it worse count and the others do not, as 8.9.2 asks, which is a little more than its two arrangements. The live load that arrives through another beam, of concrete, steel or timber, is put on and off in the same way, by the span of that beam. What a floor or a `push` leaves straight on a column stays on. Columns, footings and the sag take all of it at once.
- **The ribs** are found by the long bars drawn at the bottom of the slab, along `spans`. Each one carries the floor half way to its neighbours, or to a wall that runs beside the last one, and rests on every wall and beam that crosses it, up to where a hole cuts it by more than 500 mm. An opening wider than 300 mm that goes up to the slab leaves the ribs over it without that wall. Its section is the narrowest of thirteen cuts along each span and each end that hangs, so a neck shorter than a thirteenth of the span can be missed. A rib drawn with no bar at its bottom, among others that have one, is not seen: look for it in the drawing. The supports leave it free to turn and hold it down as well as up, as walls and beams cast with it do: a short span beside a long one pulls up on the support at its end, so see by hand that something holds it down there. It warns when, without that pull, the rib would tip over. The slab is taken to weigh the same all over. The live load is put on the spans that make each point worse and left out of the others, as 8.9.2 asks. Its width is that of the rib, also where the flange is pressed, which asks for a little more steel.
- **The shear of a rib** is what its concrete holds alone, with the tenth more of 8.11.8, and 11.5.6.1 asks for no stirrups in it. It is looked at from `d` past the middle of each support.
- **A solid slab** is looked at in strips along `spans`: one at each side of every corner of its outline, of its holes and of the ends of what it rests on, one in the middle of what is between two of those corners when that is wider than 300 mm, and more between them, no farther than a metre apart. Two of those corners less than 50 mm apart count as one. Each strip carries its own metre, rests on every wall and beam that crosses it, as the ribs do, and hangs past the last one. Its live load goes on the spans that make each point worse. One written with a minus lifts the slab: it is taken with 1.7 against 1.4 times what it weighs, the factors of 9.2.1, so work out by hand with less weight if it decides. When it lifts more than the slab weighs, it warns and is judged as if tied down. Its shear is what its concrete holds alone, with no tenth more: 11.5.6.1 asks for no stirrups in slabs. A strip over a gap in a wall, as between two walls or an opening that goes up to the slab with no wall or beam over it, is judged as if nothing beside it helped. A real slab carries a narrow gap sideways to the ends of the wall, and that is not worked out here: the warning says how wide the gap is, for you to work it out by hand or draw a beam over it. A hole of up to 500 mm both ways, as that of a pipe, does not stop a strip, and its concrete is not taken off. A bigger one does, and what is left with one support warns.
- **The bars of a solid slab** are counted in the metre around the strip, each one shared over half the way to the next, or to the edge. They count as they are drawn, but one that ends up to 50 mm from the face of the slab, for its cover, counts up to that face, as at an inner corner; one that runs through a small hole counts whole, and one drawn cut round it does not count beside the hole, so add as much steel at its sides. Where holes take more than half of that metre it warns, since what is left between them is not looked at. The hole is left out of how far apart the bars are, and of the section that the 0.0018 and the 0.0012 are taken from. The bars along `spans` pull in the half of the slab that is pulled. Those in the middle third of its thickness count for either side when they hold more there than the bars of its own half, with the depth they really have. In both halves together they are 0.0018 of the section or more, by 10.5.4 and 9.7.2, with 0.0012 in the half that is pulled, by 10.5.4, and are no farther than three times the thickness nor 400 mm, by 9.8.1. This is looked at wherever the load bends it. The bars across are 0.0018 too, by 9.7.2, and no farther than that by 9.7.3 in the half where they are closer. The most steel is that of beams, by 10.3.4. A bar that bends counts by its level parts, and one askew to `spans` by more than 60 mm along it does not count.
- **The bars** are the solids of the same piece whose material weighs 7000 kg/m³ or more, as `detailed` draws them. A bar longer along the beam than the beam is high is a long bar, and the rest are stirrups when they are whole inside the section of the beam: one that rises into the slab is not counted. All are taken as steel of 420 MPa. Bars that another piece draws are not seen, but for how far the bars of a beam or a column go, and two that lap count as two where they do.
- **The section** is a rectangle as high as the beam and as wide as its narrowest part: a T counts as its web, which asks for a little more steel. Draw it as one outline, with `rod(a, b, [...])`: two boxes side by side are two beams.
- **Bending** is 10.2: a = As fy / (0.85 f'c b), and it holds 0.9 As fy (d - a / 2). `d` goes from the pressed side to the middle of the bars that are pulled. The bars of the pressed side are not counted.
- **The most steel** is 0.75 of the balanced one, by 10.3.4. What is over it is not counted, and it warns.
- **The least steel** is 0.22 √f'c / fy of the section, by 10.5.2, and the beam holds 1.2 times what cracks its whole section, flanges too, by 10.5.1. Neither is asked when there is a third more steel than the load needs, by 10.5.3.
- **Shear** is 0.85 (0.17 √f'c b d + Av fy d / s), by 11.3.1.1 and 11.5.7.2. The stirrups count up to 0.66 √f'c b d, by 11.5.7.9, and up to 0.33 when they are farther apart than a quarter of `d`, by 11.5.5.3. What is nearer than `d` to the middle of a support is taken with the shear at `d`, by 11.1.3, unless another beam lands there, a single load there takes an eighth of the shear or more, or the shear falls by more than 0.3 in that stretch: then it is looked at up to the support. That article asks for a support that presses the beam from under: where a beam hangs from the side of another, judge the shear next to it by hand.
- **Stirrups** are the bars that go up and down nearly the whole beam: all its height but 150 mm, and never under 0.65 of it, or half in a beam up to 250 high. Clips, ties of a flange and short bars do not count. They are no farther than half of `d` nor 600 mm, by 11.5.5.1, and have at least the steel of 11.5.6.2. Where the shear is under half of what the concrete holds alone they are not asked, nor in a beam up to 250 high where the concrete alone is enough, by 11.5.6.1.

The floor above, with `reach: 1500`: the slab weighs 302 kg/m² with its blocks and bars, so a rib every 400 takes 0.4 x 1.4 x (302 + 200) = 281 kg/m of dead load and 0.4 x 1.7 x 200 = 136 of live, 2.76 and 1.33 kN/m. Over the middle wall that is (2.76 + 1.33) x 4² / 8 = 8.2 kN m, and 8.29 is printed. The bar of 12.7 has 127 mm², a = 127 x 420 / (0.85 x 21 x 100) = 29.8 mm, and holds 0.9 x 127 x 420 x (166 - 14.9) = 7.2 kN m.

The solid slab above, with `bar: 12.7`: it weighs 360 kg/m² and its bars 20, so 1.4 (380 + 200) + 1.7 x 200 = 1152 kg/m², 11.3 kN/m on each metre of width. Over the middle wall that is 11.3 x 4² / 8 = 22.6 kN m, and 22.58 is printed. A bar of 12.7 every 200 is 633 mm² in each metre, 150 - 20 - 19 = 111 mm deep: a = 633 x 420 / (0.85 x 21 x 1000) = 14.9 mm, and they hold 0.9 x 633 x 420 x (111 - 7.4) = 24.8 kN m. The least is 0.0018 x 1000 x 150 = 270 mm².

A beam of 250 x 400 with two bars of 15.9 mm at 60 mm from its underside, on two supports 5 m apart, with 800 kg/m of dead load and 400 of live, to check it by hand: it weighs 240 kg/m, so 1.4 (240 + 800) + 1.7 x 400 = 2136 kg/m, 20.95 kN/m, and 20.95 x 5² / 8 = 65.5 kN m. The bars drawn weigh the rest, up to 65.98. The two bars have 397 mm², a = 397 x 420 / (0.85 x 21 x 250) = 37.4 mm, and they hold 0.9 x 397 x 420 x (340 - 18.7) = 48.2 kN m. It is not enough, and 556 mm² would be.

With two spans of 4 m, 640 kg/m of dead load with its own weight and 1200 of live, 8.79 and 20.0 kN/m once grown: with the live load on one span only, its end support takes (6 x 8.79 + 7 x 20.0) / 16 x 4 = 48.2 kN, and the span bends with 48.2² / (2 x 28.8) = 40.3 kN m. With both loaded it would be 9 / 128 x 28.8 x 4² = 32.4. The support in the middle is worse with both: 28.8 x 4² / 8 = 57.6.

### Columns

**A column** is a `member` with the number that leans no more than 15° from the vertical, of any section. Only the concrete of that solid counts: plaster, a pipe in a hole and the other columns of the same piece add nothing to it.

- **What it holds** is 10.2: the concrete gives up at 0.003 and presses with 0.85 f'c, and each bar works as far as the section turns there, up to 420 MPa. It holds 0.7 of that, by 9.3.2.2, up to 0.9 when it is hardly pressed, and never more than the 0.8 x 0.7 (0.85 f'c (Ag - As) + fy As) of 10.3.6.2. It is worked out in 36 directions, so a column of a corner is judged with both bendings at once.
- **What bends it** is never less than what presses it times 15 mm + 0.03 of its side, one way at a time and with what bends it the other way, by 10.12.3.2. Its dead load alone is looked at too, since a column pressed less can hold less. When the line of its `member` is off the middle of its section, what presses it times that distance is added. So is the lever of a `push` written off the line of the column or of one that stands on it: the whole of it, all the way down, since what the beams would take of it is not worked out. Two that turn it opposite ways are judged with each alone too, also live ones at the same height. A push off the line of a beam does not twist the beam nor bend its column: see that by hand.
- **How much it grows** is 10.12.3, each way by itself, with the EI of (10-12), which is 0.4 of that of its whole section and less for what stays on it. Its length goes between the beams and supports that hold it, from line to line. A beam that turns with it holds it along the beam and not across, when its other end reaches something else that carries. One with `"pinned"` ends only joins heads that can sway together, so it holds nothing, unless its other end reaches a support, or a brace that slants that way and goes down to one. A rafter from one post to another is no brace: a frame of one line has columns that nothing holds across it, and two beams that run different ways hold it every way. It does not follow them farther: a canopy or a balcony whose beams close on each other and reach no other column counts as holding it, so see that by hand. A floor that rests straight on it does not count as holding it: draw its beams. With an end that nothing holds that way, its length counts twice and nothing is spared.
- **The whole**, by 10.13.6: when it is a column of concrete, or what is joined to one, that would give way sideways first, it warns when that is too near once the concrete is cracked. Each group of beams and columns joined to each other sways by itself. When something dead or live pushes the group sideways or off the line of a column, all its columns grow as the group does, by 10.13.4.3, if that is more; those with a loose end always do, when the group has another post or prop. A prop that leans more than 45° counts in that when its foot is on a support, and not when it stands on another beam or post: when that prop would make a column fail, the column warns. A thin post of steel or timber that bends by itself in the group counts as the group giving way, and can make its concrete columns fail when they hold: look at that post first. All its bending grows then, also that of its weight, and both ways alike: that is on the safe side, and a wall or a finer count by hand can spare it. What the beams gain in bending when a building sways is not worked out: hold it with walls.
- **Its bars** are 1 to 6 % of its section, by 10.9.1, and four or more, by 10.9.2. They are looked at in 17 cuts, 100 mm in from their ends: how they are anchored in the beam over it is not looked at. A bar that winds round is a tie and not a long bar.
- **Its ties** go round it, no farther than 16 of its long bars, 48 of their own thickness or its smallest side, by 7.10.5.2 (the side of the box round it, so in an L take the thickness of its legs by hand), and are as thick as 7.10.5.1 asks. A gap at its ends or where a beam joins it is given 600 mm more, the height of a beam. The first one is no farther than half a space from what the column stands on or from the top of a beam, by 7.10.5.4, and the last one from the lowest bars of the beam over it, taken 40 mm into the beam. The space is the one between that tie and the next, and a tie drawn inside the beam as near to it counts too. Where beams meet on its four faces, the last tie may also be up to 75 mm from the lowest bars of the least high of them, by 7.10.5.5. Under a slab with no beam, see it by hand.
- **What holds its bars**, by 7.10.5.3: in a column of four sides the corner of a tie holds each bar of a corner and one of every two of the rest, and one that is not held has 150 mm clear or less to those at its two sides. The corner of a tie holds the bar inside it when it closes to 135° or less; clips and hooked bars across count, up to 50 mm over or under the tie that goes round. Two ties that go round are one level only when they touch, with up to 5 mm between them. In a round column or an L see it by hand.
- **Its shear** is 0.85 (Vc + Av fy d / s), by 11.5.7.2, with Vc = 0.17 √f'c (1 + Nu / (14 Ag)) b d, by 11.3.1.2, where Nu is what presses it with that same shear. It is looked at between what it stands on and its beams, with all the live load and with none. Av is the legs of its ties that go the way of the shear, and `d` goes to the middle of the bars of the far half, or is 0.8 of the diameter of a round one, by 11.3.3. The ties add no more than in a beam, by 11.5.7.9 and 11.5.5.3. The code says nothing of a shear that goes both ways at once: the part of each way is added to the other, on the safe side. Where the shear is over half of what the concrete holds, the ties are no farther than half of `d`, by 11.5.5.1, and have the steel of 11.5.6.2. The `use` of the table does not count the shear: over 1 it warns.

A column of 300 x 300 with eight bars of 15.9 that stands alone, 3 m high, with 10000 kg on it, by hand: 1.4 (10000 + 648) x 9.807 = 146.2 kN, and 146.8 with its bars. Nothing holds its top, so it is as one of 6 m: EI = 0.4 x 4700 √21 x 300⁴ / 12 / 2 = 2.91 x 10¹² N mm², which folds at π² x EI / 6000² = 797 kN. It bends at least with 146.8 x (15 + 9) mm = 3.52 kN m, and grows 1 / (1 - 146.8 / (0.75 x 797)) = 1.33 times, to 4.67. It holds 61.4.

The same column with 4000 kg that push its top aside, by hand: 1.4 x 4000 x 9.807 = 54.9 kN of shear, with 1.4 x 10000 x 9.807 = 137.3 kN over it. Its bars are 240 mm deep, so its concrete holds 0.85 x 0.17 x √21 x (1 + 137300 / (14 x 90000)) x 300 x 240 = 52.9 kN. A tie of 9.5 every 150 has two legs, 142 mm², and adds 0.85 x 142 x 420 x 240 / 150 = 81.0: it holds 133.9. But 54.9 is over half of 52.9, so its ties go every 240 / 2 = 120 mm, and it warns.

### Footings

**A footing** is worked out from the ground up. The ground presses it with 1.4 dead + 1.7 live, without the slab's own weight, in a straight line from one edge to the other: even when the load is in the middle, and more on one side when it is off. Off both ways at once, each way is taken by itself. What sticks out is a cantilever from the face of the neck or stem, by 15.4.2, and a stepped footing is looked at from each step.

- **Plain concrete** comes first, by chapter 22: it holds 0.65 x 0.42 √f'c in bending and 0.65 x 0.11 √f'c in shear, of a height 50 mm less than what is drawn, and has to be 300 mm high. A strip footing that sticks out less than it is high is nearly always enough like that.
- **With bars**, where the plain one is not enough: bending is 10.2, with at least 0.0018 of the section by 9.7.2, no farther than 400 mm nor three times the height by 10.5.4, and 300 mm of height over them by 15.7. Shear is 0.85 x 0.17 √f'c at `d` from the face. Only the bars in the lower half that cross the line of the face count, all along the base, and the widest gap between two of them, or to the edge, is what 10.5.4 looks at.
- **Punching** is 11.12.2.1 at half of `d` round the neck, or 22.5.4 for plain concrete. What the ground gives back inside that line is taken off, unless the load falls so far off that a side of the pad lifts. A load off the middle of the neck, or a column that is held at its foot, also hands on a moment, taken at the underside of the pad: by 13.5.3.1 a part of it goes by bending, and the rest makes the shear bigger at one side, in a straight line, by 11.12.6. Both ways at once, the two are added at a corner. Plain concrete is looked at the same, though chapter 22 does not speak of it. Near an edge the line runs out to it where that makes it shorter, as 11.12.1.2 asks, or where there is no room for the other side, and the line that holds less for what it takes is the one judged. Of each line that runs to an edge, also when it is not the one judged, 13.5.3.2 lets bending take all of the moment across that edge while the shear is up to 0.75 of what the concrete holds, or 0.5 at a corner, when both edges are near enough to make the line shorter by themselves. Of two edges across from each other the nearer one counts, and none when there is room for the line at both and how far they are differs by less than 5 %: the neck is then in the middle that way. Over that it warns, and is one to work out by hand. A strip has none, and is taken to spread its load evenly along it: where more than twice its height goes by with nothing over, as past the end of a short wall, it gets a warning and is a beam to work out by hand.
- **What presses the neck** is held by 0.70 x 0.85 f'c of the area pressed, only what is over the neck when a column hangs past it, by 10.17.1 and 15.8.1, or 0.65 x 0.85 f'c in plain concrete, by 22.5.5, and 0.70 or 0.65 of the 420 MPa of the bars that go 200 mm past at both sides. It is looked at where a column of concrete, a `member` with its f'c, stands on the neck, and where the neck stands on the pad. Under a column the neck holds up to twice as much when it is wider at every side, as its sides open 2 for each 1 down, but no more than the column itself. There is no column for it in the table: it warns when it is not enough, and a pad whose plain concrete does not hold it is judged with its bars.

The footing above, by hand: 30000 kg and the column and its neck, 2292 more, are dead load, so (1.4 x 32292 + 1.7 x 15000) x 9.807 / 1.8² = 214 kN/m². It sticks out 750 mm: 214 x 0.75² / 2 = 60.2 kN m. Eleven bars of 12.7 in 1.8 m are 774 mm² in each metre, 306 mm deep: a = 774 x 420 / (0.85 x 21 x 1000) = 18.2 mm, and they hold 0.9 x 774 x 420 x (306 - 9.1) = 86.9 kN m.

A moment on a neck, by hand: a pad like that one with 306 mm of `d`, a neck of 300 and 88.6 kN m to hand on. The line round it is 606 mm each way, 2424 in all, and bending takes 1 / (1 + 2/3) = 0.6 of the moment. Jc = 306 x 606³ / 6 + 606 x 306³ / 6 + 306 x 606³ / 2 = 4.83 x 10^10 mm⁴, so the other 0.4 adds 0.4 x 88.6 x 10^6 x 303 / 4.83 x 10^10 = 0.222 N/mm², as 165 kN more all round. With 272 kN that punch it, that is 436 of the 953 it holds: 0.46.

A column of 200 with f'c 42 on a neck of 300 with f'c 21: the neck is 1.5 times as wide, so it holds 0.70 x 0.85 x 21 x 200² x 1.5 = 750 kN.

### How far the bars go, and what covers them

**How far the bars go**, how near they are and how much concrete covers them is read from the bars as they are drawn, when each is a `rod` with its thickness in numbers. Each fault says where, what is there and what its article asks.

- **What holds a bar** is its length past the section by 12.2.1, 12.2.2 and 12.2.3, whichever of the two lets it be shorter and never under 300 mm, with the 1.3 of the bars with 300 mm of concrete under them and the 0.8 of those up to 3/4". The shorter length of Table 12.1 for bars one thickness apart is only given when there are stirrups of 11.5.6.2 along all of that length, so not where the bar goes into a support with none. The stirrups that 12.2.3 lets count are left out. A turn of more than 60° is a hook when it goes on 12 of its thickness, or 4 and 65 mm if it comes back, by 7.1.2 and 7.1.1: then it is measured to its back, by 12.5.2. What it goes on is taken from the corner that is drawn, and those articles count it after the bend, so draw it 3.5 of its thickness longer: 15.5 in all at 90°, for bars up to 1". The 0.7 of 12.5.3(a) is always given, so between that length and one 1.43 times as long see by hand that the hook has 65 mm of concrete beside it and 50 past it.
- **In a beam** each section counts of every bar the part that is held at both sides, and that has to be the steel its moment needs, by 12.1.1. A bar that ends in the span with nothing that goes on from it does not count nearer to its end than the depth of the bars or 12 of its thickness, by 12.10.3. Beside a support that presses it from under, like a wall, a column, a beam it lies on or a `support(...)` written there, the bottom ones count 1.3 times, by 12.11.3; not beside one it hangs from by its side, nor under a post or another beam that loads it. It starts at the face of what holds the beam, when what holds it is drawn, and at the height of the beam from it when it is not.
- **In its supports** a third of the bottom bars go in 150 mm, by 12.11.1, measured along the beam. The article does not say what a turn is worth: one of 7.1.2 counts as the straight length that holds as much, which is what it goes in, to its back, by the length of 12.2 over that of 12.5, and what is short of 150 mm counts for that part of the bar. A bar of 15.9 that goes 62 in and turns counts as (62 + 8) x 424 / 245 = 121 mm, 0.81 of a bar, and one that turns 5 mm past the face as 22, 0.15: two of those are less than a third of two bars. See by hand if you want the 150 mm without the turn. It is only looked at where what holds the beam is drawn and is up to 600 mm thick from its middle. Before either of these warns, the bars that other pieces draw there are counted too.
- **In a footing** the same is asked where the neck or the stem ends, by 15.6, when the plain concrete is not enough.
- **Under a column**, when it draws bars that go down into a footing, what is held of them is at least 0.005 of its section, by 15.8.2.1 and 12.3: a hook does not count there. With no bars drawn there it says nothing: see it by hand.
- **Between two bars** side by side there are 25 mm or their thickness, by 7.6.1, 25 between layers, by 7.6.2, and in a column 40 or 1.5 of their thickness, by 7.6.3. In a footing the bars that rise out of it, like those of its column, are not compared with its mesh, nor with each other. Two that touch, and two that go on one from the other, are taken as a bundle or a lap.
- **The concrete over them** is 40 mm in beams and columns, by 7.7.1(c), from the stirrups or the bars, whichever are nearer. In a footing it is 70 under them, or that of 7.7.1(b) when concrete is drawn beneath it, and 40 at its sides and top, 50 for bars of 3/4" and more. Where other concrete is drawn against that face nothing is said. A stirrup drawn past the face, with no concrete there, warns and is not counted.

The bar of 15.9 at the top of a cantilever, by hand: 420 x 1.3 x 0.8 / (1.1 √21 x 2.5) x 15.9 = 551 mm. With 200 mm past the face of its wall, two of them hold as 397 x 200 / 551 = 144 mm². With a hook they are whole at 0.7 x 0.24 x 420 / √21 x 15.9 = 245 mm.

## What it leaves out

Of the bars: the concrete at the ends of a beam or a column; the 50 mm that 7.7.1(b) asks for bars of 3/4" and more in beams and columns out in the weather; more for sea air or fire; the less that 7.7.3 lets in what is made in a factory; the length of a lap by its class, of 12.15 and 12.17, since two bars that lap are only asked to hold between them what is needed there; the third of the top bars that 12.12.3 takes past where the moment turns; 12.10.5, for bars that end where the concrete is pulled, which asks for more there against the shear; 12.11.2, for beams that hold an earthquake; how many bars are in a bundle; and how the turns are bent. Spacing and cover are not measured in a section of several parts, like a T or an L, nor in the ribs of a slab nor in a solid slab, where how far the bars go and where they lap is not looked at either: see by hand 7.6.1, 7.7.1 and chapter 12 there. Where a bar is drawn in some other way, nothing is said about how far the bars of that piece go.

In footings: what a wind or an earthquake does; the moment that a column hands on across an edge near its neck; the bars that 13.5.3.1 wants close to the neck, within 1.5 times the height of the pad at each side, for the moment that goes by bending, and the 0.375 of the balanced steel that 13.5.3.2 lets them have at most there; what presses the neck when the column is not of concrete, as through a plate of steel, and how a moment presses one side of it more; the length of a strip under an opening of its wall or under a load that weighs more than the rest, where it works as a beam; the band of 15.4.4.2 in a long pad; a hole of less than 3 in 100 of the base; and a base that is not a rectangle, or that has two columns, which get a warning. `pad_footing` and `pile` of `pieces` do not say how they carry.

A floor that runs on over the beam: `loads` gives a middle support half of each span, and in truth it takes more: a quarter more when the two spans are alike and all the floor weighs the same, and more than that when one is much longer. The table names those beams: work that floor out by hand if their use leaves little room. In a ribbed slab, what stands on the ribs between their supports, like a wall or a post, and a `push` on it: it warns, and does not count it. A slab that slopes is not judged, nor a rib with fewer than two supports in its line, nor a load with a name other than `"live"`: each gets a warning. A solid slab that is not equally thick all over, or that has something else drawn inside it, is not judged and warns. In one that is, a strip with fewer than two supports, like a balcony that hangs from one wall or what a stair hole cuts short, and what such a strip hands to those beside it, a `push` on it and a wall or a post between its supports: each gets a warning, and the rest of it is judged as if they were not there. Three things get none: a slab held on its four sides that is judged only one way, the top of the slab over a wall that runs the way it spans, where it cracks without bars across it, and how wide its cracks open, by 9.9. Holes for pipes that cut a rib by less than 500 mm. The bars that spread the load in the topping, and how thick it is. The earthquake and the wind. It warns when a load with a name other than `"live"` bends a beam or a column more than dead + live, or presses a column more or pulls it, and does not judge it. Sag and cracks: the sag printed is that of a section without cracks, and the real one is several times more. Twist. The T that a beam makes with the floor on it.  Live load on some spans and not on others, for the columns: it can bend them more, above all those at the ends. What `loads` says that arrived on a beam after it was worked out. A beam steeper than 15° that is not a column is not judged, and the table says so. In a column: the moment that an earthquake or a wind brings, which often decides its size and its ties, how close its ties are at its ends by chapter 21, and the joint with the beam. Nor is a beam whose section is not the same all along it, like a haunched one, one that rises to its middle, one with a hole or a notch, or one with its ends cut aslant: it gets a warning. A beam that is pulled along its line with more than 0.005 f'c of its section, or pressed with more than 0.1 f'c of its section, gets a warning: what that takes is not counted. A beam whose clear span is no more than four times its height is a deep one, by 10.7.1: it gets a warning, because its bars pull more than what is said and 11.8 asks for bars on its sides. One with a heavy load nearer to its support than twice its height is one too, by the same article, and gets no warning: see it by hand. The steel of walls, and that of slabs that do not say which way they span, is not looked at yet.

It is a first check, for an engineer to work out and sign. `hemaform norms` has the words of each article and its link. The same is worked out for any building, and each warning names its article only in a file that asks for `norms = "peru"`: in the rest it says "this first look".
