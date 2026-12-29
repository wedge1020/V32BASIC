# V32BASIC: usage and dialect

**English** | [Español](USAGE.es.md) | [Français](USAGE.fr.md) <!-- langlinks -->

V32BASIC reads a QBasic-style program and writes C99 for `v32cc --hosted`. This page lists the
command line, what the language supports, the Vircon32 extensions, and how V32BASIC differs
from QBasic 1.1.

## Command line

```
V32BASIC [options] PROGRAM.bas [-o OUT]
```

| option | meaning |
|---|---|
| `-o FILE.c` | write the C (the default is `PROGRAM.c`) |
| `-o FILE.asm` | also run `v32cc --hosted -I <runtime>` |
| `-o FILE.vbin` | also run v32cc and `v32as` |
| `-g` | `#line` markers to the `.bas` source (always on for `.c` output), and `-g` to v32cc and v32as |
| `--no-line-markers` | no `#line` markers |
| `--keep-c` | keep the intermediate `.c` when the output is `.asm` or `.vbin` |
| `--cc=PATH`, `--as=PATH` | the v32cc and v32as to run (else `$V32CC`/`$V32AS`, the directory of `V32BASIC`, `PATH`) |
| `--cc-opt=OPT` | pass one option to v32cc (repeatable) |
| `--rom-xml=FILE` | with `.asm` or `.vbin` output: v32cc also writes packrom's ROM definition (title, version, `TEXTURE` and `SOUNDFILE` files) to FILE (see "Textures and sprites"), and V32BASIC writes `Make.sh` and `Make.bat` beside the program (see "Build scripts") |
| `--no-build-scripts` | with `--rom-xml`: do not write `Make.sh` and `Make.bat` |
| `--bounds-check` / `--no-bounds-check` | check array subscripts (default) or not |
| `--kbd-port=N` | gamepad port of the v32kbd keyboard, 1 to 3 (counted from 0), or `auto`, the default: whichever of those it is found on; 0 = no keyboard |
| `--tmp-words=N` | string scratch space in words (default 16384) |
| `--gosub-depth=N` | GOSUB nesting per procedure (default 64) |
| `-Werror` | warnings are errors |
| `--print-runtime-dir` | print the folder of the run time that V32BASIC uses, and exit |

The run time (`basrt.h`, `basrt.c`) is found through `$V32BASIC_LIB`, then from the folder of
the binary: `../lib/V32BASIC` (the source tree), `include/V32BASIC` (the release zip),
`../Vircon32/v32tools/include/V32BASIC` (`make sysinstall`, CMake) and `../share/V32BASIC/lib`
(`make install` to your home folder), then the folder it was installed to.
`V32BASIC --print-runtime-dir` prints the one it uses. The C that V32BASIC writes includes
`basrt.h` first and `basrt.c` last, so building it by hand is one v32cc call:

```sh
V32BASIC prog.bas                                   # prog.c
v32cc --hosted -I "$(V32BASIC --print-runtime-dir)" prog.c -o prog.asm
v32as prog.asm -o prog.vbin
packrom ...                                         # as for any v32cc program
```

Errors and warnings are `FILE:LINE: error: ...`, and nothing is written when there are errors.

## Programs

- Line numbers are labels: `10 PRINT "HI"` and `GOTO 10`. Named labels are `name:` at the start of
  a line. Both forms can be mixed, and numbers need not be in order.
- Keywords and names are case-insensitive. `'` and `REM` start comments, `:` separates statements,
  `_` at the end of a line continues it, `?` is `PRINT`.
- The module-level code runs first; `SUB`, `FUNCTION` and `DEF FN` definitions can come anywhere and
  are called before or after their definition. `DECLARE` lines are accepted and ignored.
- Metacommands are comments, as in QBasic: `'$TITLE: 'Space Shooter'` and `'$VERSION: '1.2'`
  (also after `REM`) set the cartridge's title and version (`major.minor`) in the ROM definition.
  `'$SAVEID: 'name'` names the program's memory card (see "Sound and saves").
  `'$PADKEYS: 'OFF'` (default `'ON'`) stops gamepad 0 typing arrows, Enter, Esc and space into
  `INKEY$` (see "Keys"); another value is an error. Other `$` comments, such as `'$DYNAMIC`,
  are ignored.
- `'$INCLUDE: 'file.bi'` (also after `REM`) reads another source file in place of the comment.
  The path is relative to the file that names it; include files can include others, 16 deep,
  and a file that includes itself is an error. An include can hold anything a program can:
  `DATA` and labels, `CONST`, `TYPE`, `DIM SHARED`, procedures. Errors in it name the include
  and its line. `TEXTURE` and `SOUNDFILE` paths inside an include are still relative to the
  main program.
- The program ends at `END`, `STOP`, `SYSTEM` or the last line. The screen then shows
  "Press any key to continue"; a key (or START) restarts the cartridge.

## Types

| suffix | `AS` | V32BASIC | QBasic |
|---|---|---|---|
| `%` | `INTEGER` | 32-bit int | 16-bit |
| `&` | `LONG` | 32-bit int | 32-bit |
| `!` (default) | `SINGLE` | 32-bit float | 32-bit |
| `#` | `DOUBLE` | 32-bit float (the console has no other) | 64-bit |
| `$` | `STRING` | variable length, any size | up to 32767 |

