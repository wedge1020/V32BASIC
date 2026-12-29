/* emit.c -- the checked tree to C99 for v32cc --hosted.
 *
 * The C calls the run time in lib/V32BASIC (basrt.h / basrt.c).
 * What it looks like:
 *   - INTEGER/LONG are int, SINGLE/DOUBLE float, STRING a bstr descriptor
 *     {len, cap, p}, a TYPE a struct, an array a bas_arr descriptor.
 *   - module-level variables are file-scope statics; a SUB's are locals.
 *   - parameters are passed by reference (pointers), as in QBasic; an
 *     argument that is not a variable of the parameter's type goes through
 *     a compound literal (by value, as QBasic does with a copy).
 *   - string temporaries live in a scratch area that every statement which
 *     makes them resets to the mark its procedure took on entry
 *     (bas_tmp_top = _tm), so no statement leaks and none pays for a
 *     collector. A string FUNCTION hands its result back at that mark.
 *   - GOSUB pushes a return-point number and RETURN jumps through a switch
 *     at the end of the procedure (v32cc has no computed goto).
 *   - #line markers carry the BASIC lines into v32cc -g and v32sim. */
#include <stdlib.h>
#include <string.h>
#include "V32BASIC.h"
#include "v32synth.h"

static FILE *out;
static Program *G;
static Proc *cur;
static EmitOpts *O;
static Buf decls;            /* per procedure: temporaries declared at its top */
static int last_line;
static int indent;
static int gosub_points;     /* return points in the current procedure */

typedef struct {
    int kind;                /* KW_FOR or KW_DO */
    int id;
} Loop;
static Loop loops[256];
static int nloops;

static void ind(void)
{
    int i;
    for (i = 0; i < indent; i++)
        fputs("    ", out);
}

static void line_marker(int line)
{
    if (O->line_markers && line != last_line && line > 0) {
        fprintf(out, "#line %d \"%s\"\n", line_no(line), line / LINE_FILE ? line_file(line) : O->src_name);
        last_line = line;
    }
}

static const char *ctype(Type t)
{
    switch (t.k) {
    case TY_INT: return "int";
    case TY_SNG: return "float";
    case TY_STR: return "bstr";
    case TY_REC: return xprintf("rec_%s", t.rec ? t.rec->name : "X");
    }
    return "int";
}

static char *label_name(const char *s)
{
    Buf b = {0};
    buf_puts(&b, "L_");
    for (; *s; s++)
        buf_putc(&b, (*s == '.') ? '_' : *s);
    return b.s;
}

static char *c_string(const char *s, int len)
{
    Buf b = {0};
    int i;
    buf_putc(&b, '"');
    for (i = 0; i < len; i++) {
        unsigned char c = (unsigned char)s[i];
        if (c == '"' || c == '\\')
            buf_printf(&b, "\\%c", c);
        else if (c < 32 || c >= 127)
            buf_printf(&b, "\\%03o", c);
        else
            buf_putc(&b, c);
        /* keep "??" from becoming a trigraph */
        if (c == '?' && i + 1 < len && s[i + 1] == '?')
            buf_puts(&b, "\" \"");
    }
    buf_putc(&b, '"');
    return b.s;
}

/* does evaluating e make string temporaries? */
static int makes_tmp(Expr *e)
{
    int i;
    if (!e)
        return 0;
    if (e->ty.k == TY_STR && (e->kind == E_BIN || e->kind == E_APPLY) &&
        !(e->kind == E_APPLY && e->sym))
        return 1;
    if (makes_tmp(e->a) || makes_tmp(e->b))
        return 1;
    for (i = 0; i < e->args.n; i++) {
        Expr *a = e->args.v[i];
        if (makes_tmp(a))
            return 1;
        /* a string argument to a user procedure may go through bas_sref */
        if (e->kind == E_APPLY && e->proc && a->ty.k == TY_STR)
            return 1;
    }
    return 0;
}

/* ---- expressions ------------------------------------------------------------ */

static char *ce(Expr *e);

static char *var_ref(Sym *s)
{
    if (s->kind == SY_PARAM && !s->byval)
        return xprintf("(*%s)", s->cname);
    if (s->kind == SY_ARRPARAM)
        return xprintf("(*%s)", s->cname);
    return s->cname;
}

static char *array_elem(Expr *e)
{
    Sym *s = e->sym;
    Buf b = {0};
    int i, n = e->args.n;
    const char *t = ctype(s->ty);
    char *arr = var_ref(s);
    if (s->kind == SY_MAP) {         /* v32cc's array in ROM; row and column from 0 */
        char *row = ce(e->args.v[0]), *col = ce(e->args.v[1]);
        if (O->bounds_check)
            return xprintf("%s[bas_mapix(%s, %d)][bas_mapix(%s, %d)]", arr, row, s->map->height, col, s->map->width);
        return xprintf("%s[%s][%s]", arr, row, col);
    }
    if (O->bounds_check) {
        if (n == 1)
            buf_printf(&b, "BAS_E1(%s, %s, %s)", t, arr, ce(e->args.v[0]));
        else if (n == 2)
            buf_printf(&b, "BAS_E2(%s, %s, %s, %s)", t, arr, ce(e->args.v[0]), ce(e->args.v[1]));
        else {
            buf_printf(&b, "BAS_EN(%s, %s, %d", t, arr, n);
            for (i = 0; i < n; i++)
                buf_printf(&b, ", %s", ce(e->args.v[i]));
            buf_putc(&b, ')');
        }
    } else {
        if (n == 1)
            buf_printf(&b, "BAS_U1(%s, %s, %s)", t, arr, ce(e->args.v[0]));
        else if (n == 2)
            buf_printf(&b, "BAS_U2(%s, %s, %s, %s)", t, arr, ce(e->args.v[0]), ce(e->args.v[1]));
        else {
            buf_printf(&b, "BAS_UN(%s, %s, %d", t, arr, n);
            for (i = 0; i < n; i++)
                buf_printf(&b, ", %s", ce(e->args.v[i]));
            buf_putc(&b, ')');
        }
    }
    return b.s;
}

/* an lvalue's address for a by-reference argument, or NULL when it is not a plain place of type t */
static char *place_of(Expr *a, Type t)
{
    if (a->paren)
        return NULL;
    if (a->ty.k != t.k || a->ty.rec != t.rec)
        return NULL;
    if (a->kind == E_NAME && a->sym && a->sym->kind != SY_CONST)
        return xprintf("&%s", ce(a));
    if (a->kind == E_APPLY && a->sym && a->sym->kind != SY_MAP)     /* a tile goes by value: it is in ROM */
        return xprintf("&%s", ce(a));
    if (a->kind == E_FIELD)
        return xprintf("&%s", ce(a));
    if (a->kind == E_CONV && a->a->kind != E_CONV)
        return NULL;
    return NULL;
}

static char *call_args(Proc *p, Vec *args)
{
    Buf b = {0};
    int i;
    buf_putc(&b, '(');
    for (i = 0; i < args->n && i < p->params.n; i++) {
        Expr *a = args->v[i];
        Param *pa = p->params.v[i];
        char *pl;
        if (i)
            buf_puts(&b, ", ");
        if (pa->is_array) {
            buf_printf(&b, "&%s", a->sym ? var_ref(a->sym) : "?");
            continue;
        }
        if (pa->byval) {
            buf_puts(&b, ce(a));
            continue;
        }
        pl = place_of(a, pa->ty);
        if (pl)
            buf_puts(&b, pl);
        else if (pa->ty.k == TY_STR)
            buf_printf(&b, "bas_sref(%s)", ce(a));  /* a descriptor in the scratch area */
        else
            buf_printf(&b, "&(%s){%s}", ctype(pa->ty), ce(a));
    }
    buf_putc(&b, ')');
    return b.s;
}

