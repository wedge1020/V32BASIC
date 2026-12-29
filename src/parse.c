/* parse.c -- tokens to a tree: one Proc for the module-level code and one for
 * each SUB, FUNCTION and DEF FN. Names are not resolved here (sema.c does
 * that), except that the names of SUBs and FUNCTIONs are collected first, so
 * that `Name arg, arg` can be told apart from an assignment. */
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include "V32BASIC.h"
#include "tmx.h"

typedef struct {
    Token *t;
    int pos, n;
    Program *prog;
    Proc *cur;
    Vec subnames;           /* char*: SUBs and FUNCTIONs (upper case) */
    int ids;
    int block;              /* what parse_block is reading now (STOP_NONE: the module's top level) */
} P;

static Token *tk(P *p) { return &p->t[p->pos]; }
static Token *tk1(P *p) { return &p->t[p->pos + 1 < p->n ? p->pos + 1 : p->pos]; }
static void adv(P *p) { if (p->pos < p->n - 1) p->pos++; }
static int iskw(P *p, int kw) { return tk(p)->kind == TK_KW && tk(p)->kw == kw; }
static int isop(P *p, int op) { return tk(p)->kind == TK_OP && tk(p)->op == op; }
static int at_end(P *p) { int k = tk(p)->kind; return k == TK_NL || k == TK_COLON || k == TK_EOF; }

static int acceptkw(P *p, int kw)
{
    if (iskw(p, kw)) {
        adv(p);
        return 1;
    }
    return 0;
}

static int acceptop(P *p, int op)
{
    if (isop(p, op)) {
        adv(p);
        return 1;
    }
    return 0;
}

static const char *tokdesc(Token *t)
{
    static char buf[64];
    switch (t->kind) {
    case TK_EOF: return "end of file";
    case TK_NL: return "end of line";
    case TK_COLON: return "':'";
    case TK_KW: return kw_names[t->kw];
    case TK_ID: snprintf(buf, sizeof buf, "'%s'", t->text); return buf;
    case TK_STR: return "a string";
    case TK_INT: case TK_FLT: return "a number";
    case TK_OP:
        if (t->op == OP_NE) return "'<>'";
        if (t->op == OP_LE) return "'<='";
        if (t->op == OP_GE) return "'>='";
        snprintf(buf, sizeof buf, "'%c'", t->op);
        return buf;
    }
    return "?";
}

static void expectop(P *p, int op)
{
    if (!acceptop(p, op))
        error_at(tk(p)->line, "expected '%c' but found %s", op, tokdesc(tk(p)));
}

static void expectkw(P *p, int kw)
{
    if (!acceptkw(p, kw))
        error_at(tk(p)->line, "expected %s but found %s", kw_names[kw], tokdesc(tk(p)));
}

/* skip to the end of the statement after an error */
static void sync_stmt(P *p)
{
    while (!at_end(p))
        adv(p);
}

/* After ON: QBasic's traps, ON ERROR GOTO and ON TIMER(n) GOSUB and the like. They are not here; without
   this, those whose name is no keyword would be taken for the variable of an ON expression GOTO. */
static int refuse_trap(P *p, int line)
{
    static const char *const events[] = {"COM", "KEY", "PEN", "PLAY", "STRIG", "TIMER", "UEVENT", NULL};
    Token *t = tk(p);
    const char *name = t->kind == TK_KW ? kw_names[t->kw] : t->kind == TK_ID && t->suffix == 0 ? t->text : "";
    int i;
    if (strcmp(name, "ERROR") == 0) {
        error_at(line, "ON ERROR is not supported: a run-time error prints its message and ends the program");
        return 1;
    }
    for (i = 0; events[i]; i++)
        if (strcmp(name, events[i]) == 0) {
            error_at(line, "ON %s is not supported: events are not trapped, look for them in the program's loop", name);
            return 1;
        }
    return 0;
}

static int is_subname(P *p, const char *name)
{
    int i;
    for (i = 0; i < p->subnames.n; i++)
        if (strcmp(p->subnames.v[i], name) == 0)
            return 1;
    return 0;
}

static Expr *new_expr(int kind, int line)
{
    Expr *e = xcalloc(1, sizeof(Expr));
    e->kind = kind;
    e->line = line;
    return e;
}

static Stmt *new_stmt(P *p, int kind, int line)
{
    Stmt *s = xcalloc(1, sizeof(Stmt));
    s->kind = kind;
    s->line = line;
    s->id = ++p->ids;
    return s;
}

/* ---- expressions ---------------------------------------------------------- */

static Expr *expr(P *p);

static Expr *binop(int op, Expr *a, Expr *b, int line)
{
    Expr *e = new_expr(E_BIN, line);
    e->op = op;
    e->a = a;
    e->b = b;
    return e;
}

static void parse_args(P *p, Vec *args, int *noargs)
{
    /* after '(' */
    if (acceptop(p, ')')) {
        if (noargs)
            *noargs = 1;
        return;
    }
    for (;;) {
        vec_push(args, expr(p));
        if (!acceptop(p, ','))
            break;
    }
    expectop(p, ')');
}

static Expr *postfix(P *p, Expr *e)
{
    while (isop(p, '.') && tk1(p)->kind == TK_ID) {
        Expr *f;
        adv(p);
        f = new_expr(E_FIELD, tk(p)->line);
        f->a = e;
        f->text = tk(p)->text;
        f->suffix = tk(p)->suffix;
        adv(p);
        e = f;
    }
    return e;
}

static Expr *primary(P *p)
{
    Token *t = tk(p);
    Expr *e;
    if (t->kind == TK_INT) {
        e = new_expr(E_INT, t->line);
        e->ival = t->ival;
        e->fval = t->fval;
        adv(p);
        return e;
    }
    if (t->kind == TK_FLT) {
        e = new_expr(E_FLT, t->line);
        e->fval = t->fval;
        e->text = t->text;
        adv(p);
        return e;
    }
    if (t->kind == TK_STR) {
        e = new_expr(E_STR, t->line);
        e->text = t->text;
        e->len = (int)strlen(t->text);
        adv(p);
        return e;
    }
    if (t->kind == TK_OP && t->op == '(') {
        adv(p);
        e = expr(p);
        expectop(p, ')');
        e->paren = 1;
        return e;
    }
    if (t->kind == TK_ID) {
        adv(p);
        if (isop(p, '(')) {
            adv(p);
            e = new_expr(E_APPLY, t->line);
            e->text = t->text;
            e->suffix = t->suffix;
            if (t->suffix == '$' && strcmp(t->text, "INPUT") == 0) {
                /* INPUT$(n [, [#]file]) */
                vec_push(&e->args, expr(p));
                if (acceptop(p, ',')) {
                    acceptop(p, '#');
                    vec_push(&e->args, expr(p));
                }
                expectop(p, ')');
            } else
                parse_args(p, &e->args, &e->noargs);
        } else {
            e = new_expr(E_NAME, t->line);
            e->text = t->text;
            e->suffix = t->suffix;
        }
        return postfix(p, e);
    }
    /* a few keywords double as functions */
    if (t->kind == TK_KW && (t->kw == KW_STRING || t->kw == KW_INPUT || t->kw == KW_SCREEN)) {
        error_at(t->line, "%s is not supported as a function", kw_names[t->kw]);
        adv(p);
        return new_expr(E_INT, t->line);
    }
    error_at(t->line, "expected an expression but found %s", tokdesc(t));
    if (!at_end(p))
        adv(p);
    return new_expr(E_INT, t->line);
}

static Expr *power(P *p);

static Expr *negation(P *p)
{
    if (isop(p, '-') || isop(p, '+')) {
        int op = tk(p)->op, line = tk(p)->line;
        Expr *e;
        adv(p);
        e = negation(p);
        if (op == '+')
            return e;
        if (e->kind == E_INT) {
            e->ival = -e->ival;
            e->fval = -e->fval;
            return e;
        }
        if (e->kind == E_FLT) {
            e->fval = -e->fval;
            e->text = NULL;
            return e;
        }
        {
            Expr *u = new_expr(E_UN, line);
            u->op = '-';
            u->a = e;
            return u;
        }
    }
    return power(p);
}