`DEFINT/DEFLNG/DEFSNG/DEFDBL/DEFSTR` letter ranges set the type of names without a suffix.
`TYPE ... END TYPE` records hold numbers and other records (not strings). A record variable is
`DIM p AS Point`; its fields are `p.x`. Arrays of records work: `ps(3).x`.

Numbers are converted as QBasic does: assigning a SINGLE to an INTEGER rounds half to even
(`CINT`); `/` and `^` give SINGLE; `\`, `MOD`, `AND`, `OR`, `XOR`, `EQV`, `IMP`, `NOT` work on
integers; comparisons give -1 (true) or 0.

## Variables, arrays, scope

- Variables need no declaration. A name and an array of the same name (`a` and `a()`) are
  different things, as in QBasic.
- `DIM a(10)`, `DIM b(1 TO 5, 0 TO 3) AS INTEGER`, `DIM SHARED ...`, `REDIM` (clears), `ERASE`
  (frees), `OPTION BASE 0|1`. An array used without `DIM` gets 0 (or 1) to 10 in each dimension.
  Up to 8 dimensions.
- Module-level variables are seen in a `SUB`/`FUNCTION` only if they are `DIM SHARED` at module
  level or named in a `SHARED` statement inside it. `CONST`s are seen everywhere. `DEF FN`s see
  module-level variables, as in QBasic.
- Variables inside a `SUB`/`FUNCTION` are local and fresh on every call (recursion works).

## Procedures

```basic
SUB Name (a, b$, arr(), BYVAL n%, p AS Point)  ...  END SUB
FUNCTION Name$ (x)  ...  Name$ = result  ...  END FUNCTION
DEF FNname (x) = expression
DEF FNname (x)  ...  FNname = result  ...  END DEF
```

Arguments are passed by reference (the procedure changes the caller's variable) unless the
parameter is `BYVAL` or the argument is an expression; `(n)` in parentheses passes a copy, as in
QBasic. Array parameters are written `arr()` in both places. Calls are `CALL Name(a, b)` or
`Name a, b`. `EXIT SUB`, `EXIT FUNCTION`, `EXIT DEF` leave early. `GOSUB` and `RETURN` work inside
procedures, with labels local to each procedure.

## Statements

| | |
|---|---|
| assignment | `[LET] x = expr`, `SWAP a, b`, `MID$(s$, start[, n]) = t$` (overwrites characters in place; the length of `s$` stays the same) |
| decisions | `IF ... THEN ... [ELSE ...]` on one line (`THEN 100` jumps); block `IF / ELSEIF / ELSE / END IF`; `SELECT CASE` with `CASE 1, 3 TO 5, IS > 9`, `CASE ELSE` (numbers or strings; see the note below the table for speed) |
| loops | `FOR ... TO ... [STEP ...] / NEXT [v[, w]]`, `WHILE / WEND`, `DO [WHILE c|UNTIL c] / LOOP [WHILE c|UNTIL c]`, `EXIT FOR`, `EXIT DO` |
| jumps | `GOTO`, `GOSUB`, `RETURN [label]`, `ON n GOTO|GOSUB l1, l2, ...` |
| data | `DATA` (numbers, `&H`/`&O` numbers, bare words, quoted strings, empty items), `READ`, `RESTORE [label]`: a word or quoted string `READ` into a number is `Syntax error`, as in QBasic; `RESTORE label` goes to the first item written after the label |
| text | `PRINT` with `;`, `,` (14-column zones), `TAB(n)`, `SPC(n)`; `PRINT USING` (below); `CLS [0|1|2]`; `VIEW PRINT [top TO bottom]` (the text window, see "The screen"); `LOCATE row, col`; `COLOR fg[, bg]` |
| input | `INPUT ["prompt";|,] v1, v2$ ...` (`?Redo from start` on a bad entry), `LINE INPUT ["prompt";] v$` |
| graphics | `SCREEN n`, `PSET (x, y)[, c]`, `PRESET`, `LINE [(x1, y1)]-(x2, y2)[, c][, B|BF]`, `CIRCLE (x, y), r[, c]`, `CIRCLE (x, y), r, c, start, end[, aspect]`, `PAINT`, `GET`, `PUT`, `PALETTE` (see "Reading and copying the screen") |
| sprites | `SPRITEDEF n, texture, (x1, y1)-(x2, y2)[, (hotx, hoty)]`, `SPRITE n, (x, y)[, scalex][, scaley][, angle][, tint]` (see "Textures and sprites") |
| maps | `TILEMAP name, "level.tmx" [, "layer"]` or `TILEMAP name, "ground.vmap", width [, height]`, then `name(row, column)` (see "Tile maps") |
| text in graphics | `DRAWTEXT (x, y), text$[, scale][, tint]`: text in the console's own 10x20 font at a pixel position, over what is drawn, scaled and tinted like a sprite (see "Textures and sprites") |
| sound | `PLAYSOUND snd[, channel][, volume][, speed][, loop]`, `STOPSOUND [channel]`, `PAUSESOUND [channel]`, `RESUMESOUND [channel]`, `SOUNDVOLUME volume[, channel]`, `SOUNDSPEED speed, channel`, `PLAY mml$`, `SOUND hz, ticks` (see "Sound and saves") |
| synth | `SYNTHPLAY cue`, `SYNTHSFX cue`, `SYNTHSTOP [cue]`, `SYNTHNOTE voice, instrument, note[, frames][, volume]`, `SYNTHVOLUME level[, group]`, `SYNTHVOICEVOLUME voice, level` (see "Music: V32SYNTH") |
| saves | `SAVEDATA file$, value, ...`, `LOADDATA file$, variable, ...`, `KILL file$` (see "Sound and saves") |
| files | `OPEN`, `CLOSE`, `PRINT #`, `WRITE [#]`, `INPUT #`, `LINE INPUT #` (see "Files") |
| memory | `POKE address, value` (see "Memory and assembly") |
| assembly | `ASM "instruction" [, "instruction"...]` (see "Memory and assembly") |
| other | `RANDOMIZE [seed]`, `SLEEP [seconds]`, `BEEP`, `END`, `STOP`, `SYSTEM`; `WIDTH` and `KEY` are accepted and ignored |
| extension | `VSYNC`: draw the screen and wait for the next frame (1/60 s) |

