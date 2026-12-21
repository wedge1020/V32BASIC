' the screen kept in RAM: POINT, PAINT, GET, PUT, PALETTE
SCREEN 9
LINE (0, 0)-(5, 5), 3, BF
CLS
cleared = POINT(0, 0)
DIM sp(1 TO 1000)     ' one element a pixel, and two: 31 * 31 + 2
LINE (10, 10)-(40, 40), 4, BF
PRINT "box"; POINT(10, 10); POINT(40, 40); POINT(41, 40); POINT(-1, 0); POINT(0, 999)
CIRCLE (100, 100), 20, 2
PRINT "ring"; POINT(120, 100); POINT(100, 100)
PAINT (100, 100), 14, 2
PRINT "painted"; POINT(100, 100); POINT(119, 100); POINT(120, 100); POINT(125, 100)
GET (10, 10)-(40, 40), sp
PUT (200, 10), sp, PSET
PRINT "pset"; POINT(200, 10); POINT(230, 40); POINT(231, 40)
PUT (200, 10), sp
PRINT "xor"; POINT(200, 10); POINT(230, 40)
PUT (200, 10), sp, PRESET
PRINT "preset"; POINT(200, 10)
PUT (200, 10), sp, OR
PRINT "or"; POINT(200, 10)
PUT (200, 10), sp, AND
PRINT "and"; POINT(200, 10)
LINE (300, 10)-(330, 40), 2, B
PAINT (315, 25), 1, 2
PRINT "border"; POINT(315, 25); POINT(300, 10); POINT(299, 10)
PALETTE 4, 62
PRINT "palette keeps the attribute"; POINT(10, 10)
PALETTE
PRINT "cls"; cleared
END