static Expr *power(P *p)
{
    Expr *e = primary(p);
    while (isop(p, '^')) {
        int line = tk(p)->line;
        adv(p);
        e = binop('^', e, isop(p, '-') ? negation(p) : primary(p), line);
    }
    return e;
}

static Expr *mul(P *p)
{
    Expr *e = negation(p);
    while (isop(p, '*') || isop(p, '/')) {
        int op = tk(p)->op, line = tk(p)->line;
        adv(p);
        e = binop(op, e, negation(p), line);
    }
    return e;
}

static Expr *idiv(P *p)
{
    Expr *e = mul(p);
    while (isop(p, '\\')) {
        int line = tk(p)->line;
        adv(p);
        e = binop('\\', e, mul(p), line);
    }
    return e;
}

static Expr *mod(P *p)
{
    Expr *e = idiv(p);
    while (iskw(p, KW_MOD)) {
        int line = tk(p)->line;
        adv(p);
        e = binop(KW_MOD + 1000, e, idiv(p), line);
    }
    return e;
}

static Expr *add(P *p)
{
    Expr *e = mod(p);
    while (isop(p, '+') || isop(p, '-')) {
        int op = tk(p)->op, line = tk(p)->line;
        adv(p);
        e = binop(op, e, mod(p), line);
    }
    return e;
}

static Expr *rel(P *p)
{
    Expr *e = add(p);
    while (isop(p, '=') || isop(p, '<') || isop(p, '>') || isop(p, OP_NE) || isop(p, OP_LE) ||
           isop(p, OP_GE)) {
        int op = tk(p)->op, line = tk(p)->line;
        adv(p);
        e = binop(op, e, add(p), line);
    }
    return e;
}

static Expr *not_(P *p)
{
    if (iskw(p, KW_NOT)) {
        Expr *u = new_expr(E_UN, tk(p)->line);
        adv(p);
        u->op = KW_NOT + 1000;
        u->a = not_(p);
        return u;
    }
    return rel(p);
}

static Expr *logic(P *p, int level)
{
    static const int ops[] = { KW_IMP, KW_EQV, KW_XOR, KW_OR, KW_AND };
    Expr *e;
    if (level == 5)
        return not_(p);
    e = logic(p, level + 1);
    while (iskw(p, ops[level])) {
        int line = tk(p)->line;
        adv(p);
        e = binop(ops[level] + 1000, e, logic(p, level + 1), line);
    }
    return e;
}

static Expr *expr(P *p)
{
    return logic(p, 0);
}

/* an assignable place: name, name(args), with .field after either */
static Expr *lvalue(P *p)
{
    Token *t = tk(p);
    Expr *e;
    if (t->kind != TK_ID) {
        error_at(t->line, "expected a variable but found %s", tokdesc(t));
        sync_stmt(p);
        return NULL;
    }
    adv(p);
    if (isop(p, '(')) {
        adv(p);
        e = new_expr(E_APPLY, t->line);
        e->text = t->text;
        e->suffix = t->suffix;
        parse_args(p, &e->args, &e->noargs);
    } else {
        e = new_expr(E_NAME, t->line);
        e->text = t->text;
        e->suffix = t->suffix;
    }
    return postfix(p, e);
}

/* ---- statements ----------------------------------------------------------- */

static void parse_block(P *p, Vec *body, int stopkind);
static Stmt *statement(P *p);

/* where a block ends: the terminator keyword, left for the caller */
enum { STOP_NONE, STOP_IF, STOP_FOR, STOP_WHILE, STOP_DO, STOP_SELECT, STOP_PROC };

static int is_end_of(P *p, int kw)
{
    return iskw(p, KW_END) && tk1(p)->kind == TK_KW && tk1(p)->kw == kw;
}

static int at_block_end(P *p, int stop)
{
    switch (stop) {
    case STOP_IF:
        return iskw(p, KW_ELSE) || iskw(p, KW_ELSEIF) || is_end_of(p, KW_IF);
    case STOP_FOR:
        return iskw(p, KW_NEXT);
    case STOP_WHILE:
        return iskw(p, KW_WEND);
    case STOP_DO:
        return iskw(p, KW_LOOP);
    case STOP_SELECT:
        return iskw(p, KW_CASE) || is_end_of(p, KW_SELECT);
    case STOP_PROC:
        return is_end_of(p, KW_SUB) || is_end_of(p, KW_FUNCTION) || is_end_of(p, KW_DEF);
    }
    return 0;
}

static char *target_name(P *p)
{
    Token *t = tk(p);
    if (t->kind == TK_INT) {
        adv(p);
        return xprintf("%ld", t->ival);
    }
    if (t->kind == TK_ID) {
        adv(p);
        return t->text;
    }
    error_at(t->line, "expected a line number or label but found %s", tokdesc(t));
    return xstrdup("?");
}

/* a type after AS; recname is set for a TYPE name */
static Type as_type(P *p, char **recname)
{
    Type ty = {TY_NONE, NULL};
    *recname = NULL;
    if (acceptkw(p, KW_INTEGER) || acceptkw(p, KW_LONG))
        ty.k = TY_INT;
    else if (acceptkw(p, KW_SINGLE) || acceptkw(p, KW_DOUBLE))
        ty.k = TY_SNG;
    else if (acceptkw(p, KW_STRING)) {
        ty.k = TY_STR;
        if (acceptop(p, '*')) {
            warn_at(tk(p)->line, "fixed-length STRING * n is treated as a variable-length STRING");
            expr(p);
        }
    } else if (tk(p)->kind == TK_ID) {
        ty.k = TY_REC;
        *recname = tk(p)->text;
        adv(p);
    } else
        error_at(tk(p)->line, "expected a type after AS but found %s", tokdesc(tk(p)));
    return ty;
}

static void parse_dim_items(P *p, Stmt *s, int shared)
{
    do {
        DimItem *d = xcalloc(1, sizeof(DimItem));
        Token *t = tk(p);
        d->line = t->line;
        d->shared = shared;
        if (t->kind != TK_ID) {
            error_at(t->line, "expected a name in DIM but found %s", tokdesc(t));
            sync_stmt(p);
            return;
        }
        d->name = t->text;
        d->suffix = t->suffix;
        adv(p);
        if (acceptop(p, '(')) {
            d->is_array = 1;
            if (!isop(p, ')')) {
                for (;;) {
                    Expr *a = expr(p);
                    if (acceptkw(p, KW_TO)) {
                        vec_push(&d->lo, a);
                        vec_push(&d->hi, expr(p));
                    } else {
                        vec_push(&d->lo, NULL);
                        vec_push(&d->hi, a);
                    }
                    if (!acceptop(p, ','))
                        break;
                }
            }
            expectop(p, ')');
        }
        if (acceptkw(p, KW_AS))
            d->ty = as_type(p, &d->recname);
        vec_push(&s->items, d);
    } while (acceptop(p, ','));
}

