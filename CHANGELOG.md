# V32BASIC changes

Newest first. The version string is `V32BASIC_VERSION` in `inc/V32BASIC.h` (`V32BASIC --version`).

## 2026-12-17 (version `20261217-dev`; all-caps name, sysinstall, CMake, workflows)

- The program is `V32BASIC` in capitals everywhere: the binary (`bin/V32BASIC`), the header
  (`inc/V32BASIC.h`), the run-time folder (`lib/V32BASIC/`), the manual page (`V32BASIC(1)`),
  messages, and the build scripts `--rom-xml` writes (`V32BASIC="${V32BASIC:-V32BASIC}"`).
  There is no lowercase `v32basic` alias; `Make.sh` and `Make.bat` written by the old
  lowercase version are still recognised as ours and rewritten.
- Makefile: `make install` goes to your home folder (`~/bin`, `~/share/V32BASIC/lib`, `~/man`),
  `make sysinstall` / `sysuninstall` to `/usr/local` in the v32tools layout (run time in
  `Vircon32/v32tools/include/V32BASIC`, docs in `Vircon32/v32tools/docs/V32BASIC`), as
  MEDIAtoVIRCON, v32cc and v32lua do. New `make dist` (a zip laid out for the v32tools folder),
  `make mancheck`, `make check BIN=...`; `make clean` also removes `build-*`, `bin-*` and `dist`.
- CMake build (`CMakeLists.txt`, `cmake/cmake_uninstall.cmake.in`): the version from the header,
  install, `uninstall` target, ctest (version, a translation, the man page lint, and the full
  suite when v32cc, v32as, v32sim and python3 are found), CPack TGZ and DEB (ZIP on Windows).
- GitHub workflows: `ci.yml` (Linux gcc and clang with warnings as errors, CMake, the package,
  sysinstall; the full suite with v32cc, v32as and v32sim built from their repositories; macOS;
  Windows MSYS2; OpenBSD) and `release-builds.yml` (zips for Windows, macOS, Linux, Raspberry
  Pi, OpenBSD and Haiku, each unpacked and tested, and a draft GitHub release with
  `SHA256SUMS.txt` and `.github/release-notes.md`).
- The run time is found beside the binary in each install layout (`../lib/V32BASIC`,
  `include/V32BASIC`, `../Vircon32/v32tools/include/V32BASIC`, `../share/V32BASIC/lib`), then
  in the folder it was installed to; `--print-runtime-dir` prints the one in use.
