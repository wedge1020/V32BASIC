' commands.bi - V32LOGO: what the primitives do. Inputs: aT1 aI1 aN1! ...; a value goes to rT rI rN!

SUB GiveNum (x!)
    rT = VNUM: rN! = x!
END SUB

SUB DoTurtle (id)
    DIM t, f, n, j, c, r!, x!, y!
    f = who
    SELECT CASE id
    ' ---- what a turtle knows
    CASE pXcor: CALL GiveNum(tx!(f)): EXIT SUB
    CASE pYcor: CALL GiveNum(ty!(f)): EXIT SUB
    CASE pHeading: CALL GiveNum(th!(f)): EXIT SUB
    CASE pPc: CALL GiveNum(tcn(f)): EXIT SUB
    CASE pPensize: CALL GiveNum(tz(f)): EXIT SUB
    CASE pPendownp: CALL Truth(tp(f)): EXIT SUB
    CASE pWho: CALL GiveNum(f): EXIT SUB
    CASE pShape: CALL GiveNum(ts(f)): EXIT SUB
    CASE pShownp: CALL Truth(tv(f)): EXIT SUB
    CASE pBg: CALL GiveNum(bgn): EXIT SUB
    CASE pSpeed: CALL GiveNum(spd): EXIT SUB
    CASE pTowards, pDistance
        x! = aN1! - tx!(f): y! = aN2! - ty!(f)
        IF id = pDistance THEN CALL GiveNum(SQR(x! * x! + y! * y!)): EXIT SUB
        IF y! = 0 THEN
            r! = SGN(x!) * 90
        ELSE
            r! = ATN(x! / y!) / RAD!
            IF y! < 0 THEN r! = r! + 180
        END IF
        IF r! < 0 THEN r! = r! + 360
        CALL GiveNum(r!)
        EXIT SUB
    CASE pTouchingp
        t = INT(aN1!): n = INT(aN2!)
        IF t < 0 OR t > 3 OR n < 0 OR n > 3 THEN CALL Oops("The turtles are 0 to 3"): EXIT SUB
        x! = tx!(t) - tx!(n): y! = ty!(t) - ty!(n): r! = 12 * (tsz!(t) + tsz!(n))
        CALL Truth(x! * x! + y! * y! < r! * r!)
        EXIT SUB
    ' ---- the page
    CASE pWindow: edge = 0: EXIT SUB
    CASE pWrap: edge = 1: EXIT SUB
    CASE pFence: edge = 2: EXIT SUB
    CASE pSetspeed
        IF aN1! < 0 OR aN1! > 20 THEN CALL Oops("The speed is 1 to 20, or 0") ELSE spd = INT(aN1!)
        EXIT SUB
    CASE pSetbg
        c = Colour(aT1, aI1, aN1!): IF halt THEN EXIT SUB
        bgc = c: IF aT1 = VNUM THEN bgn = INT(aN1!) ELSE bgn = -1
        CALL Repaint(0)
        EXIT SUB
    CASE pClean, pCs
        ns = 0: messy = 0: lastcol = 0
        IF id = pCs THEN
            FOR t = 0 TO 3: tx!(t) = 0: ty!(t) = 0: th!(t) = 0: NEXT
        END IF
        CALL Repaint(0)
        EXIT SUB
    CASE pTell
        CALL TellThem
        EXIT SUB
    END SELECT
    ' ---- what every turtle that listens does
    FOR t = 0 TO 3
        IF ta(t) THEN
            SELECT CASE id
            CASE pFd, pBk
                r! = aN1!: IF id = pBk THEN r! = -r!
                CALL Go(t, tx!(t) + SinD!(th!(t)) * r!, ty!(t) + SinD!(th!(t) + 90) * r!)
            CASE pRt: CALL Turn(t, aN1!)
            CASE pLt: CALL Turn(t, -aN1!)
            CASE pHome: CALL Go(t, 0, 0): th!(t) = 0
            CASE pSetxy: CALL Go(t, aN1!, aN2!)
            CASE pSetx: CALL Go(t, aN1!, ty!(t))
            CASE pSety: CALL Go(t, tx!(t), aN1!)
            CASE pSeth: th!(t) = aN1! - 360 * INT(aN1! / 360): tdirty = -1
            CASE pCircle: CALL ArcOf(t, 360, aN1!)
            CASE pArc: CALL ArcOf(t, aN1!, aN2!)
            CASE pPu: tp(t) = 0
            CASE pPd: tp(t) = 1
            CASE pSetpc
                c = Colour(aT1, aI1, aN1!): IF halt THEN EXIT SUB
                tc(t) = c: IF aT1 = VNUM THEN tcn(t) = INT(aN1!) ELSE tcn(t) = -1
                tdirty = -1
            CASE pSetps
                IF aN1! < 1 OR aN1! > 60 THEN CALL Oops("The pen's width is 1 to 60"): EXIT SUB
                tz(t) = INT(aN1!)
            CASE pDot: CALL DotIt(t)
            CASE pStamp: CALL StampIt(t)
            CASE pLabel: CALL LabelIt(t, ValText$(aT1, aI1, aN1!, 0))
            CASE pSetls
                IF aN1! < .5 OR aN1! > 8 THEN CALL Oops("The size of letters is 0.5 to 8"): EXIT SUB
                tls!(t) = aN1!
            CASE pSt: tv(t) = -1: tdirty = -1
            CASE pHt: tv(t) = 0: tdirty = -1
            CASE pSetsh
                IF aN1! < 0 OR aN1! >= 8 THEN CALL Oops("The shapes are 0 to 7"): EXIT SUB
                ts(t) = INT(aN1!): tdirty = -1
            CASE pSetsize
                IF aN1! < .25 OR aN1! > 8 THEN CALL Oops("The size is 0.25 to 8"): EXIT SUB
                tsz!(t) = aN1!: tdirty = -1
            END SELECT
            IF halt THEN EXIT SUB
        END IF
    NEXT
