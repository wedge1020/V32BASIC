' panel.bi - V32LOGO: the text under the drawing, the line being typed, and the gamepad's menu

' ---- the three screens: 0 drawing and text, 1 text, 2 drawing ----------------------------------------

SUB SetScreen (m)
    IF m = scrn THEN EXIT SUB
    scrn = m
    VIEW PRINT
    CLS
    cb = 284: IF m = 2 THEN cb = 359
    palon = 0
    CALL Repaint(0)
    CALL RestoreText
    ilast$ = CHR$(1)
END SUB

' the text window again, from the log of its last lines
SUB RestoreText
    DIM i, n
    IF scrn = 2 THEN EXIT SUB
    n = 3
    IF scrn = 1 THEN VIEW PRINT 1 TO 23: n = 22 ELSE VIEW PRINT 20 TO 23
    CLS 2
    IF n > nlog THEN n = nlog
    FOR i = nlog - n + 1 TO nlog
        COLOR lgc(i)
        PRINT lg$(i)
    NEXT
    COLOR 15
    PRINT lg$(0);
    orow = CSRLIN: ocol = LEN(lg$(0)) + 1
END SUB

' the line being written (lg$(0)) is finished, in colour c
SUB LogLine (c)
    DIM i
    IF nlog = 23 THEN
        FOR i = 1 TO 22: SWAP lg$(i), lg$(i + 1): lgc(i) = lgc(i + 1): NEXT
    ELSE
        nlog = nlog + 1
    END IF
    lg$(nlog) = lg$(0): lgc(nlog) = c
    lg$(0) = ""
END SUB

' writes text and stays on the line; long texts go on in the next line
SUB Emit (a$)
    DIM r$, room
    r$ = a$
    IF palon THEN palon = 0: CALL RestoreText
    DO
        room = 80 - LEN(lg$(0))
        IF LEN(r$) < room THEN EXIT DO
        CALL PutText(LEFT$(r$, room), 15)
        CALL NewLine(15)
        r$ = MID$(r$, room + 1)
    LOOP
    CALL PutText(r$, 15)
END SUB

SUB EmitLine
    CALL NewLine(15)
END SUB

SUB PutText (a$, c)
    IF a$ = "" THEN EXIT SUB
    lg$(0) = lg$(0) + a$
    IF scrn < 2 THEN
        LOCATE orow, ocol: COLOR c
        PRINT a$;
        ocol = ocol + LEN(a$)
    ELSE
        ocol = LEN(lg$(0)) + 1
    END IF
END SUB

SUB NewLine (c)
    CALL LogLine(c)
    IF scrn < 2 THEN
        LOCATE orow, 1: COLOR c
        PRINT lg$(nlog)                                 ' again, for its end of line: it may be full
        orow = CSRLIN
    END IF
    ocol = 1
END SUB

' a message on a line of its own
SUB Say (a$, c)
    IF palon THEN palon = 0: CALL RestoreText
    IF lg$(0) <> "" THEN CALL NewLine(15)
    CALL PutText(LEFT$(a$, 80), c)
    CALL NewLine(c)
END SUB

' ---- the line being typed -----------------------------------------------------------------------------------

' row: screen row; p$ what stands before the line
SUB DrawLine (row, p$, c)
    DIM off, room, n, k$, rest$
    room = 79 - LEN(p$)
    off = 0: IF ic > room - 1 THEN off = ic - room + 1
    LOCATE row, 1: COLOR 14: PRINT p$;
    COLOR c: PRINT MID$(il$, off + 1, ic - off);
    k$ = " ": IF ic < LEN(il$) THEN k$ = MID$(il$, ic + 1, 1)
    IF iblink THEN COLOR 10: k$ = CHR$(20)
    PRINT k$;
    COLOR c
    n = room - (ic - off) - 1
    IF n > 0 THEN
        rest$ = LEFT$(MID$(il$, ic + 2) + SPACE$(n), n)
        PRINT rest$;
    END IF
    ilast$ = il$
END SUB

SUB InsertText (a$)
    DIM p
    IF editing <> 0 AND LEN(il$) + LEN(a$) > 78 THEN SYNTHSFX sndoops: EXIT SUB
    IF LEN(il$) + LEN(a$) > 250 THEN EXIT SUB
    il$ = LEFT$(il$, ic) + a$ + MID$(il$, ic + 1)
    p = INSTR(a$, "  ")                                 ' "IF  [": the cursor waits in the gap
    IF p THEN ic = ic + p ELSE ic = ic + LEN(a$)