Speed of `SELECT CASE`: on an `INTEGER` or `LONG` expression with 4 or more `CASE` clauses (counting
`CASE ELSE`) that all name constants (numbers, negative numbers, `CONST`s, and `a TO b` ranges
of up to 256 values), V32BASIC writes a C `switch`, which v32cc turns into a jump table, so the
choice takes the same time whichever `CASE` matches. A `CASE` with a variable or an expression,
an `IS` test, a value that two `CASE`s both name (the first one wins either way), a range of more
than 256 values, a `SINGLE` or a string selector keeps the chain of comparisons, one `CASE`
after another. The results are the same; `EXIT FOR`, `EXIT DO`, `GOTO` and a nested `SELECT CASE`
work inside any `CASE`. In a game loop that dispatches on many commands, order the chain's
likeliest `CASE`s first, or make them constants.

## Functions

Numbers: `ABS INT FIX SGN SQR SIN COS TAN ATN EXP LOG RND [(n)] TIMER CINT CLNG CSNG CDBL`.
Strings: `LEN ASC(s$[, n]) VAL INSTR([start,] a$, b$) LEFT$ RIGHT$ MID$(s$, start[, n]) CHR$ STR$ UCASE$
LCASE$ LTRIM$ RTRIM$ SPACE$ STRING$(n, code|s$) HEX$ OCT$`.
Screen and keys: `INKEY$ CSRLIN POS(0) POINT(x, y) STICK(n) STRIG(n) INPUT$(n[, #file])`.
Files: `EOF(n) FREEFILE` (see "Files").
Arrays: `LBOUND(a[, dimension]) UBOUND(a[, dimension])` (the array by its bare name, or `a()`;
dimensions count from 1).
Memory: `PEEK(address) VARPTR(variable) SADD(string$)`.
Colours and textures: `RGB(r, g, b) RGBA(r, g, b, a) TEXTURE("file.png")` (see "Textures and sprites").
Sound and saves: `SOUNDFILE("file.wav") SOUNDSTATE(channel) CARDSTATE CARDFREE CARDFILE$(n) FILEEXISTS(file$)` (see "Sound and saves").
Music: `TONE("name") SYNTHPLAYING[(cue)]` (see "Music: V32SYNTH").

## PRINT USING

`PRINT USING format$; v1; v2 ...` prints each value through the next field of `format$`; the
text between fields is printed as it is, `_` prints the next character as text, and the format
starts again from the top when values remain. A `;` or `,` at the end keeps the cursor on the line.

