' sequential files on the memory card: OPEN, PRINT #, WRITE #, INPUT #, LINE INPUT #, EOF, CLOSE
n = FREEFILE
OPEN "SCORES.DAT" FOR OUTPUT AS #n
PRINT "free while open"; FREEFILE
PRINT #n, "plain line, with a comma"
WRITE #n, "Ada", 36, -1.5
PRINT #n, 1; 2; 3
CLOSE #n
OPEN "SCORES.DAT" FOR APPEND AS 2
WRITE #2, "Bob, Jr.", 7, 2.25
CLOSE
OPEN "SCORES.DAT" FOR INPUT AS #1
LINE INPUT #1, a$
PRINT "["; a$; "]"
INPUT #1, who$, age, x
PRINT "["; who$; "]"; age; x
LINE INPUT #1, a$
PRINT "["; a$; "]"
DO WHILE NOT EOF(1)
    INPUT #1, who$, age, x
    PRINT "["; who$; "]"; age; x
LOOP
CLOSE #1
OPEN "SCORES.DAT" FOR INPUT AS #1
PRINT "["; INPUT$(5, #1); "]"
CLOSE
PRINT "no such file:"
OPEN "NOPE.DAT" FOR INPUT AS #3
END
