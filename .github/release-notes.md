**V32BASIC** is a QBasic-style BASIC for the [Vircon32](https://www.vircon32.com) console, written in C. It translates a `.bas` program to C, which v32cc (`--hosted`) compiles, v32as assembles and packrom turns into a cartridge; `--rom-xml` also writes build scripts (`Make.sh`, `Make.bat`) that do all of that in one go.

This is the first release (`@VERSION@`). It is enough for real programs: `GORILLA.BAS` and `NIBBLES.BAS` in their V32DOS versions translate and run unchanged, and V32LOGO, a turtle graphics system of about 2900 lines, is one of the samples in the repository.

## What it does

- **QBasic-style BASIC:** old numbered listings (`GOTO`, `GOSUB`, `DATA`) and structured programs (`SUB`, `FUNCTION`, `TYPE`, `SELECT CASE`, `DO...LOOP`), with `PRINT USING`, `LBOUND`/`UBOUND` and more (`docs/USAGE.md` lists all of it).
- **Screen and graphics:** an 80x24 text screen with a text window (`VIEW PRINT`), `LINE`, `CIRCLE` with arcs, `PAINT`, `POINT`, `GET`, `PUT` and `PALETTE`.
- **Sound:** QBasic's `PLAY` and `SOUND`, recordings (`SOUNDFILE`, `PLAYSOUND`), and V32SYNTH music and effects from a `.tone` file (`'$TONE`, `SYNTHPLAY`, `SYNTHSFX`), the format the other v32 tools read too.
- **Files on the memory card:** `OPEN`, `PRINT #`, `WRITE`, `INPUT #`, `LINE INPUT #` and `EOF`, or a whole array at once with `SAVEDATA` and `LOADDATA`.
- **The console:** textures and sprites (`TEXTURE`, `SPRITEDEF`, `SPRITE`), [Tiled](https://www.mapeditor.org) maps in ROM (`TILEMAP`, from a `.tmx` or a `.vmap`), the gamepads (`PAD`, `PADPRESSED`, `PADHELD`), a v32io keyboard on any port but the first, and `PEEK`/`POKE`/`ASM` for the rest.
- **Costs are switches:** array bounds checks are on by default and `--no-bounds-check` turns them off; there is no garbage collector.

## What it does not do

`ON ERROR` and event traps such as `ON TIMER`, `STATIC`, random-access and binary files, string fields in a `TYPE`, `DEF SEG`, `DRAW`, `WINDOW` and the graphics `VIEW` are not there. `INTEGER` is 32 bits, and `DOUBLE` is a 32-bit float, as the console has no other. The end of `docs/USAGE.md` lists every difference from QBasic 1.1.

## Downloads

Pick the zip for your system: `V32BASIC-@VERSION@-<os>-<arch>.zip`.

| System | Architectures |
| --- | --- |
| Windows | x86_64; arm64 when its (optional) build succeeded |
| macOS | x86_64 (Intel), arm64 (Apple silicon), once they are built: GitHub does not always have a Mac free |
| Linux | x86_64, arm64, armv7 and armv8 (Raspberry Pi) |
| OpenBSD 7.9, Haiku R1/beta6 | included when their (optional) builds succeeded |

Each zip unpacks straight into your `v32tools` folder (`/usr/local/Vircon32/v32tools`, or `C:\Program Files\Vircon32\v32tools` on Windows). It holds `V32BASIC`, its run time in `include/V32BASIC/` (found beside the program; `V32BASIC --print-runtime-dir` shows where), the `LICENSE`, and under `docs/V32BASIC/` `CHANGELOG.md` and, in English, Spanish and French, the README, `docs/USAGE.md` and the manual page. Check a download against `SHA256SUMS.txt`.

V32BASIC itself needs nothing but the C library. To build cartridges you also need, on your `PATH`:

- **v32cc `20261225` or later** (`20261229` for `.vmap` maps). The `20261207-release` of v32cc is too old.
- v32as.
- the Vircon32 DevTools (`packrom`, `png2vircon`, `wav2vircon`).

## Quick start

```basic
'$TITLE: 'hello'
INPUT "Your name"; n$
FOR i = 1 TO 3
    PRINT "Hello, "; n$; "!"
NEXT i
PLAY "T120 L8 C E G"
```

```sh
mkdir -p obj
V32BASIC hello.bas -o obj/hello.vbin --rom-xml=obj/hello.xml   # also writes Make.sh and Make.bat
bash Make.sh                                                  # the cartridge: bin/hello.v32
```

To try it without installing anything, the [v32emu IDE](https://wedge1020.github.io/v32emu/ide.html) builds and runs BASIC in the browser. The [V32BASIC tutorials in v32ref](https://github.com/wedge1020/v32ref/tree/main/V32BASIC) go from a first program to three finished games.

**If you used the older lowercase `v32basic`:** the program is `V32BASIC` on every system now. `--rom-xml` recognises and replaces the build scripts it wrote; change any script of your own that runs `v32basic`.

To build from source: a C99 compiler and `make` (`gmake` on the BSDs), then `make`, `make check` and `make install` (to your home folder) or `make sysinstall` (to `/usr/local`); or CMake (`cmake -S . -B build && cmake --build build`).

Bug reports and feature requests are welcome in the [issues](https://github.com/wedge1020/V32BASIC/issues).
