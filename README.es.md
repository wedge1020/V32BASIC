[English](README.md) | **Español** | [Français](README.fr.md) <!-- langlinks -->

# V32BASIC

V32BASIC es un BASIC al estilo de QBasic para la consola Vircon32. Su traductor, el comando
`V32BASIC` (en mayúsculas, como MEDIAtoVIRCON), convierte un programa `.bas` en C, y v32cc
(`--hosted`) y v32as se encargan del resto del camino. Funcionan tanto los listados numerados
antiguos (`10 PRINT`, `GOTO 100`, `GOSUB`, `DATA`) como los programas estructurados de QBasic
(`SUB`, `FUNCTION`, `TYPE`, `SELECT CASE`, `DO...LOOP`). El texto va a una pantalla de 80x24;
`INPUT`, `LINE INPUT` e `INKEY$` leen un teclado v32kbd (las teclas pulsadas mientras tanto se
conservan), con el mando 0 y el teclado en pantalla como alternativas; `VIEW PRINT` define una
ventana de texto con desplazamiento.
`PEEK`, `POKE`, `VARPTR` y `ASM` acceden directamente al hardware. `TEXTURE("file.png")` pone una
imagen en el cartucho, y `SPRITEDEF` y `SPRITE` dibujan fragmentos de ella, escalados, reflejados,
girados y teñidos, para juegos que borran y dibujan cada fotograma. `TILEMAP` lee un mapa dibujado
en Tiled (`.tmx`, o un `.vmap` hecho de uno) como `nombre(fila, columna)`, desde la ROM. `SOUNDFILE("file.wav")` y
`PLAYSOUND` reproducen sonidos del cartucho en los 16 canales de la consola, `'$TONE` y `SYNTHPLAY`
reproducen música y efectos de V32SYNTH nota a nota a partir de un pequeño archivo `.tone`, y
`SAVEDATA` y `LOADDATA` guardan números, cadenas y arrays en la tarjeta de memoria.

Versión: `20270101-release` (un piloto: consulta "Estado" más abajo).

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

**Zips de publicación en tu propio ordenador.** `make release-build` crea el zip de publicación de este sistema, lo
prueba y lo deja en `build/dist/`, como el flujo de trabajo de publicación; `make release-upload` lo añade a la
versión publicada en GitHub, con su suma de comprobación (pregunta antes, y necesita `gh`). Sirve para cuando GitHub
no tiene un Mac libre: los zips de macOS del flujo de trabajo son opcionales. En un Mac, `MAC_ARCH=x86_64` o `arm64`
crea el del otro tipo. `make archive` también copia estos zips a `../`.

```basic
10 INPUT "What is your name"; N$
20 PRINT "Hello, "; N$
30 FOR I = 1 TO 3: PRINT I;: NEXT I
40 END
```

## Cómo encaja en la cadena de herramientas

| paso | herramienta | qué |
|---|---|---|
| 1 | `V32BASIC` | `.bas` -> `.c` (una sola unidad de traducción: el programa y después `#include "basrt.c"`) |
| 2 | `v32cc --hosted -I lib/V32BASIC` | `.c` -> `.asm` (las cadenas se guardan en memoria de malloc/free de la biblioteca de C) |
| 3 | `v32as` | `.asm` -> `.vbin` |
| 4 | `packrom` | `.vbin` -> cartucho `.v32` |

`-o x.asm` o `-o x.vbin` ejecuta por ti los pasos 2 y 3 (v32cc y v32as se toman de `$V32CC`/`$V32AS`,
de junto a `V32BASIC` o del `PATH`). Con `-g`, los marcadores `#line` llevan los números de línea de BASIC
a las líneas de depuración `;@src` de v32cc, de modo que v32sim y v32prof informan de `prog.bas:LINE`.

## Costes que se activan o se desactivan

Como en v32c++ y v32lua, el entorno de ejecución sigue siendo pequeño y las partes caras son opciones:

- Los subíndices de los arrays se comprueban por defecto (`Subscript out of range`, una comparación
  sin signo por dimensión); `--no-bounds-check` indexa directamente. En el juego del tutorial del
  scroller, las comprobaciones suponen alrededor de un tercio del tiempo de CPU.
- No hay recolector de basura. Una variable de cadena posee un búfer obtenido con malloc que se
  reutiliza cuando el nuevo valor cabe en él; las cadenas temporales viven en un área de trabajo
  (`--tmp-words`, por defecto 16384 palabras) que cada sentencia vacía, así que nada se pierde y no
  hay nada que recolectar.
- El anidamiento de `GOSUB` por procedimiento ocupa `--gosub-depth` (por defecto 64) palabras de pila.
- `INKEY$` sin nada pendiente termina el fotograma (así un bucle de sondeo se ejecuta a 60 Hz y no
  agota el presupuesto de CPU); `VSYNC` (una extensión) termina un fotograma de forma explícita.
