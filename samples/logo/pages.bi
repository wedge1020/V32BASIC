' pages.bi - V32LOGO: the Page and Sound menus: pages on the memory card and in the cartridge, HELP, notes

SUB DoPage (id, u)
    DIM i, k, n, n$, a$
    SELECT CASE id
    CASE pFlip: CALL EditPage(""): halt = HDONE
    CASE pEdit
        n$ = UCASE$(w$(aI1))
        IF n$ = "" OR INSTR(n$, " ") > 0 THEN CALL Oops("EDIT wants a name: EDIT " + CHR$(34) + "SQUARE"): EXIT SUB
        CALL EditPage(n$): halt = HDONE
    CASE pPages: CALL ListPages
    CASE pSave: CALL SavePage(UCASE$(w$(aI1)))
    CASE pLoad: CALL LoadPage(UCASE$(w$(aI1)))
    CASE pErpage
        n$ = UCASE$(w$(aI1))
        IF n$ = "" OR LEN(n$) > 23 THEN CALL Oops("There is no page " + n$): EXIT SUB
        IF FILEEXISTS(n$) THEN KILL n$: CALL Say(n$ + " erased", 10) ELSE CALL Oops("There is no page " + n$ + " on the memory card")
    CASE pNewpage                                       ' the names go too
        CALL Unbind(0)
        FOR i = 1 TO nw: gt(i) = 0: NEXT
        CALL ClearPage
        CALL DefineAll
        halt = HDONE
    CASE pPots
        IF nu = 0 THEN CALL Say("There are no procedures yet: FLIP, or type TO SQUARE", 11): EXIT SUB
        FOR i = 1 TO nu
            a$ = w$(uw(i))
            FOR k = 1 TO un(i): a$ = a$ + " :" + w$(ui(i, k)): NEXT
            CALL Emit(a$ + "   ")
        NEXT
        CALL EmitLine
    CASE pErase
        n$ = UCASE$(w$(aI1))
        IF pr(wu(Intern(n$))) = 0 THEN CALL Oops("There is no procedure " + n$): EXIT SUB
        CALL RemoveDef(n$)
        CALL DefineAll
        halt = HDONE
    CASE pHelp
        IF tt(ip) = TQUO THEN
            i = ti(ip): ip = ip + 1
            CALL HelpOn(wu(i))
        ELSE
            CALL HelpAll
        END IF
    CASE pSs: CALL SetScreen(0)
    CASE pTs: CALL SetScreen(1)
    CASE pFs: CALL SetScreen(2)
    CASE pNote
        IF aN1! < 0 OR aN1! > 127 THEN CALL Oops("A note is 0 to 127: 60 is middle C"): EXIT SUB
        IF aN2! < 1 OR aN2! > 3600 THEN CALL Oops("A note lasts 1 to 3600"): EXIT SUB
        voice = voice MOD 4 + 1
        IF aN1! > 0 THEN SYNTHNOTE voice, inst(instr), INT(aN1!), INT(aN2!)
        FOR i = 1 TO INT(aN2!)
            CALL FrameEnd
            IF halt THEN EXIT FOR
        NEXT
    CASE pSetinstr
        IF aN1! < 0 OR aN1! >= 4 THEN CALL Oops("The instruments are 0 to 3") ELSE instr = INT(aN1!)
    CASE pSetmusic, pSetsfx
        IF aN1! < 0 OR aN1! >= 16 THEN CALL Oops("A volume is 0 to 15"): EXIT SUB
        IF id = pSetmusic THEN SYNTHVOLUME INT(aN1!), 1 ELSE SYNTHVOLUME INT(aN1!), 2
    CASE pPad
        IF aN1! < 0 OR aN1! >= 11 THEN CALL Oops("The buttons are 0 to 10") ELSE CALL Truth(PAD(INT(aN1!)))
    CASE pKeyp
        IF LEN(w$(aI1)) <> 1 THEN CALL Oops("KEYP wants one letter") ELSE CALL Truth(KEYDOWN(ASC(w$(aI1))))
    END SELECT
END SUB

' ---- help -------------------------------------------------------------------------------------------------

SUB HelpOn (u)
    DIM i, a$, b$
    i = pm(u)
    IF i = 0 THEN
        IF pr(u) THEN CALL Say(w$(u) + " is yours: EDIT " + CHR$(34) + w$(u) + " shows it", 11) ELSE CALL Oops("There is no " + w$(u))
        EXIT SUB
    END IF
    a$ = pn$(i)
    IF pa$(i) <> "" THEN a$ = a$ + ", " + pa$(i)
    CALL Say(a$ + ": " + ph$(i), 11)
    b$ = RTRIM$(pt$(i))
    IF b$ <> pn$(i) AND INSTR(b$, " ") > 0 AND RIGHT$(b$, 1) <> "[" AND RIGHT$(b$, 1) <> CHR$(34) THEN CALL Say("  for example " + b$, 11)
