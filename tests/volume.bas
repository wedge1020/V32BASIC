' V32SYNTH: the music and effects volumes (SYNTHVOLUME level, group); the SPU trace has the
' channel volumes of voices 1, 8, 9 and 12 after each setting
'$TONE: 'tone/volume.tone'
h = TONE("hold")
SYNTHNOTE 1, h, 60
SYNTHNOTE 8, h, 60
SYNTHNOTE 9, h, 60
SYNTHNOTE 12, h, 60
FOR i = 1 TO 3: VSYNC: NEXT
SYNTHVOLUME 3, 1
FOR i = 1 TO 3: VSYNC: NEXT
SYNTHVOLUME 6, 2
FOR i = 1 TO 3: VSYNC: NEXT
SYNTHVOLUME 5
FOR i = 1 TO 3: VSYNC: NEXT
g = 1
SYNTHVOLUME 15
SYNTHVOLUME 0, g
FOR i = 1 TO 3: VSYNC: NEXT
PRINT "playing"; SYNTHPLAYING
g = 3
SYNTHVOLUME 2, g
PRINT "not here"
