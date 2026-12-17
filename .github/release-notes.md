**V32BASIC** is a QBasic-style BASIC for the [Vircon32](https://www.vircon32.com) console, written in C. It translates a `.bas` program to C, which v32cc (`--hosted`) compiles, v32as assembles and packrom turns into a cartridge; `--rom-xml` also writes build scripts (`Make.sh`, `Make.bat`) that do all of that in one go.

## What it does

- **QBasic-style BASIC:** old numbered listings (`GOTO`, `GOSUB`, `DATA`) and structured programs (`SUB`, `FUNCTION`, `TYPE`, `SELECT CASE`, `DO...LOOP`), with `PRINT USING`, `LBOUND`/`UBOUND` and more (`docs/USAGE.md` lists all of it).
- **The console:** an 80x24 text screen, textures and sprites (`TEXTURE`, `SPRITEDEF`, `SPRITE`), sound (`SOUNDFILE`, `PLAYSOUND`), memory card saves (`SAVEDATA`, `LOADDATA`), and `PEEK`/`POKE`/`ASM` for the rest.
- **Costs are switches:** array bounds checks are on by default and `--no-bounds-check` turns them off; there is no garbage collector.

## Downloads

Pick the zip for your system: `V32BASIC-@VERSION@-<os>-<arch>.zip`.

| System | Architectures |
| --- | --- |
| Windows | x86_64; arm64 when its (optional) build succeeded |
| macOS | x86_64 (Intel), arm64 (Apple silicon) |
| Linux | x86_64, arm64, armv7 and armv8 (Raspberry Pi) |
| OpenBSD, Haiku | included when their (optional) builds succeeded |

Each zip unpacks straight into your `v32tools` folder (`/usr/local/Vircon32/v32tools`, or `C:\Program Files\Vircon32\v32tools` on Windows). It holds `V32BASIC`, its run time in `include/V32BASIC/` (found beside the program; `V32BASIC --print-runtime-dir` shows where), the `LICENSE`, and under `docs/V32BASIC/` the README, `CHANGELOG.md`, `docs/USAGE.md` and the manual page. Check a download against `SHA256SUMS.txt`.

V32BASIC itself needs nothing but the C library. To build cartridges you also need v32cc, v32as and the Vircon32 packer on your `PATH`.

The program is now named in capitals, `V32BASIC`, on every system. Build scripts (`Make.sh`, `Make.bat`) written by the older lowercase `v32basic` are still recognised and replaced by `--rom-xml`; edit any script of your own that runs `v32basic` to run `V32BASIC`.

To build from source: a C99 compiler and `make` (`gmake` on the BSDs), then `make`, `make check` and `make install` (to your home folder) or `make sysinstall` (to `/usr/local`); or CMake (`cmake -S . -B build && cmake --build build`).