static Stmt *parse_if(P *p, int line)
{
    Stmt *s = new_stmt(p, S_IF, line);
    s->a = expr(p);
    if (acceptkw(p, KW_GOTO)) {
        Stmt *g = new_stmt(p, S_GOTO, line);
        g->text = target_name(p);
        vec_push(&s->body, g);
        goto single_else;
    }
    expectkw(p, KW_THEN);
    if (tk(p)->kind != TK_NL && tk(p)->kind != TK_EOF) {
        /* single-line IF: THEN stmts [ELSE stmts], all on this line */
        if (tk(p)->kind == TK_INT) {
            Stmt *g = new_stmt(p, S_GOTO, line);
            g->text = target_name(p);
            vec_push(&s->body, g);
        } else {
            for (;;) {
                while (tk(p)->kind == TK_COLON)
                    adv(p);
                if (tk(p)->kind == TK_NL || tk(p)->kind == TK_EOF || iskw(p, KW_ELSE))
                    break;
                {
                    Stmt *b = statement(p);
                    if (b)
                        vec_push(&s->body, b);
                }
            }
        }
single_else:
        if (acceptkw(p, KW_ELSE)) {
            if (tk(p)->kind == TK_INT) {
                Stmt *g = new_stmt(p, S_GOTO, line);
                g->text = target_name(p);
                vec_push(&s->elseb, g);
            } else {
                for (;;) {
                    while (tk(p)->kind == TK_COLON)
                        adv(p);
                    if (tk(p)->kind == TK_NL || tk(p)->kind == TK_EOF)
                        break;
                    {
                        Stmt *b = statement(p);
                        if (b)
                            vec_push(&s->elseb, b);
                    }
                }
            }
        }
        return s;
    }
    /* block IF */
    parse_block(p, &s->body, STOP_IF);
    for (;;) {
        if (iskw(p, KW_ELSEIF)) {
            Stmt *e = new_stmt(p, S_IF, tk(p)->line);
            adv(p);
            e->a = expr(p);
            expectkw(p, KW_THEN);
            parse_block(p, &e->body, STOP_IF);
            vec_push(&s->elifs, e);
            continue;
        }
        if (acceptkw(p, KW_ELSE)) {
            parse_block(p, &s->elseb, STOP_IF);
            continue;
        }
        break;
    }
    if (is_end_of(p, KW_IF)) {
        adv(p);
        adv(p);
    } else
        error_at(line, "block IF without END IF");
    return s;
}

static Stmt *parse_for(P *p, int line)
{
    Stmt *s = new_stmt(p, S_FOR, line);
    Token *t = tk(p);
    if (t->kind != TK_ID) {
        error_at(line, "expected a variable after FOR");
        sync_stmt(p);
        return s;
    }
    s->a = new_expr(E_NAME, t->line);
    s->a->text = t->text;
    s->a->suffix = t->suffix;
    adv(p);
    expectop(p, '=');
    s->b = expr(p);
    expectkw(p, KW_TO);
    s->c = expr(p);
    if (acceptkw(p, KW_STEP))
        s->d = expr(p);
    parse_block(p, &s->body, STOP_FOR);
    if (acceptkw(p, KW_NEXT)) {
        if (tk(p)->kind == TK_ID) {
            if (strcmp(tk(p)->text, t->text) != 0)
                error_at(tk(p)->line, "NEXT %s does not match FOR %s", tk(p)->text, t->text);
            adv(p);
            if (isop(p, ',')) {
                /* NEXT I, J: the comma becomes the NEXT of the enclosing FOR */
                Token *c = tk(p);
                c->kind = TK_KW;
                c->kw = KW_NEXT;
                c->op = 0;
                c->bol = 2;     /* ends the statement before it, see parse_block */
            }
        }
    } else
        error_at(line, "FOR without NEXT");
    return s;
}

static Stmt *parse_do(P *p, int line)
{
    Stmt *s = new_stmt(p, S_DO, line);
    if (iskw(p, KW_WHILE) || iskw(p, KW_UNTIL)) {
        s->flag = 1 | (iskw(p, KW_UNTIL) ? 4 : 0);
        adv(p);
        s->a = expr(p);
    }
    parse_block(p, &s->body, STOP_DO);
    if (acceptkw(p, KW_LOOP)) {
        if (iskw(p, KW_WHILE) || iskw(p, KW_UNTIL)) {
            if (s->flag)
                error_at(tk(p)->line, "a DO loop takes a condition at the top or at the bottom, not both");
            s->flag = 2 | (iskw(p, KW_UNTIL) ? 4 : 0);
            adv(p);
            s->a = expr(p);
        }
    } else
        error_at(line, "DO without LOOP");
    return s;
}

static Stmt *parse_select(P *p, int line)
{
    Stmt *s = new_stmt(p, S_SELECT, line);
    expectkw(p, KW_CASE);
    s->a = expr(p);
    /* skip to the first CASE */
    for (;;) {
        while (tk(p)->kind == TK_NL || tk(p)->kind == TK_COLON)
            adv(p);
        /* the first CASE (or an empty SELECT's END SELECT) may carry a line number */
        if (tk(p)->bol && tk(p)->kind == TK_INT && tk1(p)->kind == TK_KW &&
            (tk1(p)->kw == KW_CASE || tk1(p)->kw == KW_END))
            adv(p);
        if (!iskw(p, KW_CASE))
            break;
        adv(p);
        {
            CaseClause *c = xcalloc(1, sizeof(CaseClause));
            if (acceptkw(p, KW_ELSE))
                c->is_else = 1;
            else {
                do {
                    CaseTest *ct = xcalloc(1, sizeof(CaseTest));
                    if (acceptkw(p, KW_IS)) {
                        ct->kind = 2;
                        if (tk(p)->kind == TK_OP)
                            ct->op = tk(p)->op;
                        adv(p);
                        ct->a = add(p);
                    } else {
                        ct->a = expr(p);
                        if (acceptkw(p, KW_TO)) {
                            ct->kind = 1;
                            ct->b = expr(p);
                        }
                    }
                    vec_push(&c->tests, ct);
                } while (acceptop(p, ','));
            }
            parse_block(p, &c->body, STOP_SELECT);
            vec_push(&s->items, c);
        }
    }
    if (is_end_of(p, KW_SELECT)) {
        adv(p);
        adv(p);
    } else
        error_at(line, "SELECT CASE without END SELECT");
    return s;
}

static Stmt *parse_print(P *p, int line)
{
    Stmt *s = new_stmt(p, S_PRINT, line);
    if (acceptop(p, '#')) {
        s->d = expr(p);     /* the file number */
        if (!acceptop(p, ',') && !at_end(p))
            error_at(line, "PRINT #: expected a comma after the file number");
    }
    if (acceptkw(p, KW_USING)) {
        s->c = expr(p);     /* the format; then the values, separated by ; or , */
        if (!acceptop(p, ';') && !acceptop(p, ',')) {
            error_at(line, "PRINT USING: expected ; after the format");
            sync_stmt(p);
            return s;
        }
    }
    while (!at_end(p) && !iskw(p, KW_ELSE)) {
        PrintItem *it = xcalloc(1, sizeof(PrintItem));
        if (isop(p, ';') || isop(p, ',')) {
            it->sep = tk(p)->op;
            adv(p);
            vec_push(&s->items, it);
            continue;
        }
        if (tk(p)->kind == TK_ID && tk(p)->suffix == 0 && tk1(p)->kind == TK_OP && tk1(p)->op == '(' &&
            (strcmp(tk(p)->text, "TAB") == 0 || strcmp(tk(p)->text, "SPC") == 0)) {
            it->func = tk(p)->text[0];
            adv(p);
            adv(p);
            it->e = expr(p);
            expectop(p, ')');
        } else
            it->e = expr(p);
        if (isop(p, ';') || isop(p, ',')) {
            it->sep = tk(p)->op;
            adv(p);
        }
        vec_push(&s->items, it);
    }
    return s;
}

static Stmt *parse_input(P *p, int line, int is_line)
{
    Stmt *s = new_stmt(p, is_line ? S_LINEINPUT : S_INPUT, line);
    acceptop(p, ';');       /* INPUT; keeps the cursor on the line: not distinguished */
    if (acceptop(p, '#')) {
        s->d = expr(p);     /* the file number */
        expectop(p, ',');
    } else if (tk(p)->kind == TK_STR) {
        s->text = tk(p)->text;
        s->len = (int)strlen(s->text);
        adv(p);
        if (acceptop(p, ','))
            s->flag = 1;
        else
            expectop(p, ';');
    }
    if (is_line)
        s->flag = 1;
    do {
        Expr *e = lvalue(p);
        if (e)
            vec_push(&s->items, e);
    } while (!is_line && acceptop(p, ','));
    return s;
}

