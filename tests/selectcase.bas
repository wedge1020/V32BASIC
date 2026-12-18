' selectcase.bas -- SELECT CASE on an integer with constant CASEs (a C switch, a jump table) and
' the same CASEs forced to the chain of comparisons by an unreachable IS test: the results
' must be equal. Duplicates, a range of 257, an expression, a SINGLE and a string stay chains.
DECLARE FUNCTION Jump% (x%)
DECLARE FUNCTION Chain% (x%)
DECLARE FUNCTION Dup% (x%)
DECLARE FUNCTION Wide% (x%)
DECLARE FUNCTION Wide2% (x%)
DECLARE FUNCTION Calc% (x%)
DECLARE FUNCTION Flt% (x!)
DECLARE FUNCTION Word% (s$)
DECLARE SUB Flow ()
CONST K1 = 4, KNEG = -7

bad = 0: sum = 0
FOR x = -40 TO 60
    a = Jump(x): b = Chain(x)
    IF a <> b THEN bad = bad + 1: PRINT "differ at"; x; a; b
    sum = sum + a * (x + 41)
NEXT
PRINT "jump = chain, differences:"; bad; " checksum"; sum
FOR x = -8 TO 8
    PRINT Jump(x);
NEXT
PRINT
FOR x = 18 TO 34
    PRINT Jump(x);
NEXT
PRINT

' the first CASE that names a value wins
FOR x = 0 TO 7
    PRINT Dup(x);
NEXT
PRINT

bad = 0
FOR x = -3 TO 520
    IF Wide(x) <> Wide2(x) THEN bad = bad + 1
NEXT
PRINT "256 values and 257 values, differences (256 only):"; bad; Wide(0); Wide(255); Wide(256); Wide(300); Wide(500); Wide(-1)
FOR x = -21 TO -19
    PRINT Calc(x);
NEXT
PRINT Calc(20)
PRINT Flt(3); Flt(2.5); Flt(4); Flt(0); Word("b"); Word("bb")
Flow
END

FUNCTION Dup% (x%)
    SELECT CASE x%
    CASE 1, 2: r% = 1
    CASE 2, 3: r% = 2
    CASE 3 TO 6: r% = 3
    CASE 5: r% = 4
    CASE ELSE: r% = 0
    END SELECT
    Dup = r%
END FUNCTION

FUNCTION Wide% (x%)
    SELECT CASE x%
    CASE 0 TO 255: r% = 1
    CASE 300: r% = 2
    CASE 400, 500: r% = 3
    CASE ELSE: r% = 0
    END SELECT
    Wide = r%
END FUNCTION

FUNCTION Wide2% (x%)
    SELECT CASE x%
    CASE 0 TO 256: r% = 1
    CASE 300: r% = 2
    CASE 400, 500: r% = 3
    CASE ELSE: r% = 0
    END SELECT
    Wide2 = r%
END FUNCTION

FUNCTION Calc% (x%)
    SELECT CASE x%
    CASE 1: r% = 1
    CASE 2: r% = 2
    CASE -(2 + 3) * 4: r% = 3
    CASE 4: r% = 4
    CASE 20: r% = 5
    CASE ELSE: r% = 0
    END SELECT
    Calc = r%
END FUNCTION

FUNCTION Flt% (x!)
    SELECT CASE x
    CASE 1: r% = 1
    CASE 2: r% = 2
    CASE 3: r% = 3
    CASE 4: r% = 4
    CASE ELSE: r% = 0
    END SELECT
    Flt = r%
END FUNCTION

FUNCTION Word% (s$)
    SELECT CASE s$
    CASE "a": r% = 1
    CASE "b": r% = 2
    CASE "c": r% = 3
    CASE "d": r% = 4
    CASE ELSE: r% = 0
    END SELECT
    Word = r%
END FUNCTION

FUNCTION Jump% (x%)
    r% = 0
    SELECT CASE x%
    CASE 1: r% = 1
    CASE 2, 3: r% = 2
    CASE K1: r% = 3                   ' a CONST
    CASE 5 TO 7: r% = 4
    CASE -5: r% = 5
    CASE KNEG: r% = 6                 ' a CONST, negative
    CASE -3 TO -1: r% = 7
    CASE 20 TO 25, 30, 33: r% = 8     ' ranges and values in one clause
    CASE 0: r% = 9
    CASE ELSE: r% = -1
    END SELECT
    Jump = r%
END FUNCTION

FUNCTION Chain% (x%)
    r% = 0
    SELECT CASE x%
    CASE 1: r% = 1
    CASE 2, 3: r% = 2
    CASE K1: r% = 3                   ' a CONST
    CASE 5 TO 7: r% = 4
    CASE -5: r% = 5
    CASE KNEG: r% = 6                 ' a CONST, negative
    CASE -3 TO -1: r% = 7
    CASE 20 TO 25, 30, 33: r% = 8     ' ranges and values in one clause
    CASE 0: r% = 9
    CASE IS > 2000000000: r% = 99     ' never true: an IS test keeps the chain
    CASE ELSE: r% = -1
    END SELECT
    Chain = r%
END FUNCTION

SUB Flow
    ' jumps out of and inside the CASEs of a jump table: GOTO, EXIT FOR, EXIT DO, a nested SELECT
    s$ = ""
    FOR i% = 0 TO 20
        SELECT CASE i%
        CASE 0: s$ = s$ + "z"
        CASE 1: GOTO skip
        CASE 2, 3: s$ = s$ + "t"
        CASE 4 TO 6
            SELECT CASE i%
            CASE 4: s$ = s$ + "four"
            CASE 5: s$ = s$ + "five"
            CASE 6: s$ = s$ + "six"
            CASE 7: s$ = s$ + "!"
            CASE ELSE: s$ = s$ + "?"
            END SELECT
        CASE 7: s$ = s$ + "seven"
        CASE 8
        CASE 9: EXIT FOR
        CASE ELSE: s$ = s$ + "*"
        END SELECT
        s$ = s$ + "."
skip:
    NEXT
    PRINT s$; i%
    s$ = "": n% = 0
    DO
        n% = n% + 1
        SELECT CASE n%
        CASE 1: s$ = s$ + "a"
        CASE 2: s$ = s$ + "b"
        CASE 3: s$ = s$ + "c"
        CASE 4: EXIT DO
        CASE ELSE: s$ = s$ + "?"
        END SELECT
    LOOP
    PRINT s$; n%
    ' a loop that leaves through a GOTO in a CASE, and falls out of the SELECT otherwise
    k% = 0
    WHILE k% < 100
        k% = k% + 7
        SELECT CASE k% MOD 10
        CASE 0: s$ = "zero"
        CASE 1, 2: s$ = "low"
        CASE 3: GOTO done
        CASE 4 TO 6: s$ = "mid"
        CASE ELSE: s$ = "high"
        END SELECT
    WEND
done:
    PRINT k%; s$
END SUB
