[English](USAGE.md) | **Español** | [Français](USAGE.fr.md) <!-- langlinks -->

# V32BASIC: uso y dialecto

V32BASIC lee un programa al estilo de QBasic y escribe C99 para `v32cc --hosted`. Esta página
describe la línea de comandos, lo que admite el lenguaje, las extensiones para Vircon32 y en qué
se diferencia V32BASIC de QBasic 1.1.

## Línea de comandos

```
V32BASIC [options] PROGRAM.bas [-o OUT]
```

| opción | significado |
|---|---|
| `-o FILE.c` | escribe el C (por defecto, `PROGRAM.c`) |
| `-o FILE.asm` | además ejecuta `v32cc --hosted -I <runtime>` |
| `-o FILE.vbin` | además ejecuta v32cc y `v32as` |
| `-g` | marcadores `#line` hacia el fuente `.bas` (siempre activos con salida `.c`), y `-g` para v32cc y v32as |
| `--no-line-markers` | sin marcadores `#line` |
| `--keep-c` | conserva el `.c` intermedio cuando la salida es `.asm` o `.vbin` |
| `--cc=PATH`, `--as=PATH` | el v32cc y el v32as que se ejecutan (si no, `$V32CC`/`$V32AS`, la carpeta de `V32BASIC`, `PATH`) |
| `--cc-opt=OPT` | pasa una opción a v32cc (se puede repetir) |
| `--rom-xml=FILE` | con salida `.asm` o `.vbin`: v32cc escribe además en FILE la definición de ROM de packrom (título, versión, archivos de `TEXTURE` y `SOUNDFILE`) (consulta "Texturas y sprites"), y V32BASIC escribe `Make.sh` y `Make.bat` junto al programa (consulta "Scripts de compilación") |
| `--no-build-scripts` | con `--rom-xml`: no escribe `Make.sh` ni `Make.bat` |
| `--bounds-check` / `--no-bounds-check` | comprueba los subíndices de los arrays (por defecto) o no |
| `--kbd-port=N` | puerto de mando del teclado v32kbd, de 1 a 3 (contando desde 0), o `auto`, el valor por defecto: aquel de esos puertos en el que se encuentre; 0 = sin teclado |
| `--tmp-words=N` | espacio temporal para cadenas, en palabras (por defecto 16.384) |
| `--gosub-depth=N` | anidamiento de GOSUB por procedimiento (por defecto 64) |
| `-Werror` | los avisos son errores |
| `--print-runtime-dir` | imprime la carpeta del entorno de ejecución que usa V32BASIC y termina |

El entorno de ejecución (`basrt.h`, `basrt.c`) se busca a través de `$V32BASIC_LIB` y, después, a
partir de la carpeta del binario: `../lib/V32BASIC` (el árbol de código fuente), `include/V32BASIC`
(el zip de la versión publicada), `../Vircon32/v32tools/include/V32BASIC` (`make sysinstall`, CMake)
y `../share/V32BASIC/lib` (`make install` en tu carpeta personal); por último, en la carpeta en la
que se instaló. `V32BASIC --print-runtime-dir` imprime la que usa. El C que escribe V32BASIC incluye
`basrt.h` al principio y `basrt.c` al final, así que compilarlo a mano es una sola llamada a v32cc:

```sh
V32BASIC prog.bas                                   # prog.c
v32cc --hosted -I "$(V32BASIC --print-runtime-dir)" prog.c -o prog.asm
v32as prog.asm -o prog.vbin
packrom ...                                         # as for any v32cc program
```

Los errores y avisos tienen la forma `FILE:LINE: error: ...`, y no se escribe nada cuando hay errores.

## Programas

- Los números de línea son etiquetas: `10 PRINT "HI"` y `GOTO 10`. Las etiquetas con nombre son
  `name:` al principio de una línea. Las dos formas se pueden mezclar, y los números no tienen por
  qué estar en orden.
- Las palabras clave y los nombres no distinguen mayúsculas de minúsculas. `'` y `REM` inician
  comentarios, `:` separa sentencias, `_` al final de una línea la continúa en la siguiente, `?` es `PRINT`.
- El código del nivel de módulo se ejecuta primero; las definiciones `SUB`, `FUNCTION` y `DEF FN`
  pueden ir en cualquier parte y se llaman antes o después de su definición. Las líneas `DECLARE`
  se aceptan y se ignoran.
- Los metacomandos son comentarios, como en QBasic: `'$TITLE: 'Space Shooter'` y `'$VERSION: '1.2'`
  (también después de `REM`) fijan el título y la versión (`major.minor`) del cartucho en la
  definición de ROM. `'$SAVEID: 'name'` da nombre a la tarjeta de memoria del programa (consulta
  "Sonido y partidas guardadas"). `'$PADKEYS: 'OFF'` (por defecto `'ON'`) hace que el mando 0 deje
  de escribir flechas, Enter, Esc y espacio en `INKEY$` (consulta "Teclas"); cualquier otro valor
  es un error. Los demás comentarios `$`, como `'$DYNAMIC`, se ignoran.
- `'$INCLUDE: 'file.bi'` (también después de `REM`) lee otro archivo fuente en lugar del comentario.
  La ruta es relativa al archivo que lo nombra; los archivos incluidos pueden incluir otros, hasta
  16 niveles, y un archivo que se incluye a sí mismo es un error. Un archivo incluido puede contener
  todo lo que puede contener un programa: `DATA` y etiquetas, `CONST`, `TYPE`, `DIM SHARED`,
  procedimientos. Los errores que contiene nombran el archivo incluido y su línea. Las rutas de
  `TEXTURE` y `SOUNDFILE` dentro de un archivo incluido siguen siendo relativas al programa principal.
- El programa termina en `END`, `STOP`, `SYSTEM` o en la última línea. La pantalla muestra entonces
  "Press any key to continue"; una tecla (o START) reinicia el cartucho.

## Tipos

| sufijo | `AS` | V32BASIC | QBasic |
|---|---|---|---|
| `%` | `INTEGER` | entero de 32 bits | 16 bits |
| `&` | `LONG` | entero de 32 bits | 32 bits |
| `!` (por defecto) | `SINGLE` | coma flotante de 32 bits | 32 bits |
| `#` | `DOUBLE` | coma flotante de 32 bits (la consola no tiene otro) | 64 bits |
| `$` | `STRING` | longitud variable, de cualquier tamaño | hasta 32.767 |

