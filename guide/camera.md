# The camera: filming the site and sending it to the PC

## From phone to project

Open **Hemaform** without a file. **Projects** lists recent work. Press **P** for **Phone**, or **Ctrl+O** to return from a project.

1. On a trusted Wi-Fi network, choose **Connect** if offline, then **Pair** (Q). Scan the private code with the phone and choose **Conectar la cámara a esta PC**. Leave Hemaform Camera open when not filming. It sends recordings automatically.
2. Choose **Process** on a verified recording. The original movie, its frame times and sensor readings belong together; a movie alone is not enough. Uploading never starts reconstruction. Jobs run one at a time and survive closing the window. Use **Stop** to free the card and **Retry** to reuse completed steps.
3. Choose **Open** for the cloud and its ground in one editable project. Each recording gets its own folder, suitable for `hemaform scan join`. A failed scale check stops before the dense cloud. Sensor-only scale is not a surveyed distance.

From a terminal, `hemaform scan RECORDING OUT` does the same as **Process**. `RECORDING` is a folder with the files of one take under their own names, like `video.mp4` and `sensors.csv`. Run it again to go on from the last finished step.

The Linux desktop needs what `scan/build.sh` leaves in `dist` and the program `hemaform`, all beside `hemaform-view`, and `phone/build.sh` for pairing. It uses a systemd user session, Bash, iproute2, curl, qrencode and flock. The receiver uses Wi-Fi port 4097 and leaves 20 GB free. By default recordings go under `~/.local/share/hemaform/recordings`, with projects in `Hemaform` there. The bridge keeps its receipts and destination in `~/.local/share/hemaform/bridge`. The bundled lens is for the POCO M5s main camera in Hemaform Camera; set `HEMAFORM_LENS` to an absolute calibration file for another camera.

## Photos and videos of the site

`hemaform scan bridge STATE ADDRESS PORT FOLDER KEEP_GB` receives what a phone filmed, over the Wi-Fi of the house. The phone opens `http://ADDRESS:PORT/TOKEN/`, picks files and sends them in pieces of 8 MB, each with its CRC-32. A cut, a locked screen or a page opened again costs the pieces that were on their way, no more. A file is called `NAME.incompleto` until every piece is there and has been read back from the disk; then it takes its own name, or the next free one, and a line with its SHA-256 goes into `STATE/llegadas.txt`.

`STATE/token` holds the word in the address, 16 letters or more. Uploaded files cannot be listed or read back. Anyone with the link can download the published terrain map, including its location. The receiver stops accepting files when less than `KEEP_GB` would be left on the disk. `HEMAFORM_PAGES` is the folder that `phone/build.sh` makes, `dist/phone`. The traffic is plain HTTP, so use it on a network you trust. The page speaks Spanish.

## A camera that measures

`camera` is an Android app that films the land with the motion sensors on the same clock as the frames, so the video can be turned into a point cloud with real sizes. It is written in Blood, has no Java, and speaks Spanish. `camera/build.sh` makes `dist/camera/hemaform-camera.apk`, signed with a key it keeps in `~/.local/share/hemaform/android/llave/`, so every build installs over the last one. It needs the Android NDK, build tools and platform under `~/.local/share/hemaform/android`, or wherever `HEMAFORM_ANDROID` says, and a JDK for `jar`, `keytool` and `apksigner`.

### Install

With wireless debugging or a cable, `adb install -r dist/camera/hemaform-camera.apk`; MIUI also wants *Install via USB* switched on in the developer options. Without either, the build leaves the APK beside the page of `hemaform scan bridge`, which then offers *Instalar la cámara Hemaform*: tap it on the phone and let the browser install apps.

Then tap *Conectar la cámara a esta PC* on the same page. The app shows the address and keeps it only when *Guardar* is tapped, since every take will go there. It can also be pasted, shared to the app as text, or typed. The address with its token stays in the private storage of the app.

| Permission | What for |
|---|---|
| Camera | filming |
| Precise and approximate location | `location.csv` |
| High sampling rate sensors | more than 200 samples a second |
| Internet | sending takes to the bridge, over plain HTTP |
| Vibrate | warnings when he is not looking at the screen |

### Record

Hold the phone sideways for a wide strip of ground, or upright to fit the foot and crest of a bank in one picture. Let the controls turn before tapping the red button. The screen and playback orientation stay fixed until you stop. To change orientation, start a new take. The preview fills the screen; the video keeps the edges that do not fit.

