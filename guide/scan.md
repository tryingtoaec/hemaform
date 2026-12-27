# Scan: from a video to a cloud in metres

`hemaform scan cloud MODEL FRAMES OUT.ply [PIXELS] [RECORDING]` turns the frames of a video, and where the camera was for each of them, into a cloud of coloured points. `MODEL` is a COLMAP model, binary or text, and `FRAMES` the folder its image names are read from. Pinhole, radial and OpenCV lenses are read. `PIXELS` is the width the frames are matched at, 1200 if it is left out and 2048 at most. It needs `ffmpeg` on the `PATH` and a graphics card that wgpu can compute with; `HEMAFORM_GPU` names the `libwgpu_native.so` when it is not in `~/.local/share/hemaform/wgpu-29/lib`.

The points are in the coordinates of the model, so they have its scale and its up, which are arbitrary until something measured is put in. Each one has its place, its normal and its colour, in a binary PLY that CloudCompare, MeshLab and Blender open.

The card finds a depth and a slope for every pixel of every frame by comparing it with up to eight of the 32 frames on each side, then keeps a point where other frames find the same surface:

- A point seen from directions 4 degrees apart or more needs two other frames, from 2.5 degrees three, and from 1.5 degrees four. Below that it is left out, so what is far from the walk, or was only filmed turning on the spot, comes out thin or not at all.
- Surfaces seen almost edge on, pixels with nothing to tell them apart (a clear sky, a blank wall), depths their neighbours do not share and pixels that touch bright sky are left out. Pure white paint can be taken for sky.
- A surface already given by one frame is not given again by the next.
- Where the walk saw a place more than once, the better view wins. The expected error of a point comes from how far it was, how wide apart the frames that found it stood, and how low they looked: seen from far and low, grass is its tips and not the ground. A point is given up when one with half its error or less lies on its own line of sight, within what it could be wrong by. For an uncertain depth from less than 4 degrees apart, a better surface between it and the camera can rule it out from farther away. A single point or a wire does not count as that surface. Two equally good views both stay, so misplaced cameras can still give two layers.

A phone reads a frame row by row, and a camera that turns meanwhile bends it: at 12 degrees a second, the last row of a frame 1200 pixels wide is 4 pixels off the first. `RECORDING`, the folder of the camera of Hemaform for the same video, undoes that turn with the gyroscope, read as `metres.txt` says. It only goes with a model that `hemaform scan metres` solved with that recording, and is refused with any other, where it would do harm. Give it whenever there is one: on one walk of five minutes such a model kept 10.6 million points with it and 7.7 without. What the camera travels while a frame is read is not undone.

Frames are read one at a time and at most 97 stay on the card. Hemaform writes the points to a temporary file beside `OUT.ply` and replaces the old cloud only after choosing the best points across the whole walk. Allow room for both.

Run the same command with the same output path to reuse work in `OUT.ply.cache`. If the inputs and finished cloud are unchanged, Hemaform leaves the file alone. If the output is missing but all its sections are present, Hemaform rebuilds it without decoding images or using the graphics card.

A section also depends on the pictures it looks into on either side: changing one picture, camera pose or lens can cause neighbouring sections to be rebuilt. Changing the width affects the whole walk. The cache keeps up to 8 GiB of sections per output, skipping individual sections larger than 256 MiB. You can remove it between runs. Set `HEMAFORM_CACHE=off` to read and write no cached matches or sections.

## Cameras from a video

`hemaform scan poses VIDEO FOLDER [LENS] [RECORDING]` finds where the camera was in the sharp frames of a video of a walk. The result is a model in COLMAP's binary format in `FOLDER/models/0`, the frames are in `FOLDER/frames`, the same ones 1600 pixels wide in `FOLDER/small`, and each step says how long it took. COLMAP itself is not needed.

`hemaform scan follow` stops after following corners on the graphics card. It writes their paths to `FOLDER/tracks.txt` and a compact picture index to `FOLDER/looks.bin`. It can save an extra frame from the same pass when too few corners carry across the gap. The index suggests places you may have returned to; it does not by itself move a camera.

`RECORDING` is the folder of the camera of Hemaform for the same video. Give it whenever there is one:

- The gyroscope tells the card where to look for each corner in the next frame.
- The gyroscope and the accelerometer give a first path in seconds, held level by gravity along the way and, when there are positions, loosely in shape by GPS. One adjustment of pictures and sensors turns it into a placing in metres with z up. The rolling of the shutter is undone from the start.
- That placing says which frames look at the same ground at different times, and how a piece of ground seen in one looks from the other. The card searches for those pieces, bent to the other view, about a metre around where they should be, and three metres where that finds nothing. What a walk is off when it comes back is spread along it, and a second and a third adjustment close it.
- The scale comes from the accelerometer and GPS, and was between 2 and 10 % small on the walks where it was checked. `hemaform scan metres` corrects it with the sheets.

To check a return, Hemaform fits a correction on one set of patches and checks it against patches held back in other parts of the picture. If those disagree it keeps the old path.