| field | prints |
|---|---|
| `###.##` | a number right-aligned, rounded to the `#`s after the point (half away from zero) |
| `+` first or last | the sign, `+` or `-` |
| `-` last | a `-` after a negative number |
| `**` | fills the leading spaces with `*` |
| `$$` | a `$` just before the digits; `**$` does both |
| `,` before the point | a comma every three digits |
| `^^^^`, `^^^^^` | exponent form, with 2 or 3 exponent digits |
| `!` | the first character of a string |
| `\  \` | as many characters as the field is wide (2 plus the spaces), padded with spaces |
| `&` | the whole string |

A number too wide for its field is printed whole after a `%`. A number for a string field, or a
string for a number field, stops with "Type mismatch".

Extensions for the console:

| | |
|---|---|
| `PAD(button[, port])` | -1 while a gamepad button is held: 0 left, 1 right, 2 up, 3 down, 4 A, 5 B, 6 X, 7 Y, 8 L, 9 R, 10 START (port 0 by default) |
| `PADPRESSED(button[, port])` | -1 only on the frame a button goes down: one press, one step |
| `PADHELD(button[, port])` | how many frames a button has been held: 1 on the first, 0 while it is up |
| `KEYDOWN(key)` | -1 while a v32kbd key is held: a letter or digit code (`KEYDOWN(ASC("A"))`), or 1-4 for the arrows up, down, left, right |
| `FRAMES` | the console's frame counter (60 per second) |

## The screen

Text is 80 columns by 24 rows, 8x15 pixels each (QBasic has 25 rows: `LOCATE 25` is row 24).
`COLOR` uses the 16 CGA colours; foreground colours are per character, but the console terminal
has one background colour for the whole screen, so `COLOR , bg` changes it everywhere.

`SCREEN n` picks the coordinate system for graphics; the picture is scaled to 640x360 and
centred: `SCREEN 1`, `7` and `13` are 320x200 (x1.8), `2` and `8` are 640x200, `9` is 640x350, `11`
and `12` are 640x480 (x0.75), and `SCREEN 0` (the default) is 640x360 pixels as they are. Text and
graphics share the screen, as in QBasic's graphics modes. Colours 0-15 are CGA; 16-255 come from
a fixed 3-3-2 colour cube, not VGA's palette.

The screen is drawn when a `PRINT` statement finishes, when `INKEY$` finds nothing waiting, and
at `INPUT`, `SLEEP`, `VSYNC` and `END`.

`VIEW PRINT top TO bottom` sets the text window: the rows (1 to 24; a bottom of 25 means 24, as
with `LOCATE`) that `PRINT` scrolls. Rows above and below keep their text, so a status line, a
score or a drawing can sit beside a scrolling log. `VIEW PRINT` alone makes the whole screen the
window again. Setting a window moves the cursor to its first row. Unlike QBasic, `LOCATE` may
still go to any row of the screen, and text printed on a row below the window does not scroll
the screen (a newline on the last row stays on it); above the window a newline moves down into
the window. A top below 1, a bottom above 25, or a bottom (25 counted as 24) above the top's row,
that is `VIEW PRINT 25 TO 25` or `5 TO 3`, is `Illegal function call`. The other forms of `VIEW` (the graphics viewport,
`VIEW (x1, y1)-(x2, y2)`) are translation errors. `VIEW` is a reserved word.

`CLS` with a window set, and `CLS 2`, clear only the window's rows: the text, and graphics drawn
on those rows (`PSET`, `LINE`, `SPRITE`, `DRAWTEXT`), while graphics elsewhere stay; the cursor
goes to the window's first row. `CLS 0` and `CLS 1`, and `CLS` with no window, clear the whole
screen (the cursor goes to the window's first row, row 1 with no window). Any other number is
`Illegal function call`.

## Reading and copying the screen

The console's GPU cannot read pixels back. A program that uses `POINT`, `PAINT`, `GET`, `PUT` or
`PALETTE` therefore keeps a copy of the screen in RAM and draws through it, which costs CPU time;
a program that uses none of them draws straight to the GPU.

- `POINT(x, y)` is the colour attribute at a pixel, -1 off the screen.
- `PAINT (x, y)[, paint][, border]` fills up to the border colour.
- `GET (x1, y1)-(x2, y2), a` saves a rectangle in a numeric array, and `PUT (x, y), a[, action]`
  draws it: `XOR` (the default), `PSET`, `PRESET`, `OR` or `AND`. The array holds one element per
  pixel after the width and height, so it needs at least width x height + 2 elements. This is the
  V32DOS BASIC layout: an array sized for QBasic's packed bit planes is too small (`Illegal
  function call`).
- `PALETTE attribute, colour` recolours what is drawn with that attribute; `PALETTE` alone
  restores the colours. `SCREEN` restores them too, and clears the screen.
- `PRINT`, `DRAWTEXT` and sprites are not in the copy: `POINT`, `GET` and `PAINT` do not see them.

## Files

Sequential text files are kept on the memory card, beside `SAVEDATA`'s.

- `OPEN name$ FOR INPUT|OUTPUT|APPEND AS [#]n`, with `n` from 1 to 8; `FREEFILE` is a free number.
- `PRINT #n,` and `WRITE #n,` write; `INPUT #n,`, `LINE INPUT #n,` and `INPUT$(count, #n)` read;
  `EOF(n)` is -1 at the end; `CLOSE [#n, ...]` closes (`END` closes what is left open).
- A name is 1 to 23 characters, taken as written (no drives or folders). The card holds 16 files
  for the program, `SAVEDATA`'s included.
- There are no random-access or binary files.

## Textures and sprites

A cartridge carries up to 256 textures (PNG images up to 1024x1024). A sprite is a rectangle of
one of them, drawn anywhere on the screen, scaled, mirrored, turned and tinted.

```basic
'$TITLE: 'Space Shooter'
CONST SHEET = TEXTURE("gfx/sheet.png")          ' a file beside the program
SPRITEDEF 1, SHEET, (0, 0)-(31, 31), (16, 16)   ' sprite 1: 32x32, hotspot at its centre
COLOR , RGB(10, 20, 60)                         ' the background
DO
    CLS                                         ' clear the frame
    SPRITE 1, (x, y)                            ' draw it with its hotspot at (x, y)
    LOCATE 1, 1: PRINT "Score:"; score
    VSYNC                                       ' show the frame, wait for the next
LOOP
```

- `TEXTURE("file")` is the texture's number, fixed when the program is translated: the first file
  named is 0, the next 1, and the same file again gives the same number. It takes a quoted
  name only, so it can be a `CONST`. The path is relative to the `.bas` file. V32BASIC writes a
  `#texture` line for each file, and v32cc lists them in the ROM definition (`--rom-xml`).
- `SPRITEDEF n, texture, (x1, y1)-(x2, y2)[, (hotx, hoty)]` makes sprite `n` (0 to 4095) from the
  texture's pixels x1..x2, y1..y2 (both ends included). The hotspot is the point that `SPRITE`
  puts at (x, y), counted from the rectangle's top left corner; the default is (0, 0). A tile
  sheet is cut with a loop: `FOR i = 0 TO 7: SPRITEDEF 10 + i, T, (i * 16, 0)-(i * 16 + 15, 15): NEXT`.
- `SPRITE n, (x, y)[, scalex][, scaley][, angle][, tint]`: any of the last four can be left empty
  (`SPRITE 1, (x, y), , , , RGB(255, 0, 0)`). One scale scales both ways; a negative scale
  mirrors (`-1, 1` flips left to right); the angle is in radians, like `SIN` and `COS`, and turns
  about the hotspot; the tint multiplies each pixel's colour (`RGBA(255, 255, 255, 128)` is half
  transparent). (x, y) and the scale follow `SCREEN`'s coordinates, like `PSET`.
