' a game's frame loop: DRAWTEXT, PADPRESSED, PADHELD, and a SUB whose string temporaries must not pile up
DIM SHARED presses, held, frame, longest
COLOR , RGB(0, 0, 40)
DO
    CLS
    frame = frame + 1
    IF PADPRESSED(4) THEN presses = presses + 1
    IF PAD(4) THEN held = held + 1
    IF PADHELD(4) > longest THEN longest = PADHELD(4, 0)
    IF PADPRESSED(10, 1) THEN presses = presses + 100   ' START on the second gamepad
    Banner "SCORE" + STR$(frame) + RIGHT$("000000" + LTRIM$(STR$(frame * 10)), 6), Scale!(frame)
    IF frame = 3000 THEN EXIT DO
    VSYNC
LOOP
PRINT "frames:"; frame; " presses:"; presses; " held:"; held; " longest:"; longest
DRAWTEXT (0, 300), ""                ' nothing to draw
PRINT "done"
END

' a SUB called once a frame with string temporaries in each statement
SUB Banner (t$, s!)
    u$ = LCASE$(t$) + "!"
    DRAWTEXT ((640 - LEN(u$) * 10 * s!) \ 2, 100), u$, s!, RGB(255, 255, 0)
    DRAWTEXT (0, 0), "HI", , RGBA(255, 255, 255, 128)
END SUB

FUNCTION Scale! (n)
    Scale! = 1 + LEN(STR$(n MOD 3)) - 2
END FUNCTION
