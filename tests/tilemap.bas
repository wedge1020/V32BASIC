' TILEMAP: the layers of a Tiled map in ROM; CSV and Base64+zlib data, a named layer, the sizes
TILEMAP ground, "maps/level.tmx"
TILEMAP walls, "maps/level.tmx", "walls"     ' a named layer
TILEMAP packed, "maps/level64.tmx"

CONST CELLS = ground_WIDTH * ground_HEIGHT
DIM seen(CELLS - 1) AS INTEGER

FOR y = 0 TO ground_HEIGHT - 1
    FOR x = 0 TO ground_WIDTH - 1
        seen(y * ground_WIDTH + x) = ground(y, x)
        s = s + ground(y, x)
        w = w + walls(y, x)
        p = p + packed(y, x)
    NEXT
NEXT
PRINT "sum"; s; "walls"; w; "packed"; p
PRINT ground_WIDTH; ground_HEIGHT; ground_TILE_WIDTH; ground_TILE_HEIGHT; CELLS
PRINT "corner"; Ground(2, 4); "empty"; GROUND%(0, 2); seen(CELLS - 1)
Twice ground(2, 3)
PRINT "still"; ground(2, 3)

' the name is not a reserved word, and a variable may share a map's name
tilemap = 3
ground = 4
DIM tilemap(2)
tilemap(1) = ground + tilemap
PRINT "tilemap"; tilemap; tilemap(1)

i = 5
PRINT ground(0, i)          ' stops: Subscript out of range
PRINT "not reached"

SUB Twice (n)
    n = n * 2               ' a tile is passed by value: the map is in ROM
    PRINT "twice"; n; ground(1, 0); ground_WIDTH
END SUB
