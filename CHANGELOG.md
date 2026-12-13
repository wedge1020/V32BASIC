# Changes

Newest first. The version string is `V32BASIC_VERSION` in `inc/v32basic.h` (`v32basic --version`).

## 2026-12-13 (version `20261213-dev`; the pilot)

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
- Run time (`lib/v32basic/basrt.c`): strings without a collector (owned buffers plus a per-statement
  scratch area), QBasic number formatting, `INPUT` with `?Redo from start`, a v32kbd keyboard reader
  (the protocol of v32cxx's `v32::Keyboard`) with typematic arrows and gamepad 0 as arrow/Enter/Esc
  keys, the on-screen keyboard when no keyboard is plugged in, the 16 CGA colours, graphics scaled
  from the QBasic screen modes to 640x360, QBasic's 24-bit RND generator, run-time errors with
  QBasic's messages.
- Options: `--bounds-check`/`--no-bounds-check`, `--kbd-port`, `--tmp-words`, `--gosub-depth`, `-g`,
  `--keep-c`, `--cc`, `--as`, `--cc-opt`, `-Werror`.
- Tests: `tests/run.sh` (`make check`) builds the samples and feature tests through v32cc and v32as
  and compares v32sim's text screen; keyboard input through `--v32kbd --kbd-sync --kbd-input`.