END SUB

SUB DeleteBack (words)
    DIM j
    IF ic = 0 THEN EXIT SUB
    j = ic - 1
    IF words THEN
        DO WHILE j > 0
            IF ASC(il$, j) = 32 OR ASC(il$, j) = 91 THEN EXIT DO
            j = j - 1
        LOOP
    END IF
    il$ = LEFT$(il$, j) + MID$(il$, ic + 1)
    ic = j
END SUB

' adds d to the number before the cursor
SUB AdjustNumber (d)
    DIM j, e, s$
    j = ic
    DO WHILE j > 0
        IF ASC(il$, j) <> 32 THEN EXIT DO
        j = j - 1
    LOOP
    e = j
    DO WHILE j > 0
        IF INSTR("0123456789.-", MID$(il$, j, 1)) = 0 THEN EXIT DO
        j = j - 1
    LOOP
    IF e = j THEN EXIT SUB
    IF NOT IsNum(MID$(il$, j + 1, e - j), 1) THEN EXIT SUB
    s$ = Num$(VAL(MID$(il$, j + 1, e - j)) + d)
    ic = ic + LEN(s$) - (e - j)
    il$ = LEFT$(il$, j) + s$ + MID$(il$, e + 1)
END SUB

' ---- the gamepad -----------------------------------------------------------------------------------------------

SUB PadStart                                            ' a button held from before is not a press
    DIM b
    FOR b = 0 TO 10
        phold(b) = PAD(b)
        pe(b) = 0
    NEXT
END SUB

' pe(b): pressed now, or held long enough to repeat; returns whether anything is
FUNCTION PadPoll
    DIM b, any
    FOR b = 0 TO 10
        pe(b) = 0
        IF PAD(b) = 0 THEN
            phold(b) = 0
        ELSEIF phold(b) >= 0 THEN
            phold(b) = phold(b) + 1
            IF phold(b) = 1 THEN pe(b) = -1
            IF (b < 4 OR b = 5) AND phold(b) > 18 AND (phold(b) AND 3) = 0 THEN pe(b) = -1
            IF pe(b) THEN any = -1
        END IF
    NEXT
    PadPoll = any
END FUNCTION

' ---- the menu: tabs 1 to 8 are the primitives, 9 the procedures, 10 and 11 the keyboard ----------------------------

MenuTabs:
DATA "Move","Pen","Turtle","Control","Numbers","Words","Page","Sound","Mine","123","ABC"
EditItems:
DATA "DONE","NEW LINE","CUT LINE","PASTE"

FUNCTION TabName$ (t)
    DIM i, a$
    RESTORE MenuTabs
    FOR i = 1 TO t: READ a$: NEXT
    TabName$ = a$
END FUNCTION

FUNCTION Symbols$
    Symbols$ = "0123456789.-+*/=<>[]():" + CHR$(34) + " "
END FUNCTION

' the first primitive of tab t: they stand in the table in the tabs' order
FUNCTION FirstOf (t)
    DIM i
    i = 1
    DO WHILE i <= NPRIM
        IF pc(i) = t THEN EXIT DO
        i = i + 1
    LOOP
    FirstOf = i
END FUNCTION

FUNCTION MenuCount (t)
    DIM i, n
    SELECT CASE t
    CASE 9: MenuCount = nu
    CASE 10: MenuCount = LEN(Symbols$)
    CASE 11: MenuCount = 28
    CASE ELSE
        IF t = 7 AND editing THEN MenuCount = 4: EXIT FUNCTION
        i = FirstOf(t)
        DO WHILE i + n <= NPRIM
            IF pc(i + n) <> t THEN EXIT DO
            n = n + 1
        LOOP
        MenuCount = n
    END SELECT
END FUNCTION

