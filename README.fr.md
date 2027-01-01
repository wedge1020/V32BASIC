[English](README.md) | [Español](README.es.md) | **Français** <!-- langlinks -->

# V32BASIC

V32BASIC est un BASIC dans le style de QBasic pour la console Vircon32. Son traducteur, la commande
`V32BASIC` (en majuscules, comme MEDIAtoVIRCON), transforme un programme `.bas` en C, puis v32cc
(`--hosted`) et v32as font le reste du chemin. Les anciens listings numérotés (`10 PRINT`,
`GOTO 100`, `GOSUB`, `DATA`) comme les programmes QBasic structurés (`SUB`, `FUNCTION`, `TYPE`,
`SELECT CASE`, `DO...LOOP`) fonctionnent. Le texte s'affiche sur un écran de 80x24 ; `INPUT`,
`LINE INPUT` et `INKEY$` lisent un clavier v32kbd (les touches frappées entre-temps sont conservées),
avec la manette 0 et le clavier à l'écran comme solutions de repli ; `VIEW PRINT` définit une
fenêtre de texte qui défile.
`PEEK`, `POKE`, `VARPTR` et `ASM` accèdent directement au matériel. `TEXTURE("file.png")` place une
image dans la cartouche, et `SPRITEDEF` et `SPRITE` en dessinent des morceaux, mis à l'échelle,
retournés, tournés et teintés, pour les jeux qui effacent et redessinent chaque trame.
`TILEMAP` lit une carte dessinée dans Tiled (`.tmx`, ou un `.vmap` qui en est tiré) sous la
forme `nom(ligne, colonne)`, depuis la ROM. `SOUNDFILE("file.wav")` et `PLAYSOUND` jouent les sons de la cartouche sur les 16 canaux de la
console, `'$TONE` et `SYNTHPLAY` jouent de la musique et des effets V32SYNTH note par note à partir
d'un petit fichier `.tone`, et `SAVEDATA` et `LOADDATA` conservent des nombres, des chaînes et des
tableaux sur la carte mémoire.

Version : `20270101-release` (un pilote : voir "État" ci-dessous).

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

