' a subscript below the lower bound is an error (the check compares both ends at once)
DIM a(1 TO 5), b(2, 3)
PRINT "in range"; a(1); a(5); b(0, 0); b(2, 3)
i = 0
a(i) = 1
PRINT "not reached"
