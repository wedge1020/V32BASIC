' SHAPES.BAS - SCREEN 13 graphics, COLOR, LOCATE and INKEY$ with the gamepad
SCREEN 13
CLS
FOR i = 0 TO 15
    LINE (i * 20, 0)-(i * 20 + 18, 18), i, BF
NEXT
LINE (10, 30)-(150, 120), 14, B
LINE (10, 30)-(150, 120), 12
CIRCLE (240, 80), 40, 11
FOR a = 0 TO 6.28 STEP .1
    PSET (240 + 20 * COS(a), 80 + 20 * SIN(a)), 10
NEXT
COLOR 15
LOCATE 20, 2: PRINT "Move the dot with the d-pad or arrows, Esc or B quits"
x = 160: y = 160
DO
    k$ = INKEY$
    IF LEN(k$) = 2 THEN
        PSET (x, y), 0
        SELECT CASE ASC(RIGHT$(k$, 1))
            CASE 72: y = y - 2
            CASE 80: y = y + 2
            CASE 75: x = x - 2
            CASE 77: x = x + 2
        END SELECT
        PSET (x, y), 15
        LOCATE 22, 2: PRINT Where$(x, y)
    END IF
LOOP UNTIL k$ = CHR$(27)
END

FUNCTION Where$ (x, y)
    Where$ = "x=" + LTRIM$(STR$(x)) + " y=" + LTRIM$(STR$(y)) + "   "
END FUNCTION
