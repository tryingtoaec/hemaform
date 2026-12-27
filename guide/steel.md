# Steel: whether the bars of a concrete beam are enough

`hemaform loads` works out how much steel a beam of reinforced concrete needs and compares it with the bars and stirrups that are drawn. It follows the E.060 of Peru, for weight only: no earthquake and no wind. In Peru the earthquake often decides, so a beam that passes here is not finished.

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

Its other sizes are those of the bars: `bar`, `across` and `up` for the long ones, `tie`, `every`, `close` and `zone` for the stirrups, and `strong` for the concrete. When a frame of columns holds the beam instead, write your own piece: the beam and its columns as a `member` with the number, and a `support` under each column.

## What it prints

```
concrete that bends            at     kN m   needs     has    holds    use  under 1.4 dead + 1.7 live, at its worst
                               mm              mm²     mm²     kN m
beam@one bottom              2500    65.98     556     397    48.23   1.37
beam@one shear                625  40.22 kN of the 165.55 it holds, 56.29 of them without stirrups: 0.24
```

`at` is how far along from `a`. `bottom` is where the load pulls the underside and `top` where it pulls the top, as over a support in the middle or in a cantilever; each is there only when it happens. `needs` is the steel that moment asks for, and `-` when more steel would not do and the section has to grow. `has` is what a cut there goes through, on the side that is pulled. Over 1 in `use`, or with anything below missing, the beam gets a warning with its article.

## How it gets there

- **The load** is 1.4 dead + 1.7 live, by 9.2.1, with every floor loaded at once.
- **The bars** are the solids of the same piece whose material weighs 7000 kg/m³ or more, as `detailed` draws them. A bar longer along the beam than the beam is high is a long bar, and the rest are stirrups. All are taken as steel of 420 MPa. Bars that another piece draws are not seen.
- **Bending** is 10.2: a = As fy / (0.85 f'c b), and it holds 0.9 As fy (d - a / 2). `d` goes from the pressed side to the middle of the bars that are pulled. The bars of the pressed side are not counted.
- **The most steel** is 0.75 of the balanced one, by 10.3.4. What is over it is not counted, and it warns.
- **The least steel** is 0.22 √f'c / fy of the section, by 10.5.2, and the beam holds 1.2 times what cracks it, by 10.5.1. Neither is asked when there is a third more steel than the load needs, by 10.5.3.
- **Shear** is 0.85 (0.17 √f'c b d + Av fy d / s), by 11.3.1.1 and 11.5.7.2. The stirrups count up to 0.66 √f'c b d, by 11.5.7.9, and up to 0.33 when they are farther apart than a quarter of `d`, by 11.5.5.3. It is looked at from `d` away from the middle of each support on, by 11.1.3. That article asks for a support that presses the beam from under: where a beam hangs from the side of another, or a big load lands next to the support, judge the shear there by hand.
- **Stirrups** are no farther than half of `d` nor 600 mm, by 11.5.5.1, and have at least the steel of 11.5.6.2. Where the shear is under half of what the concrete holds alone they are not asked, nor in a beam up to 250 high where the concrete alone is enough, by 11.5.6.1.

A beam of 250 x 400 with two bars of 15.9 mm at 60 mm from its underside, on two supports 5 m apart, with 800 kg/m of dead load and 400 of live, to check it by hand: it weighs 240 kg/m, so 1.4 (240 + 800) + 1.7 x 400 = 2136 kg/m, 20.95 kN/m, and 20.95 x 5² / 8 = 65.5 kN m. The bars drawn weigh the rest, up to 65.98. The two bars have 397 mm², a = 397 x 420 / (0.85 x 21 x 250) = 37.4 mm, and they hold 0.9 x 397 x 420 x (340 - 18.7) = 48.2 kN m. It is not enough, and 556 mm² would be.

## What it leaves out

The earthquake and the wind. How far the bars go into their supports and where they lap, how far apart they are and how much concrete covers them. Sag and cracks: the sag printed is that of a section without cracks, and the real one is several times more. Twist. Where a wide floor presses the beam as one piece with it, the T that they make: it takes the beam alone, which asks for a little more steel. A hole that crosses the beam. Loads on one span and not on the next, which can bend a beam of several spans more. What `loads` says that arrived on a beam after it was worked out. A beam steeper than 15° and a column are not judged, nor is anything that is pressed along its line. The steel of slabs, ribs, walls and footings is not looked at yet.

It is a first check, for an engineer to work out and sign. `hemaform norms` has the words of each article and its link.