Without `RECORDING`, or when the sensors cannot start the path, Hemaform uses the pictures alone. It compares local patches in both directions on the graphics card where tracks are weak or the walk appears to return, and checks the geometry before adding matches. It starts from two views with parallax, checks the frames between them and grows the path in both directions. A turn in place is not enough. Only cameras it can place are written. Without a scale reference the distances are not metres.

`hemaform scan place FOLDER LENS [RECORDING]` places the cameras again from what `hemaform scan follow` or `hemaform scan poses` left in `FOLDER`, without following the video again. The points come out grey. The median and 95th percentile of reprojection errors say how well points fit the pictures in pixels, not how accurate heights are in metres.

`SPACING%`, 4 unless you say it, is how far the picture moves between two chosen frames, as a part of its width.

`LENS` is a text file with one value a line: `ancho` and `alto` (the size of the video in pixels), `f`, `cx`, `cy`, `k1`, `k2`, and `camara`, the folder its frames go to. Without it the lens is guessed and refined, and the cameras are less sure.

It needs `ffmpeg` and `ffprobe` on the PATH and `libwgpu_native.so` of wgpu-native 29 (at `HEMAFORM_GPU`, or `~/.local/share/hemaform/wgpu-29/lib/`). It does not download weights or run an external matcher.

## Seeing how it goes

`hemaform view walk`, with the folder given to `hemaform scan poses`, shows in a window how the work is going: the frame being followed with its corners and where they came from, then the path of the camera over the land with its points, the frames that recognise an earlier place joined by an arc, the moment it goes into metres, and the dense cloud as it fills. It can be opened late or closed at any time. Drag to turn, the wheel to come closer, F to go back. When all is done, Space plays it again.

It says the step, its counts and the time since the start. The time left is of this step only, from its own pace once there is one and from other runs before that; when neither holds, it says nothing. Without metres it shows no metres.

`hemaform scan poses`, `hemaform scan follow`, `hemaform scan metres` and `hemaform scan cloud` tell what they do in `walk/progress.hemarun`, a line of small records that is only added to. `metres` and `cloud` add to it when it is beside the folder of the frames, and otherwise write nothing. If it cannot be written the work goes on without it. It holds the paths of the video and the frames. Telling took 0.14 % of the time of `follow` and 0.03 % of `cloud`; the window uses the card too, some 20 frames a second.

`hemaform scan progress walk walk/progress.hemarun walk/metres walk.ply walk.mp4` makes that file for a run from before it existed, from what it left. The hours are those of its files and its log. Instead of `walk/metres` it takes a `frame.txt`.

### A film of it

`hemaform view walk --film OUT.mp4 [WIDE TALL] [SECONDSs] [--from SECOND]` makes a film to share of a finished run, on paper, at 1920 x 1080 and 60 frames a second unless you say another size. `1080 1920` is for a phone. It rides the video at twice its speed, from `SECOND` or from where the camera looks farthest, leaves it, draws the path, bends it into metres and fills the cloud. Two more options tell more of the way, and it is as long as what it has to tell:

- `--field FILE.hema` goes on to the ground. The file needs a `survey` with the same origin as the cloud, a `land` with an edge, a `profile` and a `platform`. The cloud sinks into that land, its contours are drawn, the profile is cut and the platform is dug and filled from side to side. Every figure is the one the program gives: draw another platform and the film counts that one.
- `--phone CLIP.mp4` opens with a clip of the screen of the phone, 20 by 9 and 60 frames a second. End it at `SECOND` and the film dives into the picture and rides on.

`--at SECOND` writes one picture of the film as PNG instead, and `--at 1,4.5,9` with `OUT-%02d.png` writes several.

It writes no names of files, coordinates or places, but it does show the video: look for people, plates and houses before sharing it. It needs `ffmpeg` on the `PATH`, and the frames, the cloud and, for a smooth ride, the video where they were.

## Metres from printed sheets

A model made from photos has a shape but no size and no up. `hemaform scan sheets MODEL FRAMES` gives it both from sheets of paper lying on the ground: AprilTags of the 36h11 family, numbers 1 to 24, each with a black square 160 mm wide and white around it. `MODEL` is a COLMAP model folder, text or binary, and `FRAMES` the folder of its images.

It finds the sheets in every frame, places each one in the model from all the frames that see it, and writes two files into `MODEL`:

- `frame.txt` puts the model in metres with z up. `hemaform scan cloud` applies it when it is there, and refuses it when it was made from another model.
- `sheet-pairs.txt` lists pairs of frames far apart in time that see the same sheet, for closing loops.

It prints each sheet with its side as measured, the angle it was seen across, and the distances between sheets. Sheets seen from wider angles weigh more, since a sheet glanced at from one spot has no certain depth. The scale comes with its uncertainty, which is how much the sheets disagree, those left out too: a model can grow or shrink along a long walk, and more sheets do not average that away. A number found in two places is reported as such, not averaged: a sheet was moved or printed twice, or the model drifted between the two visits. Up comes from the camera held level over the walk, the upright edges in the frames and, loosely, the sheets, since ground is uneven.

