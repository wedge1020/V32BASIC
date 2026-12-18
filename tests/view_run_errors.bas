' view_run_errors.bas -- the Illegal function calls of VIEW PRINT and CLS, one a run: the
' gamepad button held at the start picks it (LEFT 1, RIGHT 2, UP 3, DOWN 4, A 5, B 6, X 7, none 0)
VSYNC
n = 0
FOR b = 0 TO 6
    IF PAD(b) THEN n = b + 1
NEXT
PRINT "case"; n
t = 5: u = 3: v = 0: w = 26
SELECT CASE n
CASE 1: VIEW PRINT v TO v          ' 0 to 0 is not VIEW PRINT alone
CASE 2: VIEW PRINT t TO u          ' bottom above top
CASE 3: VIEW PRINT 1 TO w          ' bottom 26
CASE 4: VIEW PRINT 25 TO 25        ' top 25 (the bottom is 24)
CASE 5: CLS u                      ' CLS 3
CASE 6: CLS -1
CASE 7: VIEW PRINT 1 TO 24: VIEW PRINT 24 TO 25: VIEW PRINT 1 TO 1: LOCATE 5, 1: PRINT "fine";
END SELECT
PRINT " (no error)"
