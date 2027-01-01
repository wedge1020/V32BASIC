# V32BASIC changes

Newest first. The version string is `V32BASIC_VERSION` in `inc/V32BASIC.h` (`V32BASIC --version`).

## 2027-01-01 (version `20270101-release`; release zips)

- **`make release-build`** makes this system's release zip in `build/dist`, from a copy of the sources, and tries it out; **`make release-upload`** puts it
  into the release on GitHub with its checksum. Scripts: `scripts/release-build.sh`, `scripts/release-upload.sh`.
- `make archive` copies this version's release zips from `build/dist` to `../` before it cleans.
- Release workflow: the macOS zips are optional. They are made by a job of its own (`make release-build`) that the release does not wait for, and join the
  release when GitHub had a Mac; `with_macos` turns it off. When something else fails, the release is still made, as a draft whose text says what is missing.
- The macOS tests on every push are in a workflow of their own, `ci-macos.yml`.
- Release workflow: a push that changes the workflow while a release is being built no longer makes its last step fail (403).
- Release workflow: the Haiku zip is made on R1/beta6. Haiku took the packages of R1/beta5 off its servers, so nothing could be installed there any more.

## 2026-12-29 (version `20261229-dev`; .vmap tile maps)

- `TILEMAP name, "ground.vmap", width [, height]` takes a `.vmap`, the file `tiled2vircon` (and `MEDIAtoVIRCON map.tmx`)
  makes of a layer. The file has no size, so the width in tiles is needed; the height is worked out, or checked. There are
  no `name_TILE_WIDTH` and `name_TILE_HEIGHT` for such a map. The C it makes needs v32cc `20261229-dev` or later (and the CI (`tests/toolchain_refs.sh`) asks for it).
- Fix: `ON ERROR GOTO 10` was translated without a word, as an `ON expression GOTO` with a variable called
  `ERROR`, so the program ran on without its error handler. It is a translation error now that says
  `ON ERROR` is not supported; so are `ON COM`, `ON STRIG` and `ON UEVENT`, which went the same way, and
  `ON KEY`, `ON PEN`, `ON PLAY` and `ON TIMER`, whose messages did not say what was wrong. New test: `on_errors`.
- Docs: "Status" in the READMEs (English, Spanish, French) still listed as missing what came with
  `20261221-dev`: files, `PLAY` and `SOUND`, `PAINT`, `GET`, `PUT` and arcs. docs/USAGE names the event traps.

## 2026-12-27 (version `20261227-dev`)

- Release check: the READMEs (English, Spanish, French) say that on Windows `cmake --install` copies the DLLs V32BASIC loads from
  MSYS2 beside it (CMake 3.21 or later). No change to the translator; `make check` 65 passed, `make test` (man pages and
  translations) ok.

## 2026-12-26 (version `20261226-dev`)

- CI: `make check` failed at the translation check, which also read the pages of v32cc, v32as and v32sim under `toolchain/`
  (`tests/checki18n.py`). Behind that, tests failed against v32cc's `main`, which is older than they need: the workflows take
  `main` or `dev` of each tool by its version now (`tests/toolchain_refs.sh`).
- `make clean`, and so `make archive`, removes the project archives of earlier versions: `../V32BASIC-project-YYYYMMDD.zip`.
  Archives with another name stay.
- `src/v32synth.c` (the copy shared by the v32 tools): its MIDI importer follows tempo changes; nothing here uses it.

## 2026-12-25 (version `20261225-dev`; V32SYNTH without clicks)

