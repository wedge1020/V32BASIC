' words.bi - V32LOGO: words (one number per text), tokens, and the room they take

SUB InitWords
    DIM i, j, k, a$, n$, s$
    RESTORE OpData
    FOR i = 1 TO 11: READ opn$(i), opp(i): NEXT
    nw = 0: wfree = 0: nt = 0: wleft = MAXW: wat = 500: gcat = MAXT / 2
    wEmpty = Intern("")
    wTrue = Intern("TRUE"): wFalse = Intern("FALSE")
    RESTORE PrimData
    FOR i = 1 TO NPRIM
        READ pn$(i), pa$(i), a$, pc(i), pt$(i), ph$(i)
        pt$(i) = Quoted$(pt$(i)): ph$(i) = Quoted$(ph$(i))
        na(i) = 0
        FOR j = 1 TO LEN(a$)
            SELECT CASE MID$(a$, j, 1)
            CASE "A": k = 0
            CASE "N": k = 1
            CASE "W": k = 2
            CASE "L": k = 3
            CASE ELSE: k = -1
            END SELECT
            IF k >= 0 THEN na(i) = na(i) + 1: ak(i, na(i)) = k
        NEXT
        IF RIGHT$(a$, 1) = "+" THEN ak(i, 0) = 1        ' takes more inputs in parentheses
        IF a$ = "O" THEN ak(i, 0) = 2                   ' HELP: an optional word
        pm(Intern(pn$(i))) = i
        s$ = pa$(i)
        DO WHILE s$ <> ""
            n$ = NextWord$(s$)
            s$ = LTRIM$(MID$(s$, LEN(n$) + 1))
            pm(Intern(n$)) = i
        LOOP
    NEXT
    nw0 = nw                                            ' these stay for good
END SUB

OpData:
DATA "+",2, "-",2, "*",3, "/",3, "=",1, "<",1, ">",1, "<=",1, ">=",1, "<>",1, "-",0

' ` in the table of primitives stands for a quote
FUNCTION Quoted$ (a$)
    DIM i, r$
    r$ = a$
    DO
        i = INSTR(r$, "`")
        IF i = 0 THEN EXIT DO
        MID$(r$, i, 1) = CHR$(34)
    LOOP
    Quoted$ = r$
END FUNCTION

' the text up to the first space
FUNCTION NextWord$ (a$)
    DIM i
    i = INSTR(a$, " ")
    IF i THEN NextWord$ = LEFT$(a$, i - 1) ELSE NextWord$ = a$
END FUNCTION

FUNCTION HashOf (a$)
    DIM i, h
    FOR i = 1 TO LEN(a$)
        h = (h * 33 + ASC(a$, i)) AND 16777215
    NEXT
    HashOf = h AND 511
END FUNCTION

' the number of a word; a new one if this text was never seen
FUNCTION Intern (a$)
    DIM h, k, u$
    h = HashOf(a$)
    k = hh(h)
    DO WHILE k
        IF w$(k) = a$ THEN Intern = k: EXIT FUNCTION
        k = wh(k)
    LOOP
    IF wfree THEN
        k = wfree: wfree = wh(k)
    ELSEIF nw < MAXW THEN
        nw = nw + 1: k = nw
    ELSE
        CALL Oops("There is no room for more words")
        Intern = wEmpty
        EXIT FUNCTION
    END IF
    wleft = wleft - 1
    w$(k) = a$: wh(k) = hh(h): hh(h) = k
    pm(k) = 0: pr(k) = 0: gt(k) = 0
    wu(k) = k
    u$ = UCASE$(a$)
    IF u$ <> a$ THEN wu(k) = Intern(u$)
    Intern = k
END FUNCTION

SUB Oops (m$)
    IF halt <> HERR THEN
        halt = HERR
        errm$ = m$
        IF curp THEN errm$ = errm$ + " (in " + w$(uw(curp)) + ")"
        rT = VNONE
    END IF
END SUB

' ---- numbers as text -----------------------------------------------------------------------------

