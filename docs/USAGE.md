# v32basic: usage and dialect

v32basic reads a QBasic-style program and writes C99 for `v32cc --hosted`. This page lists the
command line, what the language supports, the Vircon32 extensions, and how v32basic differs
from QBasic 1.1.

## Command line

```
v32basic [options] PROGRAM.bas [-o OUT]
```

| option | meaning |
|---|---|
| `-o FILE.c` | write the C (the default is `PROGRAM.c`) |
| `-o FILE.asm` | also run `v32cc --hosted -I <runtime>` |
| `-o FILE.vbin` | also run v32cc and `v32as` |
| `-g` | `#line` markers to the `.bas` source (always on for `.c` output), and `-g` to v32cc and v32as |
| `--no-line-markers` | no `#line` markers |
| `--keep-c` | keep the intermediate `.c` when the output is `.asm` or `.vbin` |
| `--cc=PATH`, `--as=PATH` | the v32cc and v32as to run (else `$V32CC`/`$V32AS`, the directory of `v32basic`, `PATH`) |
| `--cc-opt=OPT` | pass one option to v32cc (repeatable) |
| `--bounds-check` / `--no-bounds-check` | check array subscripts (default) or not |
| `--kbd-port=N` | gamepad port of the v32kbd keyboard, 0 to 3 (default 1; 0 = no keyboard) |
| `--tmp-words=N` | string scratch space in words (default 16384) |
| `--gosub-depth=N` | GOSUB nesting per procedure (default 64) |
| `-Werror` | warnings are errors |

The run time is found through `$V32BASIC_LIB`, then `../lib/v32basic` next to the binary. The C
that v32basic writes includes `basrt.h` first and `basrt.c` last, so building it by hand is one
v32cc call:

```sh
v32basic prog.bas                                   # prog.c
v32cc --hosted -I /path/to/lib/v32basic prog.c -o prog.asm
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
- The program ends at `END`, `STOP`, `SYSTEM` or the last line. The screen then shows
  "Press any key to continue"; a key (or START) restarts the cartridge.

## Types

| suffix | `AS` | v32basic | QBasic |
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
| assignment | `[LET] x = expr`, `SWAP a, b` |
| decisions | `IF ... THEN ... [ELSE ...]` on one line (`THEN 100` jumps); block `IF / ELSEIF / ELSE / END IF`; `SELECT CASE` with `CASE 1, 3 TO 5, IS > 9`, `CASE ELSE` (numbers or strings) |
| loops | `FOR ... TO ... [STEP ...] / NEXT [v[, w]]`, `WHILE / WEND`, `DO [WHILE c|UNTIL c] / LOOP [WHILE c|UNTIL c]`, `EXIT FOR`, `EXIT DO` |
| jumps | `GOTO`, `GOSUB`, `RETURN [label]`, `ON n GOTO|GOSUB l1, l2, ...` |
| data | `DATA` (numbers, bare words, quoted strings), `READ`, `RESTORE [label]` |
| text | `PRINT` with `;`, `,` (14-column zones), `TAB(n)`, `SPC(n)`; `CLS`; `LOCATE row, col`; `COLOR fg[, bg]` |
| input | `INPUT ["prompt";|,] v1, v2$ ...` (`?Redo from start` on a bad entry), `LINE INPUT ["prompt";] v$` |
| graphics | `SCREEN n`, `PSET (x, y)[, c]`, `PRESET`, `LINE [(x1, y1)]-(x2, y2)[, c][, B|BF]`, `CIRCLE (x, y), r[, c]` |
| other | `RANDOMIZE [seed]`, `SLEEP [seconds]`, `BEEP`, `END`, `STOP`, `SYSTEM`; `WIDTH` and `KEY` are accepted and ignored |
| extension | `VSYNC`: draw the screen and wait for the next frame (1/60 s) |

## Functions

Numbers: `ABS INT FIX SGN SQR SIN COS TAN ATN EXP LOG RND [(n)] TIMER CINT CLNG CSNG CDBL`.
Strings: `LEN ASC VAL INSTR([start,] a$, b$) LEFT$ RIGHT$ MID$(s$, start[, n]) CHR$ STR$ UCASE$
LCASE$ LTRIM$ RTRIM$ SPACE$ STRING$(n, code|s$) HEX$ OCT$`.
Screen and keys: `INKEY$ CSRLIN POS(0)`.

Extensions for the console:

| | |
|---|---|
| `PAD(button[, port])` | -1 while a gamepad button is held: 0 left, 1 right, 2 up, 3 down, 4 A, 5 B, 6 X, 7 Y, 8 L, 9 R, 10 START (port 0 by default) |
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

## Keys

The keyboard is a v32kbd on gamepad port 1 (`--kbd-port`). `INKEY$` gives one character, or two
for special keys, as QBasic does: `CHR$(0) + "H"` (up), `"P"` (down), `"K"` (left), `"M"` (right),
`"S"` (Delete), `CHR$(0) + CHR$(59)` to `CHR$(68)` for F1 to F10; Enter is `CHR$(13)`, Esc `CHR$(27)`,
Backspace `CHR$(8)`. Held arrows repeat. Gamepad 0 also types: the d-pad gives the arrow keys, A and
START give Enter, B gives Esc and X gives a space, so programs written for the arrow keys play
with a gamepad.

`INPUT` and `LINE INPUT` read a line from the keyboard (Backspace edits, Esc clears). Without a
keyboard plugged in, they open the on-screen keyboard of the C library (d-pad and A to type,
START for Enter).

In v32sim, `--v32kbd=1 --kbd-sync --kbd-input=FILE` types the characters of FILE (newline =
Enter); `samples/guess.keys` is an example.

## Strings and memory

There is no garbage collector. Each string variable (and array element) owns one buffer from
the C library's `malloc`, reused when a new value fits. String expressions build their pieces in
a scratch area of `--tmp-words` words, emptied at the start of each statement that uses it, so
loops do not leak. A statement whose temporaries do not fit stops with "Out of string space";
raise `--tmp-words`. A string `FUNCTION` hands its value back in the caller's part of the scratch
area.

## Run-time errors

Subscript out of range, Division by zero, Illegal function call, Out of DATA, RETURN without
GOSUB, Out of string space, Out of memory and Out of stack space print QBasic's message and end
the program. There is no `ON ERROR`. The BASIC line is not printed; with `-g`, v32sim's debugger
and v32prof map addresses to `prog.bas:LINE`.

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
- Arguments to a procedure's string parameter that are expressions are copies; if the procedure
  assigns to such a copy, the new buffer is not freed until the program ends.
- `INKEY$` waits for the next frame when no key is waiting (see "The screen").
- Not supported yet: `PRINT USING`, `OPEN`/`CLOSE`/`PRINT #`/`INPUT #` and the other file
  statements, `ON ERROR`/`RESUME`/`ERR`, `STATIC`, fixed-length strings (`STRING * n` is accepted
  as a variable-length string with a warning), string fields in `TYPE`, `LBOUND`/`UBOUND`,
  `MID$` as a statement, `DEF SEG`/`PEEK`/`POKE`/`VARPTR`, `PLAY`/`SOUND`, `VIEW`/`WINDOW`/`PAINT`/
  `DRAW`/`GET`/`PUT`/`PALETTE`/`POINT`, `CIRCLE` arcs and aspect, `COMMON`/`CHAIN`/`SHELL`,
  `TIME$`/`DATE$`, `INPUT$`, `ENVIRON$`, `COMMAND$`.