Los rangos de letras de `DEFINT/DEFLNG/DEFSNG/DEFDBL/DEFSTR` fijan el tipo de los nombres sin sufijo.
Los registros `TYPE ... END TYPE` contienen números y otros registros (no cadenas). Una variable de
registro se declara con `DIM p AS Point`; sus campos son `p.x`. Los arrays de registros funcionan: `ps(3).x`.

Los números se convierten como lo hace QBasic: asignar un SINGLE a un INTEGER redondea la mitad al
par (`CINT`); `/` y `^` dan SINGLE; `\`, `MOD`, `AND`, `OR`, `XOR`, `EQV`, `IMP`, `NOT` trabajan con
enteros; las comparaciones dan -1 (verdadero) o 0.

## Variables, arrays, ámbito

- Las variables no necesitan declaración. Un nombre y un array con el mismo nombre (`a` y `a()`)
  son cosas distintas, como en QBasic.
- `DIM a(10)`, `DIM b(1 TO 5, 0 TO 3) AS INTEGER`, `DIM SHARED ...`, `REDIM` (borra el contenido),
  `ERASE` (libera), `OPTION BASE 0|1`. Un array que se usa sin `DIM` recibe de 0 (o 1) a 10 en cada
  dimensión. Hasta 8 dimensiones.
- Las variables del nivel de módulo solo se ven en un `SUB`/`FUNCTION` si son `DIM SHARED` en el
  nivel de módulo o si se nombran en una sentencia `SHARED` dentro de él. Las `CONST` se ven en
  todas partes. Las `DEF FN` ven las variables del nivel de módulo, como en QBasic.
- Las variables dentro de un `SUB`/`FUNCTION` son locales y nuevas en cada llamada (la recursión
  funciona).

## Procedimientos

```basic
SUB Name (a, b$, arr(), BYVAL n%, p AS Point)  ...  END SUB
FUNCTION Name$ (x)  ...  Name$ = result  ...  END FUNCTION
DEF FNname (x) = expression
DEF FNname (x)  ...  FNname = result  ...  END DEF
```

Los argumentos se pasan por referencia (el procedimiento modifica la variable de quien llama) salvo
que el parámetro sea `BYVAL` o el argumento sea una expresión; `(n)` entre paréntesis pasa una copia,
como en QBasic. Los parámetros de array se escriben `arr()` en ambos lugares. Las llamadas son
`CALL Name(a, b)` o `Name a, b`. `EXIT SUB`, `EXIT FUNCTION`, `EXIT DEF` salen antes de tiempo.
`GOSUB` y `RETURN` funcionan dentro de los procedimientos, con etiquetas locales a cada procedimiento.

## Sentencias

| | |
|---|---|
| asignación | `[LET] x = expr`, `SWAP a, b`, `MID$(s$, start[, n]) = t$` (sobrescribe caracteres en su sitio; la longitud de `s$` no cambia) |
| decisiones | `IF ... THEN ... [ELSE ...]` en una línea (`THEN 100` salta); bloque `IF / ELSEIF / ELSE / END IF`; `SELECT CASE` con `CASE 1, 3 TO 5, IS > 9`, `CASE ELSE` (números o cadenas; consulta la nota bajo la tabla sobre la velocidad) |
| bucles | `FOR ... TO ... [STEP ...] / NEXT [v[, w]]`, `WHILE / WEND`, `DO [WHILE c|UNTIL c] / LOOP [WHILE c|UNTIL c]`, `EXIT FOR`, `EXIT DO` |
| saltos | `GOTO`, `GOSUB`, `RETURN [label]`, `ON n GOTO|GOSUB l1, l2, ...` |
| datos | `DATA` (números, números `&H`/`&O`, palabras sueltas, cadenas entre comillas, elementos vacíos), `READ`, `RESTORE [label]`: leer con `READ` una palabra o una cadena entre comillas en un número es `Syntax error`, como en QBasic; `RESTORE label` va al primer elemento escrito después de la etiqueta |
| texto | `PRINT` con `;`, `,` (zonas de 14 columnas), `TAB(n)`, `SPC(n)`; `PRINT USING` (más abajo); `CLS [0|1|2]`; `VIEW PRINT [top TO bottom]` (la ventana de texto, consulta "La pantalla"); `LOCATE row, col`; `COLOR fg[, bg]` |
| entrada | `INPUT ["prompt";|,] v1, v2$ ...` (`?Redo from start` ante una entrada incorrecta), `LINE INPUT ["prompt";] v$` |
| gráficos | `SCREEN n`, `PSET (x, y)[, c]`, `PRESET`, `LINE [(x1, y1)]-(x2, y2)[, c][, B|BF]`, `CIRCLE (x, y), r[, c]`, `CIRCLE (x, y), r, c, start, end[, aspect]`, `PAINT`, `GET`, `PUT`, `PALETTE` (consulta "Leer y copiar la pantalla") |
| mapas | `TILEMAP nombre, "nivel.tmx" [, "capa"]` o `TILEMAP nombre, "suelo.vmap", ancho [, alto]`, y luego `nombre(fila, columna)` (consulta "Mapas de tiles") |
| sprites | `SPRITEDEF n, texture, (x1, y1)-(x2, y2)[, (hotx, hoty)]`, `SPRITE n, (x, y)[, scalex][, scaley][, angle][, tint]` (consulta "Texturas y sprites") |
| texto en gráficos | `DRAWTEXT (x, y), text$[, scale][, tint]`: texto con la fuente propia de la consola, de 10x20, en una posición en píxeles, encima de lo dibujado, escalado y teñido como un sprite (consulta "Texturas y sprites") |
| sonido | `PLAYSOUND snd[, channel][, volume][, speed][, loop]`, `STOPSOUND [channel]`, `PAUSESOUND [channel]`, `RESUMESOUND [channel]`, `SOUNDVOLUME volume[, channel]`, `SOUNDSPEED speed, channel`, `PLAY mml$`, `SOUND hz, ticks` (consulta "Sonido y partidas guardadas") |
| sintetizador | `SYNTHPLAY cue`, `SYNTHSFX cue`, `SYNTHSTOP [cue]`, `SYNTHNOTE voice, instrument, note[, frames][, volume]`, `SYNTHVOLUME level[, group]`, `SYNTHVOICEVOLUME voice, level` (consulta "Música: V32SYNTH") |
| partidas guardadas | `SAVEDATA file$, value, ...`, `LOADDATA file$, variable, ...`, `KILL file$` (consulta "Sonido y partidas guardadas") |
| archivos | `OPEN`, `CLOSE`, `PRINT #`, `WRITE [#]`, `INPUT #`, `LINE INPUT #` (consulta "Archivos") |
| memoria | `POKE address, value` (consulta "Memoria y ensamblador") |
| ensamblador | `ASM "instruction" [, "instruction"...]` (consulta "Memoria y ensamblador") |
| otras | `RANDOMIZE [seed]`, `SLEEP [seconds]`, `BEEP`, `END`, `STOP`, `SYSTEM`; `WIDTH` y `KEY` se aceptan y se ignoran |
| extensión | `VSYNC`: dibuja la pantalla y espera al siguiente fotograma (1/60 s) |

