' turtle.bi - V32LOGO: the page (a list of what was drawn) and the turtles over it
'
' The console keeps its picture from frame to frame but a program cannot read it back, so a
' turtle is taken off the page by painting its box and drawing again whatever crosses it.

SUB InitColours
    DIM i, r, g, b
    RESTORE ColourData
    FOR i = 0 TO 15: READ r, g, b: cols(i) = RGB(r, g, b): NEXT
END SUB

ColourData:
DATA 0,0,0, 40,70,255, 0,200,60, 0,210,230, 235,40,40, 230,60,220, 255,235,60, 255,255,255
DATA 160,100,50, 225,185,130, 30,120,50, 110,235,200, 255,140,120, 140,70,200, 255,150,30, 150,155,165

SUB InitTurtles
    DIM t
    FOR t = 0 TO 3
        tx!(t) = 0: ty!(t) = 0: th!(t) = 0: tp(t) = 1: tz(t) = 1: tv(t) = (t = 0): ts(t) = 0
        tcn(t) = VAL(MID$("2463", t + 1, 1)): tc(t) = cols(tcn(t)): tsz!(t) = 1: tls!(t) = 1: ta(t) = (t = 0)
    NEXT
    who = 0: edge = 0: spd = 0: bgc = cols(0): bgn = 0: tdirty = -1: ns = 0: messy = 0: lastcol = 0
END SUB

' the next thing on the page, after number i, whose box meets (x0, y0)-(x1, y1); 0: no more.
' In assembly: a full page is 8000 boxes, 9 cycles each, so a search is a quarter of a frame.
FUNCTION NextHit (i, x0, y0, x1, y1)
    DIM k, n, a, b, c, d
    k = i: n = ns: a = x1: b = x0: c = y1: d = y0
    ASM "mov R1, {k}", "mov R2, {n}", "mov R3, {a}", "mov R4, {qx0}", "mov R6, {b}", "mov R7, {c}", "mov R8, {d}", "_nh_next:", "iadd R1, 1", "mov R5, R1", "igt R5, R2", "jt R5, _nh_none", "mov R5, R4", "iadd R5, R1", "mov R5, [R5]", "igt R5, R3", "jt R5, _nh_next", "mov R5, {qx1}", "iadd R5, R1", "mov R5, [R5]", "ilt R5, R6", "jt R5, _nh_next", "mov R5, {qy0}", "iadd R5, R1", "mov R5, [R5]", "igt R5, R7", "jt R5, _nh_next", "mov R5, {qy1}", "iadd R5, R1", "mov R5, [R5]", "ilt R5, R8", "jt R5, _nh_next", "jmp _nh_out", "_nh_none:", "mov R1, 0", "_nh_out:", "mov {k}, R1"
    NextHit = k
END FUNCTION

