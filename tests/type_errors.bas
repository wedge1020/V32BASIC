x = "text"
PRINT y$ + 1
GOTO nowhere
CALL Missing(1)
z = LEFT$("abc")
DIM a(3): a = 1
CONST K = 3
ASM "mov R0, {K}", "mov R0, {s$}", "mov R0, {oops"
v = VARPTR(1 + 2): w = SADD(x)
t = TEXTURE(n$): t = TEXTURE(""): t = TEXTURE(("a.png"))
SPRITE "one", (1, 2)
SUB ByRef (r%)
    ASM "mov R0, {r%}"
END SUB
