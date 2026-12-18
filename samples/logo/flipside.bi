' flipside.bi - V32LOGO: the other side of the page, where the procedures are written

' ---- from text to procedures --------------------------------------------------------------------------

' the procedures of the flip side's text; what is wrong is said under the drawing
SUB DefineAll
    DIM i, p, a$, f$, u, sh, outside, v$, scp, snb
    sh = halt: scp = curp: snb = nb: curp = 0: halt = 0
    FOR i = 1 TO nu: pr(uw(i)) = 0: NEXT
    nu = 0: p = 0
    FOR i = 1 TO nsrc
        a$ = LTRIM$(src$(i)): f$ = UCASE$(NextWord$(a$))
        IF f$ = "TO" THEN
            IF p THEN CALL EndProc(p, i): p = 0: CALL SayDef(i, "there is no END before this TO")
            a$ = LTRIM$(MID$(a$, 3)): v$ = NextWord$(a$)
            u = wu(Intern(UCASE$(v$)))
            IF v$ = "" THEN
                CALL SayDef(i, "TO needs a name")
            ELSEIF pm(u) THEN
                CALL SayDef(i, w$(u) + " is one of Logo's own words: use another name")
            ELSEIF pr(u) THEN
                CALL SayDef(i, "there are two procedures named " + w$(u))
            ELSEIF nu = MAXP THEN
                CALL SayDef(i, "there are too many procedures")
            ELSE
                nu = nu + 1: p = nu
                uw(p) = u: un(p) = 0: ub(p) = nt + 1: nb = 0
                pr(u) = p
                a$ = LTRIM$(MID$(a$, LEN(v$) + 1))
                DO WHILE a$ <> ""
                    v$ = NextWord$(a$)
                    IF LEFT$(v$, 1) = ";" THEN EXIT DO
                    IF LEFT$(v$, 1) <> ":" OR LEN(v$) < 2 OR un(p) = MAXI THEN
                        CALL SayDef(i, "an input is written :NAME, and there are 8 at most")
                        EXIT DO
                    END IF
                    un(p) = un(p) + 1: ui(p, un(p)) = wu(Intern(MID$(v$, 2)))
                    a$ = LTRIM$(MID$(a$, LEN(v$) + 1))
                LOOP
            END IF
        ELSEIF f$ = "END" THEN
            IF p THEN CALL EndProc(p, i)
            p = 0
        ELSEIF p THEN
            CALL Tokenize(a$)
            IF halt THEN CALL SayDef(i, errm$): halt = 0
        ELSEIF a$ <> "" AND LEFT$(a$, 1) <> ";" AND outside = 0 THEN
            outside = i
        END IF
    NEXT
    IF p THEN CALL EndProc(p, nsrc): CALL SayDef(nsrc, w$(uw(p)) + " has no END")
    IF outside THEN CALL SayDef(outside, "this is not between a TO and its END")
    halt = sh: curp = scp: nb = snb
END SUB

SUB EndProc (p, i)
    IF nb > 0 THEN
        CALL SayDef(i, "a [ of " + w$(uw(p)) + " has no ]")
        DO WHILE nb > 0                                 ' close them, so that running it is safe
            CALL Tok(TRB, 0, 0, 0)
            ti(bs(nb)) = nt - bs(nb): nb = nb - 1
        LOOP
    END IF
    CALL Tok(TEND, 0, 0, 0)
END SUB

SUB SayDef (i, m$)
    CALL Say("Line " + Num$(i) + " of the flip side: " + m$, 12)
END SUB

SUB AddLine (a$)
    IF nsrc >= MAXL THEN CALL Oops("The flip side is full"): EXIT SUB
    nsrc = nsrc + 1: src$(nsrc) = a$
END SUB

' the line of TO NAME, or 0
FUNCTION FindDef (n$)
    DIM i, a$
    FOR i = 1 TO nsrc
        a$ = LTRIM$(UCASE$(src$(i)))
        IF LEFT$(a$, 3) = "TO " THEN
            IF NextWord$(LTRIM$(MID$(a$, 4))) = n$ THEN FindDef = i: EXIT FUNCTION
        END IF
    NEXT
END FUNCTION

' takes a procedure out of the text
SUB RemoveDef (n$)
    DIM i, j, n
    i = FindDef(n$): IF i = 0 THEN EXIT SUB
    j = i
    DO WHILE j < nsrc
        IF UCASE$(NextWord$(LTRIM$(src$(j)))) = "END" THEN EXIT DO
        j = j + 1
    LOOP
    IF j < nsrc THEN IF LTRIM$(src$(j + 1)) = "" THEN j = j + 1
    n = j - i + 1
    FOR j = i TO nsrc - n: SWAP src$(j), src$(j + n): NEXT
    FOR j = nsrc - n + 1 TO nsrc: src$(j) = "": NEXT
    nsrc = nsrc - n
END SUB