static char *builtin_call(Expr *e)
{
    const Builtin *b = &builtins[e->builtin - 1];
    Buf o = {0};
    int i;
    Expr *a0 = e->args.n ? e->args.v[0] : NULL;
    if (!strcmp(b->name, "CSNG") || !strcmp(b->name, "CDBL"))
        return xprintf("((float)(%s))", ce(a0));
    if (!strcmp(b->name, "ABS"))
        return a0->ty.k == TY_INT ? xprintf("bas_iabs(%s)", ce(a0)) : xprintf("fabsf(%s)", ce(a0));
    if (!strcmp(b->name, "INT") || !strcmp(b->name, "FIX"))
        return a0->ty.k == TY_INT ? ce(a0) : xprintf("%s(%s)", b->cfunc, ce(a0));
    if (!strcmp(b->name, "CINT") || !strcmp(b->name, "CLNG"))
        return a0->ty.k == TY_INT ? ce(a0) : xprintf("bas_cint(%s)", ce(a0));
    if (!strcmp(b->name, "SGN"))
        return a0->ty.k == TY_INT ? xprintf("bas_isgn(%s)", ce(a0)) : xprintf("bas_sgn(%s)", ce(a0));
    if (!strcmp(b->name, "RND"))
        return e->args.n ? xprintf("bas_rnd((float)(%s))", ce(a0)) : xstrdup("bas_rnd(1.0)");
    if (!strcmp(b->name, "STR") && a0->ty.k == TY_INT)
        return xprintf("bas_istr(%s)", ce(a0));
    if (!strcmp(b->name, "POS"))
        return xstrdup("bas_pos()");
    if (!strcmp(b->name, "INSTR")) {
        if (e->args.n == 2)
            return xprintf("bas_instr(1, %s, %s)", ce(e->args.v[0]), ce(e->args.v[1]));
        return xprintf("bas_instr(%s, %s, %s)", ce(e->args.v[0]), ce(e->args.v[1]), ce(e->args.v[2]));
    }
    if (!strcmp(b->name, "STRING")) {
        Expr *a1 = e->args.v[1];
        if (a1->ty.k == TY_STR)
            return xprintf("bas_string(%s, bas_asc(%s))", ce(a0), ce(a1));
        return xprintf("bas_string(%s, %s)", ce(a0), ce(a1));
    }
    if (!strcmp(b->name, "MID") && e->args.n == 2)
        return xprintf("bas_mid(%s, %s, -1)", ce(a0), ce(e->args.v[1]));
    if (!strcmp(b->name, "LBOUND") || !strcmp(b->name, "UBOUND"))
        return xprintf("%s(&%s, %s)", b->cfunc, var_ref(a0->sym), e->args.n == 2 ? ce(e->args.v[1]) : "1");
    if (!strcmp(b->name, "TEXTURE"))
        return xprintf("BAS_TEX%ld", e->ival);
    if (!strcmp(b->name, "SOUNDFILE"))
        return xprintf("BAS_SND%ld", e->ival);
    if (!strcmp(b->name, "TONE"))
        return xprintf("%ld", e->ival);
    if (!strcmp(b->name, "INPUT"))
        return xprintf("bas_inputs(%s, %s)", ce(a0), e->args.n == 2 ? ce(e->args.v[1]) : "-1");
    if (!strcmp(b->name, "SYNTHPLAYING"))
        return xprintf("bas_synthplaying(%d, %s)", e->args.n, e->args.n ? ce(a0) : "0");
    if (!strcmp(b->name, "VARPTR"))
        return xprintf("((int)&%s)", ce(a0));
    if (!strcmp(b->name, "SADD"))
        return xprintf("((int)(%s).p)", ce(a0));
    if (!strcmp(b->name, "ASC") && e->args.n == 1)
        return xprintf("bas_asc(%s)", ce(a0));
    if (!strcmp(b->name, "PAD") && e->args.n == 1)
        return xprintf("bas_pad(%s, 0)", ce(a0));
    if (!strcmp(b->name, "PADPRESSED") && e->args.n == 1)
        return xprintf("bas_padpressed(%s, 0)", ce(a0));
    if (!strcmp(b->name, "PADHELD") && e->args.n == 1)
        return xprintf("bas_padheld(%s, 0)", ce(a0));
    buf_printf(&o, "%s(", b->cfunc);
    for (i = 0; i < e->args.n; i++) {
        Expr *a = e->args.v[i];
        if (i)
            buf_puts(&o, ", ");
        if (b->args[i] == 'n' || b->args[i] == 'N')
            buf_printf(&o, "(float)(%s)", ce(a));
        else
            buf_puts(&o, ce(a));
    }
    buf_putc(&o, ')');
    return o.s;
}

static const char *relop(int op)
{
    switch (op) {
    case '=': return "==";
    case '<': return "<";
    case '>': return ">";
    case OP_NE: return "!=";
    case OP_LE: return "<=";
    case OP_GE: return ">=";
    }
    return "?";
}

static int is_rel(int op)
{
    return op == '=' || op == '<' || op == '>' || op == OP_NE || op == OP_LE || op == OP_GE;
}

/* a relation as a C truth value (1/0) */
static char *rel_c(Expr *e)
{
    if (e->a->ty.k == TY_STR)
        return xprintf("(bas_scmp(%s, %s) %s 0)", ce(e->a), ce(e->b), relop(e->op));
    return xprintf("(%s %s %s)", ce(e->a), relop(e->op), ce(e->b));
}

static char *ce(Expr *e)
{
    switch (e->kind) {
    case E_INT:
        if (e->ival < 0)
            return xprintf("(%ld)", e->ival);
        return xprintf("%ld", e->ival);
    case E_FLT: {
        char buf[64];
        snprintf(buf, sizeof buf, "%.9g", e->fval);
        if (!strchr(buf, '.') && !strchr(buf, 'e') && !strchr(buf, 'n') && !strchr(buf, 'i'))
            strcat(buf, ".0");
        if (e->fval < 0)
            return xprintf("(%s)", buf);
        return xstrdup(buf);
    }
    case E_STR:
        return xprintf("BAS_LIT(%d, %s)", e->len, c_string(e->text, e->len));
    case E_NAME:
        if (!e->sym)
            return xstrdup("0");
        if (e->sym->kind == SY_CONST)
            return xprintf("(%s)", ce(e->sym->value));
        return var_ref(e->sym);
    case E_APPLY:
        if (e->sym)
            return array_elem(e);
        if (e->proc)
            return xprintf("%s%s", e->proc->cname ? e->proc->cname : "?", call_args(e->proc, &e->args));
        if (e->builtin)
            return builtin_call(e);
        return xstrdup("0");
    case E_FIELD:
        return xprintf("%s.f_%s", ce(e->a), e->field ? e->field->name : e->text);
    case E_CONV:
        if (e->ty.k == TY_INT)
            return xprintf("bas_cint(%s)", ce(e->a));
        return xprintf("((float)(%s))", ce(e->a));
    case E_UN:
        if (e->op == '-')
            return xprintf("(-%s)", ce(e->a));
        return xprintf("(~%s)", ce(e->a));
    case E_BIN: {
        int op = e->op;
        char *a, *b;
        if (e->ty.k == TY_STR)
            return xprintf("bas_cat(%s, %s)", ce(e->a), ce(e->b));
        if (is_rel(op))
            return xprintf("(-%s)", rel_c(e));
        a = ce(e->a);
        b = ce(e->b);
        switch (op) {
        case '+': case '-': case '*':
            return xprintf("(%s %c %s)", a, op, b);
        case '/':
            return xprintf("bas_fdiv(%s, %s)", a, b);
        case '^':
            return xprintf("bas_pow(%s, %s)", a, b);
        case '\\':
            return xprintf("bas_idiv(%s, %s)", a, b);
        case KW_MOD + 1000:
            return xprintf("bas_mod(%s, %s)", a, b);
        case KW_AND + 1000:
            return xprintf("(%s & %s)", a, b);
        case KW_OR + 1000:
            return xprintf("(%s | %s)", a, b);
        case KW_XOR + 1000:
            return xprintf("(%s ^ %s)", a, b);
        case KW_EQV + 1000:
            return xprintf("(~(%s ^ %s))", a, b);
        case KW_IMP + 1000:
            return xprintf("(~%s | %s)", a, b);
        }
        return xstrdup("0");
    }
    }
    return xstrdup("0");
}

