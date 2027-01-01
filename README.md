# V32BASIC

**English** | [Español](README.es.md) | [Français](README.fr.md) <!-- langlinks -->

V32BASIC is a QBasic-style BASIC for the Vircon32 console. Its translator, the `V32BASIC`
command (in capitals, like MEDIAtoVIRCON), turns a `.bas` program into C, and v32cc
(`--hosted`) and v32as take it the rest of the way. Old numbered listings (`10 PRINT`,
`GOTO 100`, `GOSUB`, `DATA`) and structured QBasic programs (`SUB`, `FUNCTION`, `TYPE`,
`SELECT CASE`, `DO...LOOP`) both run. Text goes to an 80x24 screen; `INPUT`, `LINE INPUT` and
`INKEY$` read a v32kbd keyboard (keys typed meanwhile are kept), with gamepad 0 and the on-screen
keyboard as fallbacks; `VIEW PRINT` sets a scrolling text window.
`PEEK`, `POKE`, `VARPTR` and `ASM` reach the hardware directly. `TEXTURE("file.png")` puts an
image in the cartridge, and `SPRITEDEF` and `SPRITE` draw pieces of it, scaled, mirrored, turned
and tinted, for games that clear and draw each frame. `TILEMAP` reads a map drawn in Tiled
(`.tmx`, or a `.vmap` made from one) as `name(row, column)`, from ROM. `SOUNDFILE("file.wav")` and `PLAYSOUND`
play cartridge sounds on the console's 16 channels, `'$TONE` and `SYNTHPLAY` play V32SYNTH music
and effects note by note from a small `.tone` file, and `SAVEDATA` and `LOADDATA` keep numbers,
strings and arrays on the memory card.

Version: `20270101-release` (a pilot: see "Status" below).

```sh
make                                     # bin/V32BASIC
bin/V32BASIC hello.bas                   # hello.c
bin/V32BASIC hello.bas -o hello.vbin     # runs v32cc --hosted and v32as too
packrom ...                              # wrap the .vbin in a cartridge, as for any v32cc program
bin/V32BASIC game.bas -o obj/game.vbin --rom-xml=obj/game.xml   # packrom's definition, Make.sh and Make.bat
./Make.sh                                # the whole cartridge: bin/game.v32
make check                               # tests/run.sh: needs v32cc, v32as, v32sim (also beside it, as in v32tools)
make version [VERSION=YYYYMMDD-dev]      # show the version, or set it everywhere
make archive                             # ../V32BASIC-project-YYYYMMDD.zip
```

**Release zips on your own computer.** `make release-build` makes this system's release zip, tests it and puts it in
`build/dist/`, as the release workflow does; `make release-upload` adds it to the release on GitHub, with its checksum
(it asks first, and needs `gh`). This is for when GitHub has no Mac free: the workflow's macOS zips are optional. On a
Mac, `MAC_ARCH=x86_64` or `arm64` makes the other kind. `make archive` copies these zips to `../` too.

```basic
10 INPUT "What is your name"; N$
20 PRINT "Hello, "; N$
30 FOR I = 1 TO 3: PRINT I;: NEXT I
40 END
```

## How it fits the toolchain

| step | tool | what |
|---|---|---|
| 1 | `V32BASIC` | `.bas` -> `.c` (one translation unit: the program, then `#include "basrt.c"`) |
| 2 | `v32cc --hosted -I lib/V32BASIC` | `.c` -> `.asm` (the C library's malloc/free hold the strings) |
| 3 | `v32as` | `.asm` -> `.vbin` |
| 4 | `packrom` | `.vbin` -> `.v32` cartridge |

`-o x.asm` or `-o x.vbin` runs steps 2 and 3 for you (v32cc and v32as from `$V32CC`/`$V32AS`,
beside `V32BASIC`, or `PATH`). With `-g`, `#line` markers carry the BASIC line numbers into
v32cc's `;@src` debug lines, so v32sim and v32prof report `prog.bas:LINE`.

## Costs that are opt-in or opt-out

As in v32c++ and v32lua, the run time stays small and the expensive parts are switches:

- Array subscripts are checked by default (`Subscript out of range`, one unsigned comparison
  per dimension); `--no-bounds-check` indexes directly. In the scroller tutorial game the
  checks are about a third of the CPU time.
- There is no garbage collector. A string variable owns one malloc'd buffer that is reused
  when the new value fits; string temporaries live in a scratch area (`--tmp-words`, default
  16384 words) that each statement resets, so nothing leaks and nothing needs collecting.
- `GOSUB` nesting per procedure is `--gosub-depth` (default 64) words of stack.
- `INKEY$` with nothing waiting ends the frame (so a polling loop runs at 60 Hz and does not
  burn the CPU budget); `VSYNC` (an extension) ends a frame explicitly.
- `SELECT CASE` on an integer with four or more constant `CASE`s is a C `switch`, a jump table that
  takes the same time whichever `CASE` matches; any other `SELECT CASE` is a chain of comparisons.
- `'$PADKEYS: 'OFF'` stops gamepad 0 typing into `INKEY$`, for programs that read it with `PAD`.

## Build and install

You need a C99 compiler and `make` (`gmake` on the BSDs); V32BASIC uses nothing but the C
library. It builds on Linux, macOS, Windows (MSYS2 UCRT64 or CLANGARM64), OpenBSD and Haiku.

```sh
make                      # bin/V32BASIC
make check                # the tests (needs v32cc, v32as, v32sim; V32CC, V32AS, V32SIM name them)
make test                 # the same when they are found, else only the translation to C
make install              # to your home folder: ~/bin/V32BASIC, ~/share/V32BASIC/lib, ~/man
make sysinstall           # to /usr/local, in the v32tools layout (sudo as needed)
make uninstall            # remove the home-folder install (sysuninstall: the /usr/local one)
make dist                 # V32BASIC-VERSION-OS-ARCH.zip, laid out for the v32tools folder
```

`make sysinstall` puts `V32BASIC` in `/usr/local/bin`, the run time in
`/usr/local/Vircon32/v32tools/include/V32BASIC`, the docs in
`/usr/local/Vircon32/v32tools/docs/V32BASIC` and the manual page in `/usr/local/share/man`
(`SYSPREFIX=` names another prefix; `DESTDIR=` stages it). `make install PREFIX=/opt/v32` uses
the same layout under another prefix. `DEST_LANG=es` or `DEST_LANG=fr` (default `en`) installs the
documents and the manual page in Spanish or French, under the usual names:
`sudo make sysinstall DEST_LANG=es`. CMake installs the translated pages beside the English ones
(`man/es/man1`, `man/fr/man1`, `README.es.md` ...).

This README, [docs/USAGE.md](docs/USAGE.md) and the manual page are also in Spanish and French
(`README.es.md`, `README.fr.md`, `docs/USAGE.es.md`, `docs/USAGE.fr.md`, `man/es/man1`,
`man/fr/man1`); `make test` checks that the translations keep the English pages' headings and code
blocks. CHANGELOG.md and samples/logo/README.md are English only.

V32BASIC is listed in [v32tools](https://github.com/wedge1020/v32tools), so `make V32BASIC`,
`make test`, `make sysinstall` and the rest there build, test and install it with the other tools.

CMake does the same:

```sh
cmake -S . -B build
cmake --build build
ctest --test-dir build    # the full suite only when v32cc, v32as, v32sim and python3 are found
sudo cmake --install build      # /usr/local, as make sysinstall; C:/Program Files/Vircon32 on Windows
cmake --build build --target uninstall
```

On Windows, `cmake --install` also copies the DLLs that V32BASIC loads from MSYS2 (libgcc, libwinpthread and the like) beside it, so it runs outside the MSYS2 shell (CMake 3.21 or later).

The zip from `make dist` (and the release zips) unpacks into the v32tools folder
(`/usr/local/Vircon32/v32tools`, or `C:\Program Files\Vircon32\v32tools`): `V32BASIC`,
`include/V32BASIC/` with the run time, `LICENSE` and `docs/V32BASIC/`. The program finds the
run time beside itself; `V32BASIC --print-runtime-dir` shows where.

Before 20261217 the program was `v32basic`, in lower case. Build scripts that it wrote
(`Make.sh`, `Make.bat`) are still recognised and rewritten; change any script of your own that
runs `v32basic` to run `V32BASIC`.

## Status

A pilot: the subset in [docs/USAGE.md](docs/USAGE.md) works end to end and is tested in
v32sim (`make check`). Not there yet: random-access and binary files (text files on the memory card
work), `ON ERROR` and the event traps (`ON TIMER` and the like), `STATIC` variables and `SUB ... STATIC`,
fixed-length strings (`STRING * n` is a variable-length one, with a warning), string fields in a `TYPE`,
`DEF SEG`, `DRAW`, `WINDOW` and the graphics `VIEW` (`VIEW PRINT`, the text window, works). See the end of docs/USAGE.md for the differences from QBasic.

## Layout

```
src/            lex.c parse.c sema.c emit.c main.c util.c tmx.c (the translator, C99)
inc/V32BASIC.h  shared declarations
lib/V32BASIC/   basrt.h basrt.c                             (the run time, compiled by v32cc)
samples/        classic.bas (numbered listing), guess.bas (+ guess.keys), shapes.bas (graphics),
                sprites.bas (+ gfx/sheet.png: textures, sprites and a frame loop),
                catch.bas (+ sfx/*.wav: sounds, and the best score on the memory card),
                logo/ (V32LOGO: turtle graphics after LogoWriter, for a v32kbd keyboard or the gamepad)
tests/          run.sh, feature tests, expected screens, gfx/, sfx/, maps/,
                mkcart.py (vbin + PNGs + WAVs -> cartridge; --blank-card for v32sim -M)
tests/mancheck.sh, tests/package_test.sh   lint the manual page; test an unpacked release zip
docs/USAGE.md   the dialect (USAGE.es.md, USAGE.fr.md: Spanish, French)
man/man1/       V32BASIC.1 (man/es/man1, man/fr/man1: Spanish, French)
tests/checki18n.py   the translations keep pace with the English pages (make test, make check)
CMakeLists.txt, cmake/   the CMake build
.github/        workflows: ci.yml (each push), release-builds.yml (zips for every system)
```