- `RGB(r, g, b)` and `RGBA(r, g, b, a)` (0 to 255 each) make a colour. Wherever a colour is taken
  (`PSET`, `LINE`, `CIRCLE`, the tint, and `COLOR`'s background), 0-15 are the CGA colours, 16-255
  the colour cube, and any other value is a colour from `RGB`/`RGBA`. (A fully transparent
  `RGBA` with only red set falls in 0-255 and reads as a colour number.)
- `CLS` clears the screen to the background colour (or the `VIEW PRINT` window's rows, see "The
  screen"). For a game, clear and draw the whole frame
  each time, then `VSYNC`: the text screen is then redrawn only where it holds text, so a frame
  loop with a few lines of text costs little. Text is drawn on its background colour, over
  sprites drawn before it.
- `DRAWTEXT (x, y), text$[, scale][, tint]` draws text in the console's font (10x20 pixels a
  character, the BIOS texture) with its top left corner at (x, y), in `SCREEN`'s coordinates.
  It is drawn where it is called, over what came before, unlike `PRINT`'s text screen. The scale
  and the tint work as `SPRITE`'s (`DRAWTEXT (10, 6), "SCORE", 2, RGB(255, 220, 0)`). An empty
  string draws nothing.
- An undefined sprite, a texture number the cartridge does not have, or a rectangle outside
  0..1023 is `Illegal function call`.

Building the cartridge: `--rom-xml` has v32cc write the ROM definition. It names each texture as a
`.vtex` beside the definition, which `png2vircon` makes from the PNG:

```sh
V32BASIC game.bas -o game.vbin --rom-xml=game.xml
png2vircon gfx/sheet.png -o sheet.vtex
packrom game.xml -o game.v32
```

(The tests build cartridges with `tests/mkcart.py IN.vbin OUT.v32 sheet.png ...`, which
converts 8-bit PNGs itself; it is enough for v32sim.)

## Tile maps

`TILEMAP name, "level.tmx" [, "layer"]` gives the program a layer of a map drawn in Tiled: the
first tile layer, or the one named.

```basic
TILEMAP level, "maps/level.tmx"             ' the map's first tile layer
TILEMAP walls, "maps/level.tmx", "walls"    ' the layer called "walls"
...
FOR row = 0 TO level_HEIGHT - 1
    FOR column = 0 TO level_WIDTH - 1
        t = level(row, column)
        IF t THEN SPRITE t, (column * level_TILE_WIDTH, row * level_TILE_HEIGHT)
    NEXT
NEXT
```

- `name(row, column)` is a tile, `row` and `column` from 0, the top row first (`OPTION BASE` does
  not change that). The number is the tile's id minus the map's first id, so an empty place and tile
  0 are both 0: the numbers of the stock `tiled2vircon`.
- `name_WIDTH`, `name_HEIGHT` (in tiles), `name_TILE_WIDTH` and `name_TILE_HEIGHT` (in pixels) are
  constants: they can be used in `CONST` and as array bounds.
- The map stays in the cartridge's ROM (v32cc's `#tilemap` puts it there). It is read only:
  assigning to a tile is an error, and it is not an array for `DIM`, `ERASE`, `UBOUND`, `SAVEDATA`
  or a `name()` argument. A tile passed to a `SUB` is passed by value.
- A row or column out of range is `Subscript out of range`, checked as for arrays
  (`--no-bounds-check` turns both checks off).
- The statement stands at the top level (not in a `SUB`, a `FUNCTION` or a block) and counts
  everywhere in the program, above it too. `TILEMAP` is not a reserved word.
- The file is looked for in the program's folder, as `TEXTURE` files are (a full path works too).
  CSV, Base64 (plain, zlib or gzip) and XML layer data are read. A missing file or layer, a damaged
  or infinite map and a name used twice are errors; flipped or turned tiles lose their marks, with
  a warning (which v32cc repeats).

A `.vmap` that `tiled2vircon` (or `MEDIAtoVIRCON map.tmx`) made of a layer can be named too, with
the size of the map in tiles, which the file does not say:

```basic
TILEMAP ground, "maps/ground.vmap", 40       ' 40 tiles wide, the height worked out
TILEMAP walls, "maps/walls.vmap", 40, 30     ' 40 x 30, checked
```

- Width and height are plain whole numbers. Give both: a wrong width that happens to divide the
  number of tiles goes unnoticed and gives a skewed map.
- It is read like a map from a `.tmx`, with `name_WIDTH` and `name_HEIGHT`, but there is no
  `name_TILE_WIDTH` or `name_TILE_HEIGHT`: the file does not say.
- The numbers are those of the layer, except that `tiled2vircon` writes 0 for a tile flipped
  horizontally. A number below 0 stays as it is.
- Released versions of the stock `tiled2vircon` (up to v26.11.05) write a broken file when the
  map's Tile Layer Format is Base64: use CSV, or `MEDIAtoVIRCON`.
- A `.vmap` needs v32cc `20261229-dev` or later. If you have the `.tmx`, naming it is simpler.

## Sound and saves

A cartridge carries up to 1024 sounds (16-bit WAV files at 44100 Hz), played on 16 channels at
once. The memory card keeps up to 16 small files for the program, from one run to the next.