' draws thing i of the page, cut at the edges of the drawing's part of the screen
SUB DrawThing (i)
    DIM x!, y!, x2!, y2!, w, l!, dx!, dy!, yb!, t0!, t1!, q!, h!
    SELECT CASE sk(i)
    CASE 0                                              ' a line
        x! = sx!(i): y! = sy!(i): w = sw(i): l! = sl!(i)
        IF bx0(i) < 0 OR by0(i) < 0 OR bx1(i) > 639 OR by1(i) > cb THEN
            ' Liang and Barsky: the part of the line from t0 to t1 is inside
            dx! = ex!(i) - x!: dy! = ey!(i) - y!: yb! = cb - w / 2: h! = w / 2
            t0! = 0: t1! = 1
            IF dx! = 0 THEN
                IF x! < 0 OR x! > 639 THEN EXIT SUB
            ELSE
                q! = -x! / dx!: x2! = (639 - x!) / dx!
                IF q! > x2! THEN SWAP q!, x2!
                IF q! > t0! THEN t0! = q!
                IF x2! < t1! THEN t1! = x2!
            END IF
            IF dy! = 0 THEN
                IF y! < -h! OR y! > yb! THEN EXIT SUB
            ELSE
                q! = (-h! - y!) / dy!: y2! = (yb! - y!) / dy!
                IF q! > y2! THEN SWAP q!, y2!
                IF q! > t0! THEN t0! = q!
                IF y2! < t1! THEN t1! = y2!
            END IF
            IF t0! >= t1! THEN EXIT SUB
            x2! = x! + dx! * t1!: y2! = y! + dy! * t1!
            x! = x! + dx! * t0!: y! = y! + dy! * t0!
            l! = l! * (t1! - t0!)
        ELSE
            x2! = ex!(i): y2! = ey!(i)
        END IF
        h! = (w - 1) / 2
        IF sg!(i) = 1 THEN                              ' level
            IF x2! < x! THEN x! = x2!
            SPRITE SOLID, (x! + .5, y! - h! + .5), l! + 1, w, , sc(i)
        ELSEIF sg!(i) = 2 THEN                          ' upright
            IF y2! < y! THEN y! = y2!
            SPRITE SOLID, (x! - h! + .5, y! + .5), w, l! + 1, , sc(i)
        ELSE
            IF w > 1 THEN x! = x! + SIN(sa!(i)) * h!: y! = y! - COS(sa!(i)) * h!
            SPRITE SOLID, (x! + .5, y! + .5), l! + 1, w, sa!(i), sc(i)
        END IF
    CASE 1                                              ' a stamp
        IF by1(i) <= cb + 9 * sg!(i) THEN SPRITE sw(i), (sx!(i), sy!(i)), sg!(i), , sa!(i), sc(i)
    CASE 2                                              ' a label
        IF by1(i) <= cb THEN DRAWTEXT (sx!(i), sy!(i)), w$(sw(i)), sg!(i), sc(i)
    CASE 3                                              ' a dot
        IF by1(i) <= cb THEN SPRITE SOLID, (bx0(i), by0(i)), sw(i), , , sc(i)
    END SELECT
END SUB

' puts a new thing on the page; its box and shape are set by the callers below
FUNCTION NewThing (kind, t)
    IF ns >= MAXS THEN
        CALL Oops("The page is full: CLEAN or CS empties it")
        EXIT FUNCTION
    END IF
    ns = ns + 1
    sk(ns) = kind: sc(ns) = tc(t): sg!(ns) = 0
    IF lastcol <> 0 AND lastcol <> tc(t) THEN messy = messy OR 1
    lastcol = tc(t)
    tdirty = -1
    NewThing = ns
END FUNCTION

' the line i, from its start to Logo's x y
SUB LineTo (i, x!, y!)
    DIM dx!, dy!, m
    ex!(i) = 320 + x!: ey!(i) = 142 - y!
    dx! = ex!(i) - sx!(i): dy! = ey!(i) - sy!(i)
    sl!(i) = SQR(dx! * dx! + dy! * dy!)
    sg!(i) = 0
    IF ABS(dy!) < .01 THEN
        sg!(i) = 1: sa!(i) = 0
    ELSEIF ABS(dx!) < .01 THEN
        sg!(i) = 2: sa!(i) = PI! / 2
    ELSE
        sa!(i) = ATN(dy! / dx!): IF dx! < 0 THEN sa!(i) = sa!(i) + PI!
    END IF
    m = sw(i) / 2 + 2
    IF dx! >= 0 THEN bx0(i) = Clamp(sx!(i)) - m: bx1(i) = Clamp(ex!(i)) + m ELSE bx0(i) = Clamp(ex!(i)) - m: bx1(i) = Clamp(sx!(i)) + m
    IF dy! >= 0 THEN by0(i) = Clamp(sy!(i)) - m: by1(i) = Clamp(ey!(i)) + m ELSE by0(i) = Clamp(ey!(i)) - m: by1(i) = Clamp(sy!(i)) + m