END SUB

' a colour: 0 to 15, or [red green blue] from 0 to 255
FUNCTION Colour (t, i, n!)
    DIM j, k, v(2)
    IF t = VLIST THEN
        IF ListCount(i) = 3 THEN
            FOR k = 0 TO 2
                j = i + 1 + k
                IF tt(j) <> TNUM THEN EXIT FOR
                IF tn!(j) < 0 OR tn!(j) > 255 THEN EXIT FOR
                v(k) = INT(tn!(j))
            NEXT
            IF k = 3 THEN Colour = RGB(v(0), v(1), v(2)): EXIT FUNCTION
        END IF
    ELSEIF t = VNUM THEN
        IF n! >= 0 AND n! < 16 THEN Colour = cols(INT(n!)): EXIT FUNCTION
    END IF
    CALL Oops("A colour is 0 to 15, or [red green blue] with 0 to 255")
END FUNCTION

SUB TellThem
    DIM t, j, n, m(3)
    IF aT1 = VNUM THEN
        n = INT(aN1!)
        IF n < 0 OR n > 3 THEN CALL Oops("The turtles are 0 to 3"): EXIT SUB
        m(n) = -1: t = n
    ELSE
        IF aT1 <> VLIST THEN CALL Oops("TELL wants a turtle, 0 to 3, or a list of them"): EXIT SUB
        t = -1
        FOR j = aI1 + 1 TO aI1 + ti(aI1) - 1
            n = -1: IF tt(j) = TNUM THEN n = INT(tn!(j))
            IF n < 0 OR n > 3 THEN CALL Oops("The turtles are 0 to 3"): EXIT SUB
            m(n) = -1: IF t < 0 THEN t = n
        NEXT
        IF t < 0 THEN CALL Oops("TELL wants at least one turtle"): EXIT SUB
    END IF
    who = t
    FOR j = 0 TO 3
        ta(j) = m(j)
    NEXT
    IF tv(t) = 0 AND od(t) = 0 AND t > 0 THEN tv(t) = -1: tdirty = -1
END SUB

' ---- control: these run lists, so what they need is kept in variables of their own ---------------------------------