/* a condition: C truth, with relations left as they are */
static char *cond(Expr *e)
{
    char *c;
    if (e->kind == E_BIN && is_rel(e->op))
        c = rel_c(e);
    else if (e->kind == E_UN && e->op != '-' && e->a->kind == E_BIN && is_rel(e->a->op))
        c = xprintf("(!%s)", rel_c(e->a));
    else if (e->kind == E_BIN && (e->op == KW_AND + 1000 || e->op == KW_OR + 1000) &&
             e->a->kind == E_BIN && is_rel(e->a->op) && e->b->kind == E_BIN && is_rel(e->b->op))
        /* both sides are 0/-1 relations, so the logical operator gives the same truth */
        c = xprintf("(%s %s %s)", rel_c(e->a), e->op == KW_AND + 1000 ? "&&" : "||", rel_c(e->b));
    else
        c = ce(e);
    if (makes_tmp(e))
        return xprintf("(bas_tmp_top = _tm, %s)", c);
    return c;
}

/* ---- statements ----------------------------------------------------------- */

static void emit_block(Vec *b);

static void reset_tmp_for(Expr *e)
{
    if (makes_tmp(e)) {
        ind();
        fputs("bas_tmp_top = _tm;\n", out);
    }
}

static void assign(Expr *lv, char *rhs, Type rt)
{
    ind();
    if (lv->ty.k == TY_STR)
        fprintf(out, "bas_sset(&%s, %s);\n", ce(lv), rhs);
    else if (lv->ty.k == TY_INT && rt.k == TY_SNG)
        fprintf(out, "%s = bas_cint(%s);\n", ce(lv), rhs);
    else
        fprintf(out, "%s = %s;\n", ce(lv), rhs);
}

static int new_gosub_point(void)
{
    return ++gosub_points;
}

static void emit_gosub(const char *target)
{
    int id = new_gosub_point();
    ind();
    fprintf(out, "BAS_GS_PUSH(%d); goto %s; R_%d:;\n", id, label_name(target), id);
}

static Loop *find_loop(int kind)
{
    int i;
    for (i = nloops - 1; i >= 0; i--)
        if (loops[i].kind == kind)
            return &loops[i];
    return NULL;
}

static int data_index_before(int stmt_id)
{
    int i, n = 0;
    for (i = 0; i < G->data.n; i++) {
        Stmt *d = G->data.v[i];
        if (d->id >= stmt_id)
            break;
        n += d->len;
    }
    return n;
}

static Stmt *find_label(Vec *b, const char *name)
{
    int i, j;
    for (i = 0; i < b->n; i++) {
        Stmt *s = b->v[i], *r;
        if (s->kind == S_LABEL && strcmp(s->text, name) == 0)
            return s;
        if ((r = find_label(&s->body, name)) || (r = find_label(&s->elseb, name)))
            return r;
        for (j = 0; j < s->elifs.n; j++)
            if ((r = find_label(&((Stmt *)s->elifs.v[j])->body, name)))
                return r;
        if (s->kind == S_SELECT)
            for (j = 0; j < s->items.n; j++)
                if ((r = find_label(&((CaseClause *)s->items.v[j])->body, name)))
                    return r;
    }
    return NULL;
}

static void emit_dim_item(DimItem *d)
{
    Sym *s = d->sym;
    int j;
    if (!s || !d->is_array)
        return;
    ind();
    fprintf(out, "bas_dim(&%s, %d, sizeof(%s), %d", var_ref(s), s->ty.k == TY_STR, ctype(s->ty), d->hi.n);
    for (j = 0; j < d->hi.n; j++) {
        Expr *lo = d->lo.v[j];
        fprintf(out, ", %s, %s", lo ? ce(lo) : (G->option_base ? "1" : "0"), ce(d->hi.v[j]));
    }
    fputs(");\n", out);
}

static void emit_print(Stmt *s)
{
    int i;
    int need_nl = 1;
    if (s->c) {     /* PRINT USING */
        ind();
        fprintf(out, "bas_using_begin(%s);\n", ce(s->c));
        for (i = 0; i < s->items.n; i++) {
            PrintItem *it = s->items.v[i];
            if (it->e) {
                ind();
                if (it->e->ty.k == TY_STR)
                    fprintf(out, "bas_using_str(%s);\n", ce(it->e));
                else if (it->e->ty.k == TY_INT)
                    fprintf(out, "{ int u_ = %s; bas_using_num((float)u_, 1, u_); }\n", ce(it->e));
                else
                    fprintf(out, "bas_using_num(%s, 0, 0);\n", ce(it->e));
            }
            need_nl = (it->sep == 0);
        }
        ind();
        fputs("bas_using_end();\n", out);
        ind();
        fputs(need_nl ? "bas_pnl();\n" : "bas_pend();\n", out);
        return;
    }
    for (i = 0; i < s->items.n; i++) {
        PrintItem *it = s->items.v[i];
        if (it->e) {
            ind();
            if (it->func == 'T')
                fprintf(out, "bas_ptab(%s);\n", ce(it->e));
            else if (it->func == 'S')
                fprintf(out, "bas_pspc(%s);\n", ce(it->e));
            else if (it->e->ty.k == TY_STR)
                fprintf(out, "bas_ps(%s);\n", ce(it->e));
            else if (it->e->ty.k == TY_INT)
                fprintf(out, "bas_pi(%s);\n", ce(it->e));
            else
                fprintf(out, "bas_pf(%s);\n", ce(it->e));
        }
        if (it->sep == ',') {
            ind();
            fputs("bas_pcomma();\n", out);
        }
        need_nl = (it->sep == 0);
    }
    ind();
    fputs(need_nl ? "bas_pnl();\n" : "bas_pend();\n", out);
}

static void emit_input(Stmt *s)
{
    Buf types = {0};
    int i;
    for (i = 0; i < s->items.n; i++) {
        Expr *e = s->items.v[i];
        buf_putc(&types, e->ty.k == TY_STR ? 's' : 'n');
    }
    if (s->d) {             /* INPUT # and LINE INPUT #: one field (or line) at a time */
        for (i = 0; i < s->items.n; i++) {
            Expr *e = s->items.v[i];
            ind();
            fprintf(out, "bas_fin(%s, %d);\n", ce(s->d), s->kind == S_LINEINPUT);
            if (e->ty.k == TY_STR)
                assign(e, xstrdup("bas_in_s(0)"), e->ty);
            else
                assign(e, xstrdup("bas_in_n(0)"), ty_of(TY_SNG));
        }
        return;
    }
    ind();
    if (s->kind == S_LINEINPUT)
        fprintf(out, "bas_lineinput(%s);\n",
                s->text ? xprintf("BAS_LIT(%d, %s), 1", s->len, c_string(s->text, s->len)) : "BAS_LIT(0, \"\"), 0");
    else
        fprintf(out, "bas_input(%s, %d, \"%s\");\n",
                s->text ? xprintf("BAS_LIT(%d, %s), 1", s->len, c_string(s->text, s->len)) : "BAS_LIT(0, \"\"), 0",
                s->flag & 1, types.s ? types.s : "");
    for (i = 0; i < s->items.n; i++) {
        Expr *e = s->items.v[i];
        if (e->ty.k == TY_STR)
            assign(e, xprintf("bas_in_s(%d)", i), e->ty);
        else
            assign(e, xprintf("bas_in_n(%d)", i), ty_of(TY_SNG));
    }
}

/* an integer constant of the source: a literal, its negative, or a CONST that is one */
static int const_int(Expr *e, int *v)
{
    if (e->kind == E_INT) {
        *v = (int)e->ival;
        return 1;
    }
    if (e->kind == E_NAME && e->sym && e->sym->kind == SY_CONST)
        return const_int(e->sym->value, v);
    if (e->kind == E_UN && e->op == '-' && const_int(e->a, v)) {
        *v = -*v;
        return 1;
    }
    return 0;
}

/* SELECT CASE on an integer whose CASEs are all constants (values, and ranges of up to 256) becomes a
   C switch, which v32cc turns into a jump table. Returns 0, with nothing written, when some CASE needs the
   chain of comparisons: a variable, an IS test, or a value two CASEs name (the first one wins). */
