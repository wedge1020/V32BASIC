' card.bas -- SAVEDATA and LOADDATA on the memory card (run twice on the same card)
'$SAVEID: 'V32BASIC card test'
DIM hi(1 TO 3) AS INTEGER, names$(2), grid!(1, 1)
PRINT "card"; CARDSTATE
IF NOT FILEEXISTS("scores") THEN
    PRINT "first run"
    hi(1) = 900: hi(2) = 450: hi(3) = 120
    names$(0) = "ANN": names$(1) = "BO": names$(2) = ""
    grid!(1, 1) = 2.5
    SAVEDATA "scores", hi(), names$(), grid!(), "v1", 3.25, LEN("abc") * 7
    SAVEDATA "temp", 1
    PRINT "saved"; CARDSTATE; FILEEXISTS("scores"); FILEEXISTS("temp")
    KILL "temp"
    PRINT "killed"; FILEEXISTS("temp")
    END
END IF
PRINT "second run"
LOADDATA "scores", hi(), names$(), grid!(), v$, f, n%
PRINT hi(1); hi(2); hi(3); "["; names$(0); ","; names$(1); ","; names$(2); "]"; grid!(1, 1)
PRINT v$; f; n%
LOADDATA "scores", hi()          ' fewer items than the file: fine
PRINT "again"; hi(3)
DIM small(1)
LOADDATA "scores", small()       ' saved with 3 elements: Subscript out of range
