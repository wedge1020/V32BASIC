' card_files.bas -- CARDFILE$ and CARDFREE: the card's files and the room left (run on one card
' four times, then with no card, a blank card and another game's card)
'$SAVEID: 'V32BASIC card test'
DIM names$(0 TO 9)
s = CARDSTATE
PRINT "card"; s; "free"; CARDFREE
n = 0
DO
    f$ = CARDFILE$(n + 1)
    IF f$ = "" THEN EXIT DO
    names$(n) = f$
    n = n + 1
LOOP
PRINT n; "files";
FOR i = 0 TO n - 1
    PRINT " ["; names$(i); "]";
NEXT
PRINT
PRINT "past the end: ["; CARDFILE$(n + 1); "] ["; CARDFILE$(99); "]"
IF s = 2 OR s = 1 THEN
    IF n = 0 THEN
        free0 = CARDFREE
        SAVEDATA "alpha", 1, 2, 3
        SAVEDATA "beta", "text", 5
        SAVEDATA "a23456789012345678901x", 7
        PRINT "saved; used"; free0 - CARDFREE; "words"
        SAVEDATA "alpha", 9                         ' replaced: still one file, a smaller one
        PRINT "alpha again; free"; CARDFREE
    ELSEIF n = 3 THEN
        free0 = CARDFREE
        KILL "beta"
        PRINT "killed beta; freed"; CARDFREE - free0; "words"
    END IF
END IF
IF n = 2 THEN x$ = CARDFILE$(0)                     ' Illegal function call