static int emit_select_switch(Stmt *s, const char *sel)
{
    int i, j, k, lo, hi, n = 0, cap = 0;
    int *seen = NULL;
    if (s->a->ty.k != TY_INT || s->items.n < 4)
        return 0;
    for (i = 0; i < s->items.n; i++) {
        CaseClause *c = s->items.v[i];
        if (c->is_else && i != s->items.n - 1)
            goto no;
        for (j = 0; !c->is_else && j < c->tests.n; j++) {
            CaseTest *ct = c->tests.v[j];
            if (ct->kind == 2 || !const_int(ct->a, &lo))
                goto no;
            hi = lo;
            if (ct->kind == 1 && (!const_int(ct->b, &hi) || hi < lo || (unsigned)hi - (unsigned)lo > 255))
                goto no;
            for (;; lo++) {
                for (k = 0; k < n; k++)
                    if (seen[k] == lo)
                        goto no;
                if (n == cap) {
                    cap = cap ? cap * 2 : 64;
                    seen = xrealloc(seen, cap * sizeof *seen);
                }
                seen[n++] = lo;
                if (lo == hi)
                    break;
            }
        }
    }
    ind();
    fprintf(out, "switch (%s) {\n", sel);
    for (i = k = 0; i < s->items.n; i++) {
        CaseClause *c = s->items.v[i];
        int col = 0;
        ind();
        if (c->is_else)
            fputs("default:", out);
        for (j = 0; !c->is_else && j < c->tests.n; j++) {
            CaseTest *ct = c->tests.v[j];
            int v, m = 1;
            const_int(ct->a, &lo);
            if (ct->kind == 1) {
                const_int(ct->b, &hi);
                m = hi - lo + 1;
            }
            for (v = 0; v < m; v++, k++) {
                if (col++ == 12) {
                    fputc('\n', out);
                    ind();
                    col = 1;
                }
                if (seen[k] == (-2147483647 - 1))
                    fputs("case (-2147483647 - 1): ", out);
                else
                    fprintf(out, "case %d: ", seen[k]);
            }
        }
        fputs(" {\n", out);
        indent++;
        emit_block(&c->body);
        ind();
        fputs("break;\n", out);
        indent--;
        ind();
        fputs("}\n", out);
    }
    ind();
    fputs("}\n", out);
    free(seen);
    return 1;
no:
    free(seen);
    return 0;
}

static void emit_select(Stmt *s)
{
    int i, j;
    const char *t = ctype(s->a->ty);
    char *sel = xprintf("sel_%d", s->id);
    if (s->a->ty.k == TY_STR) {
        buf_printf(&decls, "    bstr %s = {0};\n", sel);
        ind();
        fprintf(out, "bas_sset(&%s, %s);\n", sel, ce(s->a));
    } else {
        buf_printf(&decls, "    %s %s = 0;\n", t, sel);
        ind();
        fprintf(out, "%s = %s;\n", sel, ce(s->a));
    }
    if (emit_select_switch(s, sel))
        return;
    for (i = 0; i < s->items.n; i++) {
        CaseClause *c = s->items.v[i];
        Buf test = {0};
        ind();
        if (c->is_else) {
            fputs(i ? "else {\n" : "{\n", out);
        } else {
            for (j = 0; j < c->tests.n; j++) {
                CaseTest *ct = c->tests.v[j];
                if (j)
                    buf_puts(&test, " || ");
                if (s->a->ty.k == TY_STR) {
                    if (ct->kind == 0)
                        buf_printf(&test, "bas_scmp(%s, %s) == 0", sel, ce(ct->a));
                    else if (ct->kind == 1)
                        buf_printf(&test, "(bas_scmp(%s, %s) >= 0 && bas_scmp(%s, %s) <= 0)", sel, ce(ct->a), sel,
                                   ce(ct->b));
                    else
                        buf_printf(&test, "bas_scmp(%s, %s) %s 0", sel, ce(ct->a), relop(ct->op));
                } else {
                    if (ct->kind == 0)
                        buf_printf(&test, "%s == %s", sel, ce(ct->a));
                    else if (ct->kind == 1)
                        buf_printf(&test, "(%s >= %s && %s <= %s)", sel, ce(ct->a), sel, ce(ct->b));
                    else
                        buf_printf(&test, "%s %s %s", sel, relop(ct->op), ce(ct->a));
                }
            }
            fprintf(out, "%sif (%s) {\n", i ? "else " : "", test.s);
        }
        indent++;
        emit_block(&c->body);
        indent--;
        ind();
        fputs("}\n", out);
    }
}

static int const_sign(Expr *e)
{
    if (!e)
        return 1;
    if (e->kind == E_INT)
        return e->ival >= 0 ? 1 : -1;
    if (e->kind == E_FLT)
        return e->fval >= 0 ? 1 : -1;
    return 0;
}

/* SAVEDATA's tag for a value of this type: 1 INTEGER, 2 SINGLE, 3 STRING */
static int data_kind(Type t)
{
    return t.k == TY_STR ? 3 : t.k == TY_SNG ? 2 : 1;
}

static int stmt_makes_tmp(Stmt *s)
{
    int k;
    if ((s->a && makes_tmp(s->a)) || (s->b && makes_tmp(s->b)) || (s->c && makes_tmp(s->c)))
        return 1;
    for (k = 0; k < s->items.n; k++)
        if (s->items.v[k] && makes_tmp(s->items.v[k]))
            return 1;
    return 0;
}

