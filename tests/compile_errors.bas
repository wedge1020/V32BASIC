x = "text"
PRINT y$ + 1
GOTO nowhere
SPRITEDEF 1, 0, (0, 0)-(1, 1), 3
SPRITE 1, (0, 0), 1, 1, 0, 0, 9
PLAYSOUND 1, 2, 3, 4, 5, 6
SAVEDATA "best"
LOADDATA "best", 3
SOUNDSPEED 2
FOR i = 1 TO 3
PRINT i
WHILE 1
FUNCTION f(a)
