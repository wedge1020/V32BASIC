' PEEK, POKE, VARPTR, SADD and ASM
DIM a(5) AS INTEGER
x% = 1234
p& = VARPTR(x%)
PRINT "peek x:"; PEEK(p&)
POKE p&, 99
PRINT "poked x:"; x%
POKE VARPTR(a(3)), 7
PRINT "a(3):"; a(3)
s$ = "AB"
PRINT "chars:"; PEEK(SADD(s$)); PEEK(SADD(s$) + 1)
TYPE Pt
    x AS INTEGER
    y AS INTEGER
END TYPE
DIM q AS Pt
POKE VARPTR(q.y), 42
PRINT "q.y:"; q.y

' integer and float operands
n% = 37
ASM "mov R0, {n%}", "iadd R0, 5", "mov {m%}, R0"
PRINT "asm int:"; m%
f! = 1.5
ASM "mov R0, {f!}", "mov R1, R0", "fadd R0, R1", "mov {g!}, R0"
PRINT "asm float:"; g!

' an I/O port: the frame counter, as FRAMES reads it
fr& = FRAMES
ASM "in R0, TIM_FrameCounter", "mov {t&}, R0"
PRINT "same frame:"; t& - fr&

' the label of a SUB
ASM "mov R0, {&Hello}", "mov {addr&}, R0"
PRINT "sub label:"; addr& <> 0
PRINT "twice:"; Twice%(21)
Hello
END

SUB Hello
    ASM "mov R0, 5", "mov {loc%}, R0"
    PRINT "hello from SUB, local:"; loc%
END SUB

FUNCTION Twice% (BYVAL k%)
    ASM "mov R0, {k%}", "iadd R0, R0", "mov {Twice%}, R0"
END FUNCTION
