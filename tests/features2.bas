' FEATURES2.BAS - control flow, DATA, PRINT formats and numbers
DEFINT I-N
' WHILE/WEND, EXIT FOR, ELSEIF
n = 0
WHILE n < 5: n = n + 2: WEND
PRINT "while"; n
FOR i = 1 TO 100
    IF i * i > 50 THEN EXIT FOR
NEXT
PRINT "exit for at"; i
FOR k = 1 TO 4
    IF k = 1 THEN
        PRINT "one";
    ELSEIF k = 2 THEN
        PRINT " two";
    ELSE
        PRINT " many";
    END IF
NEXT: PRINT

' DO with the test at the top, and nested GOSUB inside a SUB
x = 0
DO WHILE x < 3: x = x + 1: LOOP
PRINT "do"; x
Counter 3

' DATA / RESTORE label
RESTORE second
READ s$, v: PRINT s$; v
RESTORE
READ s$, v: PRINT s$; v

' PRINT zones, TAB, SPC, number formats
PRINT 1, 2, 3
PRINT "a"; TAB(10); "b"; SPC(3); "c"
PRINT -1.5; 1E+10; 0.000123; 100000; 1234567; 12345678.9; 2 / 3
PRINT 5 \ 2; -7 \ 2; -7 MOD 3; 7 MOD -3; CINT(2.5); CINT(3.5); INT(-2.5); FIX(-2.5)
PRINT (3 > 2); (2 > 3); NOT 0; 5 AND 3; 5 OR 3; 5 XOR 3
PRINT ABS(-3); SGN(-2.5); SQR(16); LEN(STR$(-12)); VAL("&HFF"); VAL(" 1 2 3")
DEF FNtwice$(t$) = t$ + t$
PRINT FNtwice$("ab"); " "; STRING$(3, "x"); SPACE$(2); "|"; RTRIM$("hi   "); "|"
PRINT MID$("hello", 2); " "; INSTR(3, "abcabc", "b"); " "; HEX$(-1); " "; CHR$(34)
SELECT CASE "pear"
    CASE "apple": PRINT "apple"
    CASE "a" TO "q": PRINT "a..q"
    CASE ELSE: PRINT "other"
END SELECT
REDIM q(5): q(5) = 9: PRINT "redim"; q(5); q(0)
ERASE q
PRINT "end"
END

first:
DATA "first", 1
second:
DATA "second", 2

FUNCTION Rev$ (s$)
    IF LEN(s$) <= 1 THEN
        Rev$ = s$
    ELSE
        rest$ = MID$(s$, 2)
        Rev$ = Rev$(rest$) + LEFT$(s$, 1)
    END IF
END FUNCTION

FUNCTION IsPal (s$)
    IsPal = (s$ = Rev$(s$))
END FUNCTION

SUB Counter (n)
    total = 0
    FOR i = 1 TO n
        GOSUB addit
    NEXT
    PRINT "counter"; total
    EXIT SUB
addit:
    total = total + i
    RETURN
END SUB
