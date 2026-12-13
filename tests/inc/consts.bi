' constants and a variable for include.bas
CONST ANSWER = 42
who$ = "included"
'$INCLUDE: 'deeper/data.bi'
READ a, b: PRINT "data"; a; b
