' FEATURES3.BAS - DEF FN blocks, ON GOSUB, RETURN label, BYVAL, array
' parameters, LOCATE/CSRLIN/POS, string comparisons, CONST, integer math
CONST PI = 3.14159, GREETING$ = "hi"
DEF FNclamp (v, lo, hi)
    IF v < lo THEN FNclamp = lo: EXIT DEF
    IF v > hi THEN FNclamp = hi ELSE FNclamp = v
END DEF
PRINT FNclamp(-5, 0, 10); FNclamp(50, 0, 10); FNclamp(3, 0, 10); GREETING$; INT(PI * 100)
FOR k = 1 TO 3
    ON k GOSUB s1, s2, s3
NEXT
PRINT
GOSUB jumper
back:
PRINT "returned to label"
DIM v(1 TO 5)
FOR i = 1 TO 5: v(i) = i * 1.5: NEXT
PRINT "sum"; Total(v()); "n ="; n
n = 10: Bump n: PRINT "byref"; n
n = 10: BumpVal n: PRINT "byval"; n
n = 10: Bump (n): PRINT "paren"; n
LOCATE 12, 30: PRINT "here"; : PRINT CSRLIN; POS(0)
PRINT "abc" < "abd"; "B" > "a"; "" = ""; "x" <> "x"
a& = 2147483647: PRINT a&; a& \ 65536; &HFF00 AND &H0FF0
DO
    c = c + 1
LOOP UNTIL c >= 3
PRINT "loop"; c
END
s1: PRINT "one";: RETURN
s2: PRINT " two";: RETURN
s3: PRINT " three";: RETURN
jumper: RETURN back

FUNCTION Total (arr())
    t = 0
    FOR i = 1 TO 5: t = t + arr(i): NEXT
    Total = t
END FUNCTION

SUB Bump (x)
    x = x + 1
END SUB

SUB BumpVal (BYVAL x)
    x = x + 1
END SUB