/* (x, y) in graphics statements */
static void coord(P *p, Expr **x, Expr **y)
{
    expectop(p, '(');
    *x = expr(p);
    expectop(p, ',');
    *y = expr(p);
    expectop(p, ')');
}

static int deftype_kw(int kw)
{
    switch (kw) {
    case KW_DEFINT: case KW_DEFLNG: return TY_INT;
    case KW_DEFSNG: case KW_DEFDBL: return TY_SNG;
    case KW_DEFSTR: return TY_STR;
    }
    return 0;
}

static void parse_deftype(P *p, int ty)
{
    do {
        Token *t = tk(p);
        int a, b;
        if (t->kind != TK_ID || strlen(t->text) != 1) {
            error_at(t->line, "expected a letter range");
            sync_stmt(p);
            return;
        }
        a = b = t->text[0];
        adv(p);
        if (acceptop(p, '-')) {
            if (tk(p)->kind == TK_ID && strlen(tk(p)->text) == 1)
                b = tk(p)->text[0];
            adv(p);
        }
        for (; a <= b; a++)
            p->prog->deftype[a - 'A'] = (char)ty;
    } while (acceptop(p, ','));
}

static Proc *new_proc(P *p, const char *name, int suffix, int is_func, int line)
{
    Proc *pr = xcalloc(1, sizeof(Proc));
    pr->name = xstrdup(name);
    pr->suffix = suffix;
    pr->is_func = is_func;
    pr->line = line;
    (void)p;
    return pr;
}

static void parse_params(P *p, Proc *pr)
{
    if (!acceptop(p, '('))
        return;
    if (acceptop(p, ')'))
        return;
    do {
        Param *pa = xcalloc(1, sizeof(Param));
        pa->byval = acceptkw(p, KW_BYVAL);
        if (tk(p)->kind != TK_ID) {
            error_at(tk(p)->line, "expected a parameter name");
            sync_stmt(p);
            return;
        }
        pa->name = tk(p)->text;
        pa->suffix = tk(p)->suffix;
        pa->line = tk(p)->line;
        adv(p);
        if (acceptop(p, '(')) {
            expectop(p, ')');
            pa->is_array = 1;
        }
        if (acceptkw(p, KW_AS))
            pa->ty = as_type(p, &pa->recname);
        vec_push(&pr->params, pa);
    } while (acceptop(p, ','));
    expectop(p, ')');
}

static Proc *find_proc(P *p, const char *name)
{
    int i;
    for (i = 0; i < p->prog->procs.n; i++) {
        Proc *pr = p->prog->procs.v[i];
        if (strcmp(pr->name, name) == 0)
            return pr;
    }
    return NULL;
}

static void parse_proc(P *p, int is_func, int line)
{
    Token *t = tk(p);
    Proc *pr, *old;
    if (t->kind != TK_ID) {
        error_at(line, "expected a name after %s", is_func ? "FUNCTION" : "SUB");
        sync_stmt(p);
        return;
    }
    adv(p);
    pr = find_proc(p, t->text);
    if (pr && pr->defined) {
        error_at(line, "%s is defined twice (first on line %d)", t->text, pr->line);
        pr = NULL;
    }
    if (!pr) {
        pr = new_proc(p, t->text, t->suffix, is_func, line);
        vec_push(&p->prog->procs, pr);
    }
    pr->defined = 1;
    pr->line = line;
    pr->suffix = t->suffix;
    pr->is_func = is_func;
    parse_params(p, pr);
    if (is_func && acceptkw(p, KW_AS)) {
        char *rn;
        pr->ret = as_type(p, &rn);
        if (pr->ret.k == TY_REC) {
            error_at(line, "a FUNCTION cannot return a TYPE");
            pr->ret.k = TY_SNG;
        }
    }
    acceptkw(p, KW_STATIC);
    old = p->cur;
    p->cur = pr;
    parse_block(p, &pr->body, STOP_PROC);
    if (is_end_of(p, is_func ? KW_FUNCTION : KW_SUB)) {
        adv(p);
        adv(p);
    } else
        error_at(line, "%s %s without END %s", is_func ? "FUNCTION" : "SUB", pr->name,
                 is_func ? "FUNCTION" : "SUB");
    p->cur = old;
}

static void parse_type(P *p, int line)
{
    RecDef *r = xcalloc(1, sizeof(RecDef));
    if (tk(p)->kind != TK_ID) {
        error_at(line, "expected a name after TYPE");
        sync_stmt(p);
        return;
    }
    r->name = tk(p)->text;
    r->line = line;
    adv(p);
    for (;;) {
        while (tk(p)->kind == TK_NL || tk(p)->kind == TK_COLON)
            adv(p);
        if (is_end_of(p, KW_TYPE)) {
            adv(p);
            adv(p);
            break;
        }
        if (tk(p)->kind == TK_EOF) {
            error_at(line, "TYPE without END TYPE");
            break;
        }
        if (tk(p)->kind != TK_ID) {
            error_at(tk(p)->line, "expected a field name in TYPE %s", r->name);
            sync_stmt(p);
            continue;
        }
        {
            Field *f = xcalloc(1, sizeof(Field));
            char *rn;
            f->name = tk(p)->text;
            adv(p);
            expectkw(p, KW_AS);
            f->ty = as_type(p, &rn);
            if (f->ty.k == TY_STR)
                error_at(tk(p)->line, "STRING fields in a TYPE are not supported yet");
            if (f->ty.k == TY_REC) {
                int i;
                for (i = 0; i < p->prog->recs.n; i++)
                    if (strcmp(((RecDef *)p->prog->recs.v[i])->name, rn) == 0)
                        f->ty.rec = p->prog->recs.v[i];
                if (!f->ty.rec)
                    error_at(tk(p)->line, "unknown TYPE %s", rn);
            }
            vec_push(&r->fields, f);
        }
    }
    vec_push(&p->prog->recs, r);
}

static Stmt *parse_deffn(P *p, int line)
{
    Token *t = tk(p);
    Proc *pr;
    if (t->kind != TK_ID || strncmp(t->text, "FN", 2) != 0) {
        error_at(line, "expected DEF FNname");
        sync_stmt(p);
        return NULL;
    }
    adv(p);
    pr = new_proc(p, t->text, t->suffix, 1, line);
    pr->is_deffn = 1;
    pr->defined = 1;
    parse_params(p, pr);
    {
        int i;
        for (i = 0; i < pr->params.n; i++)
            ((Param *)pr->params.v[i])->byval = 1;
    }
    if (acceptop(p, '='))
        pr->deffn_expr = expr(p);
    else {
        Proc *old = p->cur;
        p->cur = pr;
        parse_block(p, &pr->body, STOP_PROC);
        if (is_end_of(p, KW_DEF)) {
            adv(p);
            adv(p);
        } else
            error_at(line, "DEF %s without END DEF", pr->name);
        p->cur = old;
    }
    vec_push(&p->prog->procs, pr);
    return NULL;
}

