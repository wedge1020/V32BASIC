' eval.bi - V32LOGO: runs tokens. ip is the next token; values come back in rT (kind), rI, rN!

' ---- a frame while a program runs --------------------------------------------------------------------

SUB Tick
    ASM "in R0, TIM_CycleCounter", "mov {cy}, R0"
    IF cy > 160000 OR FRAMES <> lastf THEN CALL FrameEnd
END SUB

SUB FrameEnd
    DIM k$, f
    f = FRAMES
    IF f >= tskip THEN
        CALL ShowTurtles
        ' over a crowded page that takes frames of its own: then it is done less often
        IF FRAMES > f THEN tskip = FRAMES + 8 * (FRAMES - f): f = FRAMES
    END IF
    k$ = INKEY$                                         ' gives the frame back, unless a key waits
    IF k$ = CHR$(27) THEN
        CALL Oops("Stopped")
    ELSEIF k$ <> "" THEN
        IF LEN(k$) = 1 AND LEN(ah$) < 250 THEN ah$ = ah$ + k$
    END IF
    IF FRAMES = f THEN VSYNC
    IF PADHELD(5) > 12 AND runs > 0 THEN CALL Oops("Stopped")
    lastf = FRAMES
END SUB

' ---- lists and lines --------------------------------------------------------------------------------------

' runs the tokens from p to the end of their list or line; tail: is what follows this run the end of
' the procedure? A value left by the last instruction stays in rT, for RUN, IF and IFELSE.
SUB RunFrom (p, tail)
    DIM sip, k
    CALL Tick
    sip = ip: ip = p
    rT = VNONE
    DO WHILE halt = 0
        k = tt(ip)
        IF k = TRB OR k = TEND THEN EXIT DO
        IF rT THEN CALL Unused: EXIT DO
        ctail = tail
        IF k = TNAME THEN
            CALL CallName(0)
            IF rT <> 0 AND halt = 0 THEN IF tt(ip) = TOP THEN CALL Infix(0)
        ELSE
            needer = 0
            CALL Expr(0)
        END IF
        CALL Tick
        IF busy = 0 AND rT = 0 THEN
            IF nt > gcat AND runhi <= tbase THEN CALL Collect(tbase)
            IF wleft < wat THEN CALL SweepWords
        END IF
    LOOP
    ip = sip
END SUB

' where the list at token p ends: a list that runs must stay where it is
SUB Running (p)
    IF p > tbase THEN IF p + ti(p) > runhi THEN runhi = p + ti(p)
END SUB

SUB Unused
    CALL Oops("You don't say what to do with " + ValText$(rT, rI, rN!, -1))
END SUB

' ---- expressions ---------------------------------------------------------------------------------------------

SUB Expr (prec)
    CALL Primary
    IF halt = 0 THEN IF tt(ip) = TOP THEN CALL Infix(prec)
END SUB

' the value is in rT; takes the signs that bind tighter than prec
SUB Infix (prec)
    DIM o, lt, li, l!, r!
    DO WHILE halt = 0
        IF tt(ip) <> TOP THEN EXIT DO
        o = ti(ip)
        IF opp(o) <= prec THEN EXIT DO
        lt = rT: li = rI: l! = rN!
        ip = ip + 1
        needer = -o
        busy = busy + 1                                 ' the left side waits in lt, li
        CALL Expr(opp(o))
        busy = busy - 1
        IF halt THEN EXIT DO
        IF o = OEQ OR o = ONE THEN
            CALL Truth(Same(lt, li, l!, rT, rI, rN!) = (o = OEQ))
        ELSE
            r! = Number!(rT, rI, rN!, -o)
            l! = Number!(lt, li, l!, -o)
            IF halt THEN EXIT DO
            SELECT CASE o
            CASE OADD: rN! = l! + r!
            CASE OSUB: rN! = l! - r!
            CASE OMUL: rN! = l! * r!
            CASE ODIV
                IF r! = 0 THEN CALL Oops("Can't divide by zero"): EXIT DO
                rN! = l! / r!
            CASE OLT: CALL Truth(l! < r!)
            CASE OGT: CALL Truth(l! > r!)
            CASE OLE: CALL Truth(l! <= r!)
            CASE OGE: CALL Truth(l! >= r!)
            END SELECT
            IF o <= ODIV THEN rT = VNUM
        END IF
    LOOP
END SUB

