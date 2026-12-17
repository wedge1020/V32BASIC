' V32SYNTH: '$TONE, TONE(), the SYNTH statements and SYNTHPLAYING
'$TONE: 'tone/test.tone'
t = TONE("tune")
PRINT "handles"; t; TONE("coin"); TONE("Lead"); TONE("tune")
SYNTHPLAY t
FOR i = 1 TO 30: VSYNC: NEXT
PRINT "tune playing"; SYNTHPLAYING(t); SYNTHPLAYING
SYNTHSFX TONE("coin")
VSYNC
PRINT "coin playing"; SYNTHPLAYING(TONE("coin"))
FOR i = 1 TO 120: VSYNC: NEXT
PRINT "after the tune"; SYNTHPLAYING(t); SYNTHPLAYING; SYNTHPLAYING(TONE("coin"))
SYNTHPLAY t
VSYNC
SYNTHSTOP
VSYNC
PRINT "stopped"; SYNTHPLAYING
SYNTHVOLUME 8
SYNTHNOTE 1, TONE("lead"), 60, 10
SYNTHNOTE 2, TONE("bass"), 36
SLEEP 0.5
SYNTHNOTE 2, TONE("bass"), 0
' an instrument where a song belongs
SYNTHPLAY TONE("lead")
PRINT "not here"
