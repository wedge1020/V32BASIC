' new statements: translation errors
DIM s$(10), a(10)
x = LOF(1)
y = SEEK(1)
d$ = DATE$
GET (0, 0)-(1, 1), s$
PUT (0, 0), nothere
x = POINT(1)
END