static void emit_stmt(Stmt *s)
{
    int i;
    if (s->kind != S_LABEL)
        line_marker(s->line);
    switch (s->kind) {
    case S_LET:
        reset_tmp_for(s->b);
        assign(s->a, ce(s->b), s->b->ty);
        return;
    case S_PRINT: {
        int need = s->c && makes_tmp(s->c);
        for (i = 0; i < s->items.n; i++)
            if (((PrintItem *)s->items.v[i])->e && makes_tmp(((PrintItem *)s->items.v[i])->e))
                need = 1;
        if (need) {
            ind();
            fputs("bas_tmp_top = _tm;\n", out);
        }
        if (s->d) {
            ind();
            fprintf(out, "bas_fsel_out(%s);\n", ce(s->d));
        }
        emit_print(s);
        if (s->d) {
            ind();
            fputs("bas_fsel_end();\n", out);
        }
        return;
    }
    case S_INPUT:
    case S_LINEINPUT:
        emit_input(s);
        return;
    case S_IF:
        ind();
        fprintf(out, "if (%s) {\n", cond(s->a));
        indent++;
        emit_block(&s->body);
        indent--;
        for (i = 0; i < s->elifs.n; i++) {
            Stmt *e = s->elifs.v[i];
            ind();
            fprintf(out, "} else if (%s) {\n", cond(e->a));
            indent++;
            emit_block(&e->body);
            indent--;
        }
        if (s->elseb.n) {
            ind();
            fputs("} else {\n", out);
            indent++;
            emit_block(&s->elseb);
            indent--;
        }
        ind();
        fputs("}\n", out);
        return;
    case S_FOR: {
        const char *t = ctype(s->a->ty);
        char *v = ce(s->a);
        int sign = const_sign(s->d);
        char *lim = xprintf("lim_%d", s->id), *stp = xprintf("stp_%d", s->id);
        buf_printf(&decls, "    %s %s;\n", t, lim);
        if (s->d)
            buf_printf(&decls, "    %s %s;\n", t, stp);
        reset_tmp_for(s->b);
        ind();
        fprintf(out, "%s = %s;\n", v, ce(s->b));
        ind();
        fprintf(out, "%s = %s;\n", lim, ce(s->c));
        if (s->d) {
            ind();
            fprintf(out, "%s = %s;\n", stp, ce(s->d));
        }
        ind();
        if (!s->d)
            fprintf(out, "for (; %s <= %s; %s++) {\n", v, lim, v);
        else if (sign > 0)
            fprintf(out, "for (; %s <= %s; %s += %s) {\n", v, lim, v, stp);
        else if (sign < 0)
            fprintf(out, "for (; %s >= %s; %s += %s) {\n", v, lim, v, stp);
        else
            fprintf(out, "for (; %s >= 0 ? %s <= %s : %s >= %s; %s += %s) {\n", stp, v, lim, v, lim, v, stp);
        loops[nloops].kind = KW_FOR;
        loops[nloops++].id = s->id;
        indent++;
        emit_block(&s->body);
        indent--;
        nloops--;
        ind();
        fprintf(out, "}\n");
        ind();
        fprintf(out, "X_%d:;\n", s->id);
        return;
    }
    case S_WHILE:
        ind();
        fprintf(out, "while (%s) {\n", cond(s->a));
        indent++;
        emit_block(&s->body);
        indent--;
        ind();
        fputs("}\n", out);
        return;
    case S_DO: {
        int until = s->flag & 4;
        loops[nloops].kind = KW_DO;
        loops[nloops++].id = s->id;
        ind();
        if ((s->flag & 3) == 1)
            fprintf(out, "while (%s%s%s) {\n", until ? "!(" : "", cond(s->a), until ? ")" : "");
        else
            fputs("for (;;) {\n", out);
        indent++;
        emit_block(&s->body);
        if ((s->flag & 3) == 2) {
            ind();
            fprintf(out, "if (%s%s%s) break;\n", until ? "" : "!(", cond(s->a), until ? "" : ")");
        }
        indent--;
        nloops--;
        ind();
        fputs("}\n", out);
        ind();
        fprintf(out, "X_%d:;\n", s->id);
        return;
    }
    case S_GOTO:
        ind();
        fprintf(out, "goto %s;\n", label_name(s->text));
        return;
    case S_LABEL:
        fprintf(out, "%s:;\n", label_name(s->text));
        return;
    case S_GOSUB:
        emit_gosub(s->text);
        return;
    case S_RETURN:
        ind();
        if (s->text)
            fprintf(out, "BAS_GS_POP(); goto %s;\n", label_name(s->text));
        else
            fputs("goto gosub_return;\n", out);
        return;
    case S_ONGOTO: {
        int id = s->ival ? new_gosub_point() : 0;
        ind();
        fprintf(out, "switch (%s) {\n", ce(s->a));
        for (i = 0; i < s->targets.n; i++) {
            ind();
            if (s->ival)
                fprintf(out, "case %d: BAS_GS_PUSH(%d); goto %s;\n", i + 1, id, label_name(s->targets.v[i]));
            else
                fprintf(out, "case %d: goto %s;\n", i + 1, label_name(s->targets.v[i]));
        }
        ind();
        fputs("}\n", out);
        if (s->ival) {
            /* every case returns here */
            fprintf(out, "R_%d:;\n", id);
        }
        return;
    }
    case S_SELECT:
        emit_select(s);
        return;
    case S_DIM:
    case S_REDIM:
        for (i = 0; i < s->items.n; i++)
            emit_dim_item(s->items.v[i]);
        return;
    case S_ERASE:
        for (i = 0; i < s->items.n; i++) {
            Expr *e = s->items.v[i];
            if (e->sym) {
                ind();
                fprintf(out, "bas_erase(&%s);\n", var_ref(e->sym));
            }
        }
        return;
    case S_CALL:
        if (!s->proc)
            return;
        {
            int need = 0;
            for (i = 0; i < s->items.n; i++)
                if (makes_tmp(s->items.v[i]) || ((Expr *)s->items.v[i])->ty.k == TY_STR)
                    need = 1;
            if (need) {
                ind();
                fputs("bas_tmp_top = _tm;\n", out);
            }
        }
        ind();
        fprintf(out, "%s%s;\n", s->proc->cname, call_args(s->proc, &s->items));
        return;
    case S_END:
    case S_STOP:
        ind();
        fputs("bas_end();\n", out);
        return;
    case S_EXIT:
        ind();
        if (s->flag == KW_FOR || s->flag == KW_DO) {
            Loop *l = find_loop(s->flag);
            if (!l)
                error_at(s->line, "EXIT %s outside a %s loop", kw_names[s->flag], kw_names[s->flag]);
            else
                fprintf(out, "goto X_%d;\n", l->id);
        } else
            fputs("goto proc_exit;\n", out);
        return;
    case S_CLS:
        ind();
        fprintf(out, "bas_cls(%s);\n", s->a ? ce(s->a) : "BAS_CLS_BARE");
        return;
    case S_VIEWPRINT:
        ind();
        fprintf(out, "bas_viewprint(%d, %s, %s);\n", s->a != NULL, s->a ? ce(s->a) : "0", s->b ? ce(s->b) : "0");
        return;
    case S_LOCATE:
        ind();
        fprintf(out, "bas_locate(%d, %s, %d, %s);\n", s->has[0], s->a ? ce(s->a) : "0", s->has[1],
                s->b ? ce(s->b) : "0");
        return;
    case S_COLOR:
        ind();
        fprintf(out, "bas_color(%d, %s, %d, %s);\n", s->has[0], s->a ? ce(s->a) : "0", s->has[1],
                s->b ? ce(s->b) : "0");
        return;
    case S_DATA:
        return;
    case S_READ:
        for (i = 0; i < s->items.n; i++) {
            Expr *e = s->items.v[i];
            if (e->ty.k == TY_STR)
                assign(e, xstrdup("bas_read_s()"), e->ty);
            else
                assign(e, xstrdup("bas_read_n()"), ty_of(TY_SNG));
        }
        return;
    case S_RESTORE:
        ind();
        if (s->text) {
            Stmt *l = find_label(&G->main->body, s->text);
            fprintf(out, "bas_restore(%d);\n", l ? data_index_before(l->id) : 0);
        } else
            fputs("bas_restore(0);\n", out);
        return;
    case S_RANDOMIZE:
        ind();
        fprintf(out, "bas_randomize(%s);\n", s->a ? ce(s->a) : "bas_timer()");
        return;
    case S_SWAP:
        if (!s->a || !s->b)
            return;
        ind();
        if (s->a->ty.k == TY_STR)
            fprintf(out, "bas_sswap(&%s, &%s);\n", ce(s->a), ce(s->b));
        else
            fprintf(out, "{ %s t_ = %s; %s = %s; %s = t_; }\n", ctype(s->a->ty), ce(s->a), ce(s->a), ce(s->b),
                    ce(s->b));
        return;
    case S_SLEEP:
        ind();
        fprintf(out, "bas_sleep(%s);\n", s->a ? ce(s->a) : "-1.0");
        return;
    case S_PSET:
        ind();
        fprintf(out, "bas_pset(%s, %s, %d, %s, %d);\n", ce(s->a), ce(s->b), s->has[0], s->c ? ce(s->c) : "0",
                s->flag);
        return;
    case S_LINE:
        ind();
        fprintf(out, "bas_line(%d, %s, %s, %s, %s, %d, %s, %d);\n", s->has[0], s->a ? ce(s->a) : "0",
                s->b ? ce(s->b) : "0", ce(s->c), ce(s->d), s->has[1],
                s->items.n ? ce(s->items.v[0]) : "0", s->flag);
        return;
    case S_CIRCLE:
        ind();
        if (!s->items.n) {
            fprintf(out, "bas_circle(%s, %s, %s, %d, %s);\n", ce(s->a), ce(s->b), ce(s->c), s->has[0],
                    s->d ? ce(s->d) : "0");
            return;
        }
        fprintf(out, "bas_arc(%s, %s, %s, %d, %s", ce(s->a), ce(s->b), ce(s->c), s->has[0], s->d ? ce(s->d) : "0");
        for (i = 0; i < 3; i++) {
            Expr *v = i < s->items.n ? s->items.v[i] : NULL;
            fprintf(out, ", %d, %s", v != NULL, v ? ce(v) : "0.0");
        }
        fputs(");\n", out);
        return;
    case S_PALETTE:
        ind();
        fprintf(out, "bas_palette(%d, %s, %s);\n", s->a != NULL, s->a ? ce(s->a) : "0", s->b ? ce(s->b) : "0");
        return;
    case S_PAINT:
        ind();
        fprintf(out, "bas_paint(%s, %s, %d, %s, %d, %s);\n", ce(s->a), ce(s->b), s->c != NULL, s->c ? ce(s->c) : "0",
                s->d != NULL, s->d ? ce(s->d) : "0");
        return;
    case S_GET:
    case S_PUT: {
        Expr *a = s->items.n ? s->items.v[0] : NULL;
        if (!a || !a->sym)
            return;
        ind();
        if (s->kind == S_GET)
            fprintf(out, "bas_get(%s, %s, %s, %s, &%s);\n", ce(s->a), ce(s->b), ce(s->c), ce(s->d), var_ref(a->sym));
        else
            fprintf(out, "bas_put(%s, %s, &%s, %d);\n", ce(s->a), ce(s->b), var_ref(a->sym), s->flag);
        return;
    }
    case S_PLAY:
        reset_tmp_for(s->a);
        ind();
        fprintf(out, "bas_play(%s);\n", ce(s->a));
        return;
    case S_SOUND:
        ind();
        fprintf(out, "bas_sound(%s, %s);\n", ce(s->a), ce(s->b));
        return;
    case S_OPEN:
        if (!s->b)
            return;
        reset_tmp_for(s->a);
        ind();
        fprintf(out, "bas_open(%s, %d, %s);\n", ce(s->a), s->flag, ce(s->b));
        return;
    case S_CLOSE:
        if (!s->items.n) {
            ind();
            fputs("bas_close_all();\n", out);
        }
        for (i = 0; i < s->items.n; i++) {
            ind();
            fprintf(out, "bas_close(%s);\n", ce(s->items.v[i]));
        }
        return;
    case S_WRITE:
        if (stmt_makes_tmp(s)) {
            ind();
            fputs("bas_tmp_top = _tm;\n", out);
        }
        if (s->d) {
            ind();
            fprintf(out, "bas_fsel_out(%s);\n", ce(s->d));
        }
        for (i = 0; i < s->items.n; i++) {
            Expr *x = s->items.v[i];
            ind();
            if (x->ty.k == TY_STR)
                fprintf(out, "bas_wstr(%s);\n", ce(x));
            else if (x->ty.k == TY_INT)
                fprintf(out, "bas_wnum(bas_istr(%s));\n", ce(x));
            else
                fprintf(out, "bas_wnum(bas_str(%s));\n", ce(x));
            if (i + 1 < s->items.n) {
                ind();
                fputs("bas_wsep();\n", out);
            }
        }
        ind();
        fputs("bas_pnl();\n", out);
        if (s->d) {
            ind();
            fputs("bas_fsel_end();\n", out);
        }
        return;
    case S_BEEP:
        ind();
        fputs("bas_beep();\n", out);
        return;
    case S_MIDSET:
        if (makes_tmp(s->b) || makes_tmp(s->c) || (s->d && makes_tmp(s->d))) {
            ind();
            fputs("bas_tmp_top = _tm;\n", out);
        }
        ind();
        fprintf(out, "bas_midset(&%s, %s, %s, %s);\n", ce(s->a), ce(s->c), s->d ? ce(s->d) : "-1", ce(s->b));
        return;
    case S_DRAWTEXT:
        if (stmt_makes_tmp(s)) {
            ind();
            fputs("bas_tmp_top = _tm;\n", out);
        }
        ind();
        fprintf(out, "bas_drawtext(%s, %s, %s, %d, %s, %d, %s);\n", ce(s->b), ce(s->c), ce(s->a),
                s->has[0], s->has[0] ? ce(s->items.v[0]) : "1", s->has[1], s->has[1] ? ce(s->items.v[1]) : "0");
        return;
    case S_SPRITEDEF:
    case S_SPRITE:
        if (stmt_makes_tmp(s)) {
            ind();
            fputs("bas_tmp_top = _tm;\n", out);
        }
        if (s->kind == S_SPRITE)
            goto sprite;
        ind();
        fprintf(out, "bas_spritedef(%s, %s, %s, %s, %s, %s, %d, %s, %s);\n", ce(s->a), ce(s->b),
                ce(s->items.v[0]), ce(s->items.v[1]), ce(s->items.v[2]), ce(s->items.v[3]), s->has[0],
                s->has[0] ? ce(s->items.v[4]) : "0", s->has[0] ? ce(s->items.v[5]) : "0");
        return;
    sprite: {
        int k;
        const char *arg[4];
        for (k = 0; k < 4; k++)
            arg[k] = (k < s->items.n && s->items.v[k]) ? ce(s->items.v[k]) : (k < 2 ? "1" : "0");
        ind();
        fprintf(out, "bas_sprite(%s, %s, %s, %d, %s, %d, %s, %d, %s, %d, %s);\n", ce(s->a), ce(s->b), ce(s->c),
                s->has[0], arg[0], s->has[1], arg[1], s->has[2], arg[2], s->has[3], arg[3]);
        return;
    }
    case S_PLAYSOUND:
    case S_SOUNDCMD:
    case S_SOUNDVOLUME:
    case S_SOUNDSPEED:
    case S_KILL:
        if (stmt_makes_tmp(s)) {
            ind();
            fputs("bas_tmp_top = _tm;\n", out);
        }
        ind();
        if (s->kind == S_PLAYSOUND) {
            int k;
            fprintf(out, "bas_playsound(%s", ce(s->a));
            for (k = 0; k < 4; k++) {
                int has = k < s->items.n && s->items.v[k];
                fprintf(out, ", %d, %s", has, has ? ce(s->items.v[k]) : "0");
            }
            fputs(");\n", out);
        } else if (s->kind == S_SOUNDCMD)
            fprintf(out, "bas_soundcmd(%d, %d, %s);\n", (int)s->ival, s->a != NULL, s->a ? ce(s->a) : "0");
        else if (s->kind == S_SOUNDVOLUME)
            fprintf(out, "bas_soundvolume(%s, %d, %s);\n", ce(s->a), s->b != NULL, s->b ? ce(s->b) : "0");
        else if (s->kind == S_SOUNDSPEED)
            fprintf(out, "bas_soundspeed(%s, %s);\n", ce(s->a), ce(s->b));
        else
            fprintf(out, "bas_kill(%s);\n", ce(s->a));
        return;
    case S_SYNTH:
        /* TONE() handles: bas_tone_table[] (emit_program), checked by the run time */
        if (stmt_makes_tmp(s)) {
            ind();
            fputs("bas_tmp_top = _tm;\n", out);
        }
        ind();
        if (s->ival == 3) {
            int nk = s->items.n;
            fprintf(out, "bas_synthnote(%s, %s, %s, %s, %d, %s);\n", ce(s->a), ce(s->items.v[0]), ce(s->items.v[1]),
                    nk > 2 && s->items.v[2] ? ce(s->items.v[2]) : "0", nk > 3 && s->items.v[3] != NULL,
                    nk > 3 && s->items.v[3] ? ce(s->items.v[3]) : "15");
        } else
            fprintf(out, "bas_synth(%d, %d, %s, %s);\n", (int)s->ival,
                    s->ival == 4 || s->ival == 5 ? s->b != NULL : s->a != NULL,
                    s->a ? ce(s->a) : "0", s->b ? ce(s->b) : "0");
        return;
    case S_SAVEDATA:
    case S_LOADDATA: {
        int k;
        if (stmt_makes_tmp(s) || s->kind == S_LOADDATA) {
            ind();
            fputs("bas_tmp_top = _tm;\n", out);
        }
        ind();
        fprintf(out, "bas_%s_begin(%s);\n", s->kind == S_SAVEDATA ? "save" : "load", ce(s->a));
        if (s->kind == S_LOADDATA) {
            for (k = 0; k < s->items.n; k++) {
                Expr *e = s->items.v[k];
                int whole = e->kind == E_APPLY && e->noargs;
                ind();
                fprintf(out, "bas_load_want(%d, %s%s);\n", data_kind(e->ty), whole ? "&" : "",
                        whole ? var_ref(e->sym) : "0");
            }
            ind();
            fputs("bas_load_go();\n", out);
        }
        for (k = 0; k < s->items.n; k++) {
            Expr *e = s->items.v[k];
            int kind = data_kind(e->ty);
            if (e->kind == E_APPLY && e->noargs) {
                ind();
                fprintf(out, "bas_%s_arr(&%s, %d);\n", s->kind == S_SAVEDATA ? "save" : "load", var_ref(e->sym),
                        kind);
            } else if (s->kind == S_SAVEDATA) {
                ind();
                fprintf(out, "bas_save_%c(%s);\n", "ifs"[kind - 1], ce(e));
            } else
                assign(e, kind == 1 ? "bas_load_i()" : kind == 2 ? "bas_load_f()" : "bas_load_s()", ty_of(e->ty.k));
        }
        ind();
        fprintf(out, "bas_%s_end();\n", s->kind == S_SAVEDATA ? "save" : "load");
        return;
    }
    case S_POKE:
        if (makes_tmp(s->a) || makes_tmp(s->b)) {
            ind();
            fputs("bas_tmp_top = _tm;\n", out);
        }
        ind();
        fprintf(out, "bas_poke(%s, %s);\n", ce(s->a), ce(s->b));
        return;
    case S_ASM: {
        int k;
        ind();
        fputs("asm {", out);
        for (k = 0; k < s->items.n; k++) {
            const char *t = s->items.v[k];
            fprintf(out, " %s", c_string(t, (int)strlen(t)));
        }
        fputs(" }\n", out);
        return;
    }
    case S_VSYNC:
        ind();
        fputs("bas_vsync();\n", out);
        return;
    case S_SCREEN:
        ind();
        fprintf(out, "bas_screen(%s);\n", s->a ? ce(s->a) : "0");
        return;
    default:
        return;
    }
}