static void tilemap(P *p, int line)
{
    TileMap *m = xcalloc(1, sizeof *m);
    Token *before = p->pos ? &p->t[p->pos - 1] : NULL;
    m->line = line;
    if (p->block != STOP_NONE || p->cur != p->prog->main ||
        (before && before->kind == TK_KW && (before->kw == KW_THEN || before->kw == KW_ELSE))) {
        error_at(line, "TILEMAP goes at the top level: not in a SUB, a FUNCTION or a block");
        sync_stmt(p);
        return;
    }
    adv(p);
    if (tk(p)->kind == TK_ID && !tk(p)->suffix) {
        m->name = tk(p)->text;
        adv(p);
        if (acceptop(p, ',') && tk(p)->kind == TK_STR) {
            m->file = tk(p)->text;
            adv(p);
            if (vmap_named(m->file)) {      /* its size in tiles: width [, height] */
                int *size[2], k;
                size[0] = &m->width;
                size[1] = &m->height;
                for (k = 0; acceptop(p, ','); k++) {
                    if (k == 2 || tk(p)->kind != TK_INT || tk(p)->ival < 1 || tk(p)->ival > 0x100000)
                        break;
                    *size[k] = (int)tk(p)->ival;
                    adv(p);
                }
                if (!at_end(p) || p->t[p->pos - 1].kind == TK_OP) {
                    error_at(line, "TILEMAP: after a .vmap goes the size of the map in tiles, as one or two whole numbers "
                                   "above 0: TILEMAP ground, \"ground.vmap\", 40[, 30]");
                    sync_stmt(p);
                    return;
                }
            } else if (acceptop(p, ',') && tk(p)->kind == TK_STR) {
                m->layer = tk(p)->text;
                adv(p);
            } else if (p->t[p->pos - 1].kind == TK_OP)
                m->file = NULL;
        }
    }
    if (!m->file || !at_end(p)) {
        error_at(line, "TILEMAP takes a name, a quoted file and a quoted layer: TILEMAP level, \"level.tmx\"[, \"walls\"]");
        sync_stmt(p);
        return;
    }
    vec_push(&p->prog->maps, m);
}

