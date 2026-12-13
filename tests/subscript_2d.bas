' the second subscript of a 2-D array is checked on its own, not only the position it gives
DIM b(2, 3)
b(1, 3) = 1
PRINT "before"
j = 4
b(0, j) = 1
PRINT "not reached"
