' data_read.bas -- DATA items: numbers, words, &H and &O, empty items; a word READ into a number is Syntax error
READ a$, b$, n, m, h, o, e, e$
PRINT "["; a$; "] ["; b$; "]"; n; m; h; o; e; "["; e$; "]"
READ q
PRINT q
DATA 12.5, HELLO WORLD , 3, -4, &HFF, &O17, , 
DATA "x"
