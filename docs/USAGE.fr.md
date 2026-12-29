[English](USAGE.md) | [Español](USAGE.es.md) | **Français** <!-- langlinks -->

# V32BASIC : utilisation et dialecte

V32BASIC lit un programme de style QBasic et écrit du C99 pour `v32cc --hosted`. Cette page
présente la ligne de commande, ce que le langage prend en charge, les extensions Vircon32 et ce qui
distingue V32BASIC de QBasic 1.1.

## Ligne de commande

```
V32BASIC [options] PROGRAM.bas [-o OUT]
```

| option | signification |
|---|---|
| `-o FILE.c` | écrit le C (par défaut `PROGRAM.c`) |
| `-o FILE.asm` | lance aussi `v32cc --hosted -I <runtime>` |
| `-o FILE.vbin` | lance aussi v32cc et `v32as` |
| `-g` | marqueurs `#line` vers le source `.bas` (toujours actifs pour une sortie `.c`), et `-g` pour v32cc et v32as |
| `--no-line-markers` | aucun marqueur `#line` |
| `--keep-c` | conserve le `.c` intermédiaire quand la sortie est `.asm` ou `.vbin` |
| `--cc=PATH`, `--as=PATH` | le v32cc et le v32as à lancer (sinon `$V32CC`/`$V32AS`, le dossier de `V32BASIC`, `PATH`) |
| `--cc-opt=OPT` | transmet une option à v32cc (répétable) |
| `--rom-xml=FILE` | avec une sortie `.asm` ou `.vbin` : v32cc écrit aussi dans FILE la définition de ROM de packrom (titre, version, fichiers `TEXTURE` et `SOUNDFILE`) (voir « Textures et sprites »), et V32BASIC écrit `Make.sh` et `Make.bat` à côté du programme (voir « Scripts de compilation ») |
| `--no-build-scripts` | avec `--rom-xml` : n'écrit pas `Make.sh` ni `Make.bat` |
| `--bounds-check` / `--no-bounds-check` | vérifie les indices de tableau (par défaut) ou non |
| `--kbd-port=N` | port de manette du clavier v32kbd, de 1 à 3 (en comptant à partir de 0), ou `auto`, la valeur par défaut : celui de ces ports où il est trouvé ; 0 = pas de clavier |
| `--tmp-words=N` | espace de travail des chaînes, en mots (par défaut 16384) |
| `--gosub-depth=N` | imbrication de GOSUB par procédure (par défaut 64) |
| `-Werror` | les avertissements sont des erreurs |
| `--print-runtime-dir` | affiche le dossier de l'environnement d'exécution qu'utilise V32BASIC, puis quitte |

L'environnement d'exécution (`basrt.h`, `basrt.c`) est trouvé via `$V32BASIC_LIB`, puis à partir du
dossier du binaire : `../lib/V32BASIC` (l'arborescence des sources), `include/V32BASIC` (le zip de
la version publiée), `../Vircon32/v32tools/include/V32BASIC` (`make sysinstall`, CMake) et
`../share/V32BASIC/lib` (`make install` dans votre dossier personnel), puis le dossier où il a été
installé. `V32BASIC --print-runtime-dir` affiche celui qu'il utilise. Le C qu'écrit V32BASIC inclut
`basrt.h` en premier et `basrt.c` en dernier, de sorte que le compiler à la main tient en un seul
appel à v32cc :

```sh
V32BASIC prog.bas                                   # prog.c
v32cc --hosted -I "$(V32BASIC --print-runtime-dir)" prog.c -o prog.asm
v32as prog.asm -o prog.vbin
packrom ...                                         # as for any v32cc program
```

Les erreurs et les avertissements ont la forme `FILE:LINE: error: ...`, et rien n'est écrit en cas
d'erreur.

## Programmes

- Les numéros de ligne sont des étiquettes : `10 PRINT "HI"` et `GOTO 10`. Les étiquettes nommées
  s'écrivent `name:` en début de ligne. Les deux formes peuvent se mélanger, et les numéros n'ont
  pas besoin d'être dans l'ordre.
- Les mots-clés et les noms ne tiennent pas compte de la casse. `'` et `REM` commencent un
  commentaire, `:` sépare les instructions, `_` en fin de ligne la prolonge, `?` équivaut à `PRINT`.
- Le code de niveau module s'exécute en premier ; les définitions `SUB`, `FUNCTION` et `DEF FN`
  peuvent se trouver n'importe où et être appelées avant ou après leur définition. Les lignes
  `DECLARE` sont acceptées et ignorées.
- Les métacommandes sont des commentaires, comme dans QBasic : `'$TITLE: 'Space Shooter'` et
  `'$VERSION: '1.2'` (aussi après `REM`) fixent le titre et la version (`major.minor`) de la
  cartouche dans la définition de ROM. `'$SAVEID: 'name'` nomme la carte mémoire du programme (voir
  « Son et sauvegardes »). `'$PADKEYS: 'OFF'` (par défaut `'ON'`) empêche la manette 0 de taper
  les flèches, Entrée, Échap et l'espace dans `INKEY$` (voir « Touches ») ; toute autre valeur est
  une erreur. Les autres commentaires `$`, comme `'$DYNAMIC`, sont ignorés.
- `'$INCLUDE: 'file.bi'` (aussi après `REM`) lit un autre fichier source à la place du
  commentaire. Le chemin est relatif au fichier qui le nomme ; les fichiers inclus peuvent en
  inclure d'autres, sur 16 niveaux, et un fichier qui s'inclut lui-même est une erreur. Un fichier
  inclus peut contenir tout ce que peut contenir un programme : `DATA` et étiquettes, `CONST`,
  `TYPE`, `DIM SHARED`, procédures. Les erreurs qu'il contient nomment le fichier inclus et sa
  ligne. Les chemins de `TEXTURE` et `SOUNDFILE` dans un fichier inclus restent relatifs au
  programme principal.
- Le programme se termine à `END`, `STOP`, `SYSTEM` ou à la dernière ligne. L'écran affiche alors
  « Press any key to continue » ; une touche (ou START) relance la cartouche.

## Types

| suffixe | `AS` | V32BASIC | QBasic |
|---|---|---|---|
| `%` | `INTEGER` | entier 32 bits | 16 bits |
| `&` | `LONG` | entier 32 bits | 32 bits |
| `!` (par défaut) | `SINGLE` | flottant 32 bits | 32 bits |
| `#` | `DOUBLE` | flottant 32 bits (la console n'en a pas d'autre) | 64 bits |
| `$` | `STRING` | longueur variable, de toute taille | jusqu'à 32 767 |