static void emit_block(Vec *b)
{
    int i;
    for (i = 0; i < b->n; i++)
        emit_stmt(b->v[i]);
}

/* ---- procedures ------------------------------------------------------------ */

static char *proc_sig(Proc *p)
{
    Buf b = {0};
    int i;
    const char *rt = p->is_func ? ctype(p->ret) : "void";
    buf_printf(&b, "static %s %s(", rt, p->cname);
    if (!p->params.n)
        buf_puts(&b, "void");
    for (i = 0; i < p->params.n; i++) {
        Param *pa = p->params.v[i];
        Sym *s = NULL;
        int j;
        for (j = 0; j < p->syms.n; j++) {
            Sym *t = p->syms.v[j];
            if ((t->kind == SY_PARAM || t->kind == SY_ARRPARAM) && strcmp(t->name, pa->name) == 0 &&
                t->ty.k == pa->ty.k)
                s = t;
        }
        if (i)
            buf_puts(&b, ", ");
        if (pa->is_array)
            buf_printf(&b, "bas_arr *%s", s ? s->cname : pa->name);
        else if (pa->byval)
            buf_printf(&b, "%s %s", ctype(pa->ty), s ? s->cname : pa->name);
        else
            buf_printf(&b, "%s *%s", ctype(pa->ty), s ? s->cname : pa->name);
    }
    buf_putc(&b, ')');
    return b.s;
}

