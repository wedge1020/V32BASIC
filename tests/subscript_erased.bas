' an array that ERASE has freed has no elements until it is dimensioned again
DIM a(5)
a(5) = 7
PRINT "before"; a(5)
ERASE a
REDIM a(2)
PRINT "again"; a(2)
ERASE a
a(0) = 1
PRINT "not reached"
