# Hemaform

A program for building projects written as text (`.hema`), and an app to look at them and approve them. Written in Blood. `guide.md` is the start of the manual, and each topic has its page in `guide/`: `dist/hemaform help` lists them.

## Start

```sh
./setup.sh
```

On Ubuntu 24.04 it installs what is missing, Blood included, builds `dist/hemaform`, `dist/hemaform-view` and `dist/page`, that `hemaform serve` opens, and draws `dist/ready.png` without a graphics card. Look at that picture before going on. It takes about five minutes the first time and less after that, so run it again after a pull.

## See what you change

```sh
dist/hemaform check FILE.hema
dist/hemaform view FILE.hema --picture OUT.png --keys 3
```

- `--keys` picks the view: 1 plan, 3 3D, 5 front, 6 section, 7 sheets. Open every picture you make: a command that ends with 0 does not say that it looks right.
- `hemaform view` runs `hemaform-view` beside it. After a change in `model`, `app` or `native`, build both.
- Leave `VK_DRIVER_FILES` unset. A path to a file that does not exist, such as `lvp_icd.x86_64.json` where Mesa calls it `lvp_icd.json`, ends in "no adapter".
- A file starts with no pieces of its own. `slab`, `wall`, `door` and the rest are text in `model/library.blood`, which goes inside the `.hema` that uses them.

## Build and test

```sh
blood check app web cli scan phone
blood build cli.main --release -o dist/hemaform
native/build.sh
web/build.sh
blood test model
blood test model -k TEXT
blood test cli
native/build.sh test
blood test scan --release --timeout 180
blood test take
trials/run.sh test
```

`trials/` has the tasks that measure whether an agent finishes a project with only the guide: `start` leaves a folder ready for one, `grade` says what it finds missing in it, by its pieces, amounts and words, and leaves how the sheets look to who opens them, and `count` how many times it ran the program and how many ended wrong. `exam` does the three for every task with the agent you name in `HEMAFORM_AGENT`, and ends with 1 when something is missing: run it after a change of the guide or of the errors, twice, in two folders, because two runs of one agent differ too. `test` grades answers already right, so run it after a change of the language, the checks or the guide.

Run what your change touches. `native/build.sh test` tests `app`. Following a video, placing cameras and making clouds with `hemaform scan` need a real graphics card and recordings: say in the pull request that they were not tried.

## Where things go

| Part | Does | Leaves to others |
|---|---|---|
| `camera`, `take`, `phone` | film the land with Android | rebuilding it |
| `scan` | turns a recording into land: `.ply`, `.land` | knowing about buildings |
| `model`, `cli` | make the project from the text: drawings, quantities, checks | windows, video, graphics card |
| `app`, `web`, `native` | show, draw and approve | working things out on their own |

- What one program leaves for another goes in a file. `model` and `cli` depend on no other row; `scan`, `app`, `web` and `native` use `model` as a package.
- There is one command, `hemaform`, with actions. `hema` is only the extension of a file.
- `studio/` is the old program, frozen, on Blood 0.0.20. Do not touch it, nor the CI.
- Quantities, and what they cost by the prices the project writes: no price is ever made up, and there are no purchases or schedule. The load check is a first look that an engineer signs.

## Rules

- Everything in the repository is in English. No comments in the code.
- The simplest thing that works: no new dependencies, no aliases, no compatibility layers, no options just in case. A new name is changed everywhere.
- `priv` names are unique in the whole package.
- A `.hema` of today opens the same and gives the same figures. A figure that moves without meaning to is a bug.
- Do not rename the marks inside saved files: `hema land 1`, `hema frame 1`, `hema take 3`, `hema map 1`, `hema part 1`, `hema stamps 1`, `hema ply 2`, `# hema sheet pairs`.
- A new function brings its test, and its explanation in the page of `guide/` it belongs to, in the same pull request. `guide.md` stays short: it is what an agent reads first. A new page is a file in `guide/` and its row in the table of `guide.md`.
- Commits read like the history: `fix(model): keep every piece when…`, with points that say why.
- Start from `nube` and open the pull request against it.
- Merge a pull request into `nube` with its title as the first line of the body of the merge commit, as GitHub does by itself. That line is the title of its commit in `main`: without it, `main` says only "Merge pull request #N".
- Commits, pull requests and comments carry no co-author, no session link and no line about the tool that wrote them.
- One task, one branch, one pull request that says what changes for whoever uses it, what was checked and what was not.
- `main` takes only what is already in `nube`, once a whole commit of `nube` builds, passes every test, keeps its figures and was reviewed by someone who did not write it. One worker, named for it, copies it there. Nobody else pushes to `main`, and nobody forces it.
