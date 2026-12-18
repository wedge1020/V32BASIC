' view.bas -- VIEW PRINT and CLS 2, one scenario a run: the gamepad button held at the start
' picks it (none 0, DOWN 1, A 2, B 3, X 4, Y 5, L 6). Rows 2 to 24 start as "row2" ... "row24";
' row 1 shows what CSRLIN said along the way.
DECLARE SUB Fill ()
DECLARE SUB Mark (what$)
DIM SHARED log$
VSYNC
n = 0
FOR b = 3 TO 8
    IF PAD(b) THEN n = b - 2
NEXT
CLS
Fill
SELECT CASE n
CASE 0
    ' rows 5 to 8 scroll: six lines go through them, leaving a4 to a6, and the cursor starts on row 5
    VIEW PRINT 5 TO 8
    Mark "start"
    FOR i = 1 TO 6
        PRINT "a"; i
    NEXT
    Mark "end"
    PRINT "z";
CASE 1
    ' LOCATE reaches any row; below the window a newline moves down and never scrolls
    VIEW PRINT 5 TO 8
    LOCATE 20, 1: PRINT "out20"
    PRINT "out21"
    Mark "row22"
    LOCATE 24, 1: PRINT "last24"
    PRINT "x24"
    PRINT "y24";
    Mark "row24"
    LOCATE 3, 1: PRINT "up3"        ' above the window: down to 4, 5, then the window's rows
    PRINT "up4"
    PRINT "w5"
    Mark "row6"
CASE 2
    ' CLS 2 and CLS with a window clear its rows only; the cursor goes to the window's first row
    VIEW PRINT 5 TO 8
    CLS 2
    Mark "cls2"
    LOCATE 9, 1: PRINT "nine"
    VIEW PRINT 10 TO 12
    PRINT "in10"
    PRINT "in11"
    PRINT "in12"
    PRINT "in12b"
    LOCATE 14, 1: PRINT "left14";
    CLS
    Mark "cls"
CASE 3
    ' 25 as the bottom is row 24; VIEW PRINT alone is the whole screen again
    VIEW PRINT 14 TO 25
    LOCATE 24, 1
    PRINT "w24"
    PRINT "w24b";
    VIEW PRINT
    Mark "reset"
    LOCATE 24, 1
    PRINT "t1"
    PRINT "t2";
CASE 4
    ' CLS 0 and CLS 1 clear the whole screen, the cursor on the window's first row
    VIEW PRINT 3 TO 4
    CLS 0
    Mark "cls0"
    PRINT "p0";
    LOCATE 10, 1: PRINT "ten";
    CLS 1
    PRINT "p1";
    Mark "cls1"
CASE 5
    ' no window: CLS 2 clears all
    CLS 2
    LOCATE 3, 1: PRINT "none";
    Mark "cls2"
CASE 6
    ' a window of one row: each PRINT clears it as it moves on
    VIEW PRINT 12 TO 12
    PRINT "s1"
    PRINT "s2"
    PRINT "s3";
    Mark "one"
END SELECT
LOCATE 1, 1: PRINT log$;
END

SUB Fill
    FOR r = 2 TO 24
        LOCATE r, 1: PRINT "row" + LTRIM$(STR$(r));
    NEXT
END SUB

SUB Mark (what$)
    log$ = log$ + what$ + "=" + LTRIM$(STR$(CSRLIN)) + "," + LTRIM$(STR$(POS(0))) + " "
END SUB
