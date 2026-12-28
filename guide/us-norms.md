# Norms of the United States

Each state and each city adopts its own code and changes it. What the program has is a first look, and it says so each time: ask the building department which code and which edition it takes, and write its changes in norms of your own that rest on these, as `hemaform help own-norms` tells.

What it has no rule for: structure, wind, snow, earthquake, energy, plumbing, electricity and fire. `hemaform loads` works out a first look at the structure with the combinations of its page and not with those of a code of the United States.

## Places open to the public: ADA

```
norms = "ada" for "shop"
```

The 2010 ADA Standards for Accessible Design, read in ada.gov, for new buildings open to the public: `"hotel"`, `"office"`, `"shop"`, `"school"`, `"health"`, `"recreation"`, `"community"` and `"transport"`. They do not rule a private house, so `"house"` is not one of its uses. `hemaform norms` lists its rules with their sections.

A rule sees what a piece measures. Those of `pieces/` measure what follows, except the landing of a ramp and the treads of a `spiral_stair`. A project that copied them before has to copy them again: `hemaform norms FILE` says `not measured` beside a rule that found nothing. Yours can measure them too:

| Measure | What it is |
|---|---|
| `"clear door width, building"`, and `entrance`, `room` or `bath` | from the face of the leaf, open at 90 degrees, to the stop. A `hinged_door` of 900 leaves 787, and the 32 in (813 mm) take one of 926. `into` says what it leads to |
| `"clear ramp width"` | between its handrails |
| `"ramp slope"`, `"ramp rise"` | in percent and in millimetres, from one landing to the next |
| `"ramp landing length"` | that of each landing |
| `"ramp handrails"`, `"stair handrails"` | how many: 0, 1 or 2 |
| `"handrail height"` | to its top, upright from the edge of the steps or from the ramp |
| `"stair riser"`, `"stair tread"`, `"stair headroom"` | in millimetres |
| `"toilet seat height"`, `"basin height"` | to the top of the seat and of the rim |

- A `concrete_ramp` puts its handrail at 1000, over the 38 in of 505.4: give it `rail_high: 900`. The seat of a `toilet` is at 425, under the 17 in of 604.4: give it `high: 410`. The rail on the landing of a stair is drawn as a guard, at 1000, and is not looked at: it is over the 38 in of 505.4 and does not serve as the handrail there.
- A `corner_stair`, a `return_stair` and a `spiral_stair` draw one handrail, and ADA asks for one on each side. Draw the other, and say so with `passed`.
- A `room` for `"passage"` is judged by its width and its height. The space to turn a chair and the space in front of doors and fixtures are not looked at: draw them.
- Where ADA asks it of one door or of one toilet in each room, the program looks at all of them. Let the others go with `passed`, and its reason. In a hotel all the doors to and in the guest rooms need their clear width, by 206.5.3, but those of a shower or a sauna in a room that is not an accessible one.
- Work areas are mostly exempt, by 203.9, and dwellings have rules of their own, in 233: that is why `"industry"` and `"apartments"` are not among its uses, though ADA reaches some of them.