To measure well, walk around each sheet: move a couple of metres sideways while it stays in view, and pass the first one again at the end. A sheet seen whole, sharp and at least 40 pixels wide is usually read, also lying flat and seen from standing height a few metres away.

`frame.txt` is lines of words:

```
hema frame 1
model 705 images 81624 points
scale 4.238
rotation r11 r12 r13 r21 r22 r23 r31 r32 r33
shift x y z
scale_doubt_percent 2.06
up_doubt_degrees 0.67
sheet 3 1 1 5 160.3  0.000 0.000 0.000  ...
```

A point `X` of the model is at `scale * rotation * X + shift` metres. The origin is the centre of the lowest numbered sheet and x points from it towards the next one. Each `sheet` line is its number, which of the places of that number it is, 1 if it counts for the scale, how many frames see it, its side in millimetres, its centre, and its corners in the order top left, top right, bottom right, bottom left of the printed page, all in metres.

Each line of `sheet-pairs.txt` is two image names (a space in a name is written `%20`), the number of the sheet, 1 if the model puts both sightings in the same place and 0 if not, then the four corners of the sheet in the first image and in the second, as x and y in pixels with the centre of the first pixel at 0.5.

## Metres along a whole walk

A model from pictures alone bends: its scale wanders as the walk goes on, and nothing says what is up. `hemaform scan metres MODEL FRAMES OUT [RECORDING]` bends it back. `RECORDING` is a folder of the camera of Hemaform, with the accelerometer and the gyroscope of the same video. It solves again for every camera and every point, so that they fit the pictures, the sensors, the 160 mm of each printed sheet and, loosely, the GPS. It undoes the rolling of the shutter with the gyroscope, and finds by itself the lens, the time the picture takes to be read, and the scale errors of the gyroscope and the accelerometer, which reach 4 % in a phone. The model has to come from `hemaform scan poses`, whose `motion.txt` says which frame of the video each picture is.

`OUT` gets a COLMAP model of the same frames and points, in metres with z up, that `hemaform scan cloud` takes as it is. `metres.txt` says for each ten seconds how far the camera went, and how sure its scale and its vertical are. It also measures each sheet, and says how many centimetres apart its passes lie: more than a few is a path that does not close. It never claims better than 1.6 % and 0.04° with sheets and sensors, 2.5 % with sheets alone and 8 % with sensors alone: that is how far off sheets left out of a real walk came, and how small one came without any. `misfit of the sensors` is about 0.5 when all is well; above 2, distrust the result. Nothing is written when the parts do not fit.

Begin a video by turning the phone every way, keep walking, and pass the first sheets again at the end. Turning on the spot gives no scale. Without `RECORDING` only the sheets give metres: the scale is good near them and less so than it claims in between, and `hemaform scan sheets` still has to say what is up.

## One map from many takes

A plot filmed in several walks, on different days, becomes one map that grows take by take:

```
hemaform scan poses monday.mp4 monday
hemaform scan metres monday/models/0 monday/frames monday/metres monday/recording
hemaform scan join field monday
hemaform scan join field friday
```

A take is a folder with the `frames` and `motion.txt` of `hemaform scan poses` and the binary model of `hemaform scan metres` in `metres`. With a recording, put it or a link to it in `recording`: it gives the GPS, the date, and what is needed to undo the rolling of the shutter. Without sensors run `hemaform scan sheets` on `metres` first, which gives it an up. A `date.txt` with one line dates a take that has no GPS.

Hemaform looks for overlapping views using positions and, when available, the picture index. It matches patches against takes already in the map and sets each new take down by points both saw: ground, walls and objects, never the sheets. Then the takes that touch are adjusted together in pieces of a few metres, each kept level and continuous with its neighbours. Printed sheets hold the scale. A sheet found in the same place in two takes is shared; one that moved is another sheet, and `hemaform scan join` says by how far. Hemaform reuses previous matches for unchanged pairs of pictures.

One in four of the shared points is kept out of the adjustment and used to judge it. Each side places those points on its own, and most of them have to land within 25 cm of each other, wrong matches included. If not, the take is refused with its numbers and the map stays as it was. The median and 95th percentile of the height differences measure agreement between passes. Both passes can share the same error, so this is not an absolute accuracy claim.

Joining a take with the same folder name replaces it. `hemaform scan unjoin MAP NAME` takes one out and lets the others go back to what they say without it.

A take that by GPS looks at nothing within 15 m of the map starts a zone of its own, placed by GPS and gravity alone. `hemaform scan join` and `map.txt` call it APPROXIMATE and say how doubtful it is, often ten metres and several degrees: never measure from one zone to another. Inside a zone everything is measured. A later take that sees both zones ties them, and the GPS is no longer used for that. `map.txt` holds metres from the first take and no coordinates of the Earth.

In `MAP`, each take keeps its own folder with its date and a `model` in the coordinates of the map; `hemaform scan join` prints the `hemaform scan cloud` line for each. `hemaform scan share FOLDER CLOUD.ply...` then gives every spot of ground to the cloud that has most points there, so overlapping clouds do not double it, and writes each one and `all.ply` in `FOLDER`. Coordinates are those of the first take: metres, z up.
