# Sizes: what to begin with in reinforced concrete

`hemaform size` proposes the size of a slab, a beam, a column or a footing before it is drawn, from its span and what it carries. It needs no file. It says how it got there, which articles it read and what it did not look at.

```sh
hemaform size ribbed_slab span=4.2m ends=1 dead=200 live=200
hemaform size concrete_beam span=5m ends=2 takes=4.2m dead=550 live=200
hemaform size concrete_column takes=42 dead=650 live=200
hemaform size pad_footing takes=42 dead=650 live=200 soil=150 column=250
```

The first one answers `ribbed_slab with thick: 250, topping: 50, rib: 100, block_wide: 300`: the names are those of the piece in `pieces/structure.hema`, so they go into it as they are.

| Say | For | What it is |
|---|---|---|
| `span` | slabs, beams | between the middles of its supports, in mm unless it says `m` |
| `ends` | slabs, beams | how many of its two ends go on over another span: 0, 1 or 2. 0 when it is not said |
| `arm` | slabs, beams | a cantilever, in place of `span` |
| `other` | `solid_slab` | the other span, when a beam holds each of its four sides. Then both are clear, from beam to beam |
| `dead` | all | kg/m² of floor that is always there, without the piece itself. For a slab, floors and partitions. For a beam, the slab too. For a column or a footing, all that comes down |
| `live` | all | kg/m² of its use: E.020 gives 200 in a house and 100 on a flat roof |
| `takes` | beams | the width of floor that rests on it: half of the span on each side |
| `takes` | columns, footings | the m² of floor that rest on it, those of each storey added. When a roof and a floor carry differently, `dead` and `live` are their average |
| `soil` | `pad_footing` | what the soil study lets it be pressed, in kN/m²: 1 kg/cm² is 98 |
| `column` | `pad_footing` | the side of its column. Without it, the one it would propose |
| `concrete` | all | its f'c in MPa, 21 when it is not said: 21 is 210 kg/cm² |

A slab or a beam without `dead` and `live` gets its size from the span alone, and says so. Work from the top down: the weight the slab answers with goes into the `dead` of the beam, and that of the beam, shared over the floor it takes, into the `dead` of the column. The middle one of three supports takes more than its half of each span, 5/8 of each when the two are alike: give what holds it a quarter more in `takes`, once for each way in which it is the middle one. The column itself weighs 2400 kg/m³ more.

## How it gets there

The norm is the E.060 of Peru, with weights of the E.020. Each answer lists the articles it read, and `hemaform norms` has their words and links. Nothing comes from a rule of thumb: what no article says is left out.

- **Slabs and beams** begin with the span over the number of table 9.1, the height that spares working out how much they sag. The table is only for what does not carry or touch walls and finishes that a sag would crack: with partitions of brick on it, the engineer works the sag out. Then they grow until they hold their load. The bending is that of an even load on one span, or on two equal ones, whichever is worse: load × span² / 8, and 5/8 of the load in shear. The strength is that of 10.2 with steel of 420 MPa and the most of it that 10.3.4 allows, so a beam that only just holds is full of steel, in two layers of bars, and the answer says it: a higher one needs less. A slab has no stirrups.
- **`ribbed_slab`** is one of the four whose weight the E.020 gives, of 170, 200, 250 and 300 mm, with ribs of 100 every 400. Past them it says so.
- **`solid_slab` with `other`** follows 9.6.3.3 for beams more than twice as stiff as the slab.
- **`concrete_beam`** is at least 250 wide of concrete of 21 MPa or more, and a quarter of its height, as 21.5.1.3 and 21.3.2.1 ask of the frames that hold an earthquake.
- **`concrete_column`** is square, pressed at its middle by the weight alone, with bars of 1 % of its section. It is at least 250, as 21.6.1.2 asks. Bending is left out, and it often decides: take it as the least it can be.
- **`pad_footing`** is square, with its column at the middle. Its area comes from the load as it is and from its own weight, by 15.2.2, and its height from the shear of 11.12 and the 300 mm over the bars of 15.7. A column too small for the load is refused. The earth on top of it counts only when `dead` has it.

Sizes go up to the next 10 mm in a slab and 50 mm in the rest, bars are taken as 12.7 mm in slabs and footings, and the middle of those of a beam as 50 mm over its cover. The height of a beam is the whole of it, with the slab poured on it: where the slab is drawn over it, take its thickness off `high`, or stop the slab at its sides. Those are choices of Hemaform and not of the norm. A very short span gives a slab or a beam thinner than anybody would build, since no article read here says how thin it can be.

The steel, the earthquake, holes and loads at one point are not looked at. It is a size to begin with: an engineer works it out and signs it. `hemaform loads` then judges the steel drawn in beams, ribbed slabs and footings: `hemaform help steel`.