FUNCTION Num$ (x!)
    DIM s$, p!, d
    IF ABS(x!) < 8388608! THEN
        IF x! = INT(x!) THEN Num$ = LTRIM$(STR$(CLNG(x!))): EXIT FUNCTION
        ' six digits: 0.1 + 0.2 is 0.3 for a reader, whatever the last bit says
        d = 5 - INT(LOG(ABS(x!)) / 2.302585)
        IF d > 0 AND d < 8 THEN
            p! = 10 ^ d
            IF ABS(x! * p!) < 8388608! THEN x2! = CLNG(x! * p!) / p! ELSE x2! = x!
        ELSE
            x2! = x!
        END IF
    ELSE
        x2! = x!
    END IF
    s$ = LTRIM$(STR$(x2!))
    IF LEFT$(s$, 1) = "." THEN s$ = "0" + s$
    IF LEFT$(s$, 2) = "-." THEN s$ = "-0" + MID$(s$, 2)
    Num$ = s$
END FUNCTION

' is the text from i to the end a plain number?
FUNCTION IsNum (a$, i)
    DIM k, c, dots, digits
    k = i
    IF k <= LEN(a$) THEN IF ASC(a$, k) = 45 THEN k = k + 1
    FOR k = k TO LEN(a$)
        c = ASC(a$, k)
        IF c >= 48 AND c <= 57 THEN
            digits = digits + 1
        ELSEIF c = 46 THEN
            dots = dots + 1
        ELSE
            EXIT FUNCTION
        END IF
    NEXT
    IF digits > 0 AND dots < 2 THEN IsNum = -1
END FUNCTION

' ---- tokens ----------------------------------------------------------------------------------------

SUB Tok (k, i, w, n!)
    IF nt >= MAXT - 2 THEN CALL Oops("There is no room for more lists"): EXIT SUB
    nt = nt + 1
    tt(nt) = k: ti(nt) = i: tw(nt) = w: tn!(nt) = n!
END SUB

' space [ ] ( ) end every word; the signs end a name or number too
FUNCTION Delim (c, signs)
    SELECT CASE c
    CASE 32, 91, 93, 40, 41: Delim = -1
    CASE 42, 43, 45, 47, 60, 61, 62: Delim = signs
    END SELECT
END FUNCTION

' adds the tokens of one line of text; brackets may stay open for the next line (bs, nb)
SUB Tokenize (a$)
    DIM i, n, c, j, k, s$, before
    i = 1: n = LEN(a$): before = 32
    DO WHILE i <= n AND halt = 0
        c = ASC(a$, i)
        SELECT CASE c
        CASE 32: i = i + 1
        CASE 59: EXIT DO                                ' ; a comment
        CASE 91                                         ' [
            CALL Tok(TLB, 0, 0, 0)
            IF nb < 64 THEN nb = nb + 1: bs(nb) = nt ELSE CALL Oops("Too many [ inside each other")
            i = i + 1
        CASE 93                                         ' ]
            CALL Tok(TRB, 0, 0, 0)
            IF nb = 0 THEN
                CALL Oops("A ] has no [")
            ELSE
                ti(bs(nb)) = nt - bs(nb): nb = nb - 1
            END IF
            i = i + 1
        CASE 40: CALL Tok(TLP, 0, 0, 0): i = i + 1
        CASE 41: CALL Tok(TRP, 0, 0, 0): i = i + 1
        CASE 34, 58                                     ' "word and :name
            j = i + 1
            DO WHILE j <= n
                IF Delim(ASC(a$, j), c = 58) THEN EXIT DO
                j = j + 1
            LOOP
            k = Intern(MID$(a$, i + 1, j - i - 1))
            IF c = 34 THEN CALL Tok(TQUO, k, k, 0) ELSE CALL Tok(TVAR, wu(k), k, 0)
            i = j
        CASE 42, 43, 45, 47, 60, 61, 62
            j = 0
            IF c = 43 THEN j = OADD
            IF c = 42 THEN j = OMUL
            IF c = 47 THEN j = ODIV
            IF c = 61 THEN j = OEQ
            IF c = 45 THEN
                j = OSUB
                ' FD -5 and (-5): a sign, not a subtraction
                IF i < n AND (before = 32 OR before = 91 OR before = 40 OR Delim(before, -1)) THEN
                    IF ASC(a$, i + 1) <> 32 THEN j = ONEG
                END IF
            END IF
            k = 0: IF i < n THEN k = ASC(a$, i + 1)
            IF c = 60 THEN
                j = OLT
                IF k = 61 THEN j = OLE: i = i + 1
                IF k = 62 THEN j = ONE: i = i + 1
            END IF
            IF c = 62 THEN
                j = OGT
                IF k = 61 THEN j = OGE: i = i + 1
            END IF
            i = i + 1
            ' were there spaces around it? 1 before, 2 after: [D-pad] is printed as it was typed
            k = 0: IF before = 32 THEN k = 1
            IF i <= n THEN IF ASC(a$, i) = 32 THEN k = k + 2
            CALL Tok(TOP, j, k, 0)
        CASE ELSE
            j = i + 1
            DO WHILE j <= n
                IF Delim(ASC(a$, j), -1) THEN EXIT DO
                j = j + 1
            LOOP
            s$ = MID$(a$, i, j - i)
            IF IsNum(s$, 1) THEN
                CALL Tok(TNUM, 0, 0, VAL(s$))
            ELSE
                k = Intern(s$)
                CALL Tok(TNAME, wu(k), k, 0)
            END IF
            i = j
        END SELECT
        before = c
        IF c > 32 AND i > 1 THEN before = ASC(a$, i - 1)
    LOOP