Velocidad de `SELECT CASE`: con una expresión `INTEGER` o `LONG` y 4 o más cláusulas `CASE` (contando
`CASE ELSE`) que nombran todas constantes (números, números negativos, `CONST` y rangos `a TO b`
de hasta 256 valores), V32BASIC escribe un `switch` de C, que v32cc convierte en una tabla de saltos,
así que la elección tarda lo mismo sea cual sea el `CASE` que coincide. Un `CASE` con una variable o
una expresión, una prueba `IS`, un valor que nombran dos `CASE` (gana el primero en ambos casos), un
rango de más de 256 valores, un selector `SINGLE` o de cadena mantienen la cadena de comparaciones,
un `CASE` tras otro. Los resultados son los mismos; `EXIT FOR`, `EXIT DO`, `GOTO` y un `SELECT CASE`
anidado funcionan dentro de cualquier `CASE`. En un bucle de juego que despacha muchas órdenes, pon
primero en la cadena los `CASE` más probables, o hazlos constantes.

## Funciones

Números: `ABS INT FIX SGN SQR SIN COS TAN ATN EXP LOG RND [(n)] TIMER CINT CLNG CSNG CDBL`.
Cadenas: `LEN ASC(s$[, n]) VAL INSTR([start,] a$, b$) LEFT$ RIGHT$ MID$(s$, start[, n]) CHR$ STR$ UCASE$
LCASE$ LTRIM$ RTRIM$ SPACE$ STRING$(n, code|s$) HEX$ OCT$`.
Pantalla y teclas: `INKEY$ CSRLIN POS(0) POINT(x, y) STICK(n) STRIG(n) INPUT$(n[, #file])`.
Archivos: `EOF(n) FREEFILE` (consulta "Archivos").
Arrays: `LBOUND(a[, dimension]) UBOUND(a[, dimension])` (el array por su nombre a secas, o `a()`;
las dimensiones se cuentan desde 1).
Memoria: `PEEK(address) VARPTR(variable) SADD(string$)`.
Colores y texturas: `RGB(r, g, b) RGBA(r, g, b, a) TEXTURE("file.png")` (consulta "Texturas y sprites").
Sonido y partidas guardadas: `SOUNDFILE("file.wav") SOUNDSTATE(channel) CARDSTATE CARDFREE CARDFILE$(n) FILEEXISTS(file$)` (consulta "Sonido y partidas guardadas").
Música: `TONE("name") SYNTHPLAYING[(cue)]` (consulta "Música: V32SYNTH").

## PRINT USING

`PRINT USING format$; v1; v2 ...` imprime cada valor a través del siguiente campo de `format$`; el
texto entre campos se imprime tal cual, `_` imprime el carácter siguiente como texto, y el formato
vuelve a empezar desde el principio cuando quedan valores. Un `;` o `,` al final mantiene el cursor
en la línea.