Choose *Zona* (1 to 5) before starting. In portrait the map is at the top right and the red button at the bottom. Walk past the same ground from another side: turning the phone in place gives no new baseline.

- The dashed line is the horizon, worked out from gravity. Between the two marks at the top the camera looks 10 to 20 degrees down, the line is green, and the ground ahead is in view. Outside them it says *más abajo* or *más arriba*.
- For the first seconds it asks to turn the phone every way, which is what gives the sensors a scale.
- The edge of the screen turns yellow and then red when turning smears the picture, from 3 pixels of 4K: `turning speed × exposure × focal length`. In the sun that is a fast turn; in the dark, almost any.
- After half a minute *Inicio* points to where the take began and says how many metres away it is.
- The small map fills in as he walks. See below.
- Warnings about turning, walking faster than 1.5 m/s by GPS, darkness, space, battery and heat are also a vibration of 80 ms, at most one every four seconds. `events.csv` says when, because it shakes the sensors.

It records 4K at 30 frames a second in HEVC at 50 Mbit/s, about 375 MB a minute, with a key frame each second. Exposure is manual: 1/120 s or shorter, more ISO before more exposure, and up to 1/60 s only when it is really dark. Focus stays at the hyperfocal distance the lens reports, the same in every take so the lens can be calibrated once. White balance settles on the scene for one or two seconds and is then locked. Stabilisation, noise reduction, sharpening and distortion correction are off.

The recording is closed properly when space or battery run out, when the camera fails, and when another app or a call comes to the front.

### Where to film next

On the same Wi-Fi as the paired PC, open *Tomas → Terreno PC → Actualizar*. Once it says *Al día*, tap *Mapa*. Tap a gap to zoom in, then tap again for the whole site. The last good map stays on the phone offline. It opens even without a GPS fix or any recordings left on the phone.

- **Red · Huecos:** gaps inside the measured area, including places where the surface was interpolated. Film across them from two sides.
- **Yellow · Revisar:** weak ground measurements. Try a different angle.
- **Green · Medido:** better supported ground, not a guarantee of survey accuracy.
- **Dark:** no data outside that footprint. The phone does not know the property boundary.

Near the site with a recent GPS fix, the small map switches to *PC*. Tap it to switch between the PC terrain and *Toma*, the phone's estimate. The cyan trail on *PC* is the current walk, not new measurements. If GPS is weak or you leave the area, the phone falls back to *Toma*. Allow several metres for GPS drift.

The desktop offers the last successfully placed recording after **Process**. To pin a joined site instead, run `hemaform scan coverage GROUND.land METRES RECORDING STATE/coverage.json YAW DX DY` using one registered recording. The last three numbers rotate its metric cameras counterclockwise in radians, then translate them in metres into the terrain frame. Omit them if the frames already agree. Publish the joined site again after registering more takes: an individual take never replaces a pinned site. No movie or cloud needs to be reprocessed.

### The map of what was seen (*Toma*)

The map in the corner is turned the way he looks, with a white ring where he began and a bar of 10 m. It shows half-metre squares of ground:

- green: seen from two directions 20 degrees apart or more, which is what a measurement needs,
- yellow: seen from one side only,
- red: only seen while the picture was smeared, so it does not count,
- dark: not seen.

Ground counts between 1.5 and 8 m in front of the camera. Takes of the same zone stay on the map, so the next day it shows what is missing; with no zone chosen it shows every take nearby. *Zona* turns yellow and proposes a zone when he stands within 15 m of one filmed before. *Mapa* in the list of takes shows it whole, north up, with the square metres of each colour.

It is worked out on the phone from GPS, steps and the gyroscope, without the network, the compass or the pictures. The direction he looks in is only known after walking some metres: until then the map says so, and then paints what it had missed.

The map follows the actual tilt and roll of the phone, not the screen lock. It takes the ground as flat, the camera at 1.5 m, and knows nothing of banks, walls or plants in the way. On a landscape take of 306 s, 92 % of what it painted had been seen and it showed 90 % of what was, with the place 2.5 m off on average. GPS can move a whole take by some metres from one day to another, so do not trust a gap narrower than 3 m.

Maps stay in the private storage of the app, also after *Liberar*, and are never sent.

### Send