SUB Primary
    DIM i
    SELECT CASE tt(ip)
    CASE TNUM: rT = VNUM: rN! = tn!(ip): ip = ip + 1
    CASE TVAR
        i = ti(ip)
        rT = gt(i): rI = gi(i): rN! = gn!(i)
        IF rT = 0 THEN CALL Oops(w$(tw(ip)) + " has no value")
        ip = ip + 1
    CASE TQUO: rT = VWORD: rI = ti(ip): ip = ip + 1
    CASE TLB: rT = VLIST: rI = ip: ip = ip + ti(ip) + 1
    CASE TNAME
        i = tw(ip)
        ctail = 0
        CALL CallName(-1)
        IF rT = 0 AND halt = 0 THEN CALL Oops(w$(i) + " gives no value" + ForWhom$)
    CASE TOP
        IF ti(ip) = OSUB OR ti(ip) = ONEG THEN
            ip = ip + 1
            CALL Expr(3)
            IF halt = 0 THEN rN! = -Number!(rT, rI, rN!, -OSUB): rT = VNUM
        ELSE
            CALL Oops("There is nothing before " + opn$(ti(ip)))
        END IF
    CASE TLP
        ip = ip + 1
        i = 0
        IF tt(ip) = TNAME THEN i = pm(ti(ip))
        IF i THEN IF ak(i, 0) <> 1 THEN i = 0
        IF i THEN
            CALL ManyInputs(i)                          ' (PRINT 1 2 3)
        ELSE
            ctail = 0
            CALL Expr(0)
        END IF
        IF halt = 0 THEN
            IF tt(ip) = TRP THEN ip = ip + 1 ELSE CALL Oops("A ( has no )")
        END IF
    CASE ELSE
        IF needer = 0 THEN CALL Oops("Something is missing here") ELSE CALL Oops(NeederName$ + " needs more inputs")
    END SELECT
END SUB

FUNCTION NeederName$
    IF needer < 0 THEN NeederName$ = opn$(-needer) ELSE NeederName$ = w$(needer)
END FUNCTION

FUNCTION ForWhom$
    IF needer THEN ForWhom$ = " for " + NeederName$
END FUNCTION

SUB Truth (v)
    rT = VWORD
    IF v THEN rI = wTrue ELSE rI = wFalse
END SUB

' a value as a number: "12 is one too. who: the word, or -operator, that wants it
FUNCTION Number! (t, i, n!, who)
    IF t = VNUM THEN Number! = n!: EXIT FUNCTION
    IF t = VWORD THEN IF IsNum(w$(i), 1) THEN Number! = VAL(w$(i)): EXIT FUNCTION
    needer = who
    CALL Oops(NeederName$ + " wants a number, not " + ValText$(t, i, n!, -1))
END FUNCTION

FUNCTION IsTrue (t, i, n!)
    IF t = VWORD THEN
        IF wu(i) = wTrue THEN IsTrue = -1: EXIT FUNCTION
        IF wu(i) = wFalse THEN EXIT FUNCTION
    END IF
    CALL Oops(ValText$(t, i, n!, -1) + " is not TRUE or FALSE")
END FUNCTION

FUNCTION Same (t, i, n!, t2, i2, n2!)
    DIM j, k
    IF t = VLIST OR t2 = VLIST THEN
        IF t <> t2 THEN EXIT FUNCTION
        IF ti(i) <> ti(i2) THEN EXIT FUNCTION
        FOR j = 1 TO ti(i) - 1
            k = tt(i + j)
            IF k <> tt(i2 + j) THEN EXIT FUNCTION
            IF k = TNUM THEN
                IF tn!(i + j) <> tn!(i2 + j) THEN EXIT FUNCTION
            ELSEIF k = TOP THEN
                IF ti(i + j) <> ti(i2 + j) THEN EXIT FUNCTION
            ELSEIF tw(i + j) <> tw(i2 + j) THEN
                IF wu(tw(i + j)) <> wu(tw(i2 + j)) THEN EXIT FUNCTION
            END IF
        NEXT
        Same = -1
    ELSEIF t = VNUM AND t2 = VNUM THEN
        Same = (n! = n2!)
    ELSEIF t = VWORD AND t2 = VWORD THEN
        Same = (wu(i) = wu(i2))
    ELSEIF t = VWORD THEN
        IF IsNum(w$(i), 1) THEN Same = (VAL(w$(i)) = n2!)
    ELSE
        IF IsNum(w$(i2), 1) THEN Same = (VAL(w$(i2)) = n!)
    END IF
END FUNCTION

' ---- calls --------------------------------------------------------------------------------------------------------

