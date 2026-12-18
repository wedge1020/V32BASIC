' LOGO.BAS - V32LOGO: turtle graphics for Vircon32, after LogoWriter
' A v32kbd keyboard on gamepad port 2 (--kbd-port=1, the default) types commands; gamepad 1 picks
' them from a menu. README.md describes the language, the keys and how to build it
'$TITLE: 'V32LOGO'
'$VERSION: '1.0'
'$SAVEID: 'V32LOGO'
'$TONE: 'music/logo.tone'
'$PADKEYS: 'OFF'
DEFINT A-Z

' ---- sizes -----------------------------------------------------------------------------------
CONST MAXW = 4000                   ' words (names and texts)
CONST MAXT = 30000                  ' tokens: procedures, lists, the line being run
CONST MAXP = 150                    ' procedures
CONST MAXI = 8                      ' inputs of a procedure
CONST MAXS = 8000                   ' lines, stamps and labels on the page
CONST MAXL = 300                    ' lines of text on the flip side
CONST MAXV = 4000                   ' values saved while procedures run
CONST MAXDEPTH = 300                ' procedures inside procedures

' ---- kinds of token, and of value --------------------------------------------------------------
CONST TEND = 0, TNUM = 1, TQUO = 2, TVAR = 3, TNAME = 4, TLB = 5, TRB = 6, TOP = 7, TLP = 8, TRP = 9
CONST VNONE = 0, VNUM = 1, VWORD = 2, VLIST = 3
CONST OADD = 1, OSUB = 2, OMUL = 3, ODIV = 4, OEQ = 5, OLT = 6, OGT = 7, OLE = 8, OGE = 9, ONE = 10, ONEG = 11

' ---- why a run stops ---------------------------------------------------------------------------
CONST HSTOP = 1, HOUT = 2, HTAIL = 3, HERR = 4, HDONE = 5

' ---- words: text, its capitals, hash chain; what the word names ---------------------------------
DIM SHARED w$(MAXW), wu(MAXW), wh(MAXW), pm(MAXW), pr(MAXW), hh(511), nw, nw0, wfree
DIM SHARED gt(MAXW), gn!(MAXW), gi(MAXW)

' ---- tokens: kind; the operator, word or distance to the matching bracket; the word as typed ----
DIM SHARED tt(MAXT), ti(MAXT), tw(MAXT), tn!(MAXT), nt
DIM SHARED ct2(MAXT), ci2(MAXT), cw2(MAXT), cn2!(MAXT)
DIM SHARED wleft, wat, gcat, tbase, busy, runhi  ' room left; when to look for more (words.bi)
DIM SHARED bs(64), nb               ' open brackets

' ---- the interpreter ---------------------------------------------------------------------------
DIM SHARED ip, halt, rT, rI, rN!, oT, oI, oN!, errm$, needer, ctail, depth, curp, tailp, reps
DIM SHARED aT1, aI1, aN1!, aT2, aI2, aN2!, aT3, aI3, aN3!
DIM SHARED vT(400), vI(400), vN!(400), vsp
DIM SHARED kw(MAXV), kT(MAXV), kI(MAXV), kN!(MAXV), ksp
DIM SHARED wTrue, wFalse, wEmpty
DIM SHARED opp(11), opn$(11)

' ---- primitives and procedures --------------------------------------------------------------------
DIM SHARED pn$(200), pa$(200), pc(200), pt$(200), ph$(200), na(200), ak(200, 3)
DIM SHARED uw(MAXP), ub(MAXP), un(MAXP), ui(MAXP, MAXI), nu

' ---- the page: what was drawn, to draw it again -----------------------------------------------------
DIM SHARED sk(MAXS), sx!(MAXS), sy!(MAXS), ex!(MAXS), ey!(MAXS), sl!(MAXS), sa!(MAXS), sw(MAXS), sc(MAXS), sg!(MAXS)
DIM SHARED bx0(MAXS), by0(MAXS), bx1(MAXS), by1(MAXS), ns, messy, lastcol
DIM SHARED qx0, qx1, qy0, qy1       ' addresses of the boxes' arrays, for the search in assembly
DIM SHARED cb, bgc, bgn, edge, spd, cols(15)

' ---- turtles -----------------------------------------------------------------------------------------
DIM SHARED tx!(3), ty!(3), th!(3), tp(3), tc(3), tcn(3), tz(3), tv(3), ts(3), tsz!(3), tls!(3), ta(3), who, tdirty, tskip
DIM SHARED od(3), ox0(3), oy0(3), ox1(3), oy1(3)

' ---- the screen's text -------------------------------------------------------------------------------
DIM SHARED scrn, orow, ocol, lg$(23), lgc(23), nlog, cy, lastf, runs, ah$
DIM SHARED il$, ic, hist$(20), nh, hpos, palon, ptab, pit(10), paldirty, ilast$, iblink
DIM SHARED pe(10), phold(10), reqflip, defmode
DIM SHARED src$(MAXL), nsrc, er, et, eshown$(19), editing, cut$, pend$, instr

' ---- the sounds ------------------------------------------------------------------------------------------
DIM SHARED sndmove, sndpick, sndoops, inst(3), voice

CONST SOLID = 100                   ' the sprite of one white pixel
CONST SHEET = TEXTURE("gfx/shapes.png")
CONST PI! = 3.14159265#, RAD! = .0174532925#

sndmove = TONE("move"): sndpick = TONE("pick"): sndoops = TONE("oops")
inst(0) = TONE("piano"): inst(1) = TONE("flute"): inst(2) = TONE("organ"): inst(3) = TONE("bell")
FOR i = 0 TO 7: SPRITEDEF i, SHEET, (i * 32, 0)-(i * 32 + 31, 31), (16, 16): NEXT
SPRITEDEF SOLID, SHEET, (4, 44)-(4, 44)
qx0 = VARPTR(bx0(0)): qx1 = VARPTR(bx1(0)): qy0 = VARPTR(by0(0)): qy1 = VARPTR(by1(0))
RANDOMIZE TIMER

CALL InitWords
CALL InitColours
CALL InitTurtles
COLOR 15, RGB(22, 26, 46)
scrn = -1
CALL SetScreen(0)
CALL Say("V32LOGO - type a command, such as FD 50, or HELP. F2 flips the page.", 14)
CALL Say("On the gamepad any button opens the menu: A picks, START runs.", 11)
CALL ShowTurtles

DO
    l$ = GetLine$("? ")
    IF reqflip THEN
        reqflip = 0
        CALL EditPage("")
    ELSEIF UCASE$(NextWord$(LTRIM$(l$))) = "TO" THEN
        CALL DefineHere(l$)
    ELSEIF l$ <> "" THEN
        CALL RunLine(l$)
    END IF
    DO WHILE pend$ <> ""                                ' LOAD found a STARTUP
        l$ = pend$: pend$ = ""
        CALL RunLine(l$)
    LOOP
LOOP

'$INCLUDE: 'prims.bi'
'$INCLUDE: 'words.bi'
'$INCLUDE: 'turtle.bi'
'$INCLUDE: 'eval.bi'
'$INCLUDE: 'commands.bi'
'$INCLUDE: 'panel.bi'
'$INCLUDE: 'flipside.bi'
'$INCLUDE: 'pages.bi'
