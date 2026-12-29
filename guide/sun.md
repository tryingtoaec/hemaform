# The sun: shadows and hours of light

```
place = (-12.05, -77.04) north 15 zone -5
```

One line outside the pieces says where on Earth the building stands: latitude and longitude in degrees, south and west negative. `north` is how far north is turned from the top of the plan, in degrees, the same way `turn` goes: 15 leans the arrow to the left. It is true north; a compass is some degrees off. `zone` is the hours of the clock from Greenwich on that day, with summer time if there is any. Without `north` it is 0, and without `zone` it comes from the longitude. A file without a place keeps the fixed light of a drawing.

In a project without a place, Sun (4) asks for it: type a city and click it, or press Enter for the first one, or write a latitude and a longitude, like `-12.05, -77.04`. It goes in the file as the line above, with the `north` the file had, and Undo takes it out. A city brings its usual clock, without summer time.

With a place the shadows follow a day and an hour, and the plan has a north arrow. Sun (4) opens the panel that moves them, plays a day and draws the path of the sun. Day and Year there colour the ground by its hours of direct sun, or the top of the piece that is picked; Year is the average of twelve days, one from each month. The ground is the survey where there is one, and at the height `ground` says, or 0, elsewhere. What is see-through takes no sun away, and neither do hills: only what is built is counted.

`hemaform sun FILE 2026-06-21 door=1200,-500 table=3000,2000,750 @14` prints when the sun rises and sets, the hours of sun at each point and between which hours, the same over the top of piece 14, and the average through the year. A point is x, y and z in millimetres, and lies on the ground without z. The day from sunrise to sunset is looked at 64 times, so in Peru a time is right to about six minutes. Without a day it takes both solstices.

`--sun 2026-06-21T08:00` at the end of `hemaform view FILE --picture OUT.png` draws the shadows of that hour, and `--sun 2026-06-21` the hours of sun of that day.
