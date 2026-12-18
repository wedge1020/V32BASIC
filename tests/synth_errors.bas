' V32SYNTH diagnostics
'$TONE: 'tone/test.tone'
'$TONE: 'tone/bad.tone'
'$TONE: 'tone/missing.tone'
'$TONE: 'tone/clash.tone'
a = TONE("nope")
b = TONE(n$)
c = TONE("coin", 1)
SYNTHVOLUME 5, 3
SYNTHVOLUME 5, 0
SYNTHVOLUME 5, -1
SYNTHVOLUME 5, g
