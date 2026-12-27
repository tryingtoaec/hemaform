# Earthquakes: a first check of a building of brick walls

One line has `hemaform loads` look at what an earthquake does to a building of confined masonry, brick walls held by concrete columns and beams, by the norms of Peru:

```
quake = zone 4 on "S2" for "C" with "confined masonry"
```

| Say | What it is | Where it comes from |
|---|---|---|
| `zone` | 1 to 4, how strong the earthquakes of the place are | Annex II of E.030, by district |
| `on` | the soil: `"S0"`, `"S1"`, `"S2"`, `"S3"`, `"S4"` or `"S5"` | the soil study, by article 14 of E.030 |
| `for` | the use: `"C"` a house, an office, a hotel; `"B"` where many gather, like a cinema; `"A2"` a school, a small clinic, a fire station; `"A1"` a hospital | table 7 of E.030 |
| `with` | what holds the building: `"confined masonry"` is the only one it knows | table 10 of E.030 |

Do not guess any of them to have an answer: the soil alone can change the push by half. Without the line nothing about earthquakes is worked out, and `loads` says so.

The bricks have to say how much shear they hold, after the f'm of `strong`: `material brick = #b5614a weighs 1800 strong 6.4 shears 0.8`. It is the v'm of table 9 of E.070, in N/mm²: 0.5 for solid clay bricks made by hand, 0.8 for the ones from a factory, called King Kong, and 0.9 for grid ones. The `brick` of `pieces` has 0.8: write yours.

**It is a first check that an engineer has to do again and sign**, and nothing here is enough to build with.

## An example

```
include "all.hema"
quake = zone 4 on "S2" for "C" with "confined masonry"
ground = -150

strip_footing@under_front((0, 0), (6m, 0))
strip_footing@under_right((6m, 0), (6m, 4500))
strip_footing@under_back((6m, 4500), (0, 4500))
strip_footing@under_left((0, 4500), (0, 0))
confined_wall@front((0, 0), (6m, 0), base: 150, columns: [825, 1975, 3900])
confined_wall@right((6m, 0), (6m, 4500), base: 150)
confined_wall@back((6m, 4500), (0, 4500), base: 150, columns: [2275, 3725])
confined_wall@left((0, 4500), (0, 0), base: 150)
solid_slab@roof([(-65, -65), (6065, -65), (6065, 4565), (-65, 4565)], top: 2900, live: 100, laid: 100)
hinged_door@entry(on: face(@front, 0, 1400, 0), wide: 900)
sliding_window@view(on: face(@back, 0, 3000, 0), wide: 1200)
```

Each opening has a column at both sides, so all the brick between openings counts. `hemaform loads` ends with:

```
Z 0.45 x U 1.00 x C 2.50 x S 1.10 / R 3 x P 272.93 kN = V 112.58 kN at the base: articles 11, 19, 18, 17, 22, 31 and 34.1.

wall in an earthquake      storey     way    from   long   held  of push    takes  may take    use  needs
                                               mm     mm     mm        %       kN        kN
confined_wall@front             1       x    1850   4215   4215       52    36.28    124.66   0.29
confined_wall@back              1       x    3600   2465   2465       26    14.69     65.47   0.22
```

Take the column at 1975 away and 1925 mm of the front are left outside its columns: it warns, here and in `hemaform check`.

## What it looks at

It follows the method of equal static forces, chapter 4 of E.030 as RM 183-2026-VIVIENDA put it in 2026, and chapters 6 to 8 of E.070 for the walls. Every number is printed with its article.

- **The push.** V = Z U C S / R x P, with R of 3 and a period of its height over 60. P is all that is drawn over the foot of the walls and says what it weighs, more what is written as `dead`, and 25 % of the live load, or 50 % in classes A2 and B and 25 % on their roof. It goes up the storeys by their weight and height.
- **Who takes it.** Each floor is stiff in its plane and moves and turns as one. Each stretch of wall of 1200 mm or more takes its part by how much it bends and shears, with its columns and the walls that meet it. The push acts at the middle of the weight and 5 % of the width to either side, with 30 % of it the other way at once.
- **What each wall may take.** Half of that, a moderate earthquake, against 0.55 of what cracks it. All of it, a severe one, against what the walls with columns of the storey hold together.
- **The rest.** How much wall with columns there is for its area, how much each storey leans, how high the walls are for their thickness, whether every wall that takes 10 % or more has columns, and whether the building tips.

`from` is where the stretch begins, in x or in y. `held` is how much of it is between concrete columns as near as article 20.1 of E.070 asks: twice the clear height or 5 m, whichever is less. A column counts when it is concrete drawn from floor to floor against the bricks, as in `confined_wall`, at least 150 mm long and as wide as the bricks. A wall that shows `bars` under `needs` has to have them laid along its joints.

## When it does not judge

Only a regular building of up to five storeys and 15 m gets numbers. In any other, or when something is missing, it says "It is not judged, neither well nor badly", why, and in which piece, and each reason is a warning too. That is not a building that fails: it is one that needs an engineer to work it out in another way. It is so when:

- the norm gives no number: S5, S4 in zone 4, a hospital of class A1, and a school or a cinema on S3 or S4 in zone 4 with no measured period of its ground;
- the plan has a corner cut in by more than a fifth both ways, holes over half of a floor, less than half of its width left somewhere, separate parts, or is over four times as long as wide;
- a floor slopes, is in steps, is not of concrete, or rests on beams and columns and not on walls. A roof of light sheet on brick walls is not judged either;
- an upper wall that takes over 10 % of the push has no wall under it, or is off its middle by over a quarter of its length;
- a storey is much softer, weaker, heavier or shorter than its neighbour, or the building turns when it is pushed, by the numbers of tables 11 and 12 of E.030;
- a wall is not square with the others, goes up through two floors in one solid, or stands on something that does not go down to the ground; a storey is under the ground;
- a way has no wall of 1200 mm that goes from floor to floor.

## What it leaves out

Whether its kind of brick may go in a wall that bears: where earthquakes are not the weakest, table 2 of E.070 allows none with big holes or tubes, and hand made ones up to two storeys. The bars of the columns and beams round each wall, and whether there are beams; what the push does to the footings and the soil; the bricks under a window, which make the walls beside it take more; walls pushed on their face, parapets, tanks and fences; the push up and down; the gap to the building next door; columns and posts that stand in the building; a wall that no floor rests on, which is only weighed; and an outer wall that takes less than 10 % and has no columns, which article 19.2 does not allow. A piece whose material does not say what it weighs is missing from P, and `loads` says how many there are.

Other norms, other countries and buildings of frames, concrete walls, steel, timber or adobe are not looked at.