' TO at the prompt: the lines up to END go to the flip side
SUB DefineHere (a$)
    DIM n$, l$, i, first
    n$ = UCASE$(NextWord$(LTRIM$(MID$(LTRIM$(a$), 3))))
    IF n$ = "" THEN CALL Say("TO needs a name: TO SQUARE", 12): EXIT SUB
    IF pm(wu(Intern(n$))) THEN CALL Say(n$ + " is one of Logo's own words: use another name", 12): EXIT SUB
    first = nsrc + 1
    halt = 0
    CALL AddLine(a$)
    defmode = -1
    DO WHILE halt = 0
        l$ = GetLine$("> ")
        IF reqflip THEN EXIT DO
        CALL AddLine(LEFT$("  " + l$, 78))
        IF UCASE$(LTRIM$(RTRIM$(l$))) = "END" THEN src$(nsrc) = "END": EXIT DO
    LOOP
    defmode = 0
    IF halt <> 0 OR reqflip <> 0 THEN
        FOR i = first TO nsrc: src$(i) = "": NEXT
        nsrc = first - 1
        halt = 0: reqflip = 0
        CALL Say(n$ + " was not defined", 12)
        EXIT SUB
    END IF
    ' an older one with this name stands before it
    IF FindDef(n$) < first THEN CALL RemoveDef(n$)
    CALL DefineAll
    IF pr(wu(Intern(n$))) THEN CALL Say(n$ + " defined", 10)
    CALL ShowTurtles
END SUB

' ---- the editor: the current line is in il$, ic, as the prompt's is -------------------------------------

SUB StoreLine
    src$(er) = il$
END SUB

SUB FetchLine (c)
    il$ = src$(er)
    ic = c: IF ic > LEN(il$) THEN ic = LEN(il$)
END SUB

SUB MoveTo (r, c)
    CALL StoreLine
    IF r < 1 OR r > nsrc THEN EXIT SUB
    er = r
    CALL FetchLine(c)
END SUB

SUB SplitLine
    DIM j, n
    IF nsrc >= MAXL THEN SYNTHSFX sndoops: EXIT SUB
    src$(er) = LEFT$(il$, ic)
    IF UCASE$(LTRIM$(src$(er))) = "END" THEN src$(er) = "END"
    nsrc = nsrc + 1
    FOR j = nsrc TO er + 2 STEP -1: SWAP src$(j), src$(j - 1): NEXT
    ' the new line starts under the old one, or inside a TO
    n = LEN(src$(er)) - LEN(LTRIM$(src$(er)))
    IF UCASE$(LEFT$(LTRIM$(src$(er)), 3)) = "TO " THEN n = n + 2
    src$(er + 1) = SPACE$(n) + LTRIM$(MID$(il$, ic + 1))
    er = er + 1
    CALL FetchLine(n)
END SUB

' puts line r + 1 at the end of line r
SUB JoinLine (r)
    DIM j, n
    IF r < 1 OR r >= nsrc THEN EXIT SUB
    CALL StoreLine
    n = LEN(src$(r))
    IF n + LEN(src$(r + 1)) > 78 THEN SYNTHSFX sndoops: EXIT SUB
    src$(r) = src$(r) + src$(r + 1)
    er = r
    CALL TakeLine(r + 1)
    CALL FetchLine(n)
END SUB

SUB TakeLine (r)
    DIM j
    FOR j = r TO nsrc - 1: SWAP src$(j), src$(j + 1): NEXT
    src$(nsrc) = "": nsrc = nsrc - 1
END SUB

SUB CutLine
    cut$ = il$
    IF nsrc = 1 THEN
        il$ = "": ic = 0
    ELSE
        CALL TakeLine(er)
        IF er > nsrc THEN er = nsrc
        CALL FetchLine(0)
    END IF
END SUB

SUB PasteLine
    DIM j
    IF nsrc >= MAXL THEN SYNTHSFX sndoops: EXIT SUB
    CALL StoreLine
    nsrc = nsrc + 1
    FOR j = nsrc TO er + 1 STEP -1: SWAP src$(j), src$(j - 1): NEXT
    src$(er) = cut$
    CALL FetchLine(0)
END SUB

FUNCTION LineColour (a$)
    DIM f$
    f$ = UCASE$(NextWord$(LTRIM$(a$)))
    LineColour = 15
    IF f$ = "TO" OR f$ = "END" THEN LineColour = 14
    IF LEFT$(f$, 1) = ";" THEN LineColour = 8
END FUNCTION

SUB DrawEditor (all)
    DIM r, i, a$
    IF er < et THEN et = er
    IF er > et + 18 THEN et = er - 18
    FOR r = 1 TO 19
        i = et + r - 1
        IF i = er THEN
            CALL DrawLine(r, "", LineColour(il$))
            eshown$(r) = CHR$(1)
        ELSE
            a$ = "": IF i <= nsrc THEN a$ = src$(i)
            IF all <> 0 OR eshown$(r) <> a$ THEN
                LOCATE r, 1: COLOR LineColour(a$)
                PRINT LEFT$(a$ + SPACE$(79), 79);
                eshown$(r) = a$
            END IF
        END IF
    NEXT
END SUB