**Zips de publication sur votre propre ordinateur.** `make release-build` crée le zip de publication de ce système, le
teste et le place dans `build/dist/`, comme le workflow de publication ; `make release-upload` l'ajoute à la version
publiée sur GitHub, avec sa somme de contrôle (il demande d'abord, et a besoin de `gh`). C'est pour quand GitHub n'a
pas de Mac libre : les zips macOS du workflow sont facultatifs. Sur un Mac, `MAC_ARCH=x86_64` ou `arm64` crée celui de
l'autre type. `make archive` copie aussi ces zips dans `../`.

```basic
10 INPUT "What is your name"; N$
20 PRINT "Hello, "; N$
30 FOR I = 1 TO 3: PRINT I;: NEXT I
40 END
```

## Sa place dans la chaîne d'outils

| étape | outil | quoi |
|---|---|---|
| 1 | `V32BASIC` | `.bas` -> `.c` (une seule unité de traduction : le programme, puis `#include "basrt.c"`) |
| 2 | `v32cc --hosted -I lib/V32BASIC` | `.c` -> `.asm` (les chaînes sont stockées dans la mémoire de malloc/free de la bibliothèque C) |
| 3 | `v32as` | `.asm` -> `.vbin` |
| 4 | `packrom` | `.vbin` -> cartouche `.v32` |

`-o x.asm` ou `-o x.vbin` exécute les étapes 2 et 3 pour vous (v32cc et v32as sont pris dans
`$V32CC`/`$V32AS`, à côté de `V32BASIC`, ou dans le `PATH`). Avec `-g`, des marqueurs `#line`
portent les numéros de ligne BASIC jusque dans les lignes de débogage `;@src` de v32cc, si bien que
v32sim et v32prof indiquent `prog.bas:LINE`.

## Coûts à activer ou à désactiver

Comme dans v32c++ et v32lua, l'environnement d'exécution reste petit et les parties coûteuses sont
des options :

- Les indices de tableau sont vérifiés par défaut (`Subscript out of range`, une comparaison non
  signée par dimension) ; `--no-bounds-check` indexe directement. Dans le jeu du tutoriel scroller,
  les vérifications représentent environ un tiers du temps CPU.
- Il n'y a pas de ramasse-miettes. Une variable chaîne possède un tampon alloué par malloc, réutilisé
  quand la nouvelle valeur y tient ; les chaînes temporaires vivent dans une zone de travail
  (`--tmp-words`, 16384 mots par défaut) que chaque instruction remet à zéro, si bien que rien ne
  fuit et qu'il n'y a rien à ramasser.
- L'imbrication des `GOSUB` par procédure occupe `--gosub-depth` (64 par défaut) mots de pile.
- `INKEY$` sans rien en attente termine la trame (ainsi une boucle d'interrogation tourne à 60 Hz et
  ne consomme pas le budget CPU) ; `VSYNC` (une extension) termine une trame explicitement.
- `SELECT CASE` sur un entier avec au moins quatre `CASE` constants est un `switch` C, une table de
  sauts qui prend le même temps quel que soit le `CASE` qui correspond ; tout autre `SELECT CASE` est
  une suite de comparaisons.
- `'$PADKEYS: 'OFF'` empêche la manette 0 de taper dans `INKEY$`, pour les programmes qui la lisent
  avec `PAD`.

## Compilation et installation

Il vous faut un compilateur C99 et `make` (`gmake` sur les BSD) ; V32BASIC n'utilise rien d'autre
que la bibliothèque C. Il se compile sous Linux, macOS, Windows (MSYS2 UCRT64 ou CLANGARM64),
OpenBSD et Haiku.

```sh
make                      # bin/V32BASIC
make check                # the tests (needs v32cc, v32as, v32sim; V32CC, V32AS, V32SIM name them)
make test                 # the same when they are found, else only the translation to C
make install              # to your home folder: ~/bin/V32BASIC, ~/share/V32BASIC/lib, ~/man
make sysinstall           # to /usr/local, in the v32tools layout (sudo as needed)
make uninstall            # remove the home-folder install (sysuninstall: the /usr/local one)
make dist                 # V32BASIC-VERSION-OS-ARCH.zip, laid out for the v32tools folder
```

`make sysinstall` place `V32BASIC` dans `/usr/local/bin`, l'environnement d'exécution dans
`/usr/local/Vircon32/v32tools/include/V32BASIC`, les documents dans
`/usr/local/Vircon32/v32tools/docs/V32BASIC` et la page de manuel dans `/usr/local/share/man`
(`SYSPREFIX=` désigne un autre préfixe ; `DESTDIR=` prépare l'installation dans un répertoire
intermédiaire). `make install PREFIX=/opt/v32` utilise la même organisation sous un autre préfixe.
`DEST_LANG=es` ou `DEST_LANG=fr` (`en` par défaut) installe les documents et la page de manuel en
espagnol ou en français, sous les noms habituels : `sudo make sysinstall DEST_LANG=es`. CMake
installe les pages traduites à côté des pages anglaises (`man/es/man1`, `man/fr/man1`,
`README.es.md` ...).

Ce README, [docs/USAGE.fr.md](docs/USAGE.fr.md) et la page de manuel existent aussi en espagnol et
en français (`README.es.md`, `README.fr.md`, `docs/USAGE.es.md`, `docs/USAGE.fr.md`, `man/es/man1`,
`man/fr/man1`) ; `make test` vérifie que les traductions conservent les titres et les blocs de code
des pages anglaises. CHANGELOG.md et samples/logo/README.md n'existent qu'en anglais.

V32BASIC figure dans [v32tools](https://github.com/wedge1020/v32tools), si bien que `make V32BASIC`,
`make test`, `make sysinstall` et les autres commandes de ce projet le compilent, le testent et
l'installent avec les autres outils.

CMake fait de même :

```sh
cmake -S . -B build
cmake --build build
ctest --test-dir build    # the full suite only when v32cc, v32as, v32sim and python3 are found
sudo cmake --install build      # /usr/local, as make sysinstall; C:/Program Files/Vircon32 on Windows
cmake --build build --target uninstall
```

Sous Windows, `cmake --install` copie aussi à côté de V32BASIC les DLL qu'il charge depuis MSYS2 (libgcc, libwinpthread, etc.), pour qu'il fonctionne hors du shell MSYS2 (CMake 3.21 ou plus récent).

Le zip produit par `make dist` (et les zips des versions publiées) se décompresse dans le dossier
v32tools (`/usr/local/Vircon32/v32tools`, ou `C:\Program Files\Vircon32\v32tools`) : `V32BASIC`,
`include/V32BASIC/` avec l'environnement d'exécution, `LICENSE` et `docs/V32BASIC/`. Le programme
trouve l'environnement d'exécution à côté de lui-même ; `V32BASIC --print-runtime-dir` indique où.

Avant 20261217, le programme s'appelait `v32basic`, en minuscules. Les scripts de compilation qu'il a
écrits (`Make.sh`, `Make.bat`) sont toujours reconnus et réécrits ; modifiez vos propres scripts
qui lancent `v32basic` pour qu'ils lancent `V32BASIC`.

## État

Un pilote : le sous-ensemble décrit dans [docs/USAGE.fr.md](docs/USAGE.fr.md) fonctionne de bout en
bout et est testé dans v32sim (`make check`). Pas encore disponibles : les fichiers
à accès direct et binaires (les fichiers texte sur la carte mémoire fonctionnent), `ON ERROR` et
l'interception d'événements (`ON TIMER` et autres), les variables `STATIC` et `SUB ... STATIC`, les chaînes de
longueur fixe (`STRING * n` donne une chaîne de longueur variable, avec un avertissement), les champs de
chaîne dans un `TYPE`, `DEF SEG`, `DRAW`, `WINDOW` et le `VIEW` graphique (`VIEW PRINT`, la fenêtre de texte, fonctionne). Voir la fin de docs/USAGE.fr.md pour les différences avec QBasic.

## Organisation des fichiers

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