SUB DoControl (id)
    DIM n, k, a, b, tl, sr, x!, e!, s!, u, sip, hi
    a = aI1: b = aI2: hi = runhi
    IF aT1 = VLIST AND ak(id, 1) = 3 THEN CALL Running(a)
    IF na(id) > 1 THEN CALL Running(b)
    SELECT CASE id
    CASE pRepeat
        n = INT(aN1!): sr = reps
        FOR k = 1 TO n
            reps = k
            CALL RunFrom(b + 1, 0)
            IF halt THEN EXIT FOR
            IF rT THEN CALL Unused: EXIT FOR
        NEXT
        reps = sr
    CASE pForever
        sr = reps: k = 0
        DO
            k = k + 1: reps = k
            CALL RunFrom(a + 1, 0)
            IF halt THEN EXIT DO
            IF rT THEN CALL Unused: EXIT DO
            CALL Tick
        LOOP WHILE halt = 0
        reps = sr
    CASE pFor
        IF tt(a + 1) <> TNAME THEN CALL Oops("FOR wants [name from to]"): EXIT SUB
        u = ti(a + 1)
        sip = ip: ip = a + 2
        needer = Intern("FOR"): busy = busy + 1
        CALL Expr(0): x! = Number!(rT, rI, rN!, needer)
        IF halt = 0 THEN CALL Expr(0): e! = Number!(rT, rI, rN!, needer)
        s! = 1: IF halt = 0 THEN IF x! > e! THEN s! = -1
        IF halt = 0 AND tt(ip) <> TRB THEN CALL Expr(0): s! = Number!(rT, rI, rN!, needer)
        ip = sip: busy = busy - 1
        rT = VNONE
        IF halt THEN EXIT SUB
        IF s! = 0 THEN CALL Oops("FOR can't go by steps of 0"): EXIT SUB
        k = ksp
        CALL Bind(u, VNUM, 0, x!)
        DO WHILE halt = 0
            IF s! > 0 AND x! > e! THEN EXIT DO
            IF s! < 0 AND x! < e! THEN EXIT DO
            gt(u) = VNUM: gn!(u) = x!
            CALL RunFrom(b + 1, 0)
            IF halt = 0 AND rT <> 0 THEN CALL Unused
            x! = x! + s!
        LOOP
        CALL Unbind(k)
    CASE pWhile
        DO
            CALL RunFrom(a + 1, 0)
            IF halt THEN EXIT DO
            IF NOT IsTrue(rT, rI, rN!) THEN EXIT DO
            CALL RunFrom(b + 1, 0)
            IF halt = 0 AND rT <> 0 THEN CALL Unused
        LOOP WHILE halt = 0
        IF halt = 0 THEN rT = VNONE
    CASE pIf, pIfelse
        IF id = pIfelse THEN
            n = aI3: CALL Running(n)
        ELSE
            n = 0
            IF tt(ip) = TLB THEN n = ip: ip = ip + ti(ip) + 1   ' IF with a second list
        END IF
        ' at the end of a procedure, the list's last instruction is the procedure's last
        tl = 0
        IF ctail THEN tl = (tt(ip) = TRB OR tt(ip) = TEND)
        IF IsTrue(aT1, aI1, aN1!) THEN
            CALL RunFrom(b + 1, tl)
        ELSEIF halt = 0 AND n > 0 THEN
            CALL RunFrom(n + 1, tl)
        END IF
    CASE pStop: halt = HSTOP
    CASE pOutput
        oT = aT1: oI = aI1: oN! = aN1!
        halt = HOUT
    CASE pWait
        n = INT(aN1!)
        FOR k = 1 TO n
            CALL FrameEnd
            IF halt THEN EXIT FOR
        NEXT
    CASE pRepcount: CALL GiveNum(reps)
    CASE pRun: CALL RunFrom(a + 1, 0)
    END SELECT
    runhi = hi
END SUB

' ---- names, numbers and truth ------------------------------------------------------------------------------------------