END SUB

' a token as it was typed
FUNCTION TokText$ (p)
    SELECT CASE tt(p)
    CASE TNUM: TokText$ = Num$(tn!(p))
    CASE TQUO: TokText$ = CHR$(34) + w$(tw(p))
    CASE TVAR: TokText$ = ":" + w$(tw(p))
    CASE TNAME: TokText$ = w$(tw(p))
    CASE TOP: TokText$ = opn$(ti(p))
    CASE TLP: TokText$ = "("
    CASE TRP: TokText$ = ")"
    CASE TLB: TokText$ = "["
    CASE TRB: TokText$ = "]"
    END SELECT
END FUNCTION

' a list's text, without its own brackets
FUNCTION ListText$ (p)
    DIM j, r$, glue
    glue = -1
    FOR j = p + 1 TO p + ti(p) - 1
        IF tt(j) = TOP AND j > p + 1 THEN glue = (tw(j) AND 1) = 0
        IF tt(j) <> TRB AND tt(j) <> TRP AND NOT glue THEN r$ = r$ + " "
        r$ = r$ + TokText$(j)
        glue = (tt(j) = TLB OR tt(j) = TLP OR (tt(j) = TOP AND (tw(j) AND 2) = 0))
        IF LEN(r$) > 1500 THEN r$ = r$ + " ...": EXIT FOR
    NEXT
    ListText$ = r$
END FUNCTION

FUNCTION ValText$ (t, i, n!, brackets)
    SELECT CASE t
    CASE VNUM: ValText$ = Num$(n!)
    CASE VWORD: ValText$ = w$(i)
    CASE VLIST
        IF brackets THEN ValText$ = "[" + ListText$(i) + "]" ELSE ValText$ = ListText$(i)
    END SELECT
END FUNCTION

' ---- lists made while a program runs --------------------------------------------------------------

SUB ListBegin
    CALL Tok(TLB, 0, 0, 0)
    nb = nb + 1: bs(nb) = nt
END SUB

SUB ListAdd (t, i, n!)
    DIM j, k, c
    SELECT CASE t
    CASE VNUM: CALL Tok(TNUM, 0, 0, n!)
    CASE VLIST
        FOR j = i TO i + ti(i)
            CALL Tok(tt(j), ti(j), tw(j), tn!(j))
        NEXT
    CASE VWORD
        ' a word that starts with " or : is one again when the list is run
        c = 0: IF LEN(w$(i)) > 1 THEN c = ASC(w$(i))
        IF c = 34 THEN
            k = Intern(MID$(w$(i), 2)): CALL Tok(TQUO, k, k, 0)
        ELSEIF c = 58 THEN
            k = Intern(MID$(w$(i), 2)): CALL Tok(TVAR, wu(k), k, 0)
        ELSE
            CALL Tok(TNAME, wu(i), i, 0)
        END IF
    END SELECT
END SUB

' the items of a list, or the value itself
SUB ListJoin (t, i, n!)
    DIM j
    IF t = VLIST THEN
        FOR j = i + 1 TO i + ti(i) - 1
            CALL Tok(tt(j), ti(j), tw(j), tn!(j))
        NEXT
    ELSE
        CALL ListAdd(t, i, n!)
    END IF
END SUB

SUB ListEnd
    DIM b
    IF halt THEN EXIT SUB
    b = bs(nb): nb = nb - 1
    CALL Tok(TRB, 0, 0, 0)
    ti(b) = nt - b
    rT = VLIST: rI = b
END SUB

' the item at token p, as a value
SUB ItemAt (p)
    SELECT CASE tt(p)
    CASE TNUM: rT = VNUM: rN! = tn!(p)
    CASE TLB: rT = VLIST: rI = p
    CASE TNAME: rT = VWORD: rI = tw(p)
    CASE ELSE: rI = Intern(TokText$(p)): rT = VWORD
    END SELECT
