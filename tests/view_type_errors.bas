' view_type_errors.bas -- the types and arguments of CARDFREE, CARDFILE$, CLS and VIEW PRINT
n = CARDFREE(1)
a = CARDFILE$(1)
b$ = CARDFILE$("x")
c$ = CARDFILE$()
d$ = CARDFILE$(1, 2)
VIEW PRINT "a" TO 3
CLS "a"
CLS 1.5
VIEW PRINT 2.5 TO 7.2
e$ = CARDFREE