END SUB

SUB HelpAll
    DIM t, i, a$
    nlog = 0: lg$(0) = ""
    IF scrn = 1 THEN CALL RestoreText ELSE CALL SetScreen(1)
    FOR t = 1 TO 8
        a$ = LEFT$(TabName$(t) + ":         ", 9)
        FOR i = FirstOf(t) TO NPRIM
            IF pc(i) <> t THEN EXIT FOR
            IF LEN(a$) + LEN(pn$(i)) > 78 THEN CALL Say(a$, 11): a$ = "         "
            a$ = a$ + pn$(i) + " "
        NEXT
        CALL Say(a$, 11)
    NEXT
    CALL Say("HELP " + CHR$(34) + "FD tells about one. REPEAT 4 [FD 50 RT 90] draws a square.", 14)
    CALL Say("Gamepad: L R tabs, A picks, B deletes, START runs, X + d-pad changes a number,", 14)
    CALL Say("Y + d-pad moves the cursor and brings back older lines. B held stops a program.", 14)
    CALL Say("F2 or FLIP: write procedures. PAGES: examples. F3 or SS: back to the drawing.", 14)
END SUB

' ---- pages --------------------------------------------------------------------------------------------------

SUB ClearPage
    DIM i
    FOR i = 1 TO nsrc: src$(i) = "": NEXT
    nsrc = 0: er = 1: et = 1
END SUB

SUB ListPages
    DIM i, a$, n
    CALL Emit("In the cartridge:  ")
    RESTORE Examples
    DO
        READ a$
        IF a$ = "**" THEN EXIT DO
        IF LEFT$(a$, 1) = "*" THEN CALL Emit(MID$(a$, 2) + "  ")
    LOOP
    CALL EmitLine
    SELECT CASE CARDSTATE
    CASE 0: CALL Say("There is no memory card", 11)
    CASE 3: CALL Say("The memory card belongs to another game", 11)
    CASE ELSE
        CALL Emit("On the card:  ")
        i = 1
        DO
            a$ = CARDFILE$(i)
            IF a$ = "" THEN EXIT DO
            CALL Emit(a$ + "  ")
            i = i + 1
        LOOP
        IF i = 1 THEN CALL Emit("nothing yet: SAVE " + CHR$(34) + "NAME")
        CALL EmitLine
    END SELECT
END SUB

SUB SavePage (n$)
    DIM i, words
    IF n$ = "" OR LEN(n$) > 23 THEN CALL Oops("A page's name has 1 to 23 letters"): EXIT SUB
    SELECT CASE CARDSTATE
    CASE 0: CALL Oops("There is no memory card"): EXIT SUB
    CASE 3: CALL Oops("The memory card belongs to another game"): EXIT SUB
    END SELECT
    words = 10 + MAXL
    FOR i = 1 TO nsrc: words = words + LEN(src$(i)): NEXT
    IF NOT FILEEXISTS(n$) THEN
        IF CARDFILE$(16) <> "" THEN CALL Oops("The memory card holds 16 pages: ERPAGE one"): EXIT SUB
    END IF
    IF CARDFREE < words * 2 THEN CALL Oops("The memory card is full: ERPAGE a page"): EXIT SUB
    SAVEDATA n$, nsrc, src$()
    CALL Say(n$ + " saved", 10)
END SUB

SUB LoadPage (n$)
    DIM a$, found
    IF n$ = "" OR LEN(n$) > 23 THEN CALL Oops("There is no page " + n$): EXIT SUB
    IF FILEEXISTS(n$) THEN
        LOADDATA n$, nsrc, src$()
        found = -1: er = 1: et = 1
    ELSE
        RESTORE Examples
        DO
            READ a$
            IF a$ = "**" THEN EXIT DO
            IF a$ = "*" + n$ THEN
                found = -1
                CALL ClearPage
                DO
                    READ a$
                    IF LEFT$(a$, 1) = "*" THEN EXIT DO
                    CALL AddLine(Quoted$(a$))
                LOOP
                EXIT DO
            END IF
        LOOP
    END IF
    IF NOT found THEN CALL Oops("There is no page " + n$ + ": PAGES lists them"): EXIT SUB
    CALL DefineAll
    CALL Say(n$ + " is here: F2 shows its procedures", 10)
    IF pr(Intern("STARTUP")) THEN pend$ = "STARTUP"
    halt = HDONE
END SUB