END SUB

FUNCTION Clamp (v!)
    IF v! < -30000 THEN
        Clamp = -30000
    ELSEIF v! > 30000 THEN
        Clamp = 30000
    ELSE
        Clamp = INT(v!)
    END IF
END FUNCTION

' does this walk only make the page's last line longer? Then it needs no line of its own: a turtle
' that goes FD 1 for ever does not fill the page
FUNCTION GoesOn (t, x!, y!)
    DIM dx!, dy!, ax!, ay!
    IF ns = 0 THEN EXIT FUNCTION
    IF sk(ns) <> 0 OR sw(ns) <> tz(t) OR sc(ns) <> tc(t) OR sl!(ns) = 0 THEN EXIT FUNCTION
    IF ex!(ns) <> 320 + tx!(t) OR ey!(ns) <> 142 - ty!(t) THEN EXIT FUNCTION
    dx! = ex!(ns) - sx!(ns): dy! = ey!(ns) - sy!(ns)
    ax! = x! - tx!(t): ay! = ty!(t) - y!
    IF dx! * ax! + dy! * ay! <= 0 THEN EXIT FUNCTION
    GoesOn = ABS(dx! * ay! - dy! * ax!) < .02 * sl!(ns)
END FUNCTION

' one straight walk of turtle t to x y, with its pen; at a speed, step by step
SUB Walk (t, x!, y!)
    DIM i, k, n, x0!, y0!, l!
    x0! = tx!(t): y0! = ty!(t)
    IF tp(t) THEN
        IF GoesOn(t, x!, y!) THEN
            i = ns: tdirty = -1
        ELSE
            i = NewThing(0, t)
            IF i = 0 THEN EXIT SUB
            sx!(i) = 320 + x0!: sy!(i) = 142 - y0!: sw(i) = tz(t)
        END IF
    END IF
    IF spd > 0 AND tv(t) THEN
        l! = SQR((x! - x0!) * (x! - x0!) + (y! - y0!) * (y! - y0!))
        n = INT(l! / spd)
        FOR k = 1 TO n
            tx!(t) = x0! + (x! - x0!) * k / (n + 1): ty!(t) = y0! + (y! - y0!) * k / (n + 1)
            IF i THEN CALL LineTo(i, tx!(t), ty!(t)): CALL DrawThing(i)
            tdirty = -1
            CALL FrameEnd
            IF halt THEN EXIT SUB
        NEXT
    END IF
    tx!(t) = x!: ty!(t) = y!
    IF i THEN CALL LineTo(i, x!, y!): CALL DrawThing(i)
    tdirty = -1
END SUB

' turtle t goes to x y, minding the edges of the page
SUB Go (t, gx!, gy!)
    DIM x!, y!, dx!, dy!, k!, q!, n, side
    x! = gx!: y! = gy!
    IF ABS(x!) > 1000000 OR ABS(y!) > 1000000 THEN CALL Oops("That is too far away"): EXIT SUB
    IF edge = 0 THEN CALL Walk(t, x!, y!): EXIT SUB
    IF ABS(tx!(t)) > 320 OR ABS(ty!(t)) > 142 THEN      ' it was outside when the edges went up
        tx!(t) = 0: ty!(t) = 0: tdirty = -1
    END IF
    dx! = x! - tx!(t): dy! = y! - ty!(t)
    FOR n = 1 TO 500
        IF ABS(tx!(t) + dx!) <= 320 AND ABS(ty!(t) + dy!) <= 142 THEN
            CALL Walk(t, tx!(t) + dx!, ty!(t) + dy!)
            EXIT SUB
        END IF
        k! = 1: side = 0                                ' how much of the way to the first edge
        IF dx! > 0 THEN q! = (320 - tx!(t)) / dx!: IF q! < k! THEN k! = q!: side = 1
        IF dx! < 0 THEN q! = (-320 - tx!(t)) / dx!: IF q! < k! THEN k! = q!: side = 1
        IF dy! > 0 THEN q! = (142 - ty!(t)) / dy!: IF q! < k! THEN k! = q!: side = 2
        IF dy! < 0 THEN q! = (-142 - ty!(t)) / dy!: IF q! < k! THEN k! = q!: side = 2
        IF k! > 0 THEN CALL Walk(t, tx!(t) + dx! * k!, ty!(t) + dy! * k!)
        IF halt <> 0 OR edge = 2 THEN EXIT SUB          ' FENCE stays there
        dx! = dx! * (1 - k!): dy! = dy! * (1 - k!)
        IF side = 1 THEN tx!(t) = -SGN(dx!) * 320 ELSE ty!(t) = -SGN(dy!) * 142
    NEXT