' item k (from 0) of tab t: what the menu shows, or what it types
FUNCTION MenuText$ (t, k, types)
    DIM i, a$
    SELECT CASE t
    CASE 9
        a$ = w$(uw(k + 1))
        IF types THEN a$ = a$ + " "
    CASE 10
        a$ = MID$(Symbols$, k + 1, 1)
        IF a$ = " " AND NOT types THEN a$ = "space"
    CASE 11
        IF k < 26 THEN
            a$ = CHR$(65 + k)
        ELSEIF k = 26 THEN
            a$ = "?"
        ELSE
            a$ = " ": IF NOT types THEN a$ = "space"
        END IF
    CASE ELSE
        IF t = 7 AND editing THEN
            RESTORE EditItems
            FOR i = 0 TO k: READ a$: NEXT
        ELSE
            i = FirstOf(t) + k
            IF types THEN a$ = pt$(i) ELSE a$ = pn$(i)
        END IF
    END SELECT
    MenuText$ = a$
END FUNCTION

FUNCTION MenuColumns (t)
    IF t >= 10 THEN MenuColumns = 10 ELSE MenuColumns = 6
END FUNCTION

SUB DrawMenu
    DIM t, n, cols, wide, top, r, c, k, a$
    IF ptab = 0 THEN ptab = 1
    LOCATE 20, 1
    FOR t = 1 TO 11
        a$ = TabName$(t)
        IF t = ptab THEN COLOR 14: PRINT "["; a$; "]"; ELSE COLOR 8: PRINT " "; a$; " ";
    NEXT
    PRINT SPACE$(80 - POS(0));
    n = MenuCount(ptab): cols = MenuColumns(ptab): wide = 78 \ cols
    IF pit(ptab - 1) >= n THEN pit(ptab - 1) = 0
    top = pit(ptab - 1) \ cols - 2: IF top < 0 THEN top = 0
    FOR r = 0 TO 2
        LOCATE 21 + r, 1
        FOR c = 0 TO cols - 1
            k = (top + r) * cols + c
            a$ = "": IF k < n THEN a$ = MenuText$(ptab, k, 0)
            IF k = pit(ptab - 1) AND n > 0 THEN COLOR 14: a$ = ">" + a$ ELSE COLOR 11: a$ = " " + a$
            PRINT LEFT$(a$ + SPACE$(wide), wide);
        NEXT
        PRINT SPACE$(80 - POS(0));
    NEXT
    IF n = 0 THEN LOCATE 21, 2: COLOR 8: PRINT "FLIP the page and write one:  TO SQUARE ... END";
END SUB

' the buttons, while the menu is open. Returns 1 when START was pressed, 2 for an item of the
' flip side's own menu (its number in pit), else 0
FUNCTION MenuPad
    DIM n, cols, k, o
    IF PAD(6) THEN                                      ' X and the d-pad: the number before the cursor
        IF pe(0) THEN CALL AdjustNumber(-1)
        IF pe(1) THEN CALL AdjustNumber(1)
        IF pe(2) THEN CALL AdjustNumber(10)
        IF pe(3) THEN CALL AdjustNumber(-10)
        EXIT FUNCTION
    END IF
    n = MenuCount(ptab): cols = MenuColumns(ptab): k = pit(ptab - 1): o = k + ptab * 1000
    IF pe(0) AND k > 0 THEN k = k - 1
    IF pe(1) AND k < n - 1 THEN k = k + 1
    IF pe(2) AND k >= cols THEN k = k - cols
    IF pe(3) THEN
        IF k + cols < n THEN k = k + cols ELSE IF k \ cols < (n - 1) \ cols THEN k = n - 1
    END IF
    pit(ptab - 1) = k
    IF pe(8) THEN ptab = ptab - 1: IF ptab = 0 THEN ptab = 11
    IF pe(9) THEN ptab = ptab + 1: IF ptab = 12 THEN ptab = 1
    IF pit(ptab - 1) + ptab * 1000 <> o THEN SYNTHSFX sndmove: paldirty = -1
    IF pe(4) AND n > 0 THEN
        SYNTHSFX sndpick
        IF ptab = 7 AND editing THEN MenuPad = 2: EXIT FUNCTION
        CALL InsertText(MenuText$(ptab, pit(ptab - 1), -1))
    END IF
    IF pe(5) THEN CALL DeleteBack(ptab < 10)
    IF pe(10) THEN MenuPad = 1
END FUNCTION

' ---- a line of input ---------------------------------------------------------------------------------------------------

