# Materials, quantities, the cut list and the budget

```
material brick = #b5614a by piece
material concrete = #b9b5aa90
material steel = #4a5058 by weight 7850
```

A material is measured by `volume` unless it says `piece`, `area`, `length`, for pipes and rails bought by the metre, or `weight` with its kilograms in a cubic metre. The area of a solid is its largest side; a sheet that folds or bends in one solid, like a gable, a tray, a tube or a vault, counts all of it laid flat, measured at the middle of its thickness. An edge folded up less than twice the thickness is left out. A colour has six digits; the last two of eight say how solid it is, and make it see-through. From `8c` up it is see-through only while someone looks inside its piece, so concrete shows its steel then and is solid the rest of the time. Glass goes under that, like `#9fc4d080`. Quantities come from the solids, after openings are taken out; each solid of an `add` is one piece, even when it is cut: two boxes joined with `+` in `by piece` bricks are 2 bricks. `use 0.02 of mortar` counts what is not drawn. It goes with the last solid added in the same piece, and an opening that takes a share of that solid takes the same share of the mortar: write it after the solid, since before any it stays whole. Where another piece keeps nothing of that solid, as in `row() * box(...)`, the mortar goes too. `use SOLID of excavation` measures a solid without drawing it. `a + b` puts two solids together and does not melt them into one, so what both fill is counted twice, in `use` and in `add`: write `a + (b - a)`. `check` warns when a piece does it by volume or weight, and says how much.

A material can also say what a cubic metre of it weighs in kilograms, how stiff it is and at what stress it gives, both in N/mm²: `material timber = #c08a4e weighs 550 stiff 9000 strong 18`. Bricks can say `shears` after it, the shear they hold, for [earthquakes](quake.md). `by weight 7850` already says the first.

In the 3D of the window a material looks like what its name says. The name is read word by word between its `_`, and the first word of this list decides:

| In the name | Looks like |
|---|---|
| `brick`, `bricks`, `adobe` | courses of 25 x 10 cm with their joints |
| `block`, `blocks` | courses of 40 x 20 cm |
| `concrete`, `lean`, `stone` | concrete with its pores |
| `plaster`, `drywall`, `gypsum`, `mortar`, `grout` | a smooth wall |
| `timber`, `wood`, `plywood`, `bamboo`, `board`, `boards`, `plank`, `planks`, `siding` | wood with its grain along the piece |
| `steel`, `structural`, `metal`, `iron` | painted metal |
| `aluminium`, `aluminum`, `galvanized`, `copper` | bare metal |
| `sheet`, `sandwich`, `roofing` | corrugated sheet |
| `tile`, `tiles` | tiles of 60 x 60 cm |
| `ceramic`, `porcelain` | glazed and shiny |
| `gravel`, `soil`, `excavation`, `membrane` | loose and rough |
| `grass`, `lawn`, `turf` | grass |
| `hedge` | leaves |
| anything with `glass` that is see-through | glass that mirrors the sky |

So `red_brick` and `brick_18` are both brick, and any other name is plain. What grows can also say so in the name of its part, whatever it is made of: `add box(0, 0, 0, 6m, 450, 1300) in #5f7d4c as "hedge"`. A round solid with a green colour and no material, like those of `tree`, is the crown of a tree, with leaves and gaps between them; with a material it is plain again. A part `as "water"` shines and ripples, whatever its colour, unless it is see-through. While someone looks inside a piece its bricks and tiles are the ones it draws, without the courses. The colour is always the one of the material. The courses are only a look: they do not change where a brick is, nor any quantity.

`hemaform parts FILE` is the cut list. It names every kind of part, how many there are of each size, and what to buy: metres of each section, sheets of each thickness and how many are whole, kilograms of each tube. Write each board, stud and sheet as its own solid, also inside a loop, and it is counted by itself:

```
material timber = #c08a4e
material drywall = #e6e2d6 by area

piece light_wall(a: point, b: point, high = 2440, every = 610) {
    let long = length(b - a)
    along a to b {
        for z in [0, high - 50] { add box(0, 0, z, long, 100, 50) in timber as "plate" }
        for x in 0..long - 50 step every { add box(x, 0, 50, 50, 100, high - 100) in timber as "stud" }
        for x in 0..long step 1220 { add box(x, 100, 0, min(1220, long - x), 12, high) in drywall as "sheet" }
    }
}
```

```
     2  4000 x 100 x 50                 8.00 m    0.040 m³
```

A size is length, width and thickness along the part itself, whichever way it lies; a fourth number is the wall of a tube, and a `rod` through several points is as long as its line, with the size of its section; one that lost part of its section on the way says `cut to shape`. Sizes a millimetre apart are one line. `cut to shape` means it is not a straight length: a slanted end, a notch, a hole. A solid with a colour and no material is not listed.

`amount(PIECES, MATERIAL)` is a number: what those pieces take of a material, `use` included, in the unit of the material, so it can be added. `all("footing")` gives the pieces of a kind, `all("footing beam")` those of two, and `[p]` is one. Like the three lists, it is counted only when a sheet is made: anywhere else it is 0, so do not divide by it without looking, and `use`, `check`, `measure`, `guard`, `free`, `flow`, `cut`, `open` and `page` are refused after it, also inside an `if` or a `for` that comes after it. A note or a table can depend on it, and the name of a view cannot.

```
piece concrete_list(on_sheet = "S-01", at: point = (400, 300)) {
    let rows = [["Element", "Concrete, m³"]]
    let sum = 0
    for kind in ["footing", "beam", "slab"] {
        let much = amount(all(kind), concrete)
        rows = rows + [[kind, fixed(much, 2)]]
        sum = sum + much
    }
    table rows + [["Total", fixed(sum, 2)]] as "Concrete by element" on on_sheet at at
}
```

`hemaform export FILE OUT.csv` writes the same list for a spreadsheet, with one row for each size of part: part, material, count, length, width, thickness and wall in millimetres, round or not, how many are cut to shape, metres, amount and its unit. What `use` counts goes in rows called `not drawn`, so the amounts of a material add up to what `hemaform check` says. It is separated by commas, with a point for decimals.

## What it costs

```
currency = "S/"
price concrete = 420
price brick = 1.20
```

These figures are only an example: the program knows no prices, so write your own. `price` is what one unit of a material costs, in the unit it is measured by, and goes under the `material` line. `currency` is only what is written beside the total. Prices can go in a file of their own, `prices.hema`, that the project includes after its materials. Neither line changes a quantity.

`hemaform budget FILE` multiplies the amounts that `check` says by those prices and adds them up. A material without a price is named as such, and the total then says that it is only that of what has one; `0` is a price. Each cost comes from the amount as it is written, rounded to cents, so the table adds up by hand. `hemaform budget FILE OUT.csv` writes it for a spreadsheet: material, amount, unit, price and cost.

`budget_table(on_sheet: "A-05", at: (20, 400))` is that table on a sheet, and the set that `hemaform sheets` makes brings it when there are prices. Inside a piece, `costs()` is its list: `[material, amount, price, cost]` for each one and a last row with the total, all of them texts. The page of `hemaform export FILE OUT.html` has the budget under the quantities, and in the window Materials ends with what the pieces picked cost, or the whole project. There is no labour, tax or waste in it unless the prices have it.

`detailed` is true when someone looks inside a piece and when quantities are counted. A piece draws one block while it is false and everything it is made of when it is true. While a piece is open, pointing at a part lights it up and says its name and size.