- `SELECT CASE` sobre un entero con cuatro o más `CASE` constantes es un `switch` de C, una tabla de
  saltos que tarda lo mismo sea cual sea el `CASE` que coincida; cualquier otro `SELECT CASE` es una
  cadena de comparaciones.
- `'$PADKEYS: 'OFF'` impide que el mando 0 escriba en `INKEY$`, para los programas que lo leen con `PAD`.

## Compilación e instalación

Necesitas un compilador de C99 y `make` (`gmake` en los BSD); V32BASIC no usa nada más que la
biblioteca de C. Se compila en Linux, macOS, Windows (MSYS2 UCRT64 o CLANGARM64), OpenBSD y Haiku.

```sh
make                      # bin/V32BASIC
make check                # the tests (needs v32cc, v32as, v32sim; V32CC, V32AS, V32SIM name them)
make test                 # the same when they are found, else only the translation to C
make install              # to your home folder: ~/bin/V32BASIC, ~/share/V32BASIC/lib, ~/man
make sysinstall           # to /usr/local, in the v32tools layout (sudo as needed)
make uninstall            # remove the home-folder install (sysuninstall: the /usr/local one)
make dist                 # V32BASIC-VERSION-OS-ARCH.zip, laid out for the v32tools folder
```

`make sysinstall` pone `V32BASIC` en `/usr/local/bin`, el entorno de ejecución en
`/usr/local/Vircon32/v32tools/include/V32BASIC`, los documentos en
`/usr/local/Vircon32/v32tools/docs/V32BASIC` y la página de manual en `/usr/local/share/man`
(`SYSPREFIX=` indica otro prefijo; `DESTDIR=` prepara la instalación en un directorio de staging).
`make install PREFIX=/opt/v32` usa la misma estructura bajo otro prefijo. `DEST_LANG=es` o
`DEST_LANG=fr` (por defecto `en`) instala los documentos y la página de manual en español o en
francés, con los nombres habituales: `sudo make sysinstall DEST_LANG=es`. CMake instala las páginas
traducidas junto a las inglesas (`man/es/man1`, `man/fr/man1`, `README.es.md` ...).

Este README, [docs/USAGE.es.md](docs/USAGE.es.md) y la página de manual también están en español y
en francés (`README.es.md`, `README.fr.md`, `docs/USAGE.es.md`, `docs/USAGE.fr.md`, `man/es/man1`,
`man/fr/man1`); `make test` comprueba que las traducciones conservan los encabezados y los bloques
de código de las páginas inglesas. CHANGELOG.md y samples/logo/README.md solo están en inglés.

V32BASIC figura en [v32tools](https://github.com/wedge1020/v32tools), así que `make V32BASIC`,
`make test`, `make sysinstall` y el resto de órdenes de allí lo compilan, prueban e instalan junto
con las demás herramientas.

CMake hace lo mismo:

```sh
cmake -S . -B build
cmake --build build
ctest --test-dir build    # the full suite only when v32cc, v32as, v32sim and python3 are found
sudo cmake --install build      # /usr/local, as make sysinstall; C:/Program Files/Vircon32 on Windows
cmake --build build --target uninstall
```

En Windows, `cmake --install` copia además a su lado las DLL que V32BASIC carga de MSYS2 (libgcc, libwinpthread y similares), para que funcione fuera de la consola de MSYS2 (CMake 3.21 o posterior).

El zip de `make dist` (y los zips de las versiones publicadas) se descomprime en la carpeta v32tools
(`/usr/local/Vircon32/v32tools`, o `C:\Program Files\Vircon32\v32tools`): `V32BASIC`,
`include/V32BASIC/` con el entorno de ejecución, `LICENSE` y `docs/V32BASIC/`. El programa encuentra
el entorno de ejecución junto a sí mismo; `V32BASIC --print-runtime-dir` muestra dónde.

Antes de 20261217 el programa se llamaba `v32basic`, en minúsculas. Los scripts de compilación que
escribió (`Make.sh`, `Make.bat`) se siguen reconociendo y se reescriben; cambia cualquier script
tuyo que ejecute `v32basic` para que ejecute `V32BASIC`.

## Estado

Un piloto: el subconjunto descrito en [docs/USAGE.es.md](docs/USAGE.es.md) funciona de principio a
fin y está probado en v32sim (`make check`). Todavía no está: archivos
de acceso aleatorio y binarios (los de texto en la tarjeta de memoria funcionan), `ON ERROR` y la captura
de eventos (`ON TIMER` y similares), variables `STATIC` y `SUB ... STATIC`, cadenas de longitud fija
(`STRING * n` es una de longitud variable, con un aviso), campos de cadena en un `TYPE`, `DEF SEG`, `DRAW`,
`WINDOW` y el `VIEW` gráfico (`VIEW PRINT`, la ventana de texto, sí funciona). Consulta el final de docs/USAGE.es.md para ver las diferencias con QBasic.

## Estructura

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
