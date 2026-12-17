# V32BASIC

V32BASIC is a QBasic-style BASIC for the Vircon32 console. Its translator, the `v32basic`
command (lower case, like the other v32 tools), turns a `.bas` program into C, and v32cc
(`--hosted`) and v32as take it the rest of the way. Old numbered listings (`10 PRINT`,
`GOTO 100`, `GOSUB`, `DATA`) and structured QBasic programs (`SUB`, `FUNCTION`, `TYPE`,
`SELECT CASE`, `DO...LOOP`) both run. Text goes to an 80x24 screen; `INPUT`, `LINE INPUT` and
`INKEY$` read a v32kbd keyboard, with gamepad 0 and the on-screen keyboard as fallbacks.
`PEEK`, `POKE`, `VARPTR` and `ASM` reach the hardware directly. `TEXTURE("file.png")` puts an
image in the cartridge, and `SPRITEDEF` and `SPRITE` draw pieces of it, scaled, mirrored, turned
and tinted, for games that clear and draw each frame. `SOUNDFILE("file.wav")` and `PLAYSOUND`
play cartridge sounds on the console's 16 channels, `'$TONE` and `SYNTHPLAY` play V32SYNTH music
and effects note by note from a small `.tone` file, and `SAVEDATA` and `LOADDATA` keep numbers,
strings and arrays on the memory card.

Version: `20261217-dev` (a pilot: see "Status" below).

```sh
make                                     # bin/v32basic
bin/v32basic hello.bas                   # hello.c
bin/v32basic hello.bas -o hello.vbin     # runs v32cc --hosted and v32as too
packrom ...                              # wrap the .vbin in a cartridge, as for any v32cc program
bin/v32basic game.bas -o obj/game.vbin --rom-xml=obj/game.xml   # packrom's definition, Make.sh and Make.bat
./Make.sh                                # the whole cartridge: bin/game.v32
make check                               # tests/run.sh: needs v32cc, v32as, v32sim
make version [VERSION=YYYYMMDD-dev]      # show the version, or set it everywhere
make archive                             # ../v32basic-project-YYYYMMDD.zip
```

```basic
10 INPUT "What is your name"; N$
20 PRINT "Hello, "; N$
30 FOR I = 1 TO 3: PRINT I;: NEXT I
40 END
```

## How it fits the toolchain

| step | tool | what |
|---|---|---|
| 1 | `v32basic` | `.bas` -> `.c` (one translation unit: the program, then `#include "basrt.c"`) |
| 2 | `v32cc --hosted -I lib/v32basic` | `.c` -> `.asm` (the C library's malloc/free hold the strings) |
| 3 | `v32as` | `.asm` -> `.vbin` |
| 4 | `packrom` | `.vbin` -> `.v32` cartridge |

`-o x.asm` or `-o x.vbin` runs steps 2 and 3 for you (v32cc and v32as from `$V32CC`/`$V32AS`,
beside `v32basic`, or `PATH`). With `-g`, `#line` markers carry the BASIC line numbers into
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

## Status

A pilot: the subset in [docs/USAGE.md](docs/USAGE.md) works end to end and is tested in
v32sim (`make check`). Not there yet: files (`OPEN`/`PRINT #`), `ON ERROR`,
`STATIC` variables and `SUB ... STATIC`, fixed-length strings (`STRING * n`), `DEF SEG`,
`PLAY`/`SOUND` (cartridge sounds take their place), `VIEW`/`WINDOW`/`PAINT`/`DRAW`/`GET`/`PUT`, CIRCLE arcs. See the end of docs/USAGE.md for the differences from QBasic.

## Layout

```
src/            lex.c parse.c sema.c emit.c main.c util.c   (the translator, C99)
inc/v32basic.h  shared declarations
lib/v32basic/   basrt.h basrt.c                             (the run time, compiled by v32cc)
samples/        classic.bas (numbered listing), guess.bas (+ guess.keys), shapes.bas (graphics),
                sprites.bas (+ gfx/sheet.png: textures, sprites and a frame loop),
                catch.bas (+ sfx/*.wav: sounds, and the best score on the memory card)
tests/          run.sh, feature tests, expected screens, gfx/, sfx/,
                mkcart.py (vbin + PNGs + WAVs -> cartridge; --blank-card for v32sim -M)
docs/USAGE.md   the dialect
man/man1/       v32basic.1
```
