' FEATURES.BAS - arrays, TYPEs, SWAP and strings in recursive FUNCTIONs
DEFINT I-N
DIM M(1 TO 3, 1 TO 3) AS INTEGER
DIM names$(3)
TYPE Pt
    x AS SINGLE
    y AS SINGLE
END TYPE
TYPE Box
    lo AS Pt
    hi AS Pt
    id AS LONG
END TYPE
DIM b AS Box, ps(2) AS Pt

FOR i = 1 TO 3: FOR j = 1 TO 3: M(i, j) = i * 10 + j: NEXT j, i
PRINT "M:"; M(1, 1); M(2, 3); M(3, 2)
names$(0) = "zero": names$(1) = "one": names$(2) = "two": names$(3) = "three"
SWAP names$(1), names$(3)
FOR i = 0 TO 3: PRINT names$(i); " ";: NEXT: PRINT
a = 1.5: c = 2.5: SWAP a, c: PRINT "swap"; a; c

b.lo.x = 1: b.hi.x = 4: b.hi.y = 3: b.id = 7
ps(1).x = 2.25
PRINT "box"; (b.hi.x - b.lo.x) * (b.hi.y - b.lo.y); b.id; ps(1).x
PRINT "area"; Area(b)

' strings in a recursive FUNCTION with locals
PRINT Rev$("abcdef"); " "; Rev$("")
PRINT "pal:"; IsPal("racecar"); IsPal("vircon")

PRINT "end A"
END

first:
DATA "first", 1
second:
DATA "second", 2

FUNCTION Area (bx AS Box)
    Area = (bx.hi.x - bx.lo.x) * (bx.hi.y - bx.lo.y)
END FUNCTION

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