SUB EditorHelp
    COLOR 11
    LOCATE 20, 1: PRINT STRING$(79, "-");
    LOCATE 21, 1: PRINT "Write procedures here:  TO SQUARE :SIZE  ...  END   Arrows move, Enter splits.";
    LOCATE 22, 1: PRINT "F2 or Esc: back to the drawing. F5: cut the line. F6: paste it.";
    LOCATE 23, 1: PRINT "Gamepad: any button opens the menu. Y + d-pad moves, START splits, Page: DONE.";
END SUB

' the flip side, at procedure n$ ("": where it was left)
SUB EditPage (n$)
    DIM k$, c, f, b, lr, lc, done, act, i
    IF n$ <> "" THEN
        i = FindDef(n$)
        IF i = 0 THEN
            IF nsrc > 0 THEN IF src$(nsrc) <> "" THEN CALL AddLine("")
            i = nsrc + 1
            CALL AddLine("TO " + n$): CALL AddLine("  "): CALL AddLine("END")
            halt = 0
        END IF
        er = i: IF er > nsrc THEN er = nsrc
        et = er
    END IF
    IF nsrc = 0 THEN nsrc = 1: src$(1) = ""
    IF er < 1 THEN er = 1
    IF er > nsrc THEN er = nsrc
    IF et < 1 THEN et = 1
    editing = -1: palon = 0: iblink = -1
    VIEW PRINT: CLS
    FOR i = 0 TO 3: od(i) = 0: NEXT
    CALL FetchLine(0)
    CALL EditorHelp
    CALL DrawEditor(-1)
    CALL PadStart
    f = FRAMES
    DO
        b = ((FRAMES \ 24) AND 1) = 0
        IF b <> iblink OR il$ <> ilast$ OR ic <> lc OR er <> lr THEN
            iblink = b: CALL DrawEditor(0)
            lc = ic
            IF er <> lr THEN
                lr = er
                LOCATE 24, 1: COLOR 14
                PRINT LEFT$("The flip side - line " + Num$(er) + " of " + Num$(nsrc) + SPACE$(60), 60);
            END IF
        END IF
        IF palon <> 0 AND paldirty <> 0 THEN paldirty = 0: CALL DrawMenu
        k$ = INKEY$
        act = 0
        IF k$ <> "" THEN
            IF palon THEN palon = 0: CALL EditorHelp
            iblink = 0
            IF LEN(k$) = 2 THEN
                SELECT CASE ASC(k$, 2)
                CASE 72: CALL MoveTo(er - 1, ic)
                CASE 80: CALL MoveTo(er + 1, ic)
                CASE 75: IF ic > 0 THEN ic = ic - 1 ELSE IF er > 1 THEN CALL MoveTo(er - 1, 99)
                CASE 77: IF ic < LEN(il$) THEN ic = ic + 1 ELSE CALL MoveTo(er + 1, 0)
                CASE 83: IF ic < LEN(il$) THEN ic = ic + 1: CALL DeleteBack(0) ELSE CALL JoinLine(er)
                CASE 60: done = -1
                CASE 63: CALL CutLine: lr = 0
                CASE 64: CALL PasteLine: lr = 0
                END SELECT
            ELSE
                SELECT CASE ASC(k$)
                CASE 13: CALL SplitLine: lr = 0
                CASE 8: IF ic > 0 THEN CALL DeleteBack(0) ELSE CALL JoinLine(er - 1): lr = 0
                CASE 9: CALL InsertText("  "): IF ic < LEN(il$) THEN ic = ic + 1
                CASE 27: done = -1
                CASE 32 TO 126: CALL InsertText(k$)
                END SELECT
            END IF
        END IF
        IF FRAMES <> f THEN
            f = FRAMES
            IF PadPoll THEN
                IF palon = 0 THEN
                    palon = -1: paldirty = -1
                ELSEIF PAD(7) THEN
                    IF pe(0) THEN IF ic > 0 THEN ic = ic - 1 ELSE IF er > 1 THEN CALL MoveTo(er - 1, 99)
                    IF pe(1) THEN IF ic < LEN(il$) THEN ic = ic + 1 ELSE CALL MoveTo(er + 1, 0)
                    IF pe(2) THEN CALL MoveTo(er - 1, ic)
                    IF pe(3) THEN CALL MoveTo(er + 1, ic)
                ELSEIF pe(5) <> 0 AND ic = 0 AND PAD(6) = 0 THEN
                    CALL JoinLine(er - 1): lr = 0
                ELSE
                    act = MenuPad
                    IF act = 1 THEN CALL SplitLine: lr = 0
                    IF act = 2 THEN
                        lr = 0
                        SELECT CASE pit(6)
                        CASE 0: done = -1
                        CASE 1: ic = LEN(il$): CALL SplitLine
                        CASE 2: CALL CutLine
                        CASE 3: CALL PasteLine
                        END SELECT
                    END IF
                END IF
            END IF
        END IF
    LOOP UNTIL done
    CALL StoreLine
    DO WHILE nsrc > 0                                   ' no empty lines at the end
        IF LTRIM$(src$(nsrc)) <> "" THEN EXIT DO
        src$(nsrc) = "": nsrc = nsrc - 1
    LOOP
    editing = 0: palon = 0
    scrn = -1
    CALL SetScreen(0)
    CALL DefineAll
END SUB