END SUB

FUNCTION ItemNext (p)
    IF tt(p) = TLB THEN ItemNext = p + ti(p) + 1 ELSE ItemNext = p + 1
END FUNCTION

FUNCTION ListCount (p)
    DIM j, e, n
    j = p + 1: e = p + ti(p)
    DO WHILE j < e
        n = n + 1
        j = ItemNext(j)
    LOOP
    ListCount = n
END FUNCTION

' ---- room ----------------------------------------------------------------------------------------------
'
' Lists and words made by a program are never given back one by one. When little room is left, what
' names still use is kept and the rest is free again: after a command (Sweep), and while a program
' runs, between two instructions that wait for no value (Collect; busy is 0 then).

SUB KeepTokens (p, n)               ' copies n tokens from p to the second store
    DIM j
    FOR j = p TO p + n - 1
        nt = nt + 1
        ct2(nt) = tt(j): ci2(nt) = ti(j): cw2(nt) = tw(j): cn2!(nt) = tn!(j)
    NEXT
END SUB

' keeps the first b tokens where they are, and after them the lists that names have
SUB Collect (b)
    DIM i, j
    nt = b
    FOR i = 1 TO nw
        IF gt(i) = VLIST THEN
            IF gi(i) > b THEN j = gi(i): gi(i) = nt + 1: CALL KeepTokens(j, ti(j) + 1)
        END IF
    NEXT
    FOR i = 1 TO ksp
        IF kT(i) = VLIST THEN
            IF kI(i) > b THEN j = kI(i): kI(i) = nt + 1: CALL KeepTokens(j, ti(j) + 1)
        END IF
    NEXT
    FOR i = b + 1 TO nt
        tt(i) = ct2(i): ti(i) = ci2(i): tw(i) = cw2(i): tn!(i) = cn2!(i)
    NEXT
    gcat = nt + (MAXT - nt) / 2
END SUB

' after a command: the procedures move together too
SUB Sweep
    DIM i, j, n, k
    nt = 0
    FOR i = 1 TO nu
        n = 1: j = ub(i)
        DO WHILE tt(j): j = j + 1: n = n + 1: LOOP
        j = ub(i): ub(i) = nt + 1
        CALL KeepTokens(j, n)
    NEXT
    FOR i = 1 TO nw
        IF gt(i) = VLIST THEN
            j = gi(i): gi(i) = nt + 1
            CALL KeepTokens(j, ti(j) + 1)
        END IF
    NEXT
    FOR i = 1 TO nt
        tt(i) = ct2(i): ti(i) = ci2(i): tw(i) = cw2(i): tn!(i) = cn2!(i)
    NEXT
    gcat = nt + (MAXT - nt) / 2
END SUB

' words: wh() marks the ones in use, then the chains are made again
SUB SweepWords
    DIM i, j
    FOR i = 1 TO nw: wh(i) = (i <= nw0): NEXT
    FOR i = 1 TO nt
        IF tw(i) > 0 AND tt(i) <> TOP THEN wh(tw(i)) = -1
    NEXT
    FOR i = 1 TO nu
        wh(uw(i)) = -1
        FOR j = 1 TO un(i): wh(ui(i, j)) = -1: NEXT
    NEXT
    FOR i = 1 TO nw
        IF gt(i) THEN
            wh(i) = -1
            IF gt(i) = VWORD THEN wh(gi(i)) = -1
        END IF
    NEXT
    FOR i = 1 TO ksp
        wh(kw(i)) = -1
        IF kT(i) = VWORD THEN wh(kI(i)) = -1
    NEXT
    FOR i = 1 TO ns
        IF sk(i) = 2 THEN wh(sw(i)) = -1
    NEXT
    FOR i = 1 TO nw
        IF wh(i) THEN wh(wu(i)) = -1
    NEXT
    FOR i = 0 TO 511: hh(i) = 0: NEXT
    wfree = 0: wleft = MAXW - nw
    FOR i = nw TO 1 STEP -1
        IF wh(i) THEN
            j = HashOf(w$(i)): wh(i) = hh(j): hh(j) = i
        ELSE
            w$(i) = "": wu(i) = i: gt(i) = 0: pr(i) = 0
            wh(i) = wfree: wfree = i: wleft = wleft + 1
        END IF
    NEXT
    wat = wleft \ 4: IF wat > 500 THEN wat = 500
END SUB