' the cartridge's own pages: *name, then its lines (` is a quote); ** ends them
Examples:
DATA "*SHAPES"
DATA "TO SQUARE :SIZE", "  REPEAT 4 [FD :SIZE RT 90]", "END", ""
DATA "TO POLY :SIDES :SIZE", "  REPEAT :SIDES [FD :SIZE RT 360 / :SIDES]", "END", ""
DATA "TO STAR :SIZE", "  REPEAT 5 [FD :SIZE RT 144]", "END", ""
DATA "TO STARTUP", "  CS HT", "  FOR [N 3 9] [SETPC :N POLY :N 45]", "  PU SETXY -200 -40 PD SETPC 6 STAR 90", "  PU SETXY 130 -40 SETH 0 PD SETPC 3 SQUARE 80", "  PR [SQUARE 50   POLY 6 40   STAR 80]", "END"
DATA "*FLOWERS"
DATA "TO PETAL :SIZE", "  REPEAT 2 [REPEAT 9 [FD :SIZE RT 10] RT 90]", "END", ""
DATA "TO FLOWER :SIZE :COLOUR", "  SETPC :COLOUR", "  REPEAT 8 [PETAL :SIZE RT 45]", "  SETPC 6 SETPS 9 DOT SETPS 1", "END", ""
DATA "TO PLANT :X :COLOUR", "  PU SETXY :X -130 SETH 0 PD", "  SETPC 10 SETPS 3 FD 70 + RANDOM 100 SETPS 1", "  FLOWER 3 + RANDOM 4 :COLOUR", "END", ""
DATA "TO STARTUP", "  CS HT SETBG 1", "  FOR [X -260 260 65] [PLANT :X PICK [4 5 7 12 14]]", "END"
DATA "*TREE"
DATA "TO TREE :SIZE", "  IF :SIZE < 5 [STOP]", "  SETPS 1 + INT :SIZE / 14", "  IFELSE :SIZE < 14 [SETPC 2] [SETPC 8]", "  FD :SIZE", "  LT 28 TREE :SIZE * 0.74", "  RT 56 TREE :SIZE * 0.74", "  LT 28 PU BK :SIZE PD", "END", ""
DATA "TO STARTUP", "  CS HT PU SETXY 0 -135 PD", "  TREE 68", "END"
DATA "*SPIRAL"
DATA "TO SPIRAL :STEP :ANGLE", "  IF :STEP > 240 [STOP]", "  SETPC 1 + REMAINDER INT :STEP / 8 15", "  FD :STEP RT :ANGLE", "  SPIRAL :STEP + 2 :ANGLE", "END", ""
DATA "TO STARTUP", "  CS HT", "  SPIRAL 1 91", "  PR [Try SPIRAL 1 121 or SPIRAL 1 73]", "END"
DATA "*RACE"
DATA "; four turtles run; the first at the line wins", "TO STARTUP", "  CS PU MAKE `WINNER -1", "  TELL [0 1 2 3] ST SETSH 3 SETH 90 PU", "  FOR [T 0 3] [TELL :T SETXY -280 90 - 60 * :T]", "  WHILE [:WINNER < 0] [ROUND.OF.RACE]", "  PR SE :WINNER [is the fastest car]", "  TELL 0", "END", ""
DATA "TO ROUND.OF.RACE", "  FOR [T 0 3] [TELL :T FD RANDOM 8 IF XCOR > 280 [MAKE `WINNER :T]]", "  WAIT 1", "END"
DATA "*DRIVE"
DATA "; the d-pad steers, A draws a line", "TO STARTUP", "  CS WRAP SETSH 2 PU", "  PR [D-pad: steer. A: draw. X: new colour. Esc or B: stop]", "  FOREVER [DRIVE WAIT 1]", "END", ""
DATA "TO DRIVE", "  IF PAD 0 [LT 5]", "  IF PAD 1 [RT 5]", "  IF PAD 6 [SETPC 1 + RANDOM 15]", "  IFELSE PAD 4 [PD] [PU]", "  IFELSE PAD 2 [FD 5] [FD 2]", "END"
DATA "*TUNE"
DATA "TO PLAY :NOTES :TIME", "  IF EMPTYP :NOTES [STOP]", "  NOTE FIRST :NOTES :TIME", "  SETPC 1 + REMAINDER FIRST :NOTES 15", "  PU SETX XCOR + 22 SETY (FIRST :NOTES) * 8 - 520 SETPS 10 DOT", "  PLAY BF :NOTES :TIME", "END", ""
DATA "TO STARTUP", "  CS HT PU SETX -300", "  SETINSTR 0", "  PLAY [60 62 64 65 67 67 69 69 69 69 67] 14", "  PLAY [65 65 65 65 64 64 67 67 67 67 60] 14", "END"
DATA "**"
