' typeahead.bas -- keys typed while the program only waits for frames (VSYNC) are kept for
' INKEY$ and INPUT (run with a v32kbd keyboard: --v32kbd=1 --kbd-sync --kbd-input=kbd/typeahead.keys)
FOR i = 1 TO 70
    VSYNC
NEXT
PRINT "waited"
a$ = INKEY$
b$ = INKEY$
PRINT "first two: "; a$; b$
LINE INPUT "line one? "; l1$
PRINT "["; l1$; "]"
INPUT "line two? "; l2$
PRINT "["; l2$; "]"
k$ = INKEY$
PRINT "left over:"; LEN(k$)
