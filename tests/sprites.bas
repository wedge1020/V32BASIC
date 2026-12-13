' sprites.bas -- TEXTURE, SPRITEDEF, SPRITE, RGB and RGBA, checked from v32sim's GPU trace
'$TITLE: 'Sprite test'
'$VERSION: '1.2'
CONST SHEET = TEXTURE("gfx/sheet.png")
sheet2 = TEXTURE("gfx/sheet.png")              ' the same file: the same number
COLOR , RGB(0, 0, 64)
CLS
PRINT "textures"; SHEET; sheet2
SPRITEDEF 1, SHEET, (0, 0)-(31, 31)            ' hotspot at the top left
SPRITEDEF 2, SHEET, (32, 0)-(63, 31), (16, 16) ' hotspot at the centre
FOR i = 3 TO 5                                 ' a strip, the way a tile sheet is cut
    SPRITEDEF i, SHEET, ((i - 3) * 16, 0)-((i - 3) * 16 + 15, 15)
NEXT
PRINT HEX$(RGB(255, 128, 0)); " "; HEX$(RGBA(1, 2, 3, 4))
SPRITE 1, (100, 50)
SPRITE 2, (300, 50), 2
SPRITE 2, (400, 50), 1, 3
SPRITE 1, (500, 50), , , 1.5708
SPRITE 1, (100, 200), -1, 1
SPRITE 2, (300, 200), , , , RGBA(255, 255, 255, 128)
SPRITE 3 + 1, (400, 200)
LOCATE 20, 1: PRINT "drawn"
VSYNC
SCREEN 13
SPRITE 2, (160, 100)
SCREEN 0
PRINT "undefined sprite:"
SPRITE 99, (0, 0)
