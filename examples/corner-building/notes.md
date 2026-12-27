# How four agents made one building

Four agents had the same paragraph, `ask.md`, and one file each. None of them edited a file of another.

| Agent | File | Pieces it answers for |
|---|---|---|
| Structure | `frame.hema` | footings, columns, beams, slabs, stair, two concrete walls, their steel |
| Architecture | `architecture.hema` | brick walls, doors, windows, floors, roof, rooms |
| Services | `services.hema` | water, drains, rain, electricity |
| Sheets | `sheets.hema` | furniture and 18 sheets of A1 |

`base.hema` has what they share: levels, axes, materials, thicknesses. `agreement.md` says in words who does what where two parts meet. `corner-building.hema` only includes the rest.

## Time

| Step | Structure | Architecture | Services | Sheets |
|---|---|---|---|---|
| Agreement, 12 minutes in all | objected | wrote it | objected | objected |
| First design, one after another | 16 min | 11 min | 15 min | about 23 min |
| Second round, the four at once | 11 min | 12 min | 11 min | 14 min |
| Third round, the four at once | 8 min | 12 min | 6 min | 12 min |

An architect, an engineer and a site foreman, who had not designed it, sent it back after the first design and approved it after the third round. The times of the reviews are not in the table.

## Clashes when the parts met

- First design: conduits through two columns, a lamp under a beam, a pipe under a railing, switches in the way of 13 lintels, a sink in the way of a door, three pieces of furniture over outlets. The file that came later moved its own piece.
- First design, 407 clashes at once that were not real: a piece of one file had the name `through`, which another file used for a value. The piece was dropped.
- Second round: 12 between a coat of plaster drawn on the concrete walls and what already stood against them, now a skim that is counted and not drawn; a conduit in a washing machine; a box for rain over one for the sewer; a sink cabinet on a hot pipe; a beam in a strap between footings.
- Third round: none between files. The one who drew the sheets saw a strip without slab over the concrete walls, which `hemaform check` does not look for; structure closed it.
- At the end: 1,535 pieces, no clash, no warning. Of the rules for apartments in Peru that the program holds, 54 are met and none is broken.

## What is not worked out

- **Earthquake.** Only by hand, with 14 % of the weight pushing sideways, for the walls, columns and footings. The beams were not worked out for it. An engineer has to do it whole.
- **Soil.** 200 kN/m² at the depth of the footings is assumed. There is no study.
- **Water.** The street is assumed to give 16 m of pressure. Under the stair there is a place kept for a cistern and a pump, which are not designed.
- **City.** The depth of the rain pipe in the street and the canopy over the pavement have to be confirmed.
- **North** is not known, so the sun was not studied.
- Quantities are net, without waste.