END SUB

FUNCTION SinD! (a!)
    DIM h!
    h! = a! - 360 * INT(a! / 360)
    IF h! = 0 OR h! = 180 THEN EXIT FUNCTION            ' exactly: a square closes
    IF h! = 90 THEN SinD! = 1: EXIT FUNCTION
    IF h! = 270 THEN SinD! = -1: EXIT FUNCTION
    SinD! = SIN(h! * RAD!)
END FUNCTION

SUB Turn (t, d!)
    DIM a!, k, n
    a! = th!(t) + d!
    IF spd > 0 AND tv(t) THEN
        n = INT(ABS(d!) / (spd * 2))
        IF n > 180 THEN n = 180
        FOR k = 1 TO n
            th!(t) = a! - d! + d! * k / (n + 1)
            tdirty = -1
            CALL FrameEnd
            IF halt THEN EXIT SUB
        NEXT
    END IF
    th!(t) = a! - 360 * INT(a! / 360)
    tdirty = -1
END SUB

SUB ArcOf (t, deg!, r!)
    DIM n, k, i, a!, x0!, y0!, x!, y!
    IF r! = 0 OR deg! = 0 THEN EXIT SUB
    IF deg! > 360 THEN deg! = 360
    IF deg! < -360 THEN deg! = -360
    n = INT(SQR(ABS(r!)) * 4 * ABS(deg!) / 360) + 3
    IF n > 90 THEN n = 90
    a! = th!(t)
    x0! = tx!(t) + SinD!(a!) * r!: y0! = ty!(t) + SinD!(a! + 90) * r!
    FOR k = 1 TO n
        a! = th!(t) + deg! * k / n
        x! = tx!(t) + SinD!(a!) * r!: y! = ty!(t) + SinD!(a! + 90) * r!
        IF tp(t) THEN
            i = NewThing(0, t): IF i = 0 THEN EXIT SUB
            sx!(i) = 320 + x0!: sy!(i) = 142 - y0!: sw(i) = tz(t)
            CALL LineTo(i, x!, y!): CALL DrawThing(i)
        END IF
        x0! = x!: y0! = y!
    NEXT
END SUB

FUNCTION ShapeAngle! (t)
    IF ts(t) < 4 THEN ShapeAngle! = th!(t) * RAD!       ' the cat, star, heart and ball stay upright
END FUNCTION

SUB StampIt (t)
    DIM i, r
    i = NewThing(1, t): IF i = 0 THEN EXIT SUB
    sx!(i) = 320 + tx!(t): sy!(i) = 142 - ty!(t): sw(i) = ts(t): sg!(i) = tsz!(t): sa!(i) = ShapeAngle!(t)
    r = 23 * tsz!(t) + 2
    bx0(i) = Clamp(sx!(i)) - r: bx1(i) = Clamp(sx!(i)) + r: by0(i) = Clamp(sy!(i)) - r: by1(i) = Clamp(sy!(i)) + r
    CALL DrawThing(i)
END SUB