Les plages de lettres de `DEFINT/DEFLNG/DEFSNG/DEFDBL/DEFSTR` fixent le type des noms sans suffixe.
Les enregistrements `TYPE ... END TYPE` contiennent des nombres et d'autres enregistrements (pas de
chaînes). Une variable enregistrement se déclare `DIM p AS Point` ; ses champs sont `p.x`. Les
tableaux d'enregistrements fonctionnent : `ps(3).x`.

Les nombres sont convertis comme le fait QBasic : affecter un SINGLE à un INTEGER arrondit au pair
le plus proche (`CINT`) ; `/` et `^` donnent un SINGLE ; `\`, `MOD`, `AND`, `OR`, `XOR`, `EQV`,
`IMP`, `NOT` travaillent sur des entiers ; les comparaisons donnent -1 (vrai) ou 0.

## Variables, tableaux, portée

- Les variables n'ont pas besoin d'être déclarées. Un nom et un tableau du même nom (`a` et `a()`)
  sont deux choses distinctes, comme dans QBasic.
- `DIM a(10)`, `DIM b(1 TO 5, 0 TO 3) AS INTEGER`, `DIM SHARED ...`, `REDIM` (efface), `ERASE`
  (libère), `OPTION BASE 0|1`. Un tableau utilisé sans `DIM` va de 0 (ou 1) à 10 dans chaque
  dimension. Jusqu'à 8 dimensions.
- Les variables de niveau module ne sont visibles dans un `SUB`/`FUNCTION` que si elles sont
  `DIM SHARED` au niveau module ou nommées dans une instruction `SHARED` à l'intérieur. Les `CONST`
  sont visibles partout. Les `DEF FN` voient les variables de niveau module, comme dans QBasic.
- Les variables d'un `SUB`/`FUNCTION` sont locales et neuves à chaque appel (la récursivité
  fonctionne).

## Procédures

```basic
SUB Name (a, b$, arr(), BYVAL n%, p AS Point)  ...  END SUB
FUNCTION Name$ (x)  ...  Name$ = result  ...  END FUNCTION
DEF FNname (x) = expression
DEF FNname (x)  ...  FNname = result  ...  END DEF
```

Les arguments sont passés par référence (la procédure modifie la variable de l'appelant), sauf si
le paramètre est `BYVAL` ou si l'argument est une expression ; `(n)` entre parenthèses passe une
copie, comme dans QBasic. Les paramètres tableaux s'écrivent `arr()` aux deux endroits. Les appels
s'écrivent `CALL Name(a, b)` ou `Name a, b`. `EXIT SUB`, `EXIT FUNCTION`, `EXIT DEF` sortent plus
tôt. `GOSUB` et `RETURN` fonctionnent à l'intérieur des procédures, avec des étiquettes locales à
chaque procédure.

## Instructions

| | |
|---|---|
| affectation | `[LET] x = expr`, `SWAP a, b`, `MID$(s$, start[, n]) = t$` (remplace des caractères sur place ; la longueur de `s$` ne change pas) |
| décisions | `IF ... THEN ... [ELSE ...]` sur une ligne (`THEN 100` saute) ; bloc `IF / ELSEIF / ELSE / END IF` ; `SELECT CASE` avec `CASE 1, 3 TO 5, IS > 9`, `CASE ELSE` (nombres ou chaînes ; voir la remarque sous le tableau pour la vitesse) |
| boucles | `FOR ... TO ... [STEP ...] / NEXT [v[, w]]`, `WHILE / WEND`, `DO [WHILE c|UNTIL c] / LOOP [WHILE c|UNTIL c]`, `EXIT FOR`, `EXIT DO` |
| sauts | `GOTO`, `GOSUB`, `RETURN [label]`, `ON n GOTO|GOSUB l1, l2, ...` |
| données | `DATA` (nombres, nombres `&H`/`&O`, mots nus, chaînes entre guillemets, éléments vides), `READ`, `RESTORE [label]` : `READ` d'un mot ou d'une chaîne entre guillemets dans un nombre donne `Syntax error`, comme dans QBasic ; `RESTORE label` va au premier élément écrit après l'étiquette |
| texte | `PRINT` avec `;`, `,` (zones de 14 colonnes), `TAB(n)`, `SPC(n)` ; `PRINT USING` (ci-dessous) ; `CLS [0|1|2]` ; `VIEW PRINT [top TO bottom]` (la fenêtre de texte, voir « L'écran ») ; `LOCATE row, col` ; `COLOR fg[, bg]` |
| saisie | `INPUT ["prompt";|,] v1, v2$ ...` (`?Redo from start` en cas de saisie incorrecte), `LINE INPUT ["prompt";] v$` |
| graphismes | `SCREEN n`, `PSET (x, y)[, c]`, `PRESET`, `LINE [(x1, y1)]-(x2, y2)[, c][, B|BF]`, `CIRCLE (x, y), r[, c]`, `CIRCLE (x, y), r, c, start, end[, aspect]`, `PAINT`, `GET`, `PUT`, `PALETTE` (voir « Lire et copier l'écran ») |
| cartes | `TILEMAP nom, "niveau.tmx" [, "couche"]` ou `TILEMAP nom, "sol.vmap", largeur [, hauteur]`, puis `nom(ligne, colonne)` (voir « Cartes de tuiles ») |
| sprites | `SPRITEDEF n, texture, (x1, y1)-(x2, y2)[, (hotx, hoty)]`, `SPRITE n, (x, y)[, scalex][, scaley][, angle][, tint]` (voir « Textures et sprites ») |
| texte en mode graphique | `DRAWTEXT (x, y), text$[, scale][, tint]` : du texte dans la police 10x20 propre à la console, à une position en pixels, par-dessus ce qui est dessiné, mis à l'échelle et teinté comme un sprite (voir « Textures et sprites ») |
| son | `PLAYSOUND snd[, channel][, volume][, speed][, loop]`, `STOPSOUND [channel]`, `PAUSESOUND [channel]`, `RESUMESOUND [channel]`, `SOUNDVOLUME volume[, channel]`, `SOUNDSPEED speed, channel`, `PLAY mml$`, `SOUND hz, ticks` (voir « Son et sauvegardes ») |
| synthé | `SYNTHPLAY cue`, `SYNTHSFX cue`, `SYNTHSTOP [cue]`, `SYNTHNOTE voice, instrument, note[, frames][, volume]`, `SYNTHVOLUME level[, group]`, `SYNTHVOICEVOLUME voice, level` (voir « Musique : V32SYNTH ») |
| sauvegardes | `SAVEDATA file$, value, ...`, `LOADDATA file$, variable, ...`, `KILL file$` (voir « Son et sauvegardes ») |
| fichiers | `OPEN`, `CLOSE`, `PRINT #`, `WRITE [#]`, `INPUT #`, `LINE INPUT #` (voir « Fichiers ») |
| mémoire | `POKE address, value` (voir « Mémoire et assembleur ») |
| assembleur | `ASM "instruction" [, "instruction"...]` (voir « Mémoire et assembleur ») |
| autres | `RANDOMIZE [seed]`, `SLEEP [seconds]`, `BEEP`, `END`, `STOP`, `SYSTEM` ; `WIDTH` et `KEY` sont acceptés et ignorés |
| extension | `VSYNC` : dessine l'écran et attend la trame suivante (1/60 s) |