- `src/v32synth.c` (the copy shared by the v32 tools) has a new MIDI importer; nothing here uses it.
- **Fix: `SYNTHPLAY`, `SYNTHSFX` and `SYNTHNOTE` clicked.** A note that began while another
  sounded, a note that ended in the middle of its wave, and a large step of a short envelope made
  the sound jump, which was heard as crackling (HULLABAHUE's music). The player now starts a note,
  and moves a voice whose volume takes a large step, where its wave is as high as what was heard
  last, and lets a finished note run to the end of its wave. For `sine`, `triangle`, `nestri` and
  the soft waves; `saw`, the pulses and the noises are made of jumps and play as before.
- The player is v32cc's `v32synth.h`: build with v32cc `20261225-dev` or later to have the fix.

## 2026-12-24 (version `20261224-dev`; Tiled tile maps)

- `TILEMAP name, "level.tmx" [, "layer"]`: a layer of a Tiled map in the cartridge's ROM, read as
  `name(row, column)` (from 0, read only, checked like an array), with the constants `name_WIDTH`,
  `name_HEIGHT`, `name_TILE_WIDTH` and `name_TILE_HEIGHT`. `TILEMAP` is not a reserved word. The C
  has v32cc's `#tilemap` (v32cc `20261224-dev` or later).
- New tests: `tests/tilemap.bas`, `tests/tilemap_errors.bas`, `tests/tilemap_syntax.bas`,
  `tests/tilemap_use_errors.bas`.

## 2026-12-21 (version `20261221-dev`; V32DOS BASIC parity: screen, sound, files)

The statements of the V32DOS BASIC interpreter that the translator lacked. Its `GORILLA.BAS`,
`NIBBLES.BAS` and `SHAKEOUT.BAS` translate and run unchanged.

- The RAM copy of the screen is cleared and filled with `memset`, not a pixel at a time: a program
  such as `GORILLA.BAS` no longer sits on a black screen at 100% CPU for about two seconds at the start.
- Screen: `POINT`, `PAINT`, `GET`, `PUT` (`XOR`, `PSET`, `PRESET`, `OR`, `AND`), `PALETTE`, and
  `CIRCLE` with start, end and aspect. A program that uses `POINT`, `PAINT`, `GET`, `PUT` or
  `PALETTE` keeps a copy of the screen in RAM; others draw as before.
- Sound: `PLAY` and `SOUND` (square wave, SPU channel 3). The translator writes
  `v32basic_tone.wav` beside the program; it is a cartridge sound like any other.
- Files on the memory card: `OPEN`, `CLOSE`, `PRINT #`, `WRITE`, `INPUT #`, `LINE INPUT #`,
  `EOF`, `FREEFILE`, `INPUT$`.
- `STICK`, `STRIG`, `SYNTHVOICEVOLUME voice, level`, and `'$ARROWKEYS: 'V32DOS'` (arrows in
  `INKEY$` as `CHR$(28)` to `CHR$(31)`).
- Fix: a numbered line holding the first `CASE` or `END SELECT` after `SELECT CASE` is accepted.
- Fix: a QBasic function that is not supported (`LOF`, `DATE$`, ...) is a translation error. It
  was taken for a new variable and compiled silently.
- New reserved words, as in QBasic: `OPEN`, `CLOSE`, `WRITE`, `PALETTE`, `PAINT`, `GET`, `PUT`,
  `PLAY`, `SOUND`, and `SYNTHVOICEVOLUME`. A program that used one as a name must rename it; the
  V32LOGO sample's `SUB Put` is now `PutText`.

## 2026-12-19 (version `20261219-dev`; V32SYNTH: bracket fix, soft waves)

- Fix (V32SYNTH): a bracket ends an instrument's name. `[c @maj]2 d` and `@maj[c]2` were written out as `@majd` and `@majc` and refused as unknown instruments.
- V32SYNTH, eight soft waves: `wave=epiano`, `organ`, `strings`, `reed`, `flute`, `brass`, `marimba` and `choir`, mellower than `saw` and the pulses. They follow the old waves in the list, so every existing `.tone` file gives the same data. The same `v32synth.c` and `v32synth.h` as in v32lua 20261219-dev.
- `Tone.wave_sound` (`inc/V32BASIC.h`) had room for 9 waves; it has 32 now, and a compile-time check in
  `src/sema.c` fails the build should the core ever have more.
- Docs, Spanish and French: README.es.md, README.fr.md, docs/USAGE.es.md, docs/USAGE.fr.md and
  `V32BASIC(1)` in man/es/man1 and man/fr/man1. `make install DEST_LANG=es|fr` installs them under
  the English names; CMake installs them beside the English ones; `make dist` packs all three
  languages. `make version` stamps the translated man pages (their dates in the language's form)
  and README Version lines. `tests/checki18n.py` (`make i18ncheck`, also run by `make test` and
  `make check`, and a ctest) checks that the translations keep the English pages' language line,
  headings, code blocks and links; `make mancheck` lints the translated pages too.

## 2026-12-18 (version `20261218-dev`; V32LOGO, text window)

- `VIEW PRINT [top TO bottom]` sets the text window: the rows `PRINT` scrolls (1 to 24; a bottom
  of 25 is 24). Alone, the whole screen. The cursor goes to the window's first row. Unlike
  QBasic, `LOCATE` may still go to any row, and printing on rows below the window does not
  scroll. A bad range is `Illegal function call`; the other forms of `VIEW` (the graphics
  viewport) are a translation error. `VIEW` is a new reserved word, as in QBasic.
- `CLS 2`, and `CLS` with no number while a `VIEW PRINT` window is set, clear only the window's
  rows (graphics elsewhere stay). `CLS 0`, `CLS 1` and `CLS` with no window clear the whole
  screen. Other numbers are `Illegal function call`.
- `'$PADKEYS: 'OFF'` (default `'ON'`): gamepad 0 no longer types arrows, Enter, Esc and space
  into `INKEY$`, for programs that read the gamepad with `PAD` and use a v32kbd keyboard too.
  Another value is a translation error.
- `CARDFILE$(n)` is the name of the memory card's nth file (from 1), `""` past the last or when
  there is no card of this program; n below 1 is `Illegal function call`. `CARDFREE` is the number
  of words still free for `SAVEDATA` (0 with no card or another game's). They need v32cc's
  `v32_card_file`.
- Memory card file names are 1 to 23 characters, as v32cc's card keeps them; a longer one is `Bad
  file name`. A 24th character was accepted and dropped, so two names could be one file.
- The v32kbd keyboard (one event a frame) is now read in every wait for a frame (`VSYNC`, ...),
  so keys typed while a program only does `VSYNC` are no longer lost: `INKEY$` and `INPUT` get
  them afterwards (type-ahead, as in QBasic). Gamepad presses are still turned into keys only
  when a key is asked for.
- The v32kbd keyboard is found on any gamepad port but the first (1 to 3), by its first key event, and again
  when it is moved: `--kbd-port=auto`, the new default. It was port 1 unless `--kbd-port` said otherwise when
  the program was built, so a keyboard on another port did nothing. `--kbd-port=1` to `3` fix the port as
  before. `INPUT` with a device plugged in that has sent no key yet goes to the on-screen keyboard when a
  button of gamepad 0 is pressed (it may be a second gamepad). Tests: `kbdport1` to `kbdport3`.
- `SELECT CASE` on an `INTEGER` expression with 4 or more `CASE` clauses that are all constants
  (literals, negatives, `CONST`s, ranges of up to 256 values; no `IS`, no value named twice) is
  now a C `switch`, which v32cc turns into a jump table, so the choice takes constant time.
  Otherwise the chain of comparisons, as before; the results are the same either way.
- `SYNTHVOLUME level, group` sets the volume of a voice group: group 1 is the music voices
  (1 to 8), group 2 the effect voices (9 to 12); `SYNTHVOLUME level` is still the master. Levels
  are 0 to 15 (15 at the start), out of range is `Illegal function call` as for the master. The
  group may be an expression; a group other than 1 or 2 is `Illegal function call` at run time,
  and an error at translation when it is a number. A voice's volume is envelope x instrument
  volume x note volume x master x group, applied at the next frame also to notes sounding; level
  0 is silent, not stopped. No new reserved word. Programs without a group sound the same.
  Needs v32cc's `synth_volume_music` and `synth_volume_sfx` in `<v32synth.h>`.
- Tests: `volume` (the SPU channel volumes of held notes on voices 1, 8, 9 and 12, from
  `--spu-trace`, read by the new `tests/spuvol.py`), and the group's errors in `synth_errors`
  and `synth_syntax`.
- Tests: `view` (seven scenarios of the text screen: scrolling, `LOCATE` outside the window, `CLS 2`,
  `CLS`, the 25 rule, reset, a one-row window), `view_run_errors`, `view_errors` and
  `view_type_errors` (translation errors), `meta_errors` (a bad `'$PADKEYS`), `padkeys_on` and
  `padkeys_off` (gamepad 0 and a keyboard together), `typeahead` (keys typed during `VSYNC`),
  `card_files` (`CARDFILE$` and `CARDFREE` on a blank card, no card and another game's card),
  `selectcase` (jump table and chain give the same results, with duplicates, `EXIT FOR`, `EXIT DO`,
  `GOTO` and nested `SELECT`; the number of C `switch` statements written).
- New sample `samples/logo/`: V32LOGO, turtle graphics after LogoWriter (about 2,900 lines of
  V32BASIC), for a v32kbd keyboard or the gamepad alone. Tests: six `logo_*` sessions typed from
  `tests/logo/` (the language, procedures, errors, room, pages, and a procedure written by gamepad).
- Fixed (in v32cc, whose start code now zeroes the globals): a program could stop at once with
  INVALID MEMORY READ when the console's BIOS had left variables of its own in RAM, as V32LOGO did in the
  DesktopEmulator. Rebuild cartridges made earlier. Test: `dirtyram` (V32LOGO with v32sim's `--dirty-ram`).
- Needs v32cc `20261218-dev` (`synth_volume_music`, `synth_volume_sfx`, `v32_card_file`).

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