SUB CallName (wanted)
    DIM u
    u = ti(ip)
    ip = ip + 1
    IF pm(u) THEN
        CALL CallPrim(pm(u), u)
    ELSEIF pr(u) THEN
        CALL CallProc(pr(u), u, wanted)
    ELSE
        CALL Oops("I don't know how to " + w$(tw(ip - 1)))
    END IF
END SUB

' the inputs of a primitive, checked, into aT1 aI1 aN1! ..., then its work
SUB CallPrim (id, u)
    DIM n, t1, i1, n1!, t2, i2, n2!, t3, i3, n3!, ct, sn
    n = na(id): ct = ctail: sn = needer
    IF n > 0 THEN
        ctail = 0: needer = u: busy = busy + 1
        CALL Expr(0): IF halt THEN EXIT SUB
        IF ak(id, 1) THEN CALL Fit(ak(id, 1), u): IF halt THEN EXIT SUB
        t1 = rT: i1 = rI: n1! = rN!
        IF n > 1 THEN
            needer = u
            CALL Expr(0): IF halt THEN EXIT SUB
            IF ak(id, 2) THEN CALL Fit(ak(id, 2), u): IF halt THEN EXIT SUB
            t2 = rT: i2 = rI: n2! = rN!
            IF n > 2 THEN
                needer = u
                CALL Expr(0): IF halt THEN EXIT SUB
                IF ak(id, 3) THEN CALL Fit(ak(id, 3), u): IF halt THEN EXIT SUB
                t3 = rT: i3 = rI: n3! = rN!
            END IF
        END IF
        busy = busy - 1
        ctail = ct: needer = sn
        aT1 = t1: aI1 = i1: aN1! = n1!
        aT2 = t2: aI2 = i2: aN2! = n2!
        aT3 = t3: aI3 = i3: aN3! = n3!
    END IF
    rT = VNONE
    IF id < pRepeat THEN
        CALL DoTurtle(id)
    ELSEIF id < pMake THEN
        CALL DoControl(id)
    ELSEIF id < pPrint THEN
        CALL DoMath(id)
    ELSEIF id < pFlip THEN
        CALL DoWords(id)
    ELSE
        CALL DoPage(id, u)
    END IF
END SUB

' makes the value in rT the kind an input wants: 1 a number, 2 a word, 3 a list
SUB Fit (k, u)
    SELECT CASE k
    CASE 1
        IF rT <> VNUM THEN rN! = Number!(rT, rI, rN!, u): rT = VNUM
    CASE 2
        IF rT = VNUM THEN rI = Intern(Num$(rN!)): rT = VWORD
        IF rT = VLIST THEN CALL Oops(w$(u) + " wants a word, not a list")
    CASE 3
        IF rT <> VLIST THEN CALL Oops(w$(u) + " wants a list in [ ], not " + ValText$(rT, rI, rN!, -1))
    END SELECT
END SUB

' (SUM 1 2 3): the primitive is done with the first inputs, then with its value and each of the others
SUB ManyInputs (id)
    DIM u, n, t, i, x!, first, b
    u = ti(ip): ip = ip + 1
    ctail = 0: busy = busy + 1
    SELECT CASE id
    CASE pPrint, pType
        first = -1
        DO WHILE halt = 0 AND tt(ip) <> TRP AND tt(ip) <> TRB AND tt(ip) <> TEND
            needer = u
            CALL Expr(0)
            IF halt THEN EXIT SUB
            IF NOT first AND id = pPrint THEN CALL Emit(" ")
            CALL Emit(ValText$(rT, rI, rN!, 0))
            first = 0
        LOOP
        IF id = pPrint THEN CALL EmitLine
        rT = VNONE
    CASE pList, pSentence
        ' the inputs first: they may make lists too
        b = vsp
        DO WHILE halt = 0 AND tt(ip) <> TRP AND tt(ip) <> TRB AND tt(ip) <> TEND
            needer = u
            CALL Expr(0)
            IF halt THEN EXIT SUB
            CALL PushValue
        LOOP
        CALL ListBegin
        FOR n = b + 1 TO vsp
            IF id = pList THEN CALL ListAdd(vT(n), vI(n), vN!(n)) ELSE CALL ListJoin(vT(n), vI(n), vN!(n))
        NEXT
        vsp = b
        CALL ListEnd
    CASE ELSE
        needer = u
        CALL Expr(0): IF halt THEN EXIT SUB
        IF ak(id, 1) THEN CALL Fit(ak(id, 1), u)
        DO WHILE halt = 0 AND tt(ip) <> TRP AND tt(ip) <> TRB AND tt(ip) <> TEND
            t = rT: i = rI: x! = rN!
            needer = u
            CALL Expr(0): IF halt THEN EXIT SUB
            IF ak(id, 2) THEN CALL Fit(ak(id, 2), u): IF halt THEN EXIT SUB
            aT1 = t: aI1 = i: aN1! = x!
            aT2 = rT: aI2 = rI: aN2! = rN!
            rT = VNONE
            IF id < pPrint THEN CALL DoMath(id) ELSE CALL DoWords(id)
        LOOP
    END SELECT
    busy = busy - 1