static void emit_var_decl(FILE *f, Sym *s, const char *pre)
{
    if (s->kind == SY_ARRAY)
        fprintf(f, "%sbas_arr %s;\n", pre, s->cname);
    else if (s->ty.k == TY_STR)
        fprintf(f, "%sbstr %s;\n", pre, s->cname);
    else if (s->ty.k == TY_REC)
        fprintf(f, "%s%s %s;\n", pre, ctype(s->ty), s->cname);
    else
        fprintf(f, "%s%s %s;\n", pre, ctype(s->ty), s->cname);
}

static void emit_autodim(Sym *s)
{
    int j;
    ind();
    fprintf(out, "bas_dim(&%s, %d, sizeof(%s), %d", s->cname, s->ty.k == TY_STR, ctype(s->ty), s->ndims);
    for (j = 0; j < s->ndims; j++)
        fprintf(out, ", %d, 10", G->option_base);
    fputs(");\n", out);
}

static void emit_gosub_dispatch(void)
{
    int i;
    fputs("gosub_return:\n", out);
    fputs("    switch (BAS_GS_POP()) {\n", out);
    for (i = 1; i <= gosub_points; i++)
        fprintf(out, "    case %d: goto R_%d;\n", i, i);
    fputs("    }\n", out);
    fputs("    bas_error(BAS_ERR_RETURN);\n", out);
}

static void emit_proc(Proc *p)
{
    FILE *real = out;
    char *body_text;
    size_t body_len;
    int i;
    int is_main = (p == G->main);
    cur = p;
    gosub_points = 0;
    nloops = 0;
    decls.len = 0;
    if (decls.s)
        decls.s[0] = 0;
    indent = 1;
    /* the body first, into memory: it adds to decls */
#ifdef _WIN32
    out = tmpfile();            /* no open_memstream on Windows: a scratch file, read back below */
#else
    out = open_memstream(&body_text, &body_len);
#endif
    if (!out)
        fatal("cannot open a scratch stream for the C of a procedure");
    last_line = -1;
    if (p->deffn_expr) {
        line_marker(p->line);
        if (p->ret.k == TY_STR) {
            fprintf(out, "    return bas_tret(%s, _tm);\n", ce(p->deffn_expr));
        } else
            fprintf(out, "    return %s;\n", ce(p->deffn_expr));
    } else {
        emit_block(&p->body);
        if (!is_main || 1) {
            fputs("    goto proc_exit;\n", out);
        }
        if (gosub_points || p->uses_gosub)
            emit_gosub_dispatch();
    }
#ifdef _WIN32
    fflush(out);
    body_len = (size_t)ftell(out);
    body_text = xcalloc(body_len + 1, 1);
    rewind(out);
    if (fread(body_text, 1, body_len, out) != body_len)
        fatal("cannot read back the C of a procedure");
#endif
    fclose(out);
    out = real;

    if (O->line_markers)
        fprintf(out, "#line %d \"%s\"\n", line_no(p->line), p->line / LINE_FILE ? line_file(p->line) : O->src_name);
    if (is_main)
        fputs("int main(void)\n{\n", out);
    else
        fprintf(out, "%s\n{\n", proc_sig(p));
    fputs(is_main ? "    int _tm = 0;\n" : "    int _tm = bas_tmp_top;\n", out);
    if (gosub_points || p->uses_gosub)
        fputs("    BAS_GOSUB_STACK();\n", out);
    for (i = 0; i < p->syms.n; i++) {
        Sym *s = p->syms.v[i];
        if (s->kind == SY_VAR || s->kind == SY_ARRAY) {
            if (s->ty.k == TY_STR || s->ty.k == TY_REC || s->kind == SY_ARRAY)
                fprintf(out, "    %s %s = {0};\n", s->kind == SY_ARRAY ? "bas_arr" : ctype(s->ty), s->cname);
            else
                fprintf(out, "    %s %s = 0;\n", ctype(s->ty), s->cname);
        }
    }
    if (decls.s)
        fputs(decls.s, out);
    if (is_main) {
        fprintf(out, "    bas_init(%d);\n", O->kbd_port);
        for (i = 0; i < G->globals.n; i++) {
            Sym *s = G->globals.v[i];
            if (s->kind == SY_ARRAY && !s->dimmed && s->ndims)
                emit_autodim(s);
        }
    } else {
        for (i = 0; i < p->syms.n; i++) {
            Sym *s = p->syms.v[i];
            if (s->kind == SY_ARRAY && !s->dimmed && s->ndims)
                emit_autodim(s);
        }
    }
    fwrite(body_text, 1, body_len, out);
    free(body_text);
    fputs("proc_exit:\n", out);
    if (is_main) {
        fputs("    bas_end();\n    return 0;\n", out);
    } else {
        for (i = 0; i < p->syms.n; i++) {
            Sym *s = p->syms.v[i];
            if (s->kind == SY_ARRAY)
                fprintf(out, "    bas_erase(&%s);\n", s->cname);
            else if (s->kind == SY_VAR && s->ty.k == TY_STR && strcmp(s->cname, "result") != 0)
                fprintf(out, "    bas_sfree(&%s);\n", s->cname);
        }
        /* SELECT CASE selectors on strings */
        {
            char *d = decls.s, *q;
            while (d && (q = strstr(d, "bstr sel_")) != NULL) {
                int id = atoi(q + 9);
                fprintf(out, "    bas_sfree(&sel_%d);\n", id);
                d = q + 9;
            }
        }
        /* hand back the caller's scratch space: a SUB called once a frame would
         * otherwise keep its last statement's temporaries for ever */
        if (p->is_func) {
            if (p->ret.k == TY_STR)
                fputs("    return bas_tret_free(&result, _tm);\n", out);
            else
                fputs("    bas_tmp_top = _tm;\n    return result;\n", out);
        } else
            fputs("    bas_tmp_top = _tm;\n    return;\n", out);
    }
    fputs("}\n\n", out);
}

static void emit_deffn(Proc *p)
{
    /* DEF FN with a single expression: no locals, no labels */
    FILE *real = out;
    (void)real;
    cur = p;
    if (O->line_markers)
        fprintf(out, "#line %d \"%s\"\n", line_no(p->line), p->line / LINE_FILE ? line_file(p->line) : O->src_name);
    fprintf(out, "%s\n{\n    int _tm = bas_tmp_top;\n", proc_sig(p));
    last_line = -1;
    if (p->ret.k == TY_STR)
        fprintf(out, "    return bas_tret(%s, _tm);\n", ce(p->deffn_expr));
    else
        fprintf(out, "    %s r = %s;\n    bas_tmp_top = _tm;\n    return r;\n", ctype(p->ret), ce(p->deffn_expr));
    fputs("}\n\n", out);
}