```basic
'$SAVEID: 'Space Shooter'                       ' the card's owner (default: the title)
CONST LASER = SOUNDFILE("sfx/laser.wav")        ' a file beside the program
IF FILEEXISTS("best") THEN LOADDATA "best", best, best$
...
PLAYSOUND LASER                                 ' on the first free channel
...
IF score > best THEN best = score: best$ = name$: SAVEDATA "best", best, best$
```

Sound:

- `SOUNDFILE("file")` is the sound's number, fixed when the program is translated, like
  `TEXTURE`: the first file named is 0. V32BASIC writes a `#sound` line for each file; `-1` is
  the console's own beep (`BEEP` plays it).
- `PLAYSOUND snd[, channel][, volume][, speed][, loop]` starts the sound from its beginning; any of
  the last four can be left empty. With no channel (or -1) the first stopped channel plays it, and
  when all 16 are busy nothing plays. A channel (0 to 15) is stopped first. Volume and speed
  default to 1 (2 is twice as loud or fast, and an octave higher); a non-zero `loop` repeats the
  sound until it is stopped.
- `STOPSOUND`, `PAUSESOUND` and `RESUMESOUND` act on one channel, or on all of them with no
  argument. `SOUNDVOLUME v` sets the volume of everything (0 to 2), `SOUNDVOLUME v, ch` one
  channel's; `SOUNDSPEED s, ch` changes a channel's speed while it plays.
- `SOUNDSTATE(ch)` is 0 stopped, 1 paused, 2 playing.
- A sound number the cartridge does not have, or a channel outside 0..15, is
  `Illegal function call`.

Saves:

- `SAVEDATA file$, item, ...` writes a file of numbers and strings: any expressions, and whole
  arrays written `name()`. Saving again replaces the file. Names are 1 to 23 characters.
- `LOADDATA file$, variable, ...` reads them back, in the same order, into variables, array
  elements, fields or whole arrays (`name()`, already `DIM`med to the size that was saved). It
  checks the whole file first, so on an error no variable has changed. A file may hold more
  items than are read; INTEGER and SINGLE values load into either type; a string where a number
  is read (or the other way round) is `Type mismatch`. A `TYPE` variable is saved and loaded
  by its fields.
- `KILL file$` removes a file. `FILEEXISTS(file$)` is -1 if the program's card holds it, else 0.
- `CARDFILE$(n)` is the name of the card's nth file, from 1, in the card's directory order;
  it is `""` past the last file, with no card and with another game's card, so
  `n = 1: DO WHILE CARDFILE$(n) <> "": n = n + 1: LOOP` counts the files. `n` below 1 is
  `Illegal function call`. `CARDFREE` is the number of words still free for `SAVEDATA`: 0 with no
  card or another game's card. `CARDFREE` before and after a
  `SAVEDATA` tells how much it took.
- `CARDSTATE` is 0 with no card, 1 when the card is the program's, 2 when it is blank (it becomes
  the program's on the first `SAVEDATA`), 3 when it holds another game's data. A Vircon32 card
  belongs to one game: another game's card is only read as empty and is never written.
- The card's owner is the `'$SAVEID` name, else the `'$TITLE`, else the program's file name;
  only its first 20 characters count. Keep it the same from one version of a game to the next.
- Errors: no card is `Device unavailable`, another game's card `Permission denied`, a missing
  file `File not found`, a full card (256K words) `Disk full`, a file cut short
  `Input past end of file`, a bad name `Bad file name`. Check `CARDSTATE` first to avoid them.
- The files use v32cc's `<v32card.h>`; programs with no card statement do not include it.

Building the cartridge: `--rom-xml` lists the sounds too, as `.vsnd` files beside the definition,
which `wav2vircon` makes:

```sh
V32BASIC game.bas -o game.vbin --rom-xml=game.xml
png2vircon gfx/sheet.png -o sheet.vtex
wav2vircon sfx/laser.wav -o laser.vsnd
packrom game.xml -o game.v32
```

(`tests/mkcart.py` packs `.wav` files as well, and `tests/mkcart.py --blank-card card.memc` makes
an empty card for `v32sim -M card.memc`.)

`PLAY` takes QBasic's music strings (`O L T N A-G # + - . < > P MN ML MS MF MB`) and `SOUND` a
frequency and a length in clock ticks (18.2 a second). Both play one square wave on SPU channel
3, which `PLAYSOUND` with no channel then leaves alone. `MB` music plays on while the program
runs, as long as it waits for frames.

## Music: V32SYNTH

V32SYNTH is the tone synth the v32 tools share: one `.tone` text file holds instruments, songs and
sound effects (MML, one line per channel), and the cartridge plays them note by note from a table
of 2 words a note, instead of seconds of 44.1 kHz audio in a VSND. The same file works in v32lua,
v32cc, v32c++ and v32as, and sounds the same in each (the format: V32SYNTH.md with v32lua,
`docs/SYNTH.md` with v32cc; `v32tone` previews a file and imports MIDI).

```basic
'$TONE: 'music/chiptune.tone'                   ' beside the program, like SOUNDFILE files
theme = TONE("theme")                           ' a song, effect or instrument, by name
SYNTHPLAY theme
DO
    IF PADPRESSED(4) THEN SYNTHSFX TONE("coin")    ' effects play over the music
    IF NOT SYNTHPLAYING THEN SYNTHPLAY theme
    VSYNC                                       ' the music advances once a frame
LOOP
```

