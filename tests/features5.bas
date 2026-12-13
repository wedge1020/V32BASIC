' LBOUND/UBOUND and the MID$ statement
DIM a(3 TO 9), b$(2, -1 TO 4)
PRINT LBOUND(a); UBOUND(a); LBOUND(b$, 2); UBOUND(b$, 2); UBOUND(b$)
Show a()
c(5) = 1
PRINT UBOUND(c)
s$ = "Hello, World"
MID$(s$, 8) = "Vircon"
PRINT s$
MID$(s$, 1, 2) = "JE"
PRINT s$
MID$(s$, 11, 5) = "XYZ"
PRINT s$; LEN(s$)
t$ = "abc"
FOR i = 1 TO 3: MID$(t$, i, 1) = UCASE$(MID$(t$, i, 1)): NEXT
PRINT t$
b$(1, 0) = "12345"
MID$(b$(1, 0), 2) = "x" + "y"
PRINT b$(1, 0)
Lit "literal"
t$ = ".=#R"
PRINT "asc"; ASC(t$); ASC(t$, 2); ASC(t$, 4); ASC("AB" + "C", 3)
REDIM a(1 TO 2)
PRINT LBOUND(a, 1); UBOUND(a, 1)
ERASE a
PRINT UBOUND(a)
END
SUB Show (x())
    PRINT "in sub:"; LBOUND(x); UBOUND(x)
END SUB
SUB Lit (q$)
    MID$(q$, 1) = "L"
    PRINT q$
END SUB
