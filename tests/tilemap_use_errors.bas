' TILEMAP: a map is read as name(row, column) and nothing else
TILEMAP ground, "maps/level.tmx"
DIM a(3)
ground(0, 0) = 1
SWAP ground(0, 0), a(1)
INPUT ground(0, 0)
ground_WIDTH = 3
PRINT ground(1)
PRINT UBOUND(ground)
ERASE ground
DIM ground(3)
Whole ground()
SUB Whole (t())
END SUB
