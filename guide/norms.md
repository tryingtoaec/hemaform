# Norms: the rules of a country

```
norms = "peru" for "house"
```

With a line like this outside the pieces, `hemaform check` and the app also warn about what breaks the norms of that country. Each warning says the norm, the article, what it asks and what there is: `A.010 art. 23.2.c: stair riser at most 180 mm, and here it is 200 mm`. From the terminal it also says which size to change, and where it is measured when no size alone was found to mend it. A file without the line hears of no norm.

Peru is the only country so far, with rules of A.010, A.020, A.120 and IS.010 of its building code, the RNE, and what `hemaform help pipes` tells of, and those of its electrical code in `hemaform help wiring`. The use is `"house"` for one family, `"apartments"` for two or more, `"hotel"`, `"office"`, `"shop"`, `"school"`, `"health"`, `"community"`, `"industry"`, `"recreation"` or `"transport"`. A file has one use.

- `hemaform norms` lists every rule with its article, the uses it is for, the words of the norm in Spanish and the link to its official text.
- `hemaform norms FILE` says which rules of its use are met, which are broken, which are out of range, like the one for a drop of 11 m in a house of 3 m, and which found nothing to measure. `check` ends with the count, and names the measures that no rule asks for or that miss the one they need.
- A thing that is missing gives no warning: without a railing, the rules of guards are only not measured. Read what `hemaform norms FILE` could not measure before you call a project done.

A rule only sees what a piece says it measures. In the library `stair`, `door` and `window` do. A file keeps its own copy of those pieces: one made before has to get the `measure` lines, by copying the pieces from a new file. In a piece of yours, name the measure as `hemaform norms` writes it:

```
piece ramp(a: point, b: point, wide = 1200, rise = 300) {
    let long = length(b - a)
    measure "ramp rise" = rise
    measure "ramp slope" = rise / long * 100
    measure "ramp width" = wide
    along a to b { add across([(0, 0), (long, 0), (long, rise)], -wide / 2, wide / 2) in concrete }
}
```

A railing is a piece of yours too. `guard drop` goes first, because the others need it:

```
piece balcony_railing(a: point, b: point, high = 1020, gap = 100, drop = 3m) {
    let long = length(b - a)
    let n = ceil(long / (gap + 20))
    measure "guard drop" = drop
    measure "guard height" = high - 20
    measure "guard gap" = (long - 20) / n - 20
    along a to b {
        add box(0, -20, high - 40, long, 40, 40) in steel
        for i in 0..n + 1 { add box(i * (long - 20) / n, -10, 0, 20, 20, high - 40) in steel }
    }
}
```

- `guard height` goes from the finished floor to the axis of the handrail, half its thickness below the top, as A.120 measures it; A.010 only says from the floor. `drop = 3m` is only where it starts: write how far one falls in each place, since the height asked for depends on it. `guard gap` is the clear space between bars. On the flight of a stair measure `"stair guard height"`, upright from the edge of a step. On a roof measure `"roof guard height"`.
- Lengths are in millimetres and slopes in percent. A name no rule asks for is not a mistake, but look at it: it may be misspelt, or belong to another use.
- Some rules hold only with another measure, like the height of a guard with its `guard drop`, how far one would fall. Write that one before, in the same piece. Without it the rule judges nothing, and `check` names the one that is missing. With `--json` that text is in `norms`.
- The width of a `door` is that of its opening, frame included. It takes `into`, what it is for: `"entrance"` is the door of a dwelling, `"building"` the main door of any other building, also of one with apartments. `"room"` is for bedrooms, living rooms and kitchens, `"bath"` and `"accessible bath"` for those, and `"shared inner"` for the inner doors apartments share. Without it only its height is looked at. A.010 lets a certified fire door be lower: take the `measure "door height"` line out of a piece for it.
- `window` takes `guarded: true` when its glass below one metre is fixed or has a rail. Its sill counts from the foot of the wall: `on.up` is how high on its face a piece was placed.
- A stair in a dwelling is taken as open on one side, or as two flights with no wall between. A flight between two walls, also one of two with a wall between them, should also measure `"stair width between walls"`.
- In `"apartments"` what the neighbours share has names of its own, like `"shared stair width between walls"`, `"shared guard height"` and `"shared ramp slope"`. Take them for the whole railing: `"shared guard drop"`, `"shared stair guard height"` and `"shared guard gap"`. The ramp ones are for the entrance hall, and for the rest where the building must have a lift; any other ramp uses the plain names. `"outside stair width between walls"` is for the one that only serves two dwellings.
- A ramp rises and runs from one landing to the next. The table of A.120 ends at 720 mm of rise, so split one that rises more in a building it covers; past that only the 12 % of A.010 is looked at.
- Do not measure a `guard` where the norm asks for none, as in a loading dock or a curtain wall.
- What has `existing: true` is not looked at, also inside another piece.

These are some rules and not the whole norm: `0 broken` does not mean that a project complies, and who signs it answers for the rest. The plan of the town, fire, exits and the sizes of rooms are not looked at.

A country is a file of data like `model/peru.blood`. A rule goes in only with its article and its words, read in the official text.
