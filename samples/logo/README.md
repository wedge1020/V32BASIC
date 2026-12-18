# V32LOGO

Turtle graphics for the Vircon32, after LogoWriter, written in V32BASIC. Type commands on a v32kbd
keyboard (v32io), or pick them from a menu with the gamepad alone.

```
? REPEAT 4 [FD 50 RT 90]
? TO FLOWER
> REPEAT 12 [CIRCLE 30 FD 20 RT 30]
> END
? FLOWER
? LOAD "TREE
```

## Build and run

From this folder, with V32BASIC, v32cc, v32as and the official `png2vircon`, `wav2vircon` and
`packrom` on the `PATH` (v32opt is used when it is there):

```sh
V32BASIC logo.bas -o obj/logo.vbin --rom-xml=obj/logo.xml      # writes Make.sh and Make.bat
./Make.sh                                                      # bin/logo.v32, bin/logoOpt.v32
```

It needs V32BASIC and v32cc 20261218-dev or later. The keyboard is a v32kbd on the **second** gamepad
port (V32BASIC's default; `--kbd-port=N` changes it), the gamepad is the first. In v32sim:
`v32sim -r --v32kbd=1 bin/logo.v32`. A memory card keeps your pages.

## The screen

The drawing is above, 640 by 285, with `0 0` in the middle: x from -320 to 320, y from -142 to 142. Under
it are the last lines of text and, on the last row, the line you type. `F3` goes from this to text on
the whole screen (`TS`), drawing on the whole screen (`FS`), and back (`SS`).

The other side of the page, the *flip side*, is a text editor that holds your procedures.

| keyboard | at the prompt | on the flip side |
|---|---|---|
| Enter | runs the line | splits the line |
| arrows | move in the line; up and down bring back older lines | move |
| Esc | clears the line; **stops a program** | back to the drawing |
| F1 | `HELP` | |
| F2 | the flip side | back to the drawing |
| F3 | next screen | |
| F5, F6 | | cut the line, paste it |

| gamepad | |
|---|---|
| any button | opens the menu |
| L, R | another tab |
| d-pad, A | pick a word: it is typed with an example input, `FD 50` |
| X + d-pad | changes the number before the cursor: 1 with left and right, 10 with up and down |
| Y + d-pad | moves the cursor; up and down bring back older lines |
| B | deletes the last word; held down, **stops a program** |
| START | runs the line, and closes the brackets that are open; on the flip side, splits the line |

The last tabs are your procedures, the digits and signs, and the letters, so everything can be written
without a keyboard. On the flip side the Page tab has `DONE`, `NEW LINE`, `CUT LINE` and `PASTE`.

## The language

`HELP` lists the 127 words and `HELP "FD` tells about one. The main ones:

- **Moving**: `FD BK RT LT HOME SETXY SETX SETY SETH`, `XCOR YCOR HEADING TOWARDS DISTANCE`.
  `WINDOW` (the start) lets the turtle leave the page, `WRAP` brings it in at the other side, `FENCE` stops it.
- **Pen and page**: `PU PD SETPC SETPS CIRCLE ARC DOT STAMP LABEL SETLS SETBG CLEAN CS`. Colours are
  0 black, 1 blue, 2 green, 3 cyan, 4 red, 5 magenta, 6 yellow, 7 white, 8 brown, 9 tan, 10 forest,
  11 aqua, 12 salmon, 13 purple, 14 orange, 15 grey, or `[red green blue]` with 0 to 255.
- **Turtles**: there are four. `TELL 1` or `TELL [0 1 2 3]` says which ones listen; each has its own place, pen,
  shape (`SETSH`, 0 to 7) and size. `TOUCHINGP 0 1`. `SETSPEED 5` lets you watch them walk (0: at once).
- **Control**: `REPEAT FOREVER FOR WHILE IF IFELSE STOP OUTPUT WAIT RUN MAKE LOCAL`.
- **Words and lists**: `PRINT SHOW TYPE FIRST LAST BF BL ITEM COUNT WORD SE LIST FPUT LPUT READLIST READWORD READCHAR`...
- **Pages**: `SAVE "NAME`, `LOAD "NAME`, `PAGES`, `ERPAGE`. A page is the text of its flip side. If it has a
  procedure named `STARTUP`, `LOAD` runs it. The cartridge has seven: `SHAPES FLOWERS TREE SPIRAL RACE
  DRIVE TUNE`.
- **Sound**: `NOTE 60 15`, `SETINSTR`. `SETMUSIC` and `SETSFX` are the volumes of the notes and of the menu's
  clicks: V32BASIC's `SYNTHVOLUME level, 1` and `SYNTHVOLUME level, 2`.
- **Games**: `PAD 4` and `KEYP "A` are `TRUE` while a button or key is held.

A quote starts a word (`"HELLO`), a colon reads a name (`:SIZE`), brackets make a list. Infix
`+ - * / = < > <= >= <>` work; `FD -5` is a negative number and `5 - 3` a subtraction. Inputs of a procedure are
visible to the procedures it calls, as in every classic Logo. A procedure that calls itself as its last step
can do so for ever; other calls nest 300 deep.

### Limits

- A page holds 8,000 lines, stamps and labels (walking on in a straight line adds none), a flip side 300 lines of
  78 characters, the card 16 pages.
- There is no `FILL`: the console cannot read its picture back.
- A turtle that would cross into the text at the bottom is not shown while it does.
- Drawings are not saved, only the procedures that make them.

## How it works

| file | |
|---|---|
| `logo.bas` | sizes, variables, start, the main loop |
| `prims.bi` | the table of primitives: names, inputs, menu tab, help |
| `words.bi` | words as numbers, lines into tokens, lists, and the room they take |
| `eval.bi` | runs tokens: expressions, calls, errors |
| `commands.bi` | what the primitives do |
| `turtle.bi` | the page and the turtles |
| `panel.bi` | the text window, the line being typed, the gamepad's menu |
| `flipside.bi` | the editor, and procedures from its text |
| `pages.bi` | memory card, example pages, help, notes |

The Vircon32 keeps its picture from frame to frame, but nothing can read it. So the page is a list of
everything drawn. To move a turtle, its box is painted over and whatever crosses that box is drawn again
inside the same frame; the search through up to 8,000 boxes is a short `ASM` loop of 9 cycles a box. Where
colours cross, the order is put right when the program ends.

Programs are kept as tokens, and lists are runs of tokens, so a list that is run costs nothing extra. Words
and lists made by a program are collected between two instructions when room gets short.