static Stmt *statement(P *p)
{
    Token *t = tk(p);
    int line = t->line;
    Stmt *s;

    if (t->kind == TK_KW) {
        int kw = t->kw;
        adv(p);
        switch (kw) {
        case KW_LET:
            break;      /* the assignment follows */
        case KW_PRINT:
            return parse_print(p, line);
        case KW_INPUT:
            return parse_input(p, line, 0);
        case KW_LINE:
            if (acceptkw(p, KW_INPUT))
                return parse_input(p, line, 1);
            s = new_stmt(p, S_LINE, line);
            if (isop(p, '(')) {
                coord(p, &s->a, &s->b);
                s->has[0] = 1;
            }
            expectop(p, '-');
            coord(p, &s->c, &s->d);
            if (acceptop(p, ',')) {
                if (!isop(p, ',') && !at_end(p)) {
                    vec_push(&s->items, expr(p));
                    s->has[1] = 1;
                }
                if (acceptop(p, ',')) {
                    if (tk(p)->kind == TK_ID && strcmp(tk(p)->text, "B") == 0)
                        s->flag = 1;
                    else if (tk(p)->kind == TK_ID && strcmp(tk(p)->text, "BF") == 0)
                        s->flag = 2;
                    else
                        error_at(line, "expected B or BF");
                    adv(p);
                }
            }
            return s;
        case KW_IF:
            return parse_if(p, line);
        case KW_FOR:
            return parse_for(p, line);
        case KW_WHILE:
            s = new_stmt(p, S_WHILE, line);
            s->a = expr(p);
            parse_block(p, &s->body, STOP_WHILE);
            if (!acceptkw(p, KW_WEND))
                error_at(line, "WHILE without WEND");
            return s;
        case KW_DO:
            return parse_do(p, line);
        case KW_GOTO:
            s = new_stmt(p, S_GOTO, line);
            s->text = target_name(p);
            return s;
        case KW_GOSUB:
            s = new_stmt(p, S_GOSUB, line);
            s->text = target_name(p);
            if (p->cur)
                p->cur->uses_gosub = 1;
            return s;
        case KW_RETURN:
            s = new_stmt(p, S_RETURN, line);
            if (!at_end(p) && !iskw(p, KW_ELSE))
                s->text = target_name(p);
            if (p->cur)
                p->cur->uses_gosub = 1;
            return s;
        case KW_ON:
            if (refuse_trap(p, line)) {
                sync_stmt(p);
                return NULL;
            }
            s = new_stmt(p, S_ONGOTO, line);
            s->a = expr(p);
            if (acceptkw(p, KW_GOSUB)) {
                s->ival = 1;
                if (p->cur)
                    p->cur->uses_gosub = 1;
            } else
                expectkw(p, KW_GOTO);
            do
                vec_push(&s->targets, target_name(p));
            while (acceptop(p, ','));
            return s;
        case KW_SELECT:
            return parse_select(p, line);
        case KW_DIM:
        case KW_REDIM:
            s = new_stmt(p, kw == KW_DIM ? S_DIM : S_REDIM, line);
            {
                int shared = acceptkw(p, KW_SHARED);
                parse_dim_items(p, s, shared);
            }
            return s;
        case KW_STATIC:
            error_at(line, "STATIC variables are not supported yet");
            sync_stmt(p);
            return NULL;
        case KW_SHARED:
            s = new_stmt(p, S_SHARED, line);
            parse_dim_items(p, s, 1);
            return s;
        case KW_ERASE:
            s = new_stmt(p, S_ERASE, line);
            do {
                Expr *e = lvalue(p);
                if (e)
                    vec_push(&s->items, e);
            } while (acceptop(p, ','));
            return s;
        case KW_CONST:
            s = new_stmt(p, S_CONST, line);
            do {
                Token *n = tk(p);
                Stmt *c;
                if (n->kind != TK_ID) {
                    error_at(line, "expected a name after CONST");
                    sync_stmt(p);
                    return s;
                }
                adv(p);
                c = new_stmt(p, S_CONST, line);
                c->text = n->text;
                c->ival = n->suffix;
                expectop(p, '=');
                c->a = expr(p);
                vec_push(&s->items, c);
            } while (acceptop(p, ','));
            return s;
        case KW_CALL:
            s = new_stmt(p, S_CALL, line);
            if (tk(p)->kind != TK_ID) {
                error_at(line, "expected a SUB name after CALL");
                sync_stmt(p);
                return s;
            }
            s->text = tk(p)->text;
            adv(p);
            if (acceptop(p, '('))
                parse_args(p, &s->items, NULL);
            return s;
        case KW_END:
            if (iskw(p, KW_IF) || iskw(p, KW_SELECT) || iskw(p, KW_SUB) || iskw(p, KW_FUNCTION) ||
                iskw(p, KW_TYPE) || iskw(p, KW_DEF)) {
                error_at(line, "END %s without its opening statement", kw_names[tk(p)->kw]);
                adv(p);
                return NULL;
            }
            return new_stmt(p, S_END, line);
        case KW_STOP:
            return new_stmt(p, S_STOP, line);
        case KW_EXIT:
            s = new_stmt(p, S_EXIT, line);
            if (tk(p)->kind == TK_KW &&
                (tk(p)->kw == KW_FOR || tk(p)->kw == KW_DO || tk(p)->kw == KW_SUB || tk(p)->kw == KW_FUNCTION ||
                 tk(p)->kw == KW_DEF)) {
                s->flag = tk(p)->kw;
                adv(p);
            } else
                error_at(line, "expected FOR, DO, SUB, FUNCTION or DEF after EXIT");
            return s;
        case KW_CLS:
            s = new_stmt(p, S_CLS, line);
            if (!at_end(p) && !iskw(p, KW_ELSE))
                s->a = expr(p);
            return s;
        case KW_LOCATE:
            s = new_stmt(p, S_LOCATE, line);
            if (!at_end(p) && !isop(p, ',')) {
                s->a = expr(p);
                s->has[0] = 1;
            }
            if (acceptop(p, ',')) {
                if (!at_end(p) && !isop(p, ',')) {
                    s->b = expr(p);
                    s->has[1] = 1;
                }
                if (acceptop(p, ','))
                    s->c = expr(p);     /* cursor on/off: accepted, ignored */
                while (acceptop(p, ','))
                    if (!at_end(p) && !isop(p, ','))
                        expr(p);
            }
            return s;
        case KW_COLOR:
            s = new_stmt(p, S_COLOR, line);
            if (!at_end(p) && !isop(p, ',')) {
                s->a = expr(p);
                s->has[0] = 1;
            }
            if (acceptop(p, ',')) {
                if (!at_end(p) && !isop(p, ',')) {
                    s->b = expr(p);
                    s->has[1] = 1;
                }
                if (acceptop(p, ','))
                    expr(p);            /* border: ignored */
            }
            return s;
        case KW_DATA:
            s = new_stmt(p, S_DATA, line);
            if (tk(p)->kind == TK_DATA) {
                s->text = tk(p)->text;
                adv(p);
            }
            vec_push(&p->prog->data, s);
            return s;
        case KW_READ:
            s = new_stmt(p, S_READ, line);
            do {
                Expr *e = lvalue(p);
                if (e)
                    vec_push(&s->items, e);
            } while (acceptop(p, ','));
            return s;
        case KW_RESTORE:
            s = new_stmt(p, S_RESTORE, line);
            if (!at_end(p) && !iskw(p, KW_ELSE))
                s->text = target_name(p);
            return s;
        case KW_RANDOMIZE:
            s = new_stmt(p, S_RANDOMIZE, line);
            if (!at_end(p) && !iskw(p, KW_ELSE))
                s->a = expr(p);
            return s;
        case KW_SWAP:
            s = new_stmt(p, S_SWAP, line);
            s->a = lvalue(p);
            expectop(p, ',');
            s->b = lvalue(p);
            return s;
        case KW_SLEEP:
            s = new_stmt(p, S_SLEEP, line);
            if (!at_end(p) && !iskw(p, KW_ELSE))
                s->a = expr(p);
            return s;
        case KW_PSET:
        case KW_PRESET:
            s = new_stmt(p, S_PSET, line);
            s->flag = (kw == KW_PRESET);
            acceptkw(p, KW_STEP);
            coord(p, &s->a, &s->b);
            if (acceptop(p, ',')) {
                s->c = expr(p);
                s->has[0] = 1;
            }
            return s;
        case KW_CIRCLE:
            s = new_stmt(p, S_CIRCLE, line);
            coord(p, &s->a, &s->b);
            expectop(p, ',');
            s->c = expr(p);
            if (acceptop(p, ',')) {
                if (!at_end(p) && !isop(p, ',')) {
                    s->d = expr(p);
                    s->has[0] = 1;
                }
                for (int k = 0; k < 3 && acceptop(p, ','); k++) {     /* start, end, aspect */
                    Expr *v = NULL;
                    if (!at_end(p) && !isop(p, ',') && !iskw(p, KW_ELSE))
                        v = expr(p);
                    vec_push(&s->items, v);
                }
            }
            return s;
        case KW_BEEP:
            return new_stmt(p, S_BEEP, line);
        case KW_PALETTE:        /* PALETTE [attribute, color] */
            s = new_stmt(p, S_PALETTE, line);
            if (!at_end(p) && !iskw(p, KW_ELSE)) {
                s->a = expr(p);
                expectop(p, ',');
                s->b = expr(p);
            }
            return s;
        case KW_PAINT:          /* PAINT (x, y) [, [color] [, border]] */
            s = new_stmt(p, S_PAINT, line);
            acceptkw(p, KW_STEP);
            coord(p, &s->a, &s->b);
            if (acceptop(p, ',')) {
                if (!at_end(p) && !isop(p, ',') && !iskw(p, KW_ELSE))
                    s->c = expr(p);
                if (acceptop(p, ','))
                    s->d = expr(p);
            }
            return s;
        case KW_GET:            /* GET (x1, y1)-(x2, y2), array */
            s = new_stmt(p, S_GET, line);
            if (isop(p, '#') || !isop(p, '(')) {
                error_at(line, "only the graphics GET (x1, y1)-(x2, y2), array is supported");
                sync_stmt(p);
                return s;
            }
            coord(p, &s->a, &s->b);
            expectop(p, '-');
            coord(p, &s->c, &s->d);
            expectop(p, ',');
            vec_push(&s->items, lvalue(p));
            return s;
        case KW_PUT:            /* PUT (x, y), array [, PSET | PRESET | XOR | OR | AND] */
            s = new_stmt(p, S_PUT, line);
            if (isop(p, '#') || !isop(p, '(')) {
                error_at(line, "only the graphics PUT (x, y), array is supported");
                sync_stmt(p);
                return s;
            }
            coord(p, &s->a, &s->b);
            expectop(p, ',');
            vec_push(&s->items, lvalue(p));
            if (acceptop(p, ',')) {
                if (acceptkw(p, KW_PSET)) s->flag = 1;
                else if (acceptkw(p, KW_PRESET)) s->flag = 2;
                else if (acceptkw(p, KW_OR)) s->flag = 3;
                else if (acceptkw(p, KW_AND)) s->flag = 4;
                else if (!acceptkw(p, KW_XOR)) {
                    error_at(line, "PUT: the action is PSET, PRESET, XOR, OR or AND");
                    sync_stmt(p);
                }
            }
            return s;
        case KW_PLAY:           /* PLAY music$ */
            s = new_stmt(p, S_PLAY, line);
            s->a = expr(p);
            return s;
        case KW_SOUND:          /* SOUND frequency, ticks */
            s = new_stmt(p, S_SOUND, line);
            s->a = expr(p);
            expectop(p, ',');
            s->b = expr(p);
            return s;
        case KW_OPEN:           /* OPEN name$ FOR INPUT | OUTPUT | APPEND AS [#]n */
            s = new_stmt(p, S_OPEN, line);
            s->a = expr(p);
            if (!acceptkw(p, KW_FOR)) {
                error_at(line, "OPEN: write OPEN name$ FOR INPUT, OUTPUT or APPEND AS #n");
                sync_stmt(p);
                return s;
            }
            if (acceptkw(p, KW_INPUT))
                s->flag = 0;
            else if (tk(p)->kind == TK_ID && strcmp(tk(p)->text, "OUTPUT") == 0) {
                s->flag = 1;
                adv(p);
            } else if (tk(p)->kind == TK_ID && strcmp(tk(p)->text, "APPEND") == 0) {
                s->flag = 2;
                adv(p);
            } else {
                error_at(line, "OPEN: only INPUT, OUTPUT and APPEND files are supported");
                sync_stmt(p);
                return s;
            }
            if (!acceptkw(p, KW_AS)) {
                error_at(line, "OPEN: expected AS #n");
                sync_stmt(p);
                return s;
            }
            acceptop(p, '#');
            s->b = expr(p);
            return s;
        case KW_CLOSE:          /* CLOSE [[#]n [, [#]n ...]] */
            s = new_stmt(p, S_CLOSE, line);
            while (!at_end(p) && !iskw(p, KW_ELSE)) {
                acceptop(p, '#');
                vec_push(&s->items, expr(p));
                if (!acceptop(p, ','))
                    break;
            }
            return s;
        case KW_WRITE:          /* WRITE [#n,] item [, item ...] */
            s = new_stmt(p, S_WRITE, line);
            if (acceptop(p, '#')) {
                s->d = expr(p);
                if (!acceptop(p, ',') && !at_end(p))
                    error_at(line, "WRITE #: expected a comma after the file number");
            }
            while (!at_end(p) && !iskw(p, KW_ELSE)) {
                vec_push(&s->items, expr(p));
                if (!acceptop(p, ',') && !acceptop(p, ';'))
                    break;
            }
            return s;
        case KW_SYNTHVOICEVOLUME:   /* SYNTHVOICEVOLUME voice, level */
            s = new_stmt(p, S_SYNTH, line);
            s->ival = 5;
            s->a = expr(p);
            if (!acceptop(p, ',')) {
                error_at(line, "SYNTHVOICEVOLUME takes a voice and a level: SYNTHVOICEVOLUME 1, 8");
                sync_stmt(p);
                return s;
            }
            s->b = expr(p);
            return s;
        case KW_SPRITEDEF: {    /* SPRITEDEF n, texture, (x1, y1)-(x2, y2) [, (hotx, hoty)] */
            Expr *x1, *y1, *x2, *y2;
            s = new_stmt(p, S_SPRITEDEF, line);
            s->a = expr(p);
            expectop(p, ',');
            s->b = expr(p);
            expectop(p, ',');
            coord(p, &x1, &y1);
            expectop(p, '-');
            coord(p, &x2, &y2);
            vec_push(&s->items, x1);
            vec_push(&s->items, y1);
            vec_push(&s->items, x2);
            vec_push(&s->items, y2);
            if (acceptop(p, ',')) {
                if (!isop(p, '(')) {
                    error_at(line, "SPRITEDEF: write the hotspot as (x, y), from the sprite's top left corner");
                    sync_stmt(p);
                    return s;
                }
                coord(p, &x1, &y1);
                vec_push(&s->items, x1);
                vec_push(&s->items, y1);
                s->has[0] = 1;
            }
            return s;
        }
        case KW_SPRITE: {       /* SPRITE n, (x, y) [, [scalex] [, [scaley] [, [angle] [, tint]]]] */
            int k;
            s = new_stmt(p, S_SPRITE, line);
            s->a = expr(p);
            expectop(p, ',');
            coord(p, &s->b, &s->c);
            for (k = 0; k < 4 && acceptop(p, ','); k++) {
                Expr *e = NULL;
                if (!at_end(p) && !isop(p, ',') && !iskw(p, KW_ELSE)) {
                    e = expr(p);
                    s->has[k] = 1;
                }
                vec_push(&s->items, e);
            }
            if (isop(p, ',')) {
                error_at(line, "SPRITE takes at most: number, (x, y), scale x, scale y, angle, tint");
                sync_stmt(p);
            }
            return s;
        }
        case KW_DRAWTEXT: {     /* DRAWTEXT (x, y), text$ [, [scale] [, tint]] */
            int k;
            s = new_stmt(p, S_DRAWTEXT, line);
            coord(p, &s->b, &s->c);
            expectop(p, ',');
            s->a = expr(p);
            for (k = 0; k < 2 && acceptop(p, ','); k++) {
                Expr *e = NULL;
                if (!at_end(p) && !isop(p, ',') && !iskw(p, KW_ELSE)) {
                    e = expr(p);
                    s->has[k] = 1;
                }
                vec_push(&s->items, e);
            }
            if (isop(p, ',')) {
                error_at(line, "DRAWTEXT takes at most: (x, y), text, scale, tint");
                sync_stmt(p);
            }
            return s;
        }
        case KW_PLAYSOUND: {    /* PLAYSOUND snd [, [channel] [, [volume] [, [speed] [, loop]]]] */
            int k;
            s = new_stmt(p, S_PLAYSOUND, line);
            s->a = expr(p);
            for (k = 0; k < 4 && acceptop(p, ','); k++) {
                Expr *e = NULL;
                if (!at_end(p) && !isop(p, ',') && !iskw(p, KW_ELSE)) {
                    e = expr(p);
                    s->has[k] = 1;
                }
                vec_push(&s->items, e);
            }
            if (isop(p, ',')) {
                error_at(line, "PLAYSOUND takes at most: sound, channel, volume, speed, loop");
                sync_stmt(p);
            }
            return s;
        }
        case KW_STOPSOUND:      /* STOPSOUND / PAUSESOUND / RESUMESOUND [channel] */
        case KW_PAUSESOUND:
        case KW_RESUMESOUND:
            s = new_stmt(p, S_SOUNDCMD, line);
            s->ival = kw == KW_STOPSOUND ? 0 : kw == KW_PAUSESOUND ? 1 : 2;
            if (!at_end(p) && !iskw(p, KW_ELSE))
                s->a = expr(p);
            return s;
        case KW_SOUNDVOLUME:    /* SOUNDVOLUME volume [, channel] */
            s = new_stmt(p, S_SOUNDVOLUME, line);
            s->a = expr(p);
            if (acceptop(p, ','))
                s->b = expr(p);
            return s;
        case KW_SOUNDSPEED:     /* SOUNDSPEED speed, channel */
            s = new_stmt(p, S_SOUNDSPEED, line);
            s->a = expr(p);
            if (!acceptop(p, ',')) {
                error_at(line, "SOUNDSPEED takes a speed and a channel: SOUNDSPEED 1.5, 0");
                sync_stmt(p);
                return s;
            }
            s->b = expr(p);
            return s;
        case KW_SYNTHPLAY:      /* SYNTHPLAY cue / SYNTHSFX cue / SYNTHSTOP [cue] / SYNTHVOLUME level [, group] */
        case KW_SYNTHSFX:
        case KW_SYNTHSTOP:
        case KW_SYNTHVOLUME:
            s = new_stmt(p, S_SYNTH, line);
            s->ival = kw == KW_SYNTHPLAY ? 0 : kw == KW_SYNTHSFX ? 1 : kw == KW_SYNTHSTOP ? 2 : 4;
            if (kw != KW_SYNTHSTOP || (!at_end(p) && !iskw(p, KW_ELSE)))
                s->a = expr(p);
            if (kw == KW_SYNTHVOLUME && s->a && acceptop(p, ','))
                s->b = expr(p);     /* 1 music, 2 effects; none: the master */
            return s;
        case KW_SYNTHNOTE: {    /* SYNTHNOTE voice, instrument, note [, [frames] [, volume]] */
            int k;
            s = new_stmt(p, S_SYNTH, line);
            s->ival = 3;
            s->a = expr(p);
            for (k = 0; k < 4 && acceptop(p, ','); k++) {
                Expr *e = NULL;
                if (!at_end(p) && !isop(p, ',') && !iskw(p, KW_ELSE))
                    e = expr(p);
                vec_push(&s->items, e);
            }
            if (isop(p, ',') || s->items.n < 2 || !s->items.v[0] || !s->items.v[1]) {
                error_at(line, "SYNTHNOTE takes: voice, instrument, note [, frames [, volume]]");
                sync_stmt(p);
            }
            return s;
        }
        case KW_SAVEDATA:       /* SAVEDATA file$, item [, item...]; an item may be a whole array a() */
        case KW_LOADDATA:       /* LOADDATA file$, variable [, variable...] */
            s = new_stmt(p, kw == KW_SAVEDATA ? S_SAVEDATA : S_LOADDATA, line);
            s->a = expr(p);
            if (!isop(p, ',')) {
                error_at(line, "%s needs a file name and at least one %s: %s \"best\", score, name$",
                         kw_names[kw], kw == KW_SAVEDATA ? "value" : "variable", kw_names[kw]);
                sync_stmt(p);
                return s;
            }
            while (acceptop(p, ',')) {
                Expr *e = kw == KW_SAVEDATA ? expr(p) : lvalue(p);
                if (!e)
                    break;
                vec_push(&s->items, e);
            }
            return s;
        case KW_KILL:
            s = new_stmt(p, S_KILL, line);
            s->a = expr(p);
            return s;
        case KW_POKE:
            s = new_stmt(p, S_POKE, line);
            s->a = expr(p);
            expectop(p, ',');
            s->b = expr(p);
            return s;
        case KW_ASM:        /* ASM "instruction" [, "instruction"...]: one v32cc asm { } block */
            s = new_stmt(p, S_ASM, line);
            do {
                if (tk(p)->kind != TK_STR) {
                    error_at(line, "ASM takes quoted instructions: ASM \"in R0, GPU_RemainingPixels\", \"mov {n%%}, R0\"");
                    sync_stmt(p);
                    return NULL;
                }
                vec_push(&s->items, xstrdup(tk(p)->text));
                adv(p);
            } while (acceptop(p, ','));
            return s;
        case KW_VIEW:           /* VIEW PRINT [top TO bottom] */
            s = new_stmt(p, S_VIEWPRINT, line);
            if (!acceptkw(p, KW_PRINT)) {
                error_at(line, "only VIEW PRINT [top TO bottom] (the text window) is supported");
                sync_stmt(p);
                return s;
            }
            if (!at_end(p) && !iskw(p, KW_ELSE)) {
                s->a = expr(p);
                expectkw(p, KW_TO);
                s->b = expr(p);
            }
            return s;
        case KW_VSYNC:
            return new_stmt(p, S_VSYNC, line);
        case KW_SCREEN:
            s = new_stmt(p, S_SCREEN, line);
            if (!at_end(p))
                s->a = expr(p);
            while (acceptop(p, ','))
                if (!at_end(p) && !isop(p, ','))
                    expr(p);
            return s;
        case KW_WIDTH:
        case KW_KEY:
            while (!at_end(p))
                adv(p);
            return new_stmt(p, S_NOP, line);
        case KW_DEFINT: case KW_DEFLNG: case KW_DEFSNG: case KW_DEFDBL: case KW_DEFSTR:
            parse_deftype(p, deftype_kw(kw));
            return NULL;
        case KW_OPTION:
            if (acceptkw(p, KW_BASE)) {
                if (tk(p)->kind == TK_INT && (tk(p)->ival == 0 || tk(p)->ival == 1))
                    p->prog->option_base = (int)tk(p)->ival;
                else
                    error_at(line, "OPTION BASE takes 0 or 1");
                adv(p);
            } else {
                error_at(line, "expected BASE after OPTION");
                sync_stmt(p);
            }
            return NULL;
        case KW_DECLARE:
            sync_stmt(p);
            return NULL;
        case KW_DEF:
            return parse_deffn(p, line);
        case KW_SUB:
        case KW_FUNCTION:
            if (p->cur != p->prog->main)
                error_at(line, "a %s cannot be defined inside another procedure", kw_names[kw]);
            parse_proc(p, kw == KW_FUNCTION, line);
            return NULL;
        case KW_TYPE:
            parse_type(p, line);
            return NULL;
        default:
            error_at(line, "%s cannot start a statement here", kw_names[kw]);
            sync_stmt(p);
            return NULL;
        }
        t = tk(p);
    }

    if (t->kind == TK_ID) {
        /* SYSTEM is END */
        if (strcmp(t->text, "SYSTEM") == 0 && t->suffix == 0 && (tk1(p)->kind == TK_NL || tk1(p)->kind == TK_COLON)) {
            adv(p);
            return new_stmt(p, S_END, line);
        }
        /* TILEMAP name, "level.tmx" [, "layer"].  Not a reserved word: `tilemap = 1` and tilemap(i) are still
           a variable and an array, and a SUB TILEMAP is still called */
        if (strcmp(t->text, "TILEMAP") == 0 && t->suffix == 0 && (tk1(p)->kind == TK_ID || tk1(p)->kind == TK_STR) &&
            !is_subname(p, t->text)) {
            tilemap(p, line);
            return NULL;
        }
        /* Name arg, arg: a SUB call without CALL */
        if (is_subname(p, t->text) && !(tk1(p)->kind == TK_OP && tk1(p)->op == '=') &&
            !(tk1(p)->kind == TK_OP && tk1(p)->op == '.')) {
            int save = p->pos;
            adv(p);
            s = new_stmt(p, S_CALL, line);
            s->text = t->text;
            if (!at_end(p) && !iskw(p, KW_ELSE)) {
                do
                    vec_push(&s->items, expr(p));
                while (acceptop(p, ','));
            }
            (void)save;
            return s;
        }
        s = new_stmt(p, S_LET, line);
        s->a = lvalue(p);
        if (!s->a)
            return NULL;
        if (!acceptop(p, '=')) {
            error_at(line, "expected '=' after %s (or an unknown statement)", t->text);
            sync_stmt(p);
            return NULL;
        }
        s->b = expr(p);
        if (s->a->kind == E_APPLY && s->a->suffix == '$' && strcmp(s->a->text, "MID") == 0) {
            /* MID$(target$, start[, length]) = replacement$ */
            Expr *m = s->a;
            if (m->args.n < 2 || m->args.n > 3) {
                error_at(line, "MID$ statement: MID$(variable$, start[, length]) = string");
                return NULL;
            }
            s->kind = S_MIDSET;
            s->a = m->args.v[0];
            s->c = m->args.v[1];
            s->d = m->args.n == 3 ? m->args.v[2] : NULL;
        }
        return s;
    }
    if (t->kind == TK_DATA) {
        adv(p);
        return NULL;
    }
    error_at(line, "unexpected %s", tokdesc(t));
    sync_stmt(p);
    if (!at_end(p))
        adv(p);
    return NULL;
}

