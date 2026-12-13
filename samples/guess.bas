' GUESS.BAS - a structured program: SUB, FUNCTION, TYPE, SELECT CASE,
' DO...LOOP, INPUT and INKEY$ (keys from a v32kbd keyboard)
DECLARE SUB Banner (title$)
DECLARE FUNCTION Hint$ (guess%, secret%)
DECLARE FUNCTION Fact& (n%)

TYPE Player
    tries AS INTEGER
    best AS INTEGER
END TYPE

DIM SHARED p AS Player
CONST MAXTRIES = 7

Banner "NUMBER GUESSING"
INPUT "Your name"; nm$
PRINT "Hello, "; nm$; "! 5! is"; Fact&(5)
secret% = 42
p.best = 99
DO
    p.tries = 0
    DO
        p.tries = p.tries + 1
        INPUT "Guess (1-100)"; g%
        h$ = Hint$(g%, secret%)
        PRINT h$
    LOOP UNTIL g% = secret% OR p.tries >= MAXTRIES
    IF p.tries < p.best THEN p.best = p.tries
    PRINT "Tries:"; p.tries; " best:"; p.best
    PRINT "Again (Y/N)? ";
    DO
        k$ = UCASE$(INKEY$)
    LOOP UNTIL k$ = "Y" OR k$ = "N"
    PRINT k$
LOOP WHILE k$ = "Y"
LINE INPUT "Last words: "; w$
PRINT "["; w$; "] length"; LEN(w$)
PRINT "Bye, "; nm$
END

SUB Banner (title$)
    LOCATE 1, 1
    PRINT STRING$(LEN(title$) + 4, "*")
    PRINT "* "; title$; " *"
    PRINT STRING$(LEN(title$) + 4, 42)
END SUB

FUNCTION Hint$ (guess%, secret%)
    SELECT CASE guess% - secret%
        CASE 0
            Hint$ = "Right!"
        CASE IS < -20, IS > 20
            Hint$ = "Way off"
        CASE -20 TO -1
            Hint$ = "Too low"
        CASE ELSE
            Hint$ = "Too high"
    END SELECT
END FUNCTION

FUNCTION Fact& (n%)
    IF n% <= 1 THEN Fact& = 1 ELSE Fact& = n% * Fact&(n% - 1)
END FUNCTION
