# Install

Hemaform goes in your own folder, on Linux with an x86-64 processor. It needs no administrator. It is made and tried on Ubuntu 24.04.

Unpack `hemaform-VERSION-linux-x86_64.tar.gz` and run, inside its folder:

```sh
./hemaform install
```

After that the unpacked folder can be deleted. Hemaform is in the menu, a double click on a `.hema` opens it in the window, and a terminal knows the command `hemaform`.

| What | Where |
|---|---|
| the program, the guide, the ready pieces and the page of `hemaform serve` | `~/.local/opt/hemaform` |
| the version that was there before | `~/.local/opt/hemaform.old` |
| the command | `~/.local/bin/hemaform` |
| the entry of the menu, the kind of file and the icon | `applications`, `mime/packages` and `icons/hicolor/scalable/apps` in `~/.local/share` |

- Before it changes anything it tries whether the window starts. If a library is missing it says which one and stops.
- If `~/.local/bin/hemaform` is already of another program, like the one you built, it stays as it was. The installed one is `~/.local/opt/hemaform/hemaform`.
- If a `hemaform.desktop` that does not open this program is in `applications`, it stays as it was, here and in `uninstall`, and the menu has no new entry until you give that file another name.
- The menu and the double click are those of the desktop: they need `update-mime-database` and `update-desktop-database`, which every desktop has. If another program opens your `.hema`, choose Hemaform in "Open with".

## A newer version

```sh
hemaform update
```

It looks at the last version published in the repository of Hemaform. If that one is newer, it downloads it, compares it with its SHA-256 checksum, tries whether it starts and puts it in place of yours. If anything of that fails, yours stays, unless it says that the new one is in place without its menu. In the window it is New version (U), at the top of the list of projects.

- It looks only when you ask, and sends nothing of yours. `hemaform update look` says whether there is a newer one and installs nothing.
- **Every day**, beside New version, is off until you click it. Then the window looks once a day, when it opens, and says so at the foot of that screen and in the menu of the name of the project. It installs nothing by itself.
- The checksum comes from the same place as the program: it finds a download that arrived broken, not a repository that someone took over.
- A window that is open goes on with the version it started with, until you open it again. Close it before you update a second time.
- Keep nothing of yours in `~/.local/opt/hemaform`: a newer version takes the place of the whole folder.
- It needs `curl` and `tar`.

`hemaform version` says which one you have. To go back to the one before, which stays beside it, click Version before in the window or run:

```sh
hemaform update back
```

The same again returns to the newer one.

## Take it out

```sh
hemaform uninstall
```

It removes what the table says and nothing else. Your projects stay where they are, and the list of the last ones stays in `~/.local/share/hemaform`.