/* ---- DATA -------------------------------------------------------------------- */

static void emit_data(void)
{
    int i;
    int total = 0;
    Buf b = {0};
    for (i = 0; i < G->data.n; i++) {
        Stmt *d = G->data.v[i];
        const char *p = d->text ? d->text : "";
        int n = 0;
        for (;;) {
            Buf item = {0};
            char *num_end;
            double v;
            int isnum;
            int quoted = 0;
            while (*p == ' ' || *p == '\t')
                p++;
            if (*p == '"') {
                quoted = 1;
                p++;
                while (*p && *p != '"')
                    buf_putc(&item, *p++);
                if (*p == '"')
                    p++;
                while (*p && *p != ',')
                    p++;
            } else {
                while (*p && *p != ',')
                    buf_putc(&item, *p++);
                while (item.len > 0 && (item.s[item.len - 1] == ' ' || item.s[item.len - 1] == '\t'))
                    item.s[--item.len] = 0;
            }
            if (!item.s)
                item.s = xstrdup("");
            /* a number item: decimal, or &H / &O as in QBasic. An empty item reads as 0 or "".
               isnum = 0 marks a word or a quoted string, which READ into a number refuses. */
            if (!quoted && (item.s[0] == '&') && (item.s[1] == 'H' || item.s[1] == 'h' || item.s[1] == 'O' || item.s[1] == 'o')) {
                v = (double)(long)(int)strtoul(item.s + 2, &num_end, (item.s[1] == 'H' || item.s[1] == 'h') ? 16 : 8);
                isnum = item.s[2] && *num_end == 0;
            } else {
                v = strtod(item.s, &num_end);
                isnum = !quoted && (*item.s == 0 || *num_end == 0);
            }
            buf_printf(&b, "    {%d, %s, %.9g, %d},\n", (int)strlen(item.s), c_string(item.s, (int)strlen(item.s)),
                       isnum && *item.s ? v : 0.0, isnum);
            n++;
            if (*p != ',')
                break;
            p++;
        }
        d->len = n;
        total += n;
    }
    fprintf(out, "static const bas_datum bas_data_table[] = {\n%s    {0, \"\", 0, 0}\n};\n", b.s ? b.s : "");
    fprintf(out, "static const int bas_data_count = %d;\n\n", total);
}

/* ---- the program ------------------------------------------------------------- */

void emit_program(Program *p, FILE *f, EmitOpts *o)
{
    int i, j;
    out = f;
    G = p;
    O = o;
    fprintf(out, "/* Generated by V32BASIC %s from %s. Build with v32cc --hosted. */\n", V32BASIC_VERSION,
            o->src_name);
    fprintf(out, "#define BAS_TMP_WORDS %d\n#define BAS_GOSUB_DEPTH %d\n", o->tmp_words, o->gosub_depth);
    if (meta_title)
        fprintf(out, "#title \"%s\"\n", meta_title);
    if (meta_version)
        fprintf(out, "#version %s\n", meta_version);
    for (i = 0; i < p->maps.n; i++) {
        TileMap *m = p->maps.v[i];
        fprintf(out, "#tilemap BAS_MAP%d %s", i, c_string(m->path, (int)strlen(m->path)));
        if (m->layer)
            fprintf(out, " %s", c_string(m->layer, (int)strlen(m->layer)));
        if (m->vmap)
            fprintf(out, " %d %d", m->width, m->height);
        fputc('\n', out);
    }
    for (i = 0; i < p->textures.n; i++)
        fprintf(out, "#texture BAS_TEX%d \"%s\"\n", i, (char *)p->textures.v[i]);
    for (i = 0; i < p->sounds.n; i++)
        fprintf(out, "#sound BAS_SND%d \"%s\"\n", i, (char *)p->sounds.v[i]);
    if (p->uses_card) {
        /* the memory card's signature: '$SAVEID, else the title, else the file's name */
        Buf id = {0};
        const char *src = meta_saveid ? meta_saveid : meta_title ? meta_title : o->src_name;
        int n = meta_saveid || meta_title ? (int)strlen(src) : (int)strcspn(src, ".");
        if (n > 20)
            n = 20;
        for (j = 0; j < n; j++)
            if (src[j] != '"' && src[j] != '\\')
                buf_putc(&id, src[j]);
        fprintf(out, "#define BAS_USE_CARD 1\n#define BAS_SAVEID \"%s\"\n", id.s ? id.s : "V32BASIC");
        free(id.s);
    }
    if (p->tones.n)
        fputs("#define BAS_USE_SYNTH 1\n", out);
    if (p->uses_shadow)
        fputs("#define BAS_USE_SHADOW 1\n", out);
    if (p->uses_files)
        fputs("#define BAS_USE_FILES 1\n", out);
    if (p->uses_strig)
        fputs("#define BAS_USE_STRIG 1\n", out);
    if (p->uses_play)
        for (i = 0; i < p->sounds.n; i++) {
            const char *f = p->sounds.v[i];
            size_t len = strlen(f), want = strlen("v32basic_tone.wav");
            if (len >= want && !strcmp(f + len - want, "v32basic_tone.wav"))    /* beside the program */
                fprintf(out, "#define BAS_USE_PLAY 1\n#define BAS_TONE_SND BAS_SND%d\n", i);
        }
    if (meta_dos_arrows)
        fputs("#define BAS_DOS_ARROWS 1\n", out);
    if (!meta_padkeys)
        fputs("#define BAS_PAD_KEYS 0\n", out);
    fputs("#include \"basrt.h\"\n\n", out);
    if (p->tones.n) {
        /* '$TONE: the V32SYNTH player (v32cc's <v32synth.h>) and one bank per file */
        fputs("#include <v32synth.h>\n", out);
        for (i = 0; i < p->tones.n; i++) {
            Tone *t = p->tones.v[i];
            char name[32], *text;
            snprintf(name, sizeof name, "bas_tone%d", i);
            text = v32s_c_bank(t->doc, name, t->wave_sound, "");
            if (!text)
                fatal("out of memory");
            fprintf(out, "/* '$TONE: '%s' */\n%s\n", t->name, text);
            free(text);
        }
        /* what TONE("name") returns: 1 + an index in this table */
        fprintf(out, "#define BAS_NTONES %d\nstatic const int *const bas_tone_table[%d] = {\n", p->tone_uses.n,
                p->tone_uses.n ? p->tone_uses.n : 1);
        for (i = 0; i < p->tone_uses.n; i++)
            fprintf(out, "    %s,\n", (char *)p->tone_uses.v[i]);
        fputs(p->tone_uses.n ? "};\nstatic const char bas_tone_kind[] = \"" : "    0\n};\nstatic const char bas_tone_kind[] = \"",
              out);
        for (i = 0; i < p->tone_uses.n; i++)
            fputc((int)(intptr_t)p->tone_kinds.v[i], out);
        fputs("\";\n\n", out);
    }
    for (i = 0; i < p->recs.n; i++) {
        RecDef *r = p->recs.v[i];
        fprintf(out, "typedef struct {\n");
        for (j = 0; j < r->fields.n; j++) {
            Field *fl = r->fields.v[j];
            fprintf(out, "    %s f_%s;\n", ctype(fl->ty), fl->name);
        }
        fprintf(out, "} rec_%s;\n\n", r->name);
    }
    emit_data();
    for (i = 0; i < p->globals.n; i++) {
        Sym *s = p->globals.v[i];
        if (s->kind == SY_VAR || s->kind == SY_ARRAY)
            emit_var_decl(out, s, "static ");
    }
    fputc('\n', out);
    for (i = 0; i < p->procs.n; i++)
        fprintf(out, "%s;\n", proc_sig(p->procs.v[i]));
    fputc('\n', out);
    for (i = 0; i < p->procs.n; i++) {
        Proc *pr = p->procs.v[i];
        if (pr->deffn_expr)
            emit_deffn(pr);
        else
            emit_proc(pr);
    }
    emit_proc(p->main);
    fputs("#include \"basrt.c\"\n", out);
}
