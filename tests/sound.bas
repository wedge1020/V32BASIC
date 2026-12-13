' sound.bas -- cartridge sounds on SPU channels
b = SOUNDFILE("sfx/beep.wav")
b2 = SOUNDFILE("sfx/beep.wav")   ' the same file: the same number
PRINT "sound"; b; b2
PRINT "idle"; SOUNDSTATE(0); SOUNDSTATE(15)
PLAYSOUND b, 3, 0.5, 2, 1       ' channel 3, half volume, double speed, looping
PRINT "play"; SOUNDSTATE(3)
PAUSESOUND 3
PRINT "pause"; SOUNDSTATE(3)
RESUMESOUND 3
PRINT "resume"; SOUNDSTATE(3)
SOUNDVOLUME 0.25, 3
SOUNDSPEED 1, 3
STOPSOUND 3
PRINT "stop"; SOUNDSTATE(3)
PLAYSOUND b                     ' the first free channel: 0
PRINT "free"; SOUNDSTATE(0)
FOR i = 1 TO 16: PLAYSOUND b, , , , 1: NEXT   ' fills every channel; the extra one is skipped
n = 0
FOR c = 0 TO 15: IF SOUNDSTATE(c) = 2 THEN n = n + 1
NEXT
PRINT "playing"; n
PAUSESOUND
n = 0
FOR c = 0 TO 15: IF SOUNDSTATE(c) = 1 THEN n = n + 1
NEXT
PRINT "paused"; n
RESUMESOUND
STOPSOUND
n = 0
FOR c = 0 TO 15: IF SOUNDSTATE(c) = 0 THEN n = n + 1
NEXT
PRINT "stopped"; n
SOUNDVOLUME 1
PLAYSOUND -1, 5                 ' the BIOS sound
PRINT "bios"; SOUNDSTATE(5)
PLAYSOUND b, 6                  ' 0.2 seconds, not looping
FOR t = 1 TO 30: VSYNC: NEXT
PRINT "ended"; SOUNDSTATE(6)
PLAYSOUND 7                     ' no sound 7: Illegal function call