END SUB

SUB PushValue
    IF vsp >= 400 THEN CALL Oops("Too many inputs"): EXIT SUB
    vsp = vsp + 1
    vT(vsp) = rT: vI(vsp) = rI: vN!(vsp) = rN!
END SUB

' a name gets a new value until the procedure ends: the old one waits on a stack
SUB Bind (u, t, i, n!)
    IF ksp >= MAXV THEN CALL Oops("Too many procedures inside each other"): EXIT SUB
    ksp = ksp + 1
    kw(ksp) = u: kT(ksp) = gt(u): kI(ksp) = gi(u): kN!(ksp) = gn!(u)
    gt(u) = t: gi(u) = i: gn!(u) = n!
END SUB

SUB Unbind (down)
    DO WHILE ksp > down
        gt(kw(ksp)) = kT(ksp): gi(kw(ksp)) = kI(ksp): gn!(kw(ksp)) = kN!(ksp)
        ksp = ksp - 1
    LOOP
END SUB

SUB CallProc (p, u, wanted)
    DIM k, b, kb, sp, st, ct, sn, sr
    ct = ctail: b = vsp: sn = needer
    ctail = 0: busy = busy + 1
    FOR k = 1 TO un(p)
        needer = u
        CALL Expr(0)
        IF halt THEN EXIT SUB
        CALL PushValue
    NEXT
    busy = busy - 1
    needer = sn
    IF halt THEN EXIT SUB
    IF ct <> 0 AND wanted = 0 AND p = curp AND (tt(ip) = TRB OR tt(ip) = TEND) THEN
        ' the last thing a procedure does is to call itself: run it again in the same place, so
        ' that it can go on for ever
        FOR k = 1 TO un(p)
            gt(ui(p, k)) = vT(b + k): gi(ui(p, k)) = vI(b + k): gn!(ui(p, k)) = vN!(b + k)
        NEXT
        vsp = b
        rT = VNONE
        halt = HTAIL
        EXIT SUB
    END IF
    IF depth >= MAXDEPTH THEN CALL Oops("Too many procedures inside each other"): EXIT SUB
    kb = ksp
    FOR k = 1 TO un(p)
        CALL Bind(ui(p, k), vT(b + k), vI(b + k), vN!(b + k))
    NEXT
    vsp = b
    sp = curp: sr = reps
    curp = p: depth = depth + 1
    DO
        CALL RunFrom(ub(p), -1)
        IF halt <> HTAIL THEN EXIT DO
        halt = 0
    LOOP
    SELECT CASE halt
    CASE 0: IF rT THEN CALL Unused
    CASE HSTOP: halt = 0: rT = VNONE
    CASE HOUT: halt = 0: rT = oT: rI = oI: rN! = oN!
    END SELECT
    CALL Unbind(kb)
    curp = sp: depth = depth - 1: reps = sr
END SUB

' ---- a line from the keyboard, the menu or a page --------------------------------------------------------------------

SUB RunLine (a$)
    DIM p
    halt = 0: curp = 0: depth = 0: vsp = 0: ksp = 0: nb = 0: reps = 0: busy = 0: runhi = 0: runs = runs + 1
    p = nt + 1
    CALL Tokenize(a$)
    IF nb > 0 THEN CALL Oops("A [ has no ]")
    CALL Tok(TEND, 0, 0, 0)
    tbase = nt: lastf = FRAMES: tskip = 0
    IF halt = 0 THEN CALL RunFrom(p, 0)
    IF halt = 0 AND rT <> 0 THEN CALL Unused
    CALL Unbind(0)
    runs = runs - 1
    curp = 0: depth = 0: nb = 0: ctail = 0
    IF halt = HERR THEN
        IF ocol > 1 THEN CALL EmitLine
        CALL Say(errm$, 12)
        IF errm$ = "Stopped" THEN ah$ = "" ELSE SYNTHSFX sndoops
    END IF
    halt = 0
    IF messy = 3 THEN CALL Repaint(-1)
    CALL ShowTurtles
    IF nt > MAXT / 2 THEN CALL Sweep
    IF wleft < MAXW / 4 THEN CALL SweepWords
END SUB