- `'$TONE: 'file.tone'` reads the file when the program is translated (an error names the
  `.tone` file and its line). Its path is relative to the program's folder, as `SOUNDFILE` paths
  are, also inside an `'$INCLUDE`. A program may name several files; their names must differ.
  V32BASIC writes one short looped WAV per waveform the file uses, `v32synth_<wave>.wav`, beside
  the `.tone`: these are cartridge sounds like any `SOUNDFILE`, listed by `--rom-xml` and
  converted by `Make.sh`.
- `TONE("name")` is a song, sound effect or instrument of a `'$TONE` file, as a small number
  fixed at translation (it fits any numeric variable). The name is matched as the file writes it,
  else ignoring case.
- `SYNTHPLAY cue` starts a song on the 8 music voices (the song that played stops);
  `SYNTHSFX cue` plays a song or effect on the 4 effect voices, in turn, so effects overlap.
  `SYNTHSTOP cue` stops the voices playing that cue, `SYNTHSTOP` alone the music.
- `SYNTHNOTE voice, instrument, note[, frames][, volume]` plays one note: voice 1 to 12 (9 to 12
  are the effect voices), an instrument from `TONE`, note a MIDI number (60 is middle C, 0
  releases the voice), held `frames` frames (0, the default: until released), volume 0 to 15
  (default 15).
- `SYNTHVOLUME level`: the synth's master volume, 0 to 15 (15 at the start). `SYNTHVOLUME level,
  1` sets the volume of the music voices (1 to 8) and `SYNTHVOLUME level, 2` that of the effect
  voices (9 to 12), also 0 to 15 and 15 at the start. A voice's volume is its envelope level x the
  instrument's volume x the note's volume x the master volume x its group's volume, and a change
  is heard at the next frame, also on notes already sounding. Level 0 is silent, not stopped:
  `SYNTHPLAYING` stays true. Starting or stopping a song, effect or note leaves the volumes as
  they are. The group may be an expression; a group other than 1 or 2 is `Illegal function call`
  at run time, and an error when the program is translated if it is a number.
- `SYNTHVOICEVOLUME voice, level`: the volume of one voice, 1 to 12, from 0 to 15.
- `SYNTHPLAYING(cue)` is -1 while a voice plays that cue, else 0; `SYNTHPLAYING` alone is -1
  while any music plays.
- The synth advances one frame each time the program waits for a frame: `VSYNC`, `SLEEP`,
  `INPUT`, `INKEY$` with nothing pressed, `END`, a full drawing queue. A loop that runs for many
  frames without any of these holds the music still, so give a game loop its `VSYNC`.
- The synth uses SPU channels 4 to 15. With a `'$TONE` file, `PLAYSOUND` with no channel picks
  from channels 0 to 3, and `STOPSOUND`, `PAUSESOUND` and `RESUMESOUND` with no channel act on
  those four only.
- A handle of the wrong kind (`SYNTHPLAY` of an instrument, `SYNTHNOTE` with a song), a number
  `TONE` did not give, or a voice, note, volume or group out of range is `Illegal function call`.
- The player is v32cc's `<v32synth.h>`: about 1,300 cycles a frame (of 250,000) for a 7-voice
  song with effects, 330 with nothing playing.

## Build scripts

With `--rom-xml`, V32BASIC writes `Make.sh` (and `Make.bat` for Windows) beside the program, as
v32cc does for C. Each rebuilds the whole cartridge from the `.bas`: translate and compile,
optimize when v32opt is there (`NO_OPT=1` skips it; `V32OPT` and `V32OPT_FLAGS` choose it), assemble,
convert every `TEXTURE` and `SOUNDFILE` file (png2vircon, wav2vircon, or MEDIAtoVIRCON for other
formats), and pack. Intermediate files go to `obj/`, cartridges to `bin/`. A script that
V32BASIC did not write is never replaced. `--no-build-scripts` writes neither.

```sh
V32BASIC game.bas -o obj/game.vbin --rom-xml=obj/game.xml && ./Make.sh      # bin/game.v32
```

## Keys

The keyboard is a v32kbd on any gamepad port but the first: the program finds it when a key is pressed, also after it
is moved to another port (`--kbd-port=N` fixes the port). `INKEY$` gives one character, or two
for special keys, as QBasic does: `CHR$(0) + "H"` (up), `"P"` (down), `"K"` (left), `"M"` (right),
`"S"` (Delete), `CHR$(0) + CHR$(59)` to `CHR$(68)` for F1 to F10; Enter is `CHR$(13)`, Esc `CHR$(27)`,
Backspace `CHR$(8)`. Held arrows repeat. Gamepad 0 also types: the d-pad gives the arrow keys, A and
START give Enter, B gives Esc and X gives a space, so programs written for the arrow keys play
with a gamepad. A program that reads gamepad 0 itself (`PAD`, `PADPRESSED`) and also takes a
v32kbd keyboard can put `'$PADKEYS: 'OFF'` at the top: gamepad 0 then types nothing into `INKEY$`,
`INPUT` and `LINE INPUT` (the keyboard still does, and `PAD` still reads the pad).

The keyboard reports one key event a frame, and V32BASIC reads it in every wait for a frame
(`VSYNC`, `INPUT`, `INKEY$` with nothing waiting, a full drawing queue), so keys typed while the
program is busy elsewhere are kept, up to 64, and `INKEY$` and `INPUT` get them afterwards, as
QBasic's type-ahead does. (`SLEEP` is the exception: it ends at a key and drops what was typed
before it.) Gamepad presses are turned into keys only when the program asks for a key.