SUB DoMath (id)
    DIM u, n, r!
    SELECT CASE id
    CASE pMake
        u = wu(aI1)
        gt(u) = aT2: gi(u) = aI2: gn!(u) = aN2!
    CASE pLocal
        IF curp = 0 THEN CALL Oops("LOCAL works inside a procedure") ELSE CALL Bind(wu(aI1), VNONE, 0, 0)
    CASE pThing
        u = wu(aI1)
        rT = gt(u): rI = gi(u): rN! = gn!(u)
        IF rT = 0 THEN CALL Oops(w$(aI1) + " has no value")
    CASE pNamep: CALL Truth(gt(wu(aI1)) <> 0)
    CASE pRandom
        IF aN1! < 1 THEN CALL Oops("RANDOM wants 1 or more") ELSE CALL GiveNum(INT(RND * INT(aN1!)))
    CASE pSum: CALL GiveNum(aN1! + aN2!)
    CASE pDifference: CALL GiveNum(aN1! - aN2!)
    CASE pProduct: CALL GiveNum(aN1! * aN2!)
    CASE pQuotient
        IF aN2! = 0 THEN CALL Oops("Can't divide by zero") ELSE CALL GiveNum(aN1! / aN2!)
    CASE pRemainder
        IF aN2! = 0 THEN CALL Oops("Can't divide by zero") ELSE CALL GiveNum(aN1! - aN2! * FIX(aN1! / aN2!))
    CASE pPower
        IF aN1! < 0 AND aN2! <> INT(aN2!) THEN
            CALL Oops("POWER can't do that with a number below 0")
        ELSEIF aN1! = 0 AND aN2! < 0 THEN
            CALL Oops("Can't divide by zero")
        ELSE
            CALL GiveNum(aN1! ^ aN2!)
        END IF
    CASE pSqrt
        IF aN1! < 0 THEN CALL Oops("SQRT wants 0 or more") ELSE CALL GiveNum(SQR(aN1!))
    CASE pAbs: CALL GiveNum(ABS(aN1!))
    CASE pInt: CALL GiveNum(FIX(aN1!))
    CASE pRound: CALL GiveNum(SGN(aN1!) * INT(ABS(aN1!) + .5))
    CASE pSin: CALL GiveNum(SinD!(aN1!))
    CASE pCos: CALL GiveNum(SinD!(aN1! + 90))
    CASE pTan
        r! = SinD!(aN1! + 90)
        IF r! = 0 THEN CALL Oops("TAN has no value there") ELSE CALL GiveNum(SinD!(aN1!) / r!)
    CASE pArctan: CALL GiveNum(ATN(aN1!) / RAD!)
    CASE pAnd
        n = IsTrue(aT1, aI1, aN1!): IF halt THEN EXIT SUB
        CALL Truth(IsTrue(aT2, aI2, aN2!) AND n)
    CASE pOr
        n = IsTrue(aT1, aI1, aN1!): IF halt THEN EXIT SUB
        CALL Truth(IsTrue(aT2, aI2, aN2!) OR n)
    CASE pNot: CALL Truth(NOT IsTrue(aT1, aI1, aN1!))
    CASE pTrue: CALL Truth(-1)
    CASE pFalse: CALL Truth(0)
    CASE pPick
        IF aT1 = VLIST THEN n = ListCount(aI1) ELSE n = LEN(ValText$(aT1, aI1, aN1!, 0))
        IF n = 0 THEN CALL Oops("PICK has nothing to pick from") ELSE CALL PickItem(INT(RND * n) + 1, aT1, aI1, aN1!)
    END SELECT
END SUB

' the nth item of a list, or letter of a word
SUB PickItem (n, t, i, n!)
    DIM j, k, a$
    IF t = VLIST THEN
        j = i + 1
        FOR k = 2 TO n: j = ItemNext(j): NEXT
        CALL ItemAt(j)
    ELSE
        a$ = ValText$(t, i, n!, 0)
        CALL GiveText(MID$(a$, n, 1))
    END IF
END SUB

' a word; one that looks like a number is a number
SUB GiveText (a$)
    IF IsNum(a$, 1) THEN CALL GiveNum(VAL(a$)) ELSE rI = Intern(a$): rT = VWORD
END SUB

' ---- words, lists and text ------------------------------------------------------------------------------------------------