Vitesse de `SELECT CASE` : sur une expression `INTEGER` ou `LONG` avec 4 clauses `CASE` ou plus (en
comptant `CASE ELSE`) qui nomment toutes des constantes (nombres, nombres négatifs, `CONST` et
plages `a TO b` de 256 valeurs au plus), V32BASIC écrit un `switch` C, que v32cc transforme en table
de sauts, de sorte que le choix prend le même temps quel que soit le `CASE` qui correspond. Un
`CASE` avec une variable ou une expression, un test `IS`, une valeur que deux `CASE` nomment tous
les deux (le premier l'emporte dans les deux cas), une plage de plus de 256 valeurs, un sélecteur
`SINGLE` ou chaîne conservent la chaîne de comparaisons, un `CASE` après l'autre. Les résultats sont
les mêmes ; `EXIT FOR`, `EXIT DO`, `GOTO` et un `SELECT CASE` imbriqué fonctionnent dans n'importe
quel `CASE`. Dans une boucle de jeu qui aiguille sur de nombreuses commandes, placez en tête de la
chaîne les `CASE` les plus probables, ou faites-en des constantes.

## Fonctions

Nombres : `ABS INT FIX SGN SQR SIN COS TAN ATN EXP LOG RND [(n)] TIMER CINT CLNG CSNG CDBL`.
Chaînes : `LEN ASC(s$[, n]) VAL INSTR([start,] a$, b$) LEFT$ RIGHT$ MID$(s$, start[, n]) CHR$ STR$ UCASE$
LCASE$ LTRIM$ RTRIM$ SPACE$ STRING$(n, code|s$) HEX$ OCT$`.
Écran et touches : `INKEY$ CSRLIN POS(0) POINT(x, y) STICK(n) STRIG(n) INPUT$(n[, #file])`.
Fichiers : `EOF(n) FREEFILE` (voir « Fichiers »).
Tableaux : `LBOUND(a[, dimension]) UBOUND(a[, dimension])` (le tableau par son nom seul, ou `a()` ;
les dimensions se comptent à partir de 1).
Mémoire : `PEEK(address) VARPTR(variable) SADD(string$)`.
Couleurs et textures : `RGB(r, g, b) RGBA(r, g, b, a) TEXTURE("file.png")` (voir « Textures et sprites »).
Son et sauvegardes : `SOUNDFILE("file.wav") SOUNDSTATE(channel) CARDSTATE CARDFREE CARDFILE$(n) FILEEXISTS(file$)` (voir « Son et sauvegardes »).
Musique : `TONE("name") SYNTHPLAYING[(cue)]` (voir « Musique : V32SYNTH »).

## PRINT USING

`PRINT USING format$; v1; v2 ...` affiche chaque valeur au moyen du champ suivant de `format$` ; le
texte entre les champs est affiché tel quel, `_` affiche le caractère suivant comme du texte, et le
format reprend depuis le début quand il reste des valeurs. Un `;` ou une `,` à la fin garde le
curseur sur la ligne.

| champ | affiche |
|---|---|
| `###.##` | un nombre aligné à droite, arrondi au nombre de `#` après le point (la moitié s'éloignant de zéro) |
| `+` au début ou à la fin | le signe, `+` ou `-` |
| `-` à la fin | un `-` après un nombre négatif |
| `**` | remplit les espaces de tête avec `*` |
| `$$` | un `$` juste avant les chiffres ; `**$` fait les deux |
| `,` avant le point | une virgule tous les trois chiffres |
| `^^^^`, `^^^^^` | forme exponentielle, avec 2 ou 3 chiffres d'exposant |
| `!` | le premier caractère d'une chaîne |
| `\  \` | autant de caractères que le champ est large (2 plus les espaces), complétés par des espaces |
| `&` | la chaîne entière |

Un nombre trop large pour son champ est affiché en entier après un `%`. Un nombre pour un champ de
chaîne, ou une chaîne pour un champ numérique, s'arrête sur « Type mismatch ».

Extensions pour la console :

| | |
|---|---|
| `PAD(button[, port])` | -1 tant qu'un bouton de manette est maintenu : 0 gauche, 1 droite, 2 haut, 3 bas, 4 A, 5 B, 6 X, 7 Y, 8 L, 9 R, 10 START (port 0 par défaut) |
| `PADPRESSED(button[, port])` | -1 seulement sur la trame où un bouton s'enfonce : un appui, un pas |
| `PADHELD(button[, port])` | depuis combien de trames un bouton est maintenu : 1 sur la première, 0 tant qu'il est relâché |
| `KEYDOWN(key)` | -1 tant qu'une touche du v32kbd est maintenue : un code de lettre ou de chiffre (`KEYDOWN(ASC("A"))`), ou 1-4 pour les flèches haut, bas, gauche, droite |
| `FRAMES` | le compteur de trames de la console (60 par seconde) |

## L'écran

Le texte fait 80 colonnes sur 24 lignes, de 8x15 pixels chacune (QBasic a 25 lignes : `LOCATE 25`
correspond à la ligne 24). `COLOR` utilise les 16 couleurs CGA ; les couleurs de premier plan sont
propres à chaque caractère, mais le terminal de la console n'a qu'une couleur de fond pour tout
l'écran, si bien que `COLOR , bg` la change partout.

`SCREEN n` choisit le système de coordonnées des graphismes ; l'image est mise à l'échelle en
640x360 et centrée : `SCREEN 1`, `7` et `13` font 320x200 (x1,8), `2` et `8` font 640x200, `9` fait
640x350, `11` et `12` font 640x480 (x0,75), et `SCREEN 0` (par défaut) correspond à 640x360 pixels
tels quels. Le texte et les graphismes partagent l'écran, comme dans les modes graphiques de
QBasic. Les couleurs 0-15 sont celles de CGA ; 16-255 viennent d'un cube de couleurs 3-3-2 fixe, et
non de la palette VGA.

L'écran est dessiné quand une instruction `PRINT` se termine, quand `INKEY$` ne trouve rien en
attente, et lors de `INPUT`, `SLEEP`, `VSYNC` et `END`.

`VIEW PRINT top TO bottom` définit la fenêtre de texte : les lignes (1 à 24 ; un bas de 25 signifie
24, comme avec `LOCATE`) que `PRINT` fait défiler. Les lignes au-dessus et au-dessous gardent leur
texte, de sorte qu'une ligne d'état, un score ou un dessin peuvent côtoyer un journal qui défile.
`VIEW PRINT` seul refait de tout l'écran la fenêtre. Définir une fenêtre place le curseur sur sa
première ligne. Contrairement à QBasic, `LOCATE` peut encore aller sur n'importe quelle ligne de
l'écran, et le texte affiché sur une ligne sous la fenêtre ne fait pas défiler l'écran (un saut de
ligne sur la dernière ligne y reste) ; au-dessus de la fenêtre, un saut de ligne descend dans la
fenêtre. Un haut inférieur à 1, un bas supérieur à 25, ou un bas (25 compté comme 24) situé
au-dessus de la ligne du haut, c'est-à-dire `VIEW PRINT 25 TO 25` ou `5 TO 3`, donne `Illegal function call`. Les autres formes de `VIEW` (la zone d'affichage graphique,
`VIEW (x1, y1)-(x2, y2)`) sont des erreurs de traduction. `VIEW` est un mot réservé.

`CLS` avec une fenêtre définie, et `CLS 2`, n'effacent que les lignes de la fenêtre : le texte, et
les graphismes dessinés sur ces lignes (`PSET`, `LINE`, `SPRITE`, `DRAWTEXT`), tandis que les
graphismes ailleurs restent ; le curseur va sur la première ligne de la fenêtre. `CLS 0` et `CLS 1`,
et `CLS` sans fenêtre, effacent tout l'écran (le curseur va sur la première ligne de la fenêtre, la
ligne 1 sans fenêtre). Tout autre nombre donne `Illegal function call`.

## Lire et copier l'écran

Le GPU de la console ne peut pas relire les pixels. Un programme qui utilise `POINT`, `PAINT`,
`GET`, `PUT` ou `PALETTE` garde donc une copie de l'écran en RAM et dessine à travers elle, ce
qui coûte du temps processeur ; un programme qui n'en utilise aucun dessine directement sur le
GPU.

- `POINT(x, y)` est l'attribut de couleur d'un pixel, -1 hors de l'écran.
- `PAINT (x, y)[, paint][, border]` remplit jusqu'à la couleur de bordure.
- `GET (x1, y1)-(x2, y2), a` enregistre un rectangle dans un tableau numérique, et
  `PUT (x, y), a[, action]` le dessine : `XOR` (par défaut), `PSET`, `PRESET`, `OR` ou `AND`. Le
  tableau garde un élément par pixel après la largeur et la hauteur : il lui faut au moins
  largeur x hauteur + 2 éléments. C'est la disposition du BASIC de V32DOS : un tableau taillé
  pour les plans de bits de QBasic est trop petit (`Illegal function call`).
- `PALETTE attribute, colour` recolore ce qui est dessiné avec cet attribut ; `PALETTE` seul
  rétablit les couleurs. `SCREEN` les rétablit aussi, et efface l'écran.
- `PRINT`, `DRAWTEXT` et les sprites ne sont pas dans la copie : `POINT`, `GET` et `PAINT` ne les
  voient pas.

## Fichiers

Les fichiers texte séquentiels sont conservés sur la carte mémoire, à côté de ceux de `SAVEDATA`.

- `OPEN name$ FOR INPUT|OUTPUT|APPEND AS [#]n`, avec `n` de 1 à 8 ; `FREEFILE` est un numéro
  libre.
- `PRINT #n,` et `WRITE #n,` écrivent ; `INPUT #n,`, `LINE INPUT #n,` et `INPUT$(count, #n)`
  lisent ; `EOF(n)` vaut -1 à la fin ; `CLOSE [#n, ...]` ferme (`END` ferme ce qui reste ouvert).
- Un nom compte 1 à 23 caractères, pris tels quels (ni lecteurs ni dossiers). La carte garde 16
  fichiers pour le programme, ceux de `SAVEDATA` compris.
- Il n'y a ni fichiers à accès direct ni fichiers binaires.

## Textures et sprites

Une cartouche contient jusqu'à 256 textures (images PNG jusqu'à 1024x1024). Un sprite est un
rectangle de l'une d'elles, dessiné n'importe où à l'écran, mis à l'échelle, retourné en miroir,
pivoté et teinté.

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

- `TEXTURE("file")` est le numéro de la texture, fixé lors de la traduction du programme : le
  premier fichier nommé est 0, le suivant 1, et le même fichier redonne le même numéro. Il ne prend
  qu'un nom entre guillemets, si bien qu'il peut servir de `CONST`. Le chemin est relatif au fichier
  `.bas`. V32BASIC écrit une ligne `#texture` pour chaque fichier, et v32cc les énumère dans la
  définition de ROM (`--rom-xml`).
- `SPRITEDEF n, texture, (x1, y1)-(x2, y2)[, (hotx, hoty)]` crée le sprite `n` (0 à 4095) à partir
  des pixels x1..x2, y1..y2 de la texture (les deux bornes incluses). Le point d'ancrage est le
  point que `SPRITE` place en (x, y), compté depuis le coin supérieur gauche du rectangle ; par
  défaut (0, 0). Une planche de tuiles se découpe avec une boucle :
  `FOR i = 0 TO 7: SPRITEDEF 10 + i, T, (i * 16, 0)-(i * 16 + 15, 15): NEXT`.
- `SPRITE n, (x, y)[, scalex][, scaley][, angle][, tint]` : n'importe lequel des quatre derniers
  peut rester vide (`SPRITE 1, (x, y), , , , RGB(255, 0, 0)`). Une seule échelle s'applique dans
  les deux sens ; une échelle négative retourne en miroir (`-1, 1` inverse gauche et droite) ;
  l'angle est en radians, comme pour `SIN` et `COS`, et fait pivoter autour du point d'ancrage ; la
  teinte multiplie la couleur de chaque pixel (`RGBA(255, 255, 255, 128)` est à moitié
  transparent). (x, y) et l'échelle suivent les coordonnées de `SCREEN`, comme `PSET`.
- `RGB(r, g, b)` et `RGBA(r, g, b, a)` (0 à 255 chacun) créent une couleur. Partout où une couleur
  est attendue (`PSET`, `LINE`, `CIRCLE`, la teinte et le fond de `COLOR`), 0-15 sont les couleurs
  CGA, 16-255 le cube de couleurs, et toute autre valeur est une couleur issue de `RGB`/`RGBA`. (Un
  `RGBA` entièrement transparent où seul le rouge est défini tombe dans 0-255 et se lit comme un
  numéro de couleur.)
- `CLS` efface l'écran avec la couleur de fond (ou les lignes de la fenêtre `VIEW PRINT`, voir
  « L'écran »). Pour un jeu, effacez et dessinez toute la trame
  à chaque fois, puis `VSYNC` : l'écran de texte n'est alors redessiné que là où il contient du
  texte, si bien qu'une boucle de trames avec quelques lignes de texte coûte peu. Le texte est
  dessiné sur sa couleur de fond, par-dessus les sprites dessinés avant lui.
- `DRAWTEXT (x, y), text$[, scale][, tint]` dessine du texte dans la police de la console (10x20
  pixels par caractère, la texture du BIOS) avec son coin supérieur gauche en (x, y), dans les
  coordonnées de `SCREEN`. Il est dessiné à l'endroit où il est appelé, par-dessus ce qui précède,
  contrairement à l'écran de texte de `PRINT`. L'échelle et la teinte fonctionnent comme celles de
  `SPRITE` (`DRAWTEXT (10, 6), "SCORE", 2, RGB(255, 220, 0)`). Une chaîne vide ne dessine rien.
- Un sprite non défini, un numéro de texture que la cartouche n'a pas, ou un rectangle hors de
  0..1023 donnent `Illegal function call`.

Construction de la cartouche : `--rom-xml` fait écrire la définition de ROM par v32cc. Elle nomme
chaque texture sous la forme d'un `.vtex` à côté de la définition, que `png2vircon` produit à partir
du PNG :

```sh
V32BASIC game.bas -o game.vbin --rom-xml=game.xml
png2vircon gfx/sheet.png -o sheet.vtex
packrom game.xml -o game.v32
```

(Les tests construisent les cartouches avec `tests/mkcart.py IN.vbin OUT.v32 sheet.png ...`, qui
convertit lui-même les PNG 8 bits ; cela suffit pour v32sim.)

## Cartes de tuiles

`TILEMAP nom, "niveau.tmx" [, "couche"]` donne au programme une couche d'une carte dessinée dans
Tiled : la première couche de tuiles, ou celle nommée.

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

- `nom(ligne, colonne)` est une tuile, `ligne` et `colonne` à partir de 0, la ligne du haut d'abord
  (`OPTION BASE` n'y change rien). Le nombre est le numéro de la tuile moins le premier numéro de la
  carte, si bien qu'une case vide et la tuile 0 valent 0 : les nombres du `tiled2vircon` officiel.
- `nom_WIDTH`, `nom_HEIGHT` (en tuiles), `nom_TILE_WIDTH` et `nom_TILE_HEIGHT` (en pixels) sont
  des constantes : elles servent dans `CONST` et comme bornes de tableaux.
- La carte reste dans la ROM de la cartouche (le `#tilemap` de v32cc l'y place). Elle est en
  lecture seule : affecter une tuile est une erreur, et ce n'est pas un tableau pour `DIM`,
  `ERASE`, `UBOUND`, `SAVEDATA` ni pour un argument `nom()`. Une tuile passée à un `SUB` l'est par
  valeur.
- Une ligne ou une colonne hors limites est `Subscript out of range`, vérifiée comme pour les
  tableaux (`--no-bounds-check` supprime les deux vérifications).
- L'instruction se place au niveau principal (pas dans un `SUB`, une `FUNCTION` ni un bloc) et vaut
  dans tout le programme, plus haut aussi. `TILEMAP` n'est pas un mot réservé.
- Le fichier est cherché dans le dossier du programme, comme ceux de `TEXTURE` (un chemin complet
  convient aussi). Les données de couche en CSV, Base64 (brut, zlib ou gzip) et XML sont lues. Un
  fichier ou une couche absents, une carte abîmée ou infinie et un nom employé deux fois sont des
  erreurs ; les tuiles retournées ou pivotées perdent leurs marques, avec un avertissement (que
  v32cc répète).

On peut aussi nommer un `.vmap` que `tiled2vircon` (ou `MEDIAtoVIRCON map.tmx`) a tiré d'une
couche, avec la taille de la carte en tuiles, que le fichier ne dit pas :

```basic
TILEMAP ground, "maps/ground.vmap", 40       ' 40 tiles wide, the height worked out
TILEMAP walls, "maps/walls.vmap", 40, 30     ' 40 x 30, checked
```

- La largeur et la hauteur sont de simples nombres entiers. Donnez les deux : une largeur fausse
  qui divise le nombre de tuiles passe inaperçue et donne une carte de travers.
- Elle se lit comme une carte d'un `.tmx`, avec `nom_WIDTH` et `nom_HEIGHT`, mais il n'y a pas de
  `nom_TILE_WIDTH` ni de `nom_TILE_HEIGHT` : le fichier ne le dit pas.
- Les nombres sont ceux de la couche, sauf que `tiled2vircon` écrit 0 pour une tuile retournée
  horizontalement. Un nombre inférieur à 0 reste tel quel.
- Les versions publiées du `tiled2vircon` officiel (jusqu'à v26.11.05) écrivent un fichier abîmé
  quand le Tile Layer Format de la carte est Base64 : utilisez CSV, ou `MEDIAtoVIRCON`.
- Un `.vmap` demande v32cc `20261229-dev` ou plus récent. Si vous avez le `.tmx`, le nommer est
  plus simple.

## Son et sauvegardes

Une cartouche contient jusqu'à 1024 sons (fichiers WAV 16 bits à 44 100 Hz), joués sur 16 canaux à
la fois. La carte mémoire conserve jusqu'à 16 petits fichiers pour le programme, d'une exécution à
la suivante.

```basic
'$SAVEID: 'Space Shooter'                       ' the card's owner (default: the title)
CONST LASER = SOUNDFILE("sfx/laser.wav")        ' a file beside the program
IF FILEEXISTS("best") THEN LOADDATA "best", best, best$
...
PLAYSOUND LASER                                 ' on the first free channel
...
IF score > best THEN best = score: best$ = name$: SAVEDATA "best", best, best$
```

Son :

- `SOUNDFILE("file")` est le numéro du son, fixé lors de la traduction du programme, comme
  `TEXTURE` : le premier fichier nommé est 0. V32BASIC écrit une ligne `#sound` pour chaque fichier ;
  `-1` est le bip propre à la console (`BEEP` le joue).
- `PLAYSOUND snd[, channel][, volume][, speed][, loop]` lance le son depuis son début ; n'importe
  lequel des quatre derniers peut rester vide. Sans canal (ou avec -1), le premier canal arrêté le
  joue, et quand les 16 sont occupés rien n'est joué. Un canal (0 à 15) est d'abord arrêté. Le
  volume et la vitesse valent 1 par défaut (2 est deux fois plus fort ou plus rapide, et une octave
  plus haut) ; un `loop` non nul répète le son jusqu'à ce qu'il soit arrêté.
- `STOPSOUND`, `PAUSESOUND` et `RESUMESOUND` agissent sur un canal, ou sur tous sans argument.
  `SOUNDVOLUME v` fixe le volume de l'ensemble (0 à 2), `SOUNDVOLUME v, ch` celui d'un canal ;
  `SOUNDSPEED s, ch` change la vitesse d'un canal pendant qu'il joue.
- `SOUNDSTATE(ch)` vaut 0 arrêté, 1 en pause, 2 en lecture.
- Un numéro de son que la cartouche n'a pas, ou un canal hors de 0..15, donne
  `Illegal function call`.

Sauvegardes :

- `SAVEDATA file$, item, ...` écrit un fichier de nombres et de chaînes : n'importe quelles
  expressions, et des tableaux entiers écrits `name()`. Sauvegarder à nouveau remplace le fichier.
  Les noms font de 1 à 23 caractères.
- `LOADDATA file$, variable, ...` les relit, dans le même ordre, dans des variables, des éléments
  de tableau, des champs ou des tableaux entiers (`name()`, déjà dimensionnés par `DIM` à la taille
  sauvegardée). Il vérifie d'abord tout le fichier, si bien qu'en cas d'erreur aucune variable n'a
  changé. Un fichier peut contenir plus d'éléments qu'il n'en est lu ; les valeurs INTEGER et
  SINGLE se chargent dans l'un ou l'autre type ; une chaîne là où un nombre est lu (ou l'inverse)
  donne `Type mismatch`. Une variable `TYPE` est sauvegardée et chargée champ par champ.
- `KILL file$` supprime un fichier. `FILEEXISTS(file$)` vaut -1 si la carte du programme le
  contient, sinon 0.
- `CARDFILE$(n)` est le nom du n-ième fichier de la carte, à partir de 1, dans l'ordre du
  répertoire de la carte ; il vaut `""` après le dernier fichier, sans carte et avec la carte d'un
  autre jeu, si bien que
  `n = 1: DO WHILE CARDFILE$(n) <> "": n = n + 1: LOOP` compte les fichiers. Un `n` inférieur à 1
  donne `Illegal function call`. `CARDFREE` est le nombre de mots encore libres pour `SAVEDATA` : 0
  sans carte ou avec la carte d'un autre jeu. `CARDFREE` avant et après un
  `SAVEDATA` indique combien celui-ci a pris.
- `CARDSTATE` vaut 0 sans carte, 1 quand la carte est celle du programme, 2 quand elle est vierge
  (elle devient celle du programme au premier `SAVEDATA`), 3 quand elle contient les données d'un
  autre jeu. Une carte Vircon32 appartient à un seul jeu : la carte d'un autre jeu est seulement lue
  comme vide et n'est jamais écrite.
- Le propriétaire de la carte est le nom donné par `'$SAVEID`, sinon le `'$TITLE`, sinon le nom de
  fichier du programme ; seuls ses 20 premiers caractères comptent. Gardez-le identique d'une
  version d'un jeu à la suivante.
- Erreurs : l'absence de carte donne `Device unavailable`, la carte d'un autre jeu
  `Permission denied`, un fichier manquant `File not found`, une carte pleine (256 K mots)
  `Disk full`, un fichier tronqué `Input past end of file`, un nom incorrect `Bad file name`.
  Vérifiez d'abord `CARDSTATE` pour les éviter.
- Les fichiers utilisent `<v32card.h>` de v32cc ; les programmes sans instruction de carte ne
  l'incluent pas.

Construction de la cartouche : `--rom-xml` énumère aussi les sons, sous la forme de fichiers `.vsnd`
à côté de la définition, que `wav2vircon` produit :

```sh
V32BASIC game.bas -o game.vbin --rom-xml=game.xml
png2vircon gfx/sheet.png -o sheet.vtex
wav2vircon sfx/laser.wav -o laser.vsnd
packrom game.xml -o game.v32
```

(`tests/mkcart.py` empaquette aussi les fichiers `.wav`, et `tests/mkcart.py --blank-card card.memc`
crée une carte vide pour `v32sim -M card.memc`.)

`PLAY` accepte les chaînes musicales de QBasic (`O L T N A-G # + - . < > P MN ML MS MF MB`) et
`SOUND` une fréquence et une durée en tops d'horloge (18,2 par seconde). Les deux jouent une onde
carrée sur le canal 3 du SPU, que `PLAYSOUND` sans canal laisse alors libre. La musique `MB`
continue pendant que le programme tourne, tant qu'il attend des trames.

## Musique : V32SYNTH

V32SYNTH est le synthétiseur de sons que partagent les outils v32 : un seul fichier texte `.tone`
contient des instruments, des morceaux et des effets sonores (MML, une ligne par canal), et la
cartouche les joue note par note à partir d'une table de 2 mots par note, au lieu de secondes
d'audio à 44,1 kHz dans un VSND. Le même fichier fonctionne dans v32lua, v32cc, v32c++ et v32as, et
sonne pareil dans chacun (le format : V32SYNTH.md avec v32lua, `docs/SYNTH.md` avec v32cc ;
`v32tone` prévisualise un fichier et importe du MIDI).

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

- `'$TONE: 'file.tone'` lit le fichier lors de la traduction du programme (une erreur nomme le
  fichier `.tone` et sa ligne). Son chemin est relatif au dossier du programme, comme les chemins
  de `SOUNDFILE`, y compris dans un `'$INCLUDE`. Un programme peut nommer plusieurs fichiers ; leurs
  noms doivent différer. V32BASIC écrit un court WAV en boucle par forme d'onde qu'utilise le
  fichier, `v32synth_<wave>.wav`, à côté du `.tone` : ce sont des sons de cartouche comme n'importe
  quel `SOUNDFILE`, énumérés par `--rom-xml` et convertis par `Make.sh`.
- `TONE("name")` est un morceau, un effet sonore ou un instrument d'un fichier `'$TONE`, sous la
  forme d'un petit nombre fixé à la traduction (il tient dans n'importe quelle variable numérique).
  Le nom est comparé tel que le fichier l'écrit, sinon sans tenir compte de la casse.
- `SYNTHPLAY cue` lance un morceau sur les 8 voix de musique (le morceau qui jouait s'arrête) ;
  `SYNTHSFX cue` joue un morceau ou un effet sur les 4 voix d'effets, à tour de rôle, de sorte que
  les effets se superposent. `SYNTHSTOP cue` arrête les voix qui jouent ce cue, `SYNTHSTOP` seul la
  musique.
- `SYNTHNOTE voice, instrument, note[, frames][, volume]` joue une note : voix 1 à 12 (9 à 12 sont
  les voix d'effets), un instrument issu de `TONE`, note un numéro MIDI (60 est le do du milieu, 0
  relâche la voix), tenue `frames` trames (0, la valeur par défaut : jusqu'au relâchement), volume
  0 à 15 (par défaut 15).
- `SYNTHVOLUME level` : le volume général du synthétiseur, de 0 à 15 (15 au départ). `SYNTHVOLUME level,
  1` fixe le volume des voix de musique (1 à 8) et `SYNTHVOLUME level, 2` celui des voix d'effets
  (9 à 12), aussi de 0 à 15 et à 15 au départ. Le volume d'une voix est le niveau de son enveloppe x
  le volume de l'instrument x le volume de la note x le volume général x le volume de son groupe, et
  un changement s'entend à la trame suivante, y compris sur les notes qui sonnent déjà. Le niveau 0
  est muet, pas arrêté : `SYNTHPLAYING` reste vrai. Lancer ou arrêter un morceau, un effet ou une
  note laisse les volumes tels quels. Le groupe peut être une expression ; un groupe autre que 1 ou
  2 donne `Illegal function call` à l'exécution, et une erreur lors de la traduction du programme
  si c'est un nombre.
- `SYNTHVOICEVOLUME voice, level` : le volume d'une voix, de 1 à 12, entre 0 et 15.
- `SYNTHPLAYING(cue)` vaut -1 tant qu'une voix joue ce cue, sinon 0 ; `SYNTHPLAYING` seul vaut -1
  tant qu'une musique joue.
- Le synthétiseur avance d'une trame chaque fois que le programme attend une trame : `VSYNC`,
  `SLEEP`, `INPUT`, `INKEY$` sans touche enfoncée, `END`, une file de dessin pleine. Une boucle qui
  tourne pendant de nombreuses trames sans aucun de ces éléments fige la musique ; donnez donc son
  `VSYNC` à la boucle de jeu.
- Le synthétiseur utilise les canaux SPU 4 à 15. Avec un fichier `'$TONE`, `PLAYSOUND` sans canal
  choisit parmi les canaux 0 à 3, et `STOPSOUND`, `PAUSESOUND` et `RESUMESOUND` sans canal agissent
  sur ces quatre-là seulement.
- Un identifiant du mauvais type (`SYNTHPLAY` d'un instrument, `SYNTHNOTE` avec un morceau), un
  nombre que `TONE` n'a pas donné, ou une voix, une note, un volume ou un groupe hors limites donne
  `Illegal function call`.
- Le lecteur est `<v32synth.h>` de v32cc : environ 1 300 cycles par trame (sur 250 000) pour un
  morceau à 7 voix avec effets, 330 quand rien ne joue.

## Scripts de compilation

Avec `--rom-xml`, V32BASIC écrit `Make.sh` (et `Make.bat` pour Windows) à côté du programme, comme
le fait v32cc pour le C. Chacun reconstruit toute la cartouche à partir du `.bas` : traduction et
compilation, optimisation quand v32opt est présent (`NO_OPT=1` la saute ; `V32OPT` et
`V32OPT_FLAGS` le choisissent), assemblage, conversion de chaque fichier `TEXTURE` et `SOUNDFILE`
(png2vircon, wav2vircon, ou MEDIAtoVIRCON pour les autres formats), et empaquetage. Les fichiers
intermédiaires vont dans `obj/`, les cartouches dans `bin/`. Un script que V32BASIC n'a pas écrit
n'est jamais remplacé. `--no-build-scripts` n'écrit ni l'un ni l'autre.

```sh
V32BASIC game.bas -o obj/game.vbin --rom-xml=obj/game.xml && ./Make.sh      # bin/game.v32
```

## Touches

Le clavier est un v32kbd sur n'importe quel port de manette sauf le premier : le programme le trouve quand une touche est enfoncée, y compris après
qu'il a été déplacé sur un autre port (`--kbd-port=N` fixe le port). `INKEY$` donne un caractère, ou
deux pour les touches spéciales, comme le fait QBasic : `CHR$(0) + "H"` (haut), `"P"` (bas), `"K"`
(gauche), `"M"` (droite), `"S"` (Suppr), `CHR$(0) + CHR$(59)` à `CHR$(68)` pour F1 à F10 ; Entrée
est `CHR$(13)`, Échap `CHR$(27)`, Retour arrière `CHR$(8)`. Les flèches maintenues se répètent. La
manette 0 tape aussi : la croix directionnelle donne les touches fléchées, A et START donnent
Entrée, B donne Échap et X donne un espace, si bien que les programmes écrits pour les touches
fléchées se jouent à la manette. Un programme qui lit lui-même la manette 0 (`PAD`, `PADPRESSED`)
et accepte aussi un clavier v32kbd peut placer `'$PADKEYS: 'OFF'` en tête : la manette 0 ne tape
alors plus rien dans `INKEY$`, `INPUT` et `LINE INPUT` (le clavier le fait toujours, et `PAD` lit
toujours la manette).

Le clavier signale un événement de touche par trame, et V32BASIC le lit à chaque attente de trame
(`VSYNC`, `INPUT`, `INKEY$` sans rien en attente, une file de dessin pleine), de sorte que les
touches tapées pendant que le programme est occupé ailleurs sont conservées, jusqu'à 64, et
qu'`INKEY$` et `INPUT` les obtiennent ensuite, comme avec la saisie anticipée de QBasic. (`SLEEP`
est l'exception : il se termine sur une touche et abandonne ce qui a été tapé avant lui.) Les
appuis sur la manette ne sont transformés en touches que lorsque le programme demande une touche.

`INPUT` et `LINE INPUT` lisent une ligne au clavier (Retour arrière modifie, Échap efface). Sans
clavier branché, ils ouvrent le clavier à l'écran de la bibliothèque C (croix directionnelle et A
pour taper, START pour Entrée).

`'$ARROWKEYS: 'V32DOS'` donne les flèches comme le BASIC de V32DOS, un caractère chacune :
`CHR$(30)` haut, `CHR$(31)` bas, `CHR$(29)` gauche, `CHR$(28)` droite ; les autres touches
spéciales ne donnent alors rien. La valeur par défaut est `'QBASIC'`.

Dans v32sim, `--v32kbd=1 --kbd-sync --kbd-input=FILE` tape les caractères de FILE (saut de ligne =
Entrée) ; `samples/guess.keys` en est un exemple.

## Chaînes et mémoire

Il n'y a pas de ramasse-miettes. Chaque variable chaîne (et chaque élément de tableau) possède un
tampon issu du `malloc` de la bibliothèque C, réutilisé quand une nouvelle valeur y tient. Les
expressions de chaîne construisent leurs morceaux dans une zone de travail de `--tmp-words` mots,
vidée au début de chaque instruction qui l'utilise, si bien que les boucles ne fuient pas. Une
instruction dont les temporaires ne tiennent pas s'arrête sur « Out of string space » ; augmentez
`--tmp-words`. Une `FUNCTION` chaîne rend sa valeur dans la partie de la zone de travail réservée à
l'appelant.

## Mémoire et assembleur

La console adresse la mémoire en mots de 32 bits, si bien que ces fonctions travaillent sur des
mots, et non sur les octets de QBasic :

| | |
|---|---|
| `PEEK(address)` | le mot à l'adresse `address` |
| `POKE address, value` | écrit un mot |
| `VARPTR(v)` | l'adresse d'une variable, d'un élément de tableau (`a(3)`) ou d'un champ (`p.x`) |
| `SADD(s$)` | l'adresse des caractères d'une chaîne, un par mot ; elle change quand la chaîne reçoit une valeur plus longue |

La carte de la mémoire : la RAM de 0 à `&H3FFFFF`, le BIOS à partir de `&H10000000`, la ROM de
programme de la cartouche à partir de `&H20000000`, la carte mémoire à partir de `&H30000000`. Il
n'y a pas de `DEF SEG`. Un `POKE` dans la mémoire qu'utilisent le tas ou la pile de v32cc casse le
programme ; `VARPTR` et `SADD` donnent des adresses sûres à utiliser.

`ASM` écrit un bloc `asm { }` de v32cc : chaque chaîne entre guillemets est une instruction pour
v32as. Dans une instruction, `{name}` est une variable numérique (INTEGER, LONG ou SINGLE, avec son
suffixe : `{n%}`), et `{&name}` est l'adresse d'une variable ou l'étiquette d'un `SUB` ou d'une
`FUNCTION`. Dans une `FUNCTION`, `{FunctionName}` est son résultat. Les chaînes, tableaux,
enregistrements, constantes et paramètres passés par référence ne peuvent pas être nommés
(copiez-les d'abord dans une variable locale ; les paramètres `BYVAL` le peuvent). Les registres
peuvent être utilisés librement au sein d'une instruction `ASM`, mais ne gardent pas leur valeur
d'un `ASM` au suivant.

```basic
n% = 37
ASM "mov R0, {n%}", "iadd R0, 5", "mov {m%}, R0"       ' m% = 42
ASM "in R0, GPU_RemainingPixels", "mov {room&}, R0"    ' read an I/O port
```

C'est ainsi qu'on accède aux ports d'E/S (`in`/`out` prennent le nom du port), puisque le numéro de
port de la console fait partie de l'instruction ; les `INP` et `OUT` de QBasic ne sont pas fournis.

## Erreurs d'exécution

Subscript out of range, Division by zero, Illegal function call, Out of DATA, Syntax error (un
`READ` d'un mot dans un nombre), RETURN without
GOSUB, Out of string space, Out of memory, Out of stack space et les erreurs de la carte mémoire
(voir « Son et sauvegardes ») affichent le message de QBasic et terminent le programme. Il n'y a
pas de `ON ERROR`. La ligne BASIC n'est pas affichée ; avec `-g`, le débogueur de v32sim
et v32prof font correspondre les adresses à `prog.bas:LINE` : toute erreur passe par la fonction
`bas_error` de l'environnement d'exécution, si bien que `break bas_error` et `bt` dans v32sim
donnent la ligne BASIC.

Les indices sont vérifiés avec une comparaison non signée par dimension (`bas_ix1`, `bas_ix2`,
`bas_ixn`) ; un tableau passé à `ERASE` n'a aucun élément, si bien que toute utilisation est hors
limites. Dans un jeu qui indexe des tableaux d'enregistrements à chaque ligne, les vérifications
peuvent représenter un tiers du travail du processeur : `--no-bounds-check` les supprime une fois
que le programme est connu pour être correct.

## Différences avec QBasic 1.1

- INTEGER fait 32 bits, DOUBLE est un flottant 32 bits, si bien que `HEX$(-1)` vaut `FFFFFFFF` et
  que `32767 + 1` ne déborde pas. Il n'y a pas d'erreur de dépassement.
- Les nombres s'affichent avec 7 chiffres significatifs selon les règles du `%g` de C, si bien que
  le passage à la forme exponentielle (`1E+10`, `1.234568E+07`) se produit là où C bascule, ce qui
  diffère de QBasic pour les très petits nombres (`.000123` s'affiche tel quel).
- `RND` utilise le générateur 24 bits et la graine par défaut de QBasic, mais `RANDOMIZE n`
  l'initialise différemment, si bien que les suites après `RANDOMIZE` diffèrent de celles de QBasic.
- `TIMER` compte à partir de l'horloge de la console au démarrage, plus les trames écoulées depuis.
- Une seule couleur de fond pour tout l'écran ; 24 lignes de texte.
- `VIEW PRINT` est pris en charge, avec deux différences : `LOCATE` peut sortir de la fenêtre, et
  le texte sur les lignes situées en dessous ne défile pas. `CLS` avec une fenêtre efface la
  fenêtre ; `CLS 2` fait de même.
- Les arguments d'un paramètre chaîne d'une procédure qui sont des expressions sont des copies ; si
  la procédure affecte une valeur à une telle copie, le nouveau tampon n'est libéré qu'à la fin du
  programme.
- `INKEY$` attend la trame suivante quand aucune touche n'est en attente (voir « L'écran »).
- Non pris en charge : les fichiers à accès direct et binaires (`FIELD`, `GET #`, `PUT #`,
  `LOF`, `SEEK`), `ON ERROR`/`RESUME`/`ERR`, l'interception d'événements (`ON TIMER(n) GOSUB` et autres), `STATIC`, les chaînes de longueur fixe (`STRING * n`
  est accepté comme chaîne de longueur variable, avec un avertissement), les champs chaîne dans
  `TYPE`, `DEF SEG`, `INP`/`OUT` (utilisez `ASM`), `VIEW` (la zone d'affichage graphique ;
  `VIEW PRINT` est pris en charge), `WINDOW`, `DRAW`, `COMMON`/`CHAIN`/`SHELL`,
  `TIME$`/`DATE$`, `ENVIRON$`, `COMMAND$`.
