' card_errors.bas -- one memory card error for each card state (run with no card, a blank card,
' this program's card and another game's card)
'$SAVEID: 'V32BASIC card test'
s = CARDSTATE
PRINT "card"; s; FILEEXISTS("scores")
IF s = 0 THEN SAVEDATA "x", 1           ' no card: Device unavailable
IF s = 1 THEN LOADDATA "scores", a$     ' saved as numbers: Type mismatch
IF s = 2 THEN LOADDATA "nothing", a     ' blank card: File not found
IF s = 3 THEN SAVEDATA "x", 1           ' another game's card: Permission denied