static void parse_block(P *p, Vec *body, int stop)
{
    for (;;) {
        Token *t;
        while (tk(p)->kind == TK_NL || tk(p)->kind == TK_COLON)
            adv(p);
        t = tk(p);
        if (t->kind == TK_EOF)
            return;
        /* a line number or a label */
        if (t->bol && t->kind == TK_INT) {
            Stmt *s = new_stmt(p, S_LABEL, t->line);
            s->text = xprintf("%ld", t->ival);
            vec_push(body, s);
            adv(p);
            continue;
        }
        if (t->bol && t->kind == TK_ID && t->suffix == 0 && tk1(p)->kind == TK_COLON) {
            Stmt *s = new_stmt(p, S_LABEL, t->line);
            s->text = t->text;
            vec_push(body, s);
            adv(p);
            adv(p);
            continue;
        }
        if (stop != STOP_NONE && at_block_end(p, stop))
            return;
        if (stop == STOP_NONE && (iskw(p, KW_NEXT) || iskw(p, KW_WEND) || iskw(p, KW_LOOP) ||
                                  iskw(p, KW_ELSE) || iskw(p, KW_ELSEIF) || iskw(p, KW_CASE))) {
            error_at(t->line, "%s without its opening statement", kw_names[t->kw]);
            sync_stmt(p);
            continue;
        }
        if (stop != STOP_PROC && stop != STOP_NONE &&
            (is_end_of(p, KW_SUB) || is_end_of(p, KW_FUNCTION))) {
            error_at(t->line, "the block that starts on an earlier line is not closed before END %s",
                     kw_names[tk1(p)->kw]);
            return;
        }
        {
            Stmt *s;
            p->block = stop;            /* (a nested block sets it back below, before the next statement) */
            s = statement(p);
            if (s)
                vec_push(body, s);
        }
        if (!at_end(p) && !(stop == STOP_IF && (iskw(p, KW_ELSE) || iskw(p, KW_ELSEIF))) &&
            !(iskw(p, KW_NEXT) && tk(p)->bol == 2)) {
            error_at(tk(p)->line, "unexpected %s after the statement", tokdesc(tk(p)));
            sync_stmt(p);
        }
    }
}

Program *parse_program(TokList *toks)
{
    P p;
    int i;
    memset(&p, 0, sizeof p);
    p.t = toks->t;
    p.n = toks->n;
    p.prog = xcalloc(1, sizeof(Program));
    memset(p.prog->deftype, TY_SNG, sizeof p.prog->deftype);
    p.prog->main = new_proc(&p, "main", 0, 0, 1);
    p.cur = p.prog->main;
    /* first, the names of every SUB and FUNCTION (they may be called before they are defined) */
    for (i = 0; i + 1 < toks->n; i++) {
        Token *t = &toks->t[i];
        if (t->kind == TK_KW && (t->kw == KW_SUB || t->kw == KW_FUNCTION) && toks->t[i + 1].kind == TK_ID &&
            !(i > 0 && toks->t[i - 1].kind == TK_KW &&
              (toks->t[i - 1].kw == KW_END || toks->t[i - 1].kw == KW_EXIT)))
            vec_push(&p.subnames, toks->t[i + 1].text);
    }
    parse_block(&p, &p.prog->main->body, STOP_NONE);
    return p.prog;
}
