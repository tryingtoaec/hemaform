# Write your own norms

The rules of a country, a city or a client are text, in a `.hema` like any other. This is a whole one:

```
norms "river" for "house", "office" {
    book "River" = "Rules of the river district", "2025", "https://example.org/river"
    rule "River 2.1": "stair riser" at most 7.75in
    rule "River 3.1" for "house": "ceiling height" of "room", "passage" at least 2.4m
    rule "River 3.2": "ramp slope" at most 1:12 with "ramp rise" over 6in
    rule "River 4": "guard height" at least 1m with "guard drop" over 750mm
        says "Guards where one can fall"
    leaves "structure", "wind"
    says "Each town changes them: ask yours"
}
```

Keep it in a file of its own, include it, and ask for it below:

```
include "river.hema"
norms = "river" for "house"
```

- `book` is a short name, the title, the edition and the link of where the rules are written. The link can be left out. There can be several.
- `rule` begins with what each warning cites, the name of a book, a space and the article. After `for` go the uses it holds for, some of those of the first line; without it, all.
- What it measures is a name that a piece measures, like `measure "stair riser" = riser`, or one that rooms have by themselves: `"ceiling height"`, `"width"`, `"room area"`, `"daylight"` and `"fresh air"`. A rule for rooms says which after `of`, by their `use`: without it, it looks at no room. `hemaform help norms` lists the names that the pieces have. Any other name works when a piece of yours measures it.
- The limit is `at least`, `at most` or `less than` a size, `180mm`, `2.4m`, `7ft 6in` or `7.75in`; a share, `8%`; a slope, `1:12`; an area, `6.5 m²` or `70 ft²`; or a plain number, to count things. The size always says its unit: here 180 alone counts 180 things. Give it in the unit of what is measured: a slope is a share, `"ramp slope" at most 80mm` would be read as 80 %. Written in feet or inches, its warnings say both: `at most 7 3/4 in (196.9 mm), and here it is 8 in (203.2 mm)`.
- `with` makes it wait for another measure of the same piece, written before: `over` so much, `from` so much on, `up to` so much, or two of them.
- `or` makes the limit grow: `at least 1.2m or 5mm x "people" up to the next 600mm`. By stretches, `at least 2.1m or 0.3 x "light well height", over 18m 2.7m + 0.15 x "light well height"`.
- `says`, below a rule, is its text, for `hemaform norms`. Copy it only where the norm may be copied. Else say in your words what it is about.
- `leaves` is what these norms do not look at, and `says` alone what whoever reads the answer has to know. `check` repeats both each time.

## One that rests on another

A city takes the code of its country and changes some of it. So does a client:

```
norms "mill" on "river" {
    book "Mill" = "Changes of Mill Town", "Ordinance 12 of 2026"
    without "River 4"
    rule "Mill 9": "guard height" at least 42in with "guard drop" over 30in
}
```

It has all the rules, books and uses of the other. `without` takes out an article, or only one of its measures, `without "River 4" "guard height"`. The norms it rests on are written above it, or are those of the program: `"peru"` and `"ada"`.

## What to look at before you trust it

- Read each number in the official text, and write its article and its edition. A number from memory is a guess with a citation.
- Try each rule with a piece that breaks it and one that meets it. A name with a mistake breaks nothing: `hemaform norms FILE` says `not measured` beside it.
- It is a list of limits, and not a whole norm: it reads no exception, and `0 broken` does not mean that a project complies.

`model/peru.blood` has those of Peru written like this. What is worked out and is not a limit of one measure stays inside the program and only goes with `"peru"` and the norms that rest on it: the tables of drains, water and wires of `hemaform help pipes` and `hemaform help wiring`. The steel of `hemaform help steel` and the walls of `hemaform help loads` are worked out the same way for everybody, and name their articles only when the file asks for `"peru"`. A `quake` line asks for E.030 and E.070 by itself.
