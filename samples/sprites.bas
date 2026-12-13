' SPRITES.BAS - cartridge textures and sprites: a frame loop that clears, draws and waits
'$TITLE: 'V32BASIC sprites'
'$VERSION: '1.0'
CONST SHEET = TEXTURE("gfx/sheet.png")      ' a 64x32 PNG: a square and a ball
CONST BALLS = 6
SPRITEDEF 1, SHEET, (0, 0)-(31, 31), (16, 16)    ' the player, hotspot at its centre
SPRITEDEF 2, SHEET, (32, 0)-(63, 31), (16, 16)   ' a ball
DIM bx(BALLS), by(BALLS), dx(BALLS), dy(BALLS)
RANDOMIZE 7
FOR i = 1 TO BALLS
    bx(i) = 60 + RND * 520: by(i) = 60 + RND * 240
    dx(i) = 1 + RND * 2: dy(i) = 1 + RND * 2
NEXT
px = 320: py = 180: spin = 0: hits = 0
COLOR 15, RGB(10, 20, 60)                   ' the background behind everything
DO
    CLS
    IF PAD(0) THEN px = px - 3              ' d-pad left, right, up, down
    IF PAD(1) THEN px = px + 3
    IF PAD(2) THEN py = py - 3
    IF PAD(3) THEN py = py + 3
    FOR i = 1 TO BALLS
        bx(i) = bx(i) + dx(i): by(i) = by(i) + dy(i)
        IF bx(i) < 16 OR bx(i) > 624 THEN dx(i) = -dx(i)
        IF by(i) < 16 OR by(i) > 344 THEN dy(i) = -dy(i)
        IF ABS(bx(i) - px) < 32 AND ABS(by(i) - py) < 32 THEN
            hits = hits + 1
            SPRITE 2, (bx(i), by(i)), 1.5, , , RGB(255, 80, 80)   ' red and bigger while touching
        ELSE
            SPRITE 2, (bx(i), by(i))
        END IF
    NEXT
    spin = spin + .05
    SPRITE 1, (px, py), 2, 2, -spin, RGBA(255, 255, 255, 60)   ' a faint, larger shadow
    SPRITE 1, (px, py), 1, 1, spin                              ' the player, turning
    LOCATE 1, 1: PRINT "Hits:"; hits; "  frame"; FRAMES
    LOCATE 24, 1: PRINT "Move with the d-pad; START quits";
    VSYNC
LOOP UNTIL PAD(10)
END