' waits for a line from the keyboard or the menu. F2 sets reqflip and returns ""
FUNCTION GetLine$ (p$)
    DIM k$, c, f, ready, b, n, keep$
    il$ = "": ic = 0: hpos = nh + 1: reqflip = 0: iblink = -1
    ilast$ = CHR$(1)
    CALL PadStart
    f = FRAMES
    DO
        IF scrn < 2 THEN
            b = ((FRAMES \ 24) AND 1) = 0
            IF b <> iblink OR il$ <> ilast$ OR ic <> c THEN iblink = b: CALL DrawLine(24, p$, 15): c = ic
            IF palon <> 0 AND paldirty <> 0 THEN paldirty = 0: CALL DrawMenu
        END IF
        CALL ShowTurtles
        IF ah$ <> "" THEN                               ' typed while a program ran
            k$ = LEFT$(ah$, 1): ah$ = MID$(ah$, 2)
        ELSE
            k$ = INKEY$
        END IF
        IF k$ <> "" THEN
            IF scrn = 2 THEN CALL SetScreen(0)
            IF palon THEN palon = 0: CALL RestoreText
            iblink = 0
            IF LEN(k$) = 2 THEN
                SELECT CASE ASC(k$, 2)
                CASE 72: CALL Recall(-1)
                CASE 80: CALL Recall(1)
                CASE 75: IF ic > 0 THEN ic = ic - 1
                CASE 77: IF ic < LEN(il$) THEN ic = ic + 1
                CASE 83: IF ic < LEN(il$) THEN ic = ic + 1: CALL DeleteBack(0)
                CASE 59: il$ = "HELP": ready = -1
                CASE 60: reqflip = -1: il$ = "": EXIT DO
                CASE 61: CALL SetScreen((scrn + 1) MOD 3)
                END SELECT
            ELSE
                SELECT CASE ASC(k$)
                CASE 13: ready = -1
                CASE 8: CALL DeleteBack(0)
                CASE 27
                    IF il$ = "" AND (defmode <> 0 OR runs > 0) THEN reqflip = -1: EXIT DO
                    il$ = "": ic = 0
                CASE 32 TO 126: CALL InsertText(k$)
                END SELECT
            END IF
        END IF
        IF FRAMES <> f THEN
            f = FRAMES
            IF PadPoll THEN
                IF scrn = 2 THEN CALL SetScreen(0)
                IF palon = 0 THEN
                    IF scrn = 1 THEN CALL SetScreen(0)
                    palon = -1: paldirty = -1
                    COLOR 15: VIEW PRINT 20 TO 23: CLS 2: VIEW PRINT
                ELSEIF PAD(7) THEN                      ' Y and the d-pad: the cursor, and older lines
                    IF pe(0) AND ic > 0 THEN ic = ic - 1
                    IF pe(1) AND ic < LEN(il$) THEN ic = ic + 1
                    IF pe(2) THEN CALL Recall(-1)
                    IF pe(3) THEN CALL Recall(1)
                ELSEIF MenuPad = 1 THEN
                    CALL CloseBrackets
                    ready = -1
                END IF
            END IF
        END IF
    LOOP UNTIL ready
    keep$ = il$
    IF palon THEN palon = 0: CALL RestoreText
    IF NOT reqflip THEN
        CALL Say(p$ + keep$, 3)
        IF LTRIM$(keep$) <> "" THEN
            IF nh = 20 THEN
                FOR n = 1 TO 19: SWAP hist$(n), hist$(n + 1): NEXT
            ELSE
                nh = nh + 1
            END IF
            hist$(nh) = keep$
        END IF
    END IF
    il$ = "": ic = 0: iblink = 0
    IF scrn < 2 THEN CALL DrawLine(24, "  ", 15)
    GetLine$ = keep$
END FUNCTION

SUB Recall (d)
    IF hpos + d < 1 OR hpos + d > nh + 1 THEN EXIT SUB
    hpos = hpos + d
    IF hpos > nh THEN il$ = "" ELSE il$ = hist$(hpos)
    ic = LEN(il$)
END SUB

' START closes the [ and ( that are still open
SUB CloseBrackets
    DIM i, n, a$
    FOR i = 1 TO LEN(il$)
        SELECT CASE ASC(il$, i)
        CASE 91: a$ = "]" + a$
        CASE 40: a$ = ")" + a$
        CASE 93, 41: a$ = MID$(a$, 2)
        END SELECT
    NEXT
    il$ = RTRIM$(il$) + a$
END SUB