`INPUT` and `LINE INPUT` read a line from the keyboard (Backspace edits, Esc clears). Without a
keyboard plugged in, they open the on-screen keyboard of the C library (d-pad and A to type,
START for Enter).

`'$ARROWKEYS: 'V32DOS'` gives the arrows as the V32DOS BASIC does, one character each:
`CHR$(30)` up, `CHR$(31)` down, `CHR$(29)` left, `CHR$(28)` right; other special keys then give
nothing. The default is `'QBASIC'`.

In v32sim, `--v32kbd=1 --kbd-sync --kbd-input=FILE` types the characters of FILE (newline =
Enter); `samples/guess.keys` is an example.

## Strings and memory

There is no garbage collector. Each string variable (and array element) owns one buffer from
the C library's `malloc`, reused when a new value fits. String expressions build their pieces in
a scratch area of `--tmp-words` words, emptied at the start of each statement that uses it, so
loops do not leak. A statement whose temporaries do not fit stops with "Out of string space";
raise `--tmp-words`. A string `FUNCTION` hands its value back in the caller's part of the scratch
area.

## Memory and assembly

The console addresses memory in 32-bit words, so these work on words, not QBasic's bytes:

| | |
|---|---|
| `PEEK(address)` | the word at `address` |
| `POKE address, value` | writes one word |
| `VARPTR(v)` | the address of a variable, an array element (`a(3)`) or a field (`p.x`) |
| `SADD(s$)` | the address of a string's characters, one per word; it changes when the string is given a longer value |

The memory map: RAM from 0 to `&H3FFFFF`, the BIOS from `&H10000000`, the cartridge's program ROM
from `&H20000000`, the memory card from `&H30000000`. There is no `DEF SEG`. `POKE` into memory that
v32cc's heap or stack uses breaks the program; `VARPTR` and `SADD` give addresses that are safe to
use.

`ASM` writes one v32cc `asm { }` block: each quoted string is one instruction for v32as. Inside an
instruction, `{name}` is a numeric variable (INTEGER, LONG or SINGLE, with its suffix: `{n%}`), and
`{&name}` is the address of a variable or the label of a `SUB` or `FUNCTION`. Inside a `FUNCTION`,
`{FunctionName}` is its result. Strings, arrays, records, constants and by-reference parameters
cannot be named (copy them to a local variable first; `BYVAL` parameters can). Registers can be
used freely within one `ASM` statement but do not keep their values from one `ASM` to the next.

```basic
n% = 37
ASM "mov R0, {n%}", "iadd R0, 5", "mov {m%}, R0"       ' m% = 42
ASM "in R0, GPU_RemainingPixels", "mov {room&}, R0"    ' read an I/O port
```

I/O ports are reached this way (`in`/`out` take the port's name), since the console's port number
is part of the instruction; QBasic's `INP` and `OUT` are not provided.

## Run-time errors

Subscript out of range, Division by zero, Illegal function call, Out of DATA, Syntax error (a
`READ` of a word into a number), RETURN without
GOSUB, Out of string space, Out of memory, Out of stack space and the memory card's errors (see
"Sound and saves") print QBasic's message and end the program. There is no `ON ERROR`. The BASIC line is not printed; with `-g`, v32sim's debugger
and v32prof map addresses to `prog.bas:LINE`: every error passes through the run time's
`bas_error`, so `break bas_error` and `bt` in v32sim give the BASIC line.

Subscripts are checked with one unsigned comparison per dimension (`bas_ix1`, `bas_ix2`,
`bas_ixn`); an `ERASE`d array has no elements, so any use of it is out of range. In a game
that indexes arrays of records on every line, the checks can be a third of the CPU's work:
`--no-bounds-check` drops them once the program is known to be right.

## Differences from QBasic 1.1

- INTEGER is 32 bits, DOUBLE is a 32-bit float, so `HEX$(-1)` is `FFFFFFFF` and `32767 + 1` does
  not overflow. There is no overflow error.
- Numbers print with 7 significant digits through C's `%g` rules, so the switch to exponent form
  (`1E+10`, `1.234568E+07`) happens where C switches, which differs from QBasic for very small
  numbers (`.000123` prints as is).
- `RND` uses QBasic's 24-bit generator and default seed, but `RANDOMIZE n` seeds it differently, so
  sequences after `RANDOMIZE` differ from QBasic's.
- `TIMER` counts from the console clock at start-up plus frames since.
- One background colour for the whole screen; 24 text rows.
- `VIEW PRINT` is supported, with two differences: `LOCATE` may leave the window, and text on rows
  below it does not scroll. `CLS` with a window clears the window; `CLS 2` is the same.
- Arguments to a procedure's string parameter that are expressions are copies; if the procedure
  assigns to such a copy, the new buffer is not freed until the program ends.
- `INKEY$` waits for the next frame when no key is waiting (see "The screen").
- Not supported: random-access and binary files (`FIELD`, `GET #`, `PUT #`, `LOF`, `SEEK`),
  `ON ERROR`/`RESUME`/`ERR`, the event traps (`ON TIMER(n) GOSUB` and the like), `STATIC`, fixed-length strings (`STRING * n` is accepted as a
  variable-length string with a warning), string fields in `TYPE`, `DEF SEG`, `INP`/`OUT` (use
  `ASM`), `VIEW` (the graphics viewport; `VIEW PRINT` is supported), `WINDOW`, `DRAW`,
  `COMMON`/`CHAIN`/`SHELL`, `TIME$`/`DATE$`, `ENVIRON$`, `COMMAND$`.
