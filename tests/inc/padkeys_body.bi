' padkeys_body.bi -- 150 frames of INKEY$: each key as its codes, then how long A was held
t0 = FRAMES
DO
    k$ = INKEY$
    IF k$ <> "" THEN
        PRINT "key";
        FOR i = 1 TO LEN(k$)
            PRINT ASC(k$, i);
        NEXT
        PRINT
    END IF
    IF PAD(4) THEN a = a + 1
LOOP UNTIL FRAMES - t0 > 150
PRINT "A held"; a; "frames"