SUB LabelIt (t, a$)
    DIM i
    IF a$ = "" THEN EXIT SUB
    i = NewThing(2, t): IF i = 0 THEN EXIT SUB
    sw(i) = Intern(a$): sg!(i) = tls!(t)
    sx!(i) = INT(320 + tx!(t)): sy!(i) = INT(142 - ty!(t))
    bx0(i) = Clamp(sx!(i)): bx1(i) = Clamp(sx!(i) + LEN(a$) * 10 * tls!(t)) + 1
    by0(i) = Clamp(sy!(i)): by1(i) = Clamp(sy!(i) + 20 * tls!(t)) + 1
    CALL DrawThing(i)
END SUB

SUB DotIt (t)
    DIM i
    i = NewThing(3, t): IF i = 0 THEN EXIT SUB
    sw(i) = tz(t)
    bx0(i) = Clamp(320.5 + tx!(t) - (tz(t) - 1) / 2): by0(i) = Clamp(142.5 - ty!(t) - (tz(t) - 1) / 2)
    bx1(i) = bx0(i) + tz(t) - 1: by1(i) = by0(i) + tz(t) - 1
    CALL DrawThing(i)
END SUB

' takes the turtles off the page and draws them where they are now
SUB ShowTurtles
    DIM t, i, x!, y!, r
    IF tdirty = 0 OR scrn = 1 THEN EXIT SUB
    FOR t = 0 TO 3
        IF od(t) THEN LINE (ox0(t), oy0(t))-(ox1(t), oy1(t)), bgc, BF
    NEXT
    FOR t = 0 TO 3
        IF od(t) THEN
            i = NextHit(0, ox0(t), oy0(t), ox1(t), oy1(t))
            IF i THEN messy = messy OR 2
            DO WHILE i
                CALL DrawThing(i)
                i = NextHit(i, ox0(t), oy0(t), ox1(t), oy1(t))
            LOOP
            od(t) = 0
        END IF
    NEXT
    FOR t = 0 TO 3
        IF tv(t) THEN
            x! = 320 + tx!(t): y! = 142 - ty!(t): r = 23 * tsz!(t) + 2
            ' nothing cuts a sprite at the text's edge: a turtle that would cross it is not drawn
            IF y! + 14 * tsz!(t) <= cb AND y! > -r AND x! > -r AND x! < 640 + r THEN
                SPRITE ts(t), (x!, y!), tsz!(t), , ShapeAngle!(t), tc(t)
                od(t) = -1
                ox0(t) = Inside(x! - r, 639): ox1(t) = Inside(x! + r, 639)
                oy0(t) = Inside(y! - r, cb): oy1(t) = Inside(y! + r, cb)
            END IF
        END IF
    NEXT
    tdirty = 0
END SUB

FUNCTION Inside (v!, top)
    IF v! < 0 THEN EXIT FUNCTION
    IF v! > top THEN Inside = top ELSE Inside = INT(v!)
END FUNCTION

' draws the whole page: on a clean background, or (settle) over itself, to put the colours back
' in order where lines cross after a turtle walked over them
SUB Repaint (settle)
    DIM t, i
    IF scrn = 1 THEN EXIT SUB
    IF settle THEN
        FOR t = 0 TO 3
            IF od(t) THEN LINE (ox0(t), oy0(t))-(ox1(t), oy1(t)), bgc, BF
        NEXT
    ELSE
        LINE (0, 0)-(639, cb), bgc, BF
    END IF
    FOR t = 0 TO 3: od(t) = 0: NEXT
    FOR i = 1 TO ns
        CALL DrawThing(i)
        IF (i AND 15) = 0 THEN CALL Breathe
    NEXT
    messy = messy AND 1: tdirty = -1
    CALL ShowTurtles
END SUB

' a long job gives the frame back before the console takes it, so that no key is lost
SUB Breathe
    ASM "in R0, TIM_CycleCounter", "mov {cy}, R0"
    IF cy > 190000 THEN VSYNC
END SUB