| campo | imprime |
|---|---|
| `###.##` | un número alineado a la derecha, redondeado a los `#` que hay tras el punto (la mitad se aleja de cero) |
| `+` al principio o al final | el signo, `+` o `-` |
| `-` al final | un `-` tras un número negativo |
| `**` | rellena con `*` los espacios iniciales |
| `$$` | un `$` justo antes de las cifras; `**$` hace ambas cosas |
| `,` antes del punto | una coma cada tres cifras |
| `^^^^`, `^^^^^` | forma exponencial, con 2 o 3 cifras de exponente |
| `!` | el primer carácter de una cadena |
| `\  \` | tantos caracteres como ancho tiene el campo (2 más los espacios), rellenando con espacios |
| `&` | la cadena entera |

Un número demasiado ancho para su campo se imprime entero tras un `%`. Un número para un campo de
cadena, o una cadena para un campo numérico, se detiene con "Type mismatch".

Extensiones para la consola:

| | |
|---|---|
| `PAD(button[, port])` | -1 mientras se mantiene pulsado un botón del mando: 0 izquierda, 1 derecha, 2 arriba, 3 abajo, 4 A, 5 B, 6 X, 7 Y, 8 L, 9 R, 10 START (puerto 0 por defecto) |
| `PADPRESSED(button[, port])` | -1 solo en el fotograma en que se pulsa un botón: una pulsación, un paso |
| `PADHELD(button[, port])` | cuántos fotogramas lleva pulsado un botón: 1 en el primero, 0 mientras está suelto |
| `KEYDOWN(key)` | -1 mientras se mantiene pulsada una tecla del v32kbd: un código de letra o dígito (`KEYDOWN(ASC("A"))`), o de 1 a 4 para las flechas arriba, abajo, izquierda, derecha |
| `FRAMES` | el contador de fotogramas de la consola (60 por segundo) |

## La pantalla

El texto ocupa 80 columnas por 24 filas, de 8x15 píxeles cada celda (QBasic tiene 25 filas:
`LOCATE 25` es la fila 24). `COLOR` usa los 16 colores CGA; los colores de primer plano son por
carácter, pero el terminal de la consola tiene un solo color de fondo para toda la pantalla, así
que `COLOR , bg` lo cambia en todas partes.

`SCREEN n` elige el sistema de coordenadas para los gráficos; la imagen se escala a 640x360 y se
centra: `SCREEN 1`, `7` y `13` son 320x200 (x1,8), `2` y `8` son 640x200, `9` es 640x350, `11`
y `12` son 640x480 (x0,75), y `SCREEN 0` (el valor por defecto) son 640x360 píxeles tal cual. El
texto y los gráficos comparten la pantalla, como en los modos gráficos de QBasic. Los colores 0-15
son CGA; los 16-255 salen de un cubo de color 3-3-2 fijo, no de la paleta VGA.

La pantalla se dibuja cuando termina una sentencia `PRINT`, cuando `INKEY$` no encuentra nada en
espera, y en `INPUT`, `SLEEP`, `VSYNC` y `END`.

`VIEW PRINT top TO bottom` fija la ventana de texto: las filas (de 1 a 24; una fila inferior de 25
significa 24, como con `LOCATE`) en las que se desplaza `PRINT`. Las filas de encima y de debajo
conservan su texto, de modo que una línea de estado, una puntuación o un dibujo pueden estar junto a
un registro que se desplaza. `VIEW PRINT` solo vuelve a hacer de toda la pantalla la ventana. Fijar
una ventana mueve el cursor a su primera fila. A diferencia de QBasic, `LOCATE` aún puede ir a
cualquier fila de la pantalla, y el texto impreso en una fila por debajo de la ventana no desplaza
la pantalla (un salto de línea en la última fila se queda en ella); por encima de la ventana, un
salto de línea baja hacia la ventana. Una fila superior por debajo de 1, una inferior por encima de
25, o una inferior (25 cuenta como 24) por encima de la fila superior, es decir, `VIEW PRINT 25 TO 25` o `5 TO 3`, es `Illegal function call`. Las demás formas de `VIEW` (el viewport gráfico,
`VIEW (x1, y1)-(x2, y2)`) son errores de traducción. `VIEW` es una palabra reservada.

`CLS` con una ventana fijada, y `CLS 2`, borran solo las filas de la ventana: el texto y los gráficos
dibujados en esas filas (`PSET`, `LINE`, `SPRITE`, `DRAWTEXT`), mientras que los gráficos del resto
se mantienen; el cursor va a la primera fila de la ventana. `CLS 0` y `CLS 1`, y `CLS` sin ventana,
borran toda la pantalla (el cursor va a la primera fila de la ventana, la fila 1 si no hay ventana).
Cualquier otro número es `Illegal function call`.

## Leer y copiar la pantalla

La GPU de la consola no puede leer los píxeles. Por eso un programa que usa `POINT`, `PAINT`,
`GET`, `PUT` o `PALETTE` mantiene una copia de la pantalla en RAM y dibuja a través de ella, lo
que cuesta tiempo de CPU; un programa que no usa ninguna dibuja directamente en la GPU.

- `POINT(x, y)` es el atributo de color de un píxel, -1 fuera de la pantalla.
- `PAINT (x, y)[, paint][, border]` rellena hasta el color del borde.
- `GET (x1, y1)-(x2, y2), a` guarda un rectángulo en un array numérico, y `PUT (x, y), a[, action]`
  lo dibuja: `XOR` (por defecto), `PSET`, `PRESET`, `OR` o `AND`. El array guarda un elemento por
  píxel después del ancho y el alto, así que necesita al menos ancho x alto + 2 elementos. Es la
  disposición del BASIC de V32DOS: un array dimensionado para los planos de bits de QBasic se
  queda corto (`Illegal function call`).
- `PALETTE attribute, colour` cambia el color de lo dibujado con ese atributo; `PALETTE` sola
  restaura los colores. `SCREEN` también los restaura, y borra la pantalla.
- `PRINT`, `DRAWTEXT` y los sprites no están en la copia: `POINT`, `GET` y `PAINT` no los ven.

## Archivos

Los archivos de texto secuenciales se guardan en la tarjeta de memoria, junto a los de `SAVEDATA`.

- `OPEN name$ FOR INPUT|OUTPUT|APPEND AS [#]n`, con `n` de 1 a 8; `FREEFILE` es un número libre.
- `PRINT #n,` y `WRITE #n,` escriben; `INPUT #n,`, `LINE INPUT #n,` e `INPUT$(count, #n)` leen;
  `EOF(n)` es -1 al final; `CLOSE [#n, ...]` cierra (`END` cierra lo que quede abierto).
- Un nombre tiene de 1 a 23 caracteres, tal como se escriben (sin unidades ni carpetas). La
  tarjeta guarda 16 archivos para el programa, incluidos los de `SAVEDATA`.
- No hay archivos de acceso aleatorio ni binarios.

## Texturas y sprites

Un cartucho lleva hasta 256 texturas (imágenes PNG de hasta 1024x1024). Un sprite es un rectángulo
de una de ellas, dibujado en cualquier lugar de la pantalla, escalado, reflejado, girado y teñido.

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

- `TEXTURE("file")` es el número de la textura, fijado cuando se traduce el programa: el primer
  archivo nombrado es el 0, el siguiente el 1, y el mismo archivo otra vez da el mismo número. Solo
  admite un nombre entre comillas, así que puede ser una `CONST`. La ruta es relativa al archivo
  `.bas`. V32BASIC escribe una línea `#texture` por cada archivo, y v32cc los enumera en la
  definición de ROM (`--rom-xml`).
- `SPRITEDEF n, texture, (x1, y1)-(x2, y2)[, (hotx, hoty)]` crea el sprite `n` (de 0 a 4095) a partir
  de los píxeles x1..x2, y1..y2 de la textura (ambos extremos incluidos). El punto de anclaje
  (hotspot) es el punto que `SPRITE` coloca en (x, y), contado desde la esquina superior izquierda
  del rectángulo; por defecto es (0, 0). Una hoja de tiles se recorta con un bucle:
  `FOR i = 0 TO 7: SPRITEDEF 10 + i, T, (i * 16, 0)-(i * 16 + 15, 15): NEXT`.
- `SPRITE n, (x, y)[, scalex][, scaley][, angle][, tint]`: cualquiera de los cuatro últimos puede
  dejarse vacío (`SPRITE 1, (x, y), , , , RGB(255, 0, 0)`). Una sola escala escala en ambos sentidos;
  una escala negativa refleja (`-1, 1` invierte de izquierda a derecha); el ángulo está en radianes,
  como en `SIN` y `COS`, y gira alrededor del punto de anclaje; el tinte multiplica el color de cada
  píxel (`RGBA(255, 255, 255, 128)` es semitransparente). (x, y) y la escala siguen las coordenadas
  de `SCREEN`, como `PSET`.
- `RGB(r, g, b)` y `RGBA(r, g, b, a)` (de 0 a 255 cada uno) crean un color. Allí donde se admite un
  color (`PSET`, `LINE`, `CIRCLE`, el tinte y el fondo de `COLOR`), 0-15 son los colores CGA, 16-255
  el cubo de color, y cualquier otro valor es un color de `RGB`/`RGBA`. (Un `RGBA` totalmente
  transparente con solo el rojo puesto cae en 0-255 y se lee como un número de color.)
- `CLS` borra la pantalla con el color de fondo (o las filas de la ventana de `VIEW PRINT`, consulta
  "La pantalla"). En un juego, borra y dibuja el fotograma entero
  cada vez y luego llama a `VSYNC`: así la pantalla de texto solo se vuelve a dibujar donde contiene
  texto, de modo que un bucle de fotogramas con unas pocas líneas de texto cuesta poco. El texto se
  dibuja sobre su color de fondo, encima de los sprites dibujados antes que él.
- `DRAWTEXT (x, y), text$[, scale][, tint]` dibuja texto con la fuente de la consola (10x20 píxeles
  por carácter, la textura de la BIOS) con su esquina superior izquierda en (x, y), en las
  coordenadas de `SCREEN`. Se dibuja en el momento en que se llama, encima de lo anterior, a
  diferencia de la pantalla de texto de `PRINT`. La escala y el tinte funcionan como los de `SPRITE`
  (`DRAWTEXT (10, 6), "SCORE", 2, RGB(255, 220, 0)`). Una cadena vacía no dibuja nada.
- Un sprite sin definir, un número de textura que el cartucho no tiene o un rectángulo fuera de
  0..1023 es `Illegal function call`.

Compilar el cartucho: `--rom-xml` hace que v32cc escriba la definición de ROM. En ella cada textura
figura como un `.vtex` junto a la definición, que `png2vircon` crea a partir del PNG:

```sh
V32BASIC game.bas -o game.vbin --rom-xml=game.xml
png2vircon gfx/sheet.png -o sheet.vtex
packrom game.xml -o game.v32
```

(Las pruebas compilan cartuchos con `tests/mkcart.py IN.vbin OUT.v32 sheet.png ...`, que convierte
por sí mismo los PNG de 8 bits; basta para v32sim.)

## Mapas de tiles

`TILEMAP nombre, "nivel.tmx" [, "capa"]` da al programa una capa de un mapa dibujado en Tiled: la
primera capa de tiles, o la nombrada.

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

- `nombre(fila, columna)` es un tile, con `fila` y `columna` desde 0, la fila de arriba primero
  (`OPTION BASE` no lo cambia). El número es el id del tile menos el primer id del mapa, de modo que
  un hueco vacío y el tile 0 valen 0: los números del `tiled2vircon` oficial.
- `nombre_WIDTH`, `nombre_HEIGHT` (en tiles), `nombre_TILE_WIDTH` y `nombre_TILE_HEIGHT` (en
  píxeles) son constantes: sirven en `CONST` y como límites de arrays.
- El mapa se queda en la ROM del cartucho (lo pone allí el `#tilemap` de v32cc). Es de solo
  lectura: asignar a un tile es un error, y no es un array para `DIM`, `ERASE`, `UBOUND`,
  `SAVEDATA` ni para un argumento `nombre()`. Un tile pasado a un `SUB` pasa por valor.
- Una fila o columna fuera de rango es `Subscript out of range`, comprobado como en los arrays
  (`--no-bounds-check` quita ambas comprobaciones).
- La sentencia va en el nivel superior (no en un `SUB`, un `FUNCTION` ni un bloque) y vale en todo
  el programa, también más arriba. `TILEMAP` no es una palabra reservada.
- El archivo se busca en la carpeta del programa, como los de `TEXTURE` (una ruta completa también
  vale). Se leen datos de capa en CSV, Base64 (sin comprimir, zlib o gzip) y XML. Un archivo o una
  capa que falten, un mapa dañado o infinito y un nombre usado dos veces son errores; los tiles
  volteados o girados pierden sus marcas, con un aviso (que v32cc repite).

También se puede nombrar un `.vmap` que `tiled2vircon` (o `MEDIAtoVIRCON map.tmx`) haya hecho de
una capa, con el tamaño del mapa en tiles, que el archivo no dice:

```basic
TILEMAP ground, "maps/ground.vmap", 40       ' 40 tiles wide, the height worked out
TILEMAP walls, "maps/walls.vmap", 40, 30     ' 40 x 30, checked
```

- El ancho y el alto son números enteros sin más. Da los dos: un ancho equivocado que divida el
  número de tiles pasa sin aviso y da un mapa torcido.
- Se lee como un mapa de un `.tmx`, con `nombre_WIDTH` y `nombre_HEIGHT`, pero no hay
  `nombre_TILE_WIDTH` ni `nombre_TILE_HEIGHT`: el archivo no lo dice.
- Los números son los de la capa, salvo que `tiled2vircon` escribe 0 para un tile volteado en
  horizontal. Un número menor que 0 se queda como está.
- Las versiones publicadas del `tiled2vircon` oficial (hasta v26.11.05) escriben un archivo roto
  cuando el Tile Layer Format del mapa es Base64: usa CSV, o `MEDIAtoVIRCON`.
- Un `.vmap` necesita v32cc `20261229-dev` o posterior. Si tienes el `.tmx`, nombrarlo es más
  sencillo.

## Sonido y partidas guardadas

Un cartucho lleva hasta 1024 sonidos (archivos WAV de 16 bits a 44.100 Hz), que suenan en 16 canales
a la vez. La tarjeta de memoria guarda hasta 16 archivos pequeños para el programa, de una ejecución
a la siguiente.

```basic
'$SAVEID: 'Space Shooter'                       ' the card's owner (default: the title)
CONST LASER = SOUNDFILE("sfx/laser.wav")        ' a file beside the program
IF FILEEXISTS("best") THEN LOADDATA "best", best, best$
...
PLAYSOUND LASER                                 ' on the first free channel
...
IF score > best THEN best = score: best$ = name$: SAVEDATA "best", best, best$
```

Sonido:

- `SOUNDFILE("file")` es el número del sonido, fijado cuando se traduce el programa, como
  `TEXTURE`: el primer archivo nombrado es el 0. V32BASIC escribe una línea `#sound` por cada
  archivo; `-1` es el pitido propio de la consola (`BEEP` lo reproduce).
- `PLAYSOUND snd[, channel][, volume][, speed][, loop]` inicia el sonido desde su principio;
  cualquiera de los cuatro últimos puede dejarse vacío. Sin canal (o con -1) lo reproduce el primer
  canal detenido, y cuando los 16 están ocupados no suena nada. Un canal indicado (de 0 a 15) se
  detiene primero. El volumen y la velocidad valen 1 por defecto (2 es el doble de fuerte o de
  rápido, y una octava más agudo); un `loop` distinto de cero repite el sonido hasta que se detiene.
- `STOPSOUND`, `PAUSESOUND` y `RESUMESOUND` actúan sobre un canal, o sobre todos si no llevan
  argumento. `SOUNDVOLUME v` fija el volumen de todo (de 0 a 2), `SOUNDVOLUME v, ch` el de un
  canal; `SOUNDSPEED s, ch` cambia la velocidad de un canal mientras suena.
- `SOUNDSTATE(ch)` es 0 detenido, 1 en pausa, 2 sonando.
- Un número de sonido que el cartucho no tiene, o un canal fuera de 0..15, es
  `Illegal function call`.

Partidas guardadas:

- `SAVEDATA file$, item, ...` escribe un archivo de números y cadenas: cualquier expresión, y arrays
  enteros escritos `name()`. Volver a guardar sustituye el archivo. Los nombres tienen de 1 a 23
  caracteres.
- `LOADDATA file$, variable, ...` los vuelve a leer, en el mismo orden, en variables, elementos de
  array, campos o arrays enteros (`name()`, ya dimensionados con `DIM` al tamaño que se guardó).
  Primero comprueba el archivo entero, así que ante un error ninguna variable ha cambiado. Un
  archivo puede contener más elementos de los que se leen; los valores INTEGER y SINGLE se cargan
  en cualquiera de los dos tipos; una cadena donde se lee un número (o al revés) es `Type mismatch`.
  Una variable de un `TYPE` se guarda y se carga campo a campo.
- `KILL file$` elimina un archivo. `FILEEXISTS(file$)` es -1 si la tarjeta del programa lo contiene,
  si no, 0.
- `CARDFILE$(n)` es el nombre del n-ésimo archivo de la tarjeta, desde 1, en el orden del directorio
  de la tarjeta; es `""` pasado el último archivo, sin tarjeta y con la tarjeta de otro juego, así que
  `n = 1: DO WHILE CARDFILE$(n) <> "": n = n + 1: LOOP` cuenta los archivos. Un `n` menor que 1 es
  `Illegal function call`. `CARDFREE` es el número de palabras que aún quedan libres para
  `SAVEDATA`: 0 sin tarjeta o con la tarjeta de otro juego. `CARDFREE` antes y después de un
  `SAVEDATA` indica cuánto ocupó.
- `CARDSTATE` es 0 sin tarjeta, 1 cuando la tarjeta es la del programa, 2 cuando está en blanco (pasa
  a ser del programa con el primer `SAVEDATA`), 3 cuando contiene datos de otro juego. Una tarjeta de
  Vircon32 pertenece a un solo juego: la tarjeta de otro juego solo se lee como vacía y nunca se
  escribe.
- El propietario de la tarjeta es el nombre de `'$SAVEID`, si no el de `'$TITLE`, si no el nombre de
  archivo del programa; solo cuentan sus 20 primeros caracteres. Mantenlo igual de una versión de
  un juego a la siguiente.
- Errores: sin tarjeta es `Device unavailable`, con la tarjeta de otro juego `Permission denied`, un
  archivo que falta `File not found`, una tarjeta llena (256K palabras) `Disk full`, un archivo
  cortado `Input past end of file`, un nombre incorrecto `Bad file name`. Comprueba antes
  `CARDSTATE` para evitarlos.
- Los archivos usan `<v32card.h>` de v32cc; los programas sin ninguna sentencia de tarjeta no lo
  incluyen.

Compilar el cartucho: `--rom-xml` enumera también los sonidos, como archivos `.vsnd` junto a la
definición, que crea `wav2vircon`:

```sh
V32BASIC game.bas -o game.vbin --rom-xml=game.xml
png2vircon gfx/sheet.png -o sheet.vtex
wav2vircon sfx/laser.wav -o laser.vsnd
packrom game.xml -o game.v32
```

(`tests/mkcart.py` empaqueta también archivos `.wav`, y `tests/mkcart.py --blank-card card.memc`
crea una tarjeta vacía para `v32sim -M card.memc`.)

`PLAY` acepta las cadenas de música de QBasic (`O L T N A-G # + - . < > P MN ML MS MF MB`) y
`SOUND` una frecuencia y una duración en pulsos de reloj (18,2 por segundo). Ambas tocan una onda
cuadrada en el canal 3 de la SPU, que `PLAYSOUND` sin canal deja entonces libre. La música `MB`
sigue sonando mientras el programa se ejecuta, siempre que espere fotogramas.

## Música: V32SYNTH

V32SYNTH es el sintetizador de tonos que comparten las herramientas v32: un archivo de texto `.tone`
contiene instrumentos, canciones y efectos de sonido (MML, una línea por canal), y el cartucho los
reproduce nota a nota a partir de una tabla de 2 palabras por nota, en lugar de segundos de audio a
44,1 kHz en un VSND. El mismo archivo funciona en v32lua, v32cc, v32c++ y v32as, y suena igual en
cada uno (el formato: V32SYNTH.md con v32lua, `docs/SYNTH.md` con v32cc; `v32tone` previsualiza un
archivo e importa MIDI).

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

- `'$TONE: 'file.tone'` lee el archivo cuando se traduce el programa (un error nombra el archivo
  `.tone` y su línea). Su ruta es relativa a la carpeta del programa, como las rutas de `SOUNDFILE`,
  también dentro de un `'$INCLUDE`. Un programa puede nombrar varios archivos; sus nombres deben ser
  distintos. V32BASIC escribe un WAV corto en bucle por cada forma de onda que usa el archivo,
  `v32synth_<wave>.wav`, junto al `.tone`: son sonidos del cartucho como cualquier `SOUNDFILE`,
  enumerados por `--rom-xml` y convertidos por `Make.sh`.
- `TONE("name")` es una canción, un efecto de sonido o un instrumento de un archivo `'$TONE`, como un
  número pequeño fijado en la traducción (cabe en cualquier variable numérica). El nombre se busca tal
  como lo escribe el archivo y, si no, sin distinguir mayúsculas de minúsculas.
- `SYNTHPLAY cue` inicia una canción en las 8 voces de música (la canción que sonaba se detiene);
  `SYNTHSFX cue` reproduce una canción o un efecto en las 4 voces de efectos, por turnos, de modo que
  los efectos se solapan. `SYNTHSTOP cue` detiene las voces que reproducen ese cue, `SYNTHSTOP` solo,
  la música.
- `SYNTHNOTE voice, instrument, note[, frames][, volume]` toca una nota: voz de 1 a 12 (de 9 a 12
  son las voces de efectos), un instrumento obtenido con `TONE`, la nota como número MIDI (60 es el
  do central, 0 libera la voz), mantenida `frames` fotogramas (0, el valor por defecto: hasta que se
  libera), volumen de 0 a 15 (por defecto 15).
- `SYNTHVOLUME level`: el volumen maestro del sintetizador, de 0 a 15 (15 al empezar). `SYNTHVOLUME level,
  1` fija el volumen de las voces de música (de 1 a 8) y `SYNTHVOLUME level, 2` el de las voces de
  efectos (de 9 a 12), también de 0 a 15 y 15 al empezar. El volumen de una voz es el nivel de su
  envolvente x el volumen del instrumento x el volumen de la nota x el volumen maestro x el volumen
  de su grupo, y un cambio se oye en el siguiente fotograma, también en las notas que ya suenan. El
  nivel 0 es silencio, no parada: `SYNTHPLAYING` sigue siendo verdadero. Iniciar o detener una
  canción, un efecto o una nota deja los volúmenes como están. El grupo puede ser una expresión; un
  grupo distinto de 1 o 2 es `Illegal function call` en tiempo de ejecución, y un error al traducir
  el programa si es un número.
- `SYNTHVOICEVOLUME voice, level`: el volumen de una voz, de 1 a 12, entre 0 y 15.
- `SYNTHPLAYING(cue)` es -1 mientras una voz reproduce ese cue, si no, 0; `SYNTHPLAYING` solo es -1
  mientras suena cualquier música.
- El sintetizador avanza un fotograma cada vez que el programa espera a un fotograma: `VSYNC`,
  `SLEEP`, `INPUT`, `INKEY$` sin nada pulsado, `END`, una cola de dibujo llena. Un bucle que dura
  muchos fotogramas sin ninguno de estos deja la música parada, así que dale a cada bucle de juego
  su `VSYNC`.
- El sintetizador usa los canales 4 a 15 de la SPU. Con un archivo `'$TONE`, `PLAYSOUND` sin canal
  elige entre los canales 0 a 3, y `STOPSOUND`, `PAUSESOUND` y `RESUMESOUND` sin canal actúan solo
  sobre esos cuatro.
- Un identificador del tipo equivocado (`SYNTHPLAY` de un instrumento, `SYNTHNOTE` con una canción),
  un número que no dio `TONE`, o una voz, nota, volumen o grupo fuera de rango es
  `Illegal function call`.
- El reproductor es `<v32synth.h>` de v32cc: unos 1.300 ciclos por fotograma (de 250.000) para una
  canción de 7 voces con efectos, 330 cuando no suena nada.

## Scripts de compilación

Con `--rom-xml`, V32BASIC escribe `Make.sh` (y `Make.bat` para Windows) junto al programa, como
hace v32cc para C. Cada uno reconstruye el cartucho entero a partir del `.bas`: traduce y compila,
optimiza cuando v32opt está disponible (`NO_OPT=1` lo omite; `V32OPT` y `V32OPT_FLAGS` lo eligen),
ensambla, convierte cada archivo de `TEXTURE` y `SOUNDFILE` (png2vircon, wav2vircon, o MEDIAtoVIRCON
para otros formatos) y empaqueta. Los archivos intermedios van a `obj/` y los cartuchos a `bin/`. Un
script que no escribió V32BASIC nunca se sustituye. `--no-build-scripts` no escribe ninguno.

```sh
V32BASIC game.bas -o obj/game.vbin --rom-xml=obj/game.xml && ./Make.sh      # bin/game.v32
```

## Teclas

El teclado es un v32kbd en cualquier puerto de mando salvo el primero: el programa lo encuentra cuando se pulsa una tecla, también después de
moverlo a otro puerto (`--kbd-port=N` fija el puerto). `INKEY$` da un carácter, o dos para las
teclas especiales, como hace QBasic: `CHR$(0) + "H"` (arriba), `"P"` (abajo), `"K"` (izquierda),
`"M"` (derecha), `"S"` (Supr), `CHR$(0) + CHR$(59)` a `CHR$(68)` para F1 a F10; Enter es `CHR$(13)`,
Esc `CHR$(27)`, Retroceso `CHR$(8)`. Las flechas mantenidas se repiten. El mando 0 también escribe:
la cruceta da las teclas de flecha, A y START dan Enter, B da Esc y X da un espacio, así que los
programas escritos para las teclas de flecha se pueden jugar con un mando. Un programa que lee el
mando 0 por su cuenta (`PAD`, `PADPRESSED`) y que además acepta un teclado v32kbd puede poner
`'$PADKEYS: 'OFF'` al principio: entonces el mando 0 no escribe nada en `INKEY$`, `INPUT` ni
`LINE INPUT` (el teclado sí, y `PAD` sigue leyendo el mando).

El teclado informa de un evento de tecla por fotograma, y V32BASIC lo lee en cada espera de un
fotograma (`VSYNC`, `INPUT`, `INKEY$` sin nada en espera, una cola de dibujo llena), así que las
teclas pulsadas mientras el programa está ocupado en otra cosa se guardan, hasta 64, y `INKEY$` e
`INPUT` las reciben después, como hace el tecleo anticipado de QBasic. (`SLEEP` es la excepción:
termina con una tecla y descarta lo que se escribió antes.) Las pulsaciones del mando solo se
convierten en teclas cuando el programa pide una tecla.

`INPUT` y `LINE INPUT` leen una línea del teclado (Retroceso edita, Esc borra). Sin un teclado
conectado, abren el teclado en pantalla de la biblioteca de C (cruceta y A para escribir, START
para Enter).

`'$ARROWKEYS: 'V32DOS'` entrega las flechas como el BASIC de V32DOS, un carácter cada una:
`CHR$(30)` arriba, `CHR$(31)` abajo, `CHR$(29)` izquierda, `CHR$(28)` derecha; las demás teclas
especiales no dan nada entonces. El valor por defecto es `'QBASIC'`.

En v32sim, `--v32kbd=1 --kbd-sync --kbd-input=FILE` escribe los caracteres de FILE (salto de línea =
Enter); `samples/guess.keys` es un ejemplo.

## Cadenas y memoria

No hay recolector de basura. Cada variable de cadena (y cada elemento de array) es dueña de un búfer
obtenido con `malloc` de la biblioteca de C, que se reutiliza cuando un valor nuevo cabe. Las
expresiones de cadena construyen sus partes en una zona temporal de `--tmp-words` palabras, que se
vacía al principio de cada sentencia que la usa, así que los bucles no pierden memoria. Una sentencia
cuyos temporales no caben se detiene con "Out of string space"; aumenta `--tmp-words`. Una `FUNCTION`
de cadena devuelve su valor en la parte de la zona temporal de quien la llama.

## Memoria y ensamblador

La consola direcciona la memoria en palabras de 32 bits, así que estas funciones trabajan con
palabras, no con los bytes de QBasic:

| | |
|---|---|
| `PEEK(address)` | la palabra en `address` |
| `POKE address, value` | escribe una palabra |
| `VARPTR(v)` | la dirección de una variable, de un elemento de array (`a(3)`) o de un campo (`p.x`) |
| `SADD(s$)` | la dirección de los caracteres de una cadena, uno por palabra; cambia cuando a la cadena se le da un valor más largo |

El mapa de memoria: RAM de 0 a `&H3FFFFF`, la BIOS desde `&H10000000`, la ROM de programa del
cartucho desde `&H20000000`, la tarjeta de memoria desde `&H30000000`. No hay `DEF SEG`. Un `POKE`
en memoria que usan el montón (heap) o la pila de v32cc rompe el programa; `VARPTR` y `SADD` dan
direcciones que se pueden usar con seguridad.

`ASM` escribe un bloque `asm { }` de v32cc: cada cadena entre comillas es una instrucción para v32as.
Dentro de una instrucción, `{name}` es una variable numérica (INTEGER, LONG o SINGLE, con su sufijo:
`{n%}`), y `{&name}` es la dirección de una variable o la etiqueta de un `SUB` o `FUNCTION`. Dentro
de una `FUNCTION`, `{FunctionName}` es su resultado. Las cadenas, los arrays, los registros, las
constantes y los parámetros por referencia no se pueden nombrar (cópialos antes a una variable
local; los parámetros `BYVAL` sí se pueden). Los registros se pueden usar libremente dentro de una
sentencia `ASM`, pero no conservan sus valores de un `ASM` al siguiente.

```basic
n% = 37
ASM "mov R0, {n%}", "iadd R0, 5", "mov {m%}, R0"       ' m% = 42
ASM "in R0, GPU_RemainingPixels", "mov {room&}, R0"    ' read an I/O port
```

A los puertos de E/S se llega de esta forma (`in`/`out` reciben el nombre del puerto), ya que el
número de puerto de la consola forma parte de la instrucción; no se ofrecen `INP` ni `OUT` de QBasic.

## Errores en tiempo de ejecución

Subscript out of range, Division by zero, Illegal function call, Out of DATA, Syntax error (un
`READ` de una palabra en un número), RETURN without
GOSUB, Out of string space, Out of memory, Out of stack space y los errores de la tarjeta de memoria
(consulta "Sonido y partidas guardadas") imprimen el mensaje de QBasic y terminan el programa. No hay `ON ERROR`. La línea de BASIC no se imprime; con `-g`, el depurador de v32sim
y v32prof hacen corresponder las direcciones con `prog.bas:LINE`: todos los errores pasan por
`bas_error` del entorno de ejecución, así que `break bas_error` y `bt` en v32sim dan la línea de BASIC.

Los subíndices se comprueban con una comparación sin signo por dimensión (`bas_ix1`, `bas_ix2`,
`bas_ixn`); un array borrado con `ERASE` no tiene elementos, así que cualquier uso de él está fuera
de rango. En un juego que indexa arrays de registros en cada línea, las comprobaciones pueden ser un
tercio del trabajo de la CPU: `--no-bounds-check` las quita una vez que se sabe que el programa es
correcto.

## Diferencias con QBasic 1.1

- INTEGER es de 32 bits y DOUBLE es un flotante de 32 bits, así que `HEX$(-1)` es `FFFFFFFF` y
  `32767 + 1` no desborda. No hay error de desbordamiento.
- Los números se imprimen con 7 cifras significativas según las reglas de `%g` de C, así que el paso
  a la forma exponencial (`1E+10`, `1.234568E+07`) ocurre donde lo hace C, lo que difiere de QBasic
  para números muy pequeños (`.000123` se imprime tal cual).
- `RND` usa el generador de 24 bits y la semilla por defecto de QBasic, pero `RANDOMIZE n` lo
  inicializa de otra forma, así que las secuencias tras `RANDOMIZE` difieren de las de QBasic.
- `TIMER` cuenta a partir del reloj de la consola en el arranque más los fotogramas transcurridos
  desde entonces.
- Un solo color de fondo para toda la pantalla; 24 filas de texto.
- `VIEW PRINT` está admitido, con dos diferencias: `LOCATE` puede salir de la ventana, y el texto en
  las filas por debajo de ella no se desplaza. `CLS` con una ventana borra la ventana; `CLS 2` hace
  lo mismo.
- Los argumentos para un parámetro de cadena de un procedimiento que son expresiones son copias; si
  el procedimiento asigna a una de esas copias, el nuevo búfer no se libera hasta que termina el
  programa.
- `INKEY$` espera al siguiente fotograma cuando no hay ninguna tecla en espera (consulta "La pantalla").
- No admitidos: los archivos de acceso aleatorio y binarios (`FIELD`, `GET #`, `PUT #`, `LOF`,
  `SEEK`), `ON ERROR`/`RESUME`/`ERR`, la captura de eventos (`ON TIMER(n) GOSUB` y similares), `STATIC`, las cadenas de longitud fija (`STRING * n` se
  acepta como cadena de longitud variable con un aviso), los campos de cadena en `TYPE`,
  `DEF SEG`, `INP`/`OUT` (usa `ASM`), `VIEW` (el viewport gráfico; `VIEW PRINT` está admitido),
  `WINDOW`, `DRAW`, `COMMON`/`CHAIN`/`SHELL`, `TIME$`/`DATE$`, `ENVIRON$`, `COMMAND$`.