- Portability: Windows (spawning v32cc and v32as, the binary's own path, no `open_memstream`),
  macOS and the BSDs (the binary's own path). `fatal()` is marked `noreturn`, which silences a
  false `-Wformat-overflow` warning at `-O3`.
- Listed in v32tools (`tools.list`): `make test` there runs V32BASIC's `test`, which runs the
  full suite when v32cc, v32as, v32sim and python3 are found (environment, `PATH`, or the builds of
  the sibling folders `../v32cc`, `../v32as`, `../v32sim`; CMake looks in their CMake build trees
  too), and otherwise translates every program to C and says what it skipped. `make check` still
  needs them all.
- `--print-runtime-dir` prints a plain absolute path (`/usr/local/Vircon32/...`, not
  `/usr/local/bin/../Vircon32/...`).
- `tests/run.sh BINARY` tests another build; no GNU-only `sed -i`. New `tests/mancheck.sh`
  and `tests/package_test.sh` (an unpacked release zip).

## 2026-12-17 (version `20261217-dev`; V32SYNTH)

- V32SYNTH music and effects: the `'$TONE: 'file.tone'` metacommand (read at translation, errors
  name the `.tone` file and line; the waveform WAVs are written beside it and become cartridge
  sounds, so `--rom-xml` and `Make.sh` carry them), `TONE("name")` (a small handle, fine in a
  SINGLE variable), `SYNTHPLAY`, `SYNTHSFX`, `SYNTHSTOP [cue]`, `SYNTHNOTE voice, instrument,
  note[, frames][, volume]`, `SYNTHVOLUME` and `SYNTHPLAYING[(cue)]`. The player is v32cc's
  `<v32synth.h>`; the run time advances it at every wait for a frame (`VSYNC`, `SLEEP`, `INPUT`,
  `INKEY$`, `END`, ...). A cartridge's audio is the same, sample for sample, as v32cc's and
  v32lua's for the same `.tone`.
- With a `'$TONE` file, `PLAYSOUND` with no channel uses channels 0 to 3, and `STOPSOUND`,
  `PAUSESOUND`, `RESUMESOUND` with no channel act on those (the synth has 4 to 15).
- The translator carries the V32SYNTH core (`src/v32synth.c`, `inc/v32synth.h`, the same files as
  v32lua's) to read `.tone` files.
- New tests `synth` (handles, playing state, a wrong-kind handle), `synth_errors`,
  `synth_syntax`, `synth_notone`; `make clean` removes the waveform WAVs the tests write.

## 2026-12-13 (version `20261213-dev`; the pilot)

- Added for the V32BASIC tutorials in v32ref (pong, snake, the scroller, and chapter examples):
  `DRAWTEXT (x, y), text$[, scale][, tint]` (the BIOS font at a pixel position, over what is
  drawn), `PADPRESSED(button[, port])` (-1 on the frame a button goes down) and
  `PADHELD(button[, port])` (frames held), the `'$INCLUDE: 'file'` metacommand (relative to the
  including file, 16 deep, errors name the file), and `ASC(s$, n)`.
- `--rom-xml` also writes `Make.sh` and `Make.bat` beside the program (as v32cc's do: `obj/`,
  `bin/`, v32opt unless `NO_OPT=1`, every texture and sound converted, never over a script
  V32BASIC did not write); `--no-build-scripts` turns that off.
- `DATA`: `&H` and `&O` items, empty items read as 0 or "", and a word or quoted string `READ`
  into a number stops with `Syntax error` (QBasic's error 2) instead of reading 0.
- Subscript checks are one unsigned comparison per dimension (an `ERASE`d array is still out
  of range): the scroller spends noticeably less time in `bas_ix1` and `bas_ix2`.
- A by-reference argument of another numeric type (an `INTEGER` passed to a `SINGLE`
  parameter) is passed as a converted copy, as in QBasic, instead of being refused.
- Fixed: a `SUB` or `FUNCTION` called every frame that built strings ran out of string space,
  because procedures did not give back their string temporaries on exit (pong's game-over screen).
- `-o` and `--rom-xml` create missing folders (`obj/`).
- New tests `data_read`, `subscript_low`, `subscript_erased`, `subscript_2d`.

- Sound: `SOUNDFILE("file.wav")` (a sound number fixed at translation; V32BASIC writes v32cc's
  `#sound` lines and `--rom-xml` lists them), `PLAYSOUND snd[, channel][, volume][, speed][, loop]`
  (the first free channel by default), `STOPSOUND`, `PAUSESOUND`, `RESUMESOUND` (one channel or
  all), `SOUNDVOLUME v[, channel]`, `SOUNDSPEED s, channel` and `SOUNDSTATE(channel)`. `BEEP` makes
  sure the BIOS sound does not loop.
- Memory card saves through v32cc's `<v32card.h>`: `SAVEDATA file$, value, ...` and
  `LOADDATA file$, variable, ...` (numbers, strings, whole arrays as `name()`; the file is checked
  before any variable changes), `KILL file$`, `FILEEXISTS(file$)`, `CARDSTATE`, and the
  `'$SAVEID: 'name'` metacommand for the card's signature (default: the title, else the file name).
  QBasic's errors 52, 53, 61, 62, 68 and 70. Programs with no card statement do not link the code.
- `tests/mkcart.py` packs 16-bit WAV sounds and makes blank cards (`--blank-card`); new tests
  `sound`, `card` (save, then load on a second run), `card_errors` (no card, this card, a blank
  card, another game's card) and `catch`, and `samples/catch.bas` with `samples/sfx/`.

- Cartridge textures and sprites: `TEXTURE("file.png")` (a texture number fixed at translation,
  usable in `CONST`; V32BASIC writes v32cc's `#texture` lines), `SPRITEDEF n, texture, (x1, y1)-(x2, y2)
  [, (hotx, hoty)]`, `SPRITE n, (x, y)[, scalex][, scaley][, angle][, tint]` (mirroring with a negative
  scale), `RGB(r, g, b)` and `RGBA(r, g, b, a)`. `PSET`, `LINE`, `CIRCLE` and `COLOR`'s background take
  those colours too.
- Metacommands `'$TITLE: 'text'` and `'$VERSION: '1.0'` (v32cc's `#title` / `#version`), and a
  `--rom-xml=FILE` option that has v32cc write packrom's ROM definition.
- `CLS` no longer repaints all 1920 text cells: the cleared screen already shows them blank, so a
  frame loop (`CLS`, draw, `VSYNC`) redraws only its own text.
- `tests/mkcart.py` packs PNG textures (8-bit, any colour type) into the test cartridge; new tests
  `sprites` (draw counts from v32sim's frame statistics) and `meta_errors`, and `samples/sprites.bas`.
- Named V32BASIC (the language and the manual); the command stays `V32BASIC`, like the other tools.
- `PEEK(address)`, `POKE address, value`, `VARPTR(v)` and `SADD(s$)` (whole words: the console's
  memory is word-addressed), and `ASM "instruction", ...` for inline assembly through v32cc's `asm { }`
  blocks, with `{n%}` for numeric variables and `{&Name}` for SUB and FUNCTION labels.
- Makefile: `make version [VERSION=YYYYMMDD-status]` reads the version from `inc/V32BASIC.h`
  and stamps the man page and README; `make archive` writes `../V32BASIC-project-YYYYMMDD.zip`.
- Fixed a `-Wself-assign` warning in sema.c (clang).
- `PRINT USING` with QBasic's fields (`#`, `.`, `,`, `+`, `-`, `**`, `$$`, `**$`, `^^^^`, `!`,
  `\ \`, `&`, `_`), half-away-from-zero rounding, `%` for numbers too wide, format reuse.
- `LBOUND(a[, d])` and `UBOUND(a[, d])`; the `MID$(s$, start[, n]) = t$` statement.
- First version: a QBasic-style BASIC translated to C for v32cc `--hosted`.
- Front end: case-insensitive lexer with type suffixes (`% & ! # $`), `&H`/`&O` literals, `'`/`REM`
  comments, `_` line continuation, `?` for PRINT; recursive-descent parser for line-numbered and
  structured programs; type checker with QBasic's scoping (module-level variables are visible in
  procedures only through `DIM SHARED` / `SHARED`), `DEFINT`/`DEFSNG`/`DEFSTR`..., `CONST`,
  `OPTION BASE`, implicit arrays (0 to 10).
- Statements: `LET PRINT (; , TAB SPC) INPUT LINE INPUT IF/ELSEIF/ELSE (block and single line)
  FOR/NEXT (NEXT I, J) WHILE/WEND DO/LOOP (WHILE/UNTIL at either end) SELECT CASE (values, TO, IS)
  GOTO GOSUB RETURN [label] ON...GOTO/GOSUB EXIT FOR/DO/SUB/FUNCTION/DEF SUB FUNCTION (by reference,
  BYVAL, array parameters) DEF FN (single and multi-line) DIM/REDIM [SHARED] ERASE TYPE...END TYPE
  (nested) DATA READ RESTORE [label] SWAP RANDOMIZE CLS LOCATE COLOR SCREEN PSET PRESET LINE (B, BF)
  CIRCLE SLEEP BEEP END STOP SYSTEM`, plus `VSYNC`.
- Functions: `ABS INT FIX SGN SQR SIN COS TAN ATN EXP LOG RND TIMER CINT CLNG CSNG CDBL LEN ASC VAL
  INSTR LEFT$ RIGHT$ MID$ CHR$ STR$ UCASE$ LCASE$ LTRIM$ RTRIM$ SPACE$ STRING$ HEX$ OCT$ INKEY$
  CSRLIN POS`, plus `PAD(button[, port])`, `KEYDOWN(key)` and `FRAMES`.
- Run time (`lib/V32BASIC/basrt.c`): strings without a collector (owned buffers plus a per-statement
  scratch area), QBasic number formatting, `INPUT` with `?Redo from start`, a v32kbd keyboard reader
  (the protocol of v32cxx's `v32::Keyboard`) with typematic arrows and gamepad 0 as arrow/Enter/Esc
  keys, the on-screen keyboard when no keyboard is plugged in, the 16 CGA colours, graphics scaled
  from the QBasic screen modes to 640x360, QBasic's 24-bit RND generator, run-time errors with
  QBasic's messages.
- Options: `--bounds-check`/`--no-bounds-check`, `--kbd-port`, `--tmp-words`, `--gosub-depth`, `-g`,
  `--keep-c`, `--cc`, `--as`, `--cc-opt`, `-Werror`.
- Tests: `tests/run.sh` (`make check`) builds the samples and feature tests through v32cc and v32as
  and compares v32sim's text screen; keyboard input through `--v32kbd --kbd-sync --kbd-input`.