SUB DoWords (id)
    DIM n, j, e, a$, b$
    SELECT CASE id
    CASE pPrint: CALL Emit(ValText$(aT1, aI1, aN1!, 0)): CALL EmitLine
    CASE pShow: CALL Emit(ValText$(aT1, aI1, aN1!, -1)): CALL EmitLine
    CASE pType: CALL Emit(ValText$(aT1, aI1, aN1!, 0))
    CASE pCt: nlog = 0: CALL RestoreText
    CASE pFirst, pLast, pBf, pBl
        IF aT1 = VLIST THEN
            n = ListCount(aI1)
        ELSE
            a$ = ValText$(aT1, aI1, aN1!, 0): n = LEN(a$)
        END IF
        IF n = 0 THEN CALL Oops(pn$(id) + " doesn't like an empty word or list"): EXIT SUB
        IF id = pFirst THEN CALL PickItem(1, aT1, aI1, aN1!): EXIT SUB
        IF id = pLast THEN CALL PickItem(n, aT1, aI1, aN1!): EXIT SUB
        IF aT1 <> VLIST THEN
            IF id = pBf THEN CALL GiveText(MID$(a$, 2)) ELSE CALL GiveText(LEFT$(a$, n - 1))
            EXIT SUB
        END IF
        CALL ListBegin
        j = aI1 + 1: e = aI1 + ti(aI1)
        IF id = pBf THEN j = ItemNext(j): n = n + 1
        DO WHILE n > 1 AND j < e
            CALL ItemAt(j): CALL CopyItem(j)
            j = ItemNext(j): n = n - 1
        LOOP
        CALL ListEnd
    CASE pItem
        IF aT2 = VLIST THEN n = ListCount(aI2) ELSE n = LEN(ValText$(aT2, aI2, aN2!, 0))
        IF aN1! < 1 OR aN1! > n THEN CALL Oops("ITEM: there is no item " + Num$(aN1!)) ELSE CALL PickItem(INT(aN1!), aT2, aI2, aN2!)
    CASE pCount
        IF aT1 = VLIST THEN CALL GiveNum(ListCount(aI1)) ELSE CALL GiveNum(LEN(ValText$(aT1, aI1, aN1!, 0)))
    CASE pWord
        a$ = ValText$(aT1, aI1, aN1!, 0) + ValText$(aT2, aI2, aN2!, 0)
        IF LEN(a$) > 1000 THEN CALL Oops("That word is too long") ELSE CALL GiveText(a$)
    CASE pSentence
        CALL ListBegin
        CALL ListJoin(aT1, aI1, aN1!): CALL ListJoin(aT2, aI2, aN2!)
        CALL ListEnd
    CASE pList
        CALL ListBegin
        CALL ListAdd(aT1, aI1, aN1!): CALL ListAdd(aT2, aI2, aN2!)
        CALL ListEnd
    CASE pFput
        CALL ListBegin
        CALL ListAdd(aT1, aI1, aN1!): CALL ListJoin(aT2, aI2, aN2!)
        CALL ListEnd
    CASE pLput
        CALL ListBegin
        CALL ListJoin(aT2, aI2, aN2!): CALL ListAdd(aT1, aI1, aN1!)
        CALL ListEnd
    CASE pEmptyp
        IF aT1 = VLIST THEN CALL Truth(ti(aI1) = 1) ELSE CALL Truth(aT1 = VWORD AND w$(aI1) = "")
    CASE pEqualp: CALL Truth(Same(aT1, aI1, aN1!, aT2, aI2, aN2!))
    CASE pMemberp
        IF aT2 = VLIST THEN
            j = aI2 + 1: e = aI2 + ti(aI2): n = 0
            DO WHILE j < e AND n = 0
                CALL ItemAt(j)
                n = Same(aT1, aI1, aN1!, rT, rI, rN!)
                j = ItemNext(j)
            LOOP
            CALL Truth(n)
        ELSE
            a$ = UCASE$(ValText$(aT2, aI2, aN2!, 0)): b$ = UCASE$(ValText$(aT1, aI1, aN1!, 0))
            CALL Truth(INSTR(a$, b$) > 0)
        END IF
    CASE pNumberp
        IF aT1 = VWORD THEN CALL Truth(IsNum(w$(aI1), 1)) ELSE CALL Truth(aT1 = VNUM)
    CASE pWordp: CALL Truth(aT1 <> VLIST)
    CASE pListp: CALL Truth(aT1 = VLIST)
    CASE pChar
        IF aN1! < 32 OR aN1! >= 127 THEN CALL Oops("CHAR wants 32 to 126") ELSE CALL GiveText(CHR$(INT(aN1!)))
    CASE pAscii
        IF w$(aI1) = "" THEN CALL Oops("ASCII wants a letter") ELSE CALL GiveNum(ASC(w$(aI1)))
    CASE pUppercase: rT = VWORD: rI = wu(aI1)
    CASE pReadlist, pReadword
        CALL ShowTurtles
        IF ocol > 1 THEN CALL EmitLine
        a$ = GetLine$("> ")
        lastf = FRAMES
        IF reqflip THEN reqflip = 0: CALL Oops("Stopped"): EXIT SUB
        IF id = pReadword THEN
            CALL GiveText(a$)
        ELSE
            e = nb: nb = 0: j = nt + 1
            CALL Tokenize("[" + a$ + "]")
            IF nb > 0 THEN CALL Oops("A [ has no ]")
            nb = e: rT = VLIST: rI = j
        END IF
    CASE pReadchar
        DO WHILE ah$ = "" AND halt = 0
            CALL FrameEnd
        LOOP
        IF halt = 0 THEN rI = Intern(LEFT$(ah$, 1)): rT = VWORD: ah$ = MID$(ah$, 2)
    END SELECT
END SUB

SUB CopyItem (p)
    DIM k
    FOR k = p TO ItemNext(p) - 1
        CALL Tok(tt(k), ti(k), tw(k), tn!(k))
    NEXT
END SUB