Recording never looks for the network. When the app is open, nothing is being recorded and the PC answers, takes go by themselves, the oldest first, and carry on where they stopped. Each one says *Solo en el teléfono*, *Enviando 40 %* or *En la PC, comprobado*. That is said only when the PC holds every file, whole and under its own name. Only then does *Liberar* appear, and it deletes the take from the phone when it is tapped twice. Nothing else is ever deleted.

### A recording

A take is a folder called `DATE-TIME-zonaN-tomaN`, with 0 for no zone; on the PC its files arrive as `TAKE.FILE`. Each CSV but `video.csv` begins with a `#` line with the name of the take and a word about its clock, then come the names of the columns. They are written as the recording goes, four times a second for the sensors, so an interrupted one is good up to its last whole line. The video is a fragmented MP4, good up to its last whole second.

Use the original MP4 in either orientation. A player turns it by `display_rotation_cw` degrees (also in `take.txt`). Hemaform reads the original rows without that turn, so the same lens calibration, sensor axes and shutter timing apply. Do not rotate or re-encode it before processing.

| File | A line for each | Columns |
|---|---|---|
| `video.mp4` | | the frames |
| `video.csv` | frame in the video | `frame,pts_us,bytes,key` |
| `frames.csv` | frame taken by the camera | `frame,sensor_ns,exposure_ns,iso,skew_ns,focus_diopters,frame_duration_ns,awb_state,gain_red,gain_green_even,gain_green_odd,gain_blue` |
| `sensors.csv` | sensor sample | `kind,t_ns,x,y,z,bias_x,bias_y,bias_z` |
| `location.csv` | new position | `provider,elapsed_ns,utc_ms,latitude,longitude,altitude_m,accuracy_m,vertical_accuracy_m,speed_mps,bearing_deg` |
| `clocks.csv` | second | `monotonic_ns,boottime_ns,realtime_ns,thermal_status,battery_percent` |
| `events.csv` | vibration, and the lock of the white balance | `t_ns,event,value` |
| `take.txt` | | name of the take, camera, lens, settings, clocks and zone |

`kind` is `accel`, `gyro`, `mag` or `gravity`, and `accel_raw`, `gyro_raw` and `mag_raw` for the uncalibrated ones, whose bias columns hold what Android would take off. Units are m/s², rad/s and µT, in the axes of Android: x to the right of the phone held upright, y towards its top, z out of the screen.

`sensors.csv`, `location.csv` and `events.csv` use `CLOCK_BOOTTIME`. `frames.csv` uses the clock of the camera, which is the same one when `take.txt` says `timestamp_source: realtime`. `pts_us` in `video.csv` is `CLOCK_MONOTONIC`, which stops while the phone sleeps: add `boottime_ns - monotonic_ns` from `clocks.csv` to find its line in `frames.csv`. The MP4 counts from its first frame. Its colours are BT.601, limited range, as a POCO M5s gives them. Takes made before version 0.1.61 say BT.709 by mistake; begin the filters of ffmpeg with `setparams=colorspace=bt470bg:color_primaries=bt470bg` to read them right. Join the two by time and not by number, since the last frame may be missing from one of them. `skew_ns` is the time to read every row of the sensor, 3472 on a POCO M5s. The 16:9 video holds only 2601 of them, so its rows take `skew_ns × 2601 / 3472`: 21.1 ms of 28.2.

### Testing it on a phone

`TEST=1 camera/build.sh` makes `hemaform-camera-test.apk`, which also obeys a word written in `order.txt` in the folder of the app: `record`, `stop`, `zone`, `map TAKE`, `probe` (writes the picture the camera gives), `demo` (puts on the map the walk in the folder `demo`), `camera`, `takes`, `address`, `buzz`, `now`, `pc ADDRESS`, `forget`. To learn what the cameras can do, `hold` stops sending, `rest` and `wake` close and open the main camera, `cameras` writes `cameras.txt` with every id that answers, `other ID WIDTH HEIGHT SECONDS` records with that camera into the folder `trial`, `other 5+0+3 WIDTH HEIGHT SECONDS` asks logical camera 5 for two of its physical ones, and `other photo` or `other plain` keep the JPEG or the plain picture of the camera beside the video, in five tints. The build fails if that is found in the APK that is not for tests, and if `camera/ui.patch`, which lets the picture show under the interface, no longer applies.
