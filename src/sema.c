/* sema.c -- names and types.
 *
 * Every name in the tree is resolved to a variable, array, constant,
 * parameter, user FUNCTION or built-in function, and every expression gets a
 * type: TY_INT (INTEGER and LONG: one 32-bit word), TY_SNG (SINGLE and
 * DOUBLE: the console's one 32-bit float), TY_STR or TY_REC. Conversions
 * between INT and SNG are made explicit (E_CONV), so emit.c never has to
 * think about them.
 *
 * Scopes follow QBasic: module-level variables are visible in a SUB or
 * FUNCTION only when DIM SHARED at module level or named in the procedure's
 * SHARED statement; everything else a procedure uses is its own local.
 * DEF FN functions see every module-level variable. */
#include <ctype.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "V32BASIC.h"
#include "v32synth.h"
#include "tmx.h"

/* Tone.wave_sound has one place for every waveform of the shared V32SYNTH core */
typedef char wave_sound_is_big_enough[(sizeof(((Tone *)0)->wave_sound) / sizeof(int) >= V32S_WAVES) ? 1 : -1];

const Builtin builtins[] = {
    /* name     suffix ret      args   C function */
    {"ABS",     0,   TY_NONE, "n",   "fabs"},
    {"INT",     0,   TY_NONE, "n",   "floorf"},
    {"FIX",     0,   TY_NONE, "n",   "truncf"},
    {"SGN",     0,   TY_INT,  "n",   "bas_sgn"},
    {"SQR",     0,   TY_SNG,  "n",   "bas_sqr"},
    {"SIN",     0,   TY_SNG,  "n",   "sinf"},
    {"COS",     0,   TY_SNG,  "n",   "cosf"},
    {"TAN",     0,   TY_SNG,  "n",   "tanf"},
    {"ATN",     0,   TY_SNG,  "n",   "atanf"},
    {"EXP",     0,   TY_SNG,  "n",   "expf"},
    {"LOG",     0,   TY_SNG,  "n",   "bas_log"},
    {"RND",     0,   TY_SNG,  "N",   "bas_rnd"},
    {"TIMER",   0,   TY_SNG,  "",    "bas_timer"},
    {"CINT",    0,   TY_INT,  "n",   "bas_cint"},
    {"CLNG",    0,   TY_INT,  "n",   "bas_cint"},
    {"CSNG",    0,   TY_SNG,  "n",   ""},
    {"CDBL",    0,   TY_SNG,  "n",   ""},
    {"LEN",     0,   TY_INT,  "s",   "bas_len"},
    {"ASC",     0,   TY_INT,  "sI",  "bas_ascat"},
    {"VAL",     0,   TY_SNG,  "s",   "bas_val"},
    {"INSTR",   0,   TY_INT,  "*",   "bas_instr"},
    {"LEFT",    '$', TY_STR,  "si",  "bas_left"},
    {"RIGHT",   '$', TY_STR,  "si",  "bas_right"},
    {"MID",     '$', TY_STR,  "siI", "bas_mid"},
    {"CHR",     '$', TY_STR,  "i",   "bas_chr"},
    {"STR",     '$', TY_STR,  "n",   "bas_str"},
    {"UCASE",   '$', TY_STR,  "s",   "bas_ucase"},
    {"LCASE",   '$', TY_STR,  "s",   "bas_lcase"},
    {"LTRIM",   '$', TY_STR,  "s",   "bas_ltrim"},
    {"RTRIM",   '$', TY_STR,  "s",   "bas_rtrim"},
    {"SPACE",   '$', TY_STR,  "i",   "bas_space"},
    {"STRING",  '$', TY_STR,  "*",   "bas_string"},
    {"HEX",     '$', TY_STR,  "i",   "bas_hex"},
    {"OCT",     '$', TY_STR,  "i",   "bas_oct"},
    {"INKEY",   '$', TY_STR,  "",    "bas_inkey"},
    {"CSRLIN",  0,   TY_INT,  "",    "bas_csrlin"},
    {"POS",     0,   TY_INT,  "N",   "bas_pos"},
    {"PAD",     0,   TY_INT,  "iI",  "bas_pad"},
    {"PADPRESSED", 0, TY_INT, "iI",  "bas_padpressed"},
    {"PADHELD",    0, TY_INT, "iI",  "bas_padheld"},
    {"KEYDOWN", 0,   TY_INT,  "i",   "bas_keydown"},
    {"FRAMES",  0,   TY_INT,  "",    "bas_frames"},
    {"PEEK",    0,   TY_INT,  "i",   "bas_peek"},
    {"VARPTR",  0,   TY_INT,  "*",   ""},
    {"SADD",    0,   TY_INT,  "*",   ""},
    {"LBOUND",  0,   TY_INT,  "*",   "bas_lbound"},
    {"UBOUND",  0,   TY_INT,  "*",   "bas_ubound"},
    {"TEXTURE", 0,   TY_INT,  "*",   ""},
    {"RGB",     0,   TY_INT,  "iii", "bas_rgb"},
    {"RGBA",    0,   TY_INT,  "iiii","bas_rgba"},
    {"SOUNDFILE", 0, TY_INT,  "*",   ""},
    {"SOUNDSTATE", 0, TY_INT, "i",   "bas_soundstate"},
    {"FILEEXISTS", 0, TY_INT, "s",   "bas_fileexists"},
    {"CARDSTATE", 0, TY_INT,  "",    "bas_cardstate"},
    {"CARDFREE", 0, TY_INT,   "",    "bas_cardfree"},
    {"CARDFILE", '$', TY_STR, "i",   "bas_cardfile"},
    {"TONE",    0,   TY_INT,  "*",   ""},
    {"SYNTHPLAYING", 0, TY_INT, "I", "bas_synthplaying"},
    {"POINT",   0,   TY_INT,  "ii",  "bas_point"},
    {"STICK",   0,   TY_INT,  "i",   "bas_stick"},
    {"STRIG",   0,   TY_INT,  "i",   "bas_strig"},
    {"INPUT",   '$', TY_STR,  "iI",  "bas_inputs"},
    {"EOF",     0,   TY_INT,  "i",   "bas_eof"},
    {"FREEFILE", 0,  TY_INT,  "",    "bas_freefile"},
    {NULL, 0, 0, NULL, NULL}
};

/* QBasic functions that are not here: without this they would silently become arrays */
static void refuse_qbasic_function(const char *name, int suffix, int line)
{
    static const char *const missing[] = {"LOF", "LOC", "SEEK", "FILEATTR", "CVI", "CVL", "CVS", "CVD", "MKI$",
        "MKL$", "MKS$", "MKD$", "DATE$", "TIME$", "ENVIRON$", "COMMAND$", "FRE", "ERR", "ERL", "ERDEV", "ERDEV$",
        "IOCTL$", "LPOS", "PEN", "PMAP", "INP", "PLAY", "VARSEG", "VARPTR$", "VIEW", "WINDOW", "SCREEN", NULL};
    char full[64];
    int i;
    snprintf(full, sizeof full, "%s%s", name, suffix == '$' ? "$" : "");
    for (i = 0; missing[i]; i++)
        if (strcmp(full, missing[i]) == 0)
            error_at(line, "the QBasic function %s is not supported", full);
}

int find_builtin(const char *name, int suffix)
{
    int i;
    for (i = 0; builtins[i].name; i++)
        if (strcmp(builtins[i].name, name) == 0 && builtins[i].suffix == suffix)
            return i;
    return -1;
}

Type ty_of(int k)
{
    Type t;
    t.k = k;
    t.rec = NULL;
    return t;
}

int type_of_suffix(int suffix)
{
    switch (suffix) {
    case '%': case '&': return TY_INT;
    case '!': case '#': return TY_SNG;
    case '$': return TY_STR;
    }
    return TY_NONE;
}

static const char *tyname(Type t)
{
    switch (t.k) {
    case TY_INT: return "INTEGER";
    case TY_SNG: return "SINGLE";
    case TY_STR: return "STRING";
    case TY_REC: return t.rec ? t.rec->name : "TYPE";
    }
    return "nothing";
}

static int isnum(Type t) { return t.k == TY_INT || t.k == TY_SNG; }

/* ---- scopes ----------------------------------------------------------------- */

static Program *G;
static Proc *cur;            /* procedure being checked */

static char *cident(const char *name)
{
    Buf b = {0};
    for (; *name; name++) {
        if (*name == '.')
            buf_puts(&b, "_d");
        else if (*name == '_')
            buf_puts(&b, "__");
        else
            buf_putc(&b, *name);
    }
    return b.s;
}

static char tychar(Type t)
{
    switch (t.k) {
    case TY_INT: return 'i';
    case TY_SNG: return 's';
    case TY_STR: return 'S';
    case TY_REC: return 'r';
    }
    return 'x';
}

static RecDef *find_rec(const char *name)
{
    int i;
    for (i = 0; i < G->recs.n; i++)
        if (strcmp(((RecDef *)G->recs.v[i])->name, name) == 0)
            return G->recs.v[i];
    return NULL;
}

static Proc *find_proc(const char *name)
{
    int i;
    for (i = 0; i < G->procs.n; i++) {
        Proc *p = G->procs.v[i];
        if (strcmp(p->name, name) == 0)
            return p;
    }
    return NULL;
}

/* the type of a name written without AS: suffix, else DEFtype of the first letter */
static Type default_type(const char *name, int suffix)
{
    int k = type_of_suffix(suffix);
    if (k == TY_NONE)
        k = G->deftype[(unsigned char)name[0] - 'A'];
    return ty_of(k);
}

static Sym *search(Vec *v, int kind_array, const char *name, int suffix)
{
    int i;
    int want = type_of_suffix(suffix);
    /* a name declared with AS is found without a suffix */
    for (i = 0; i < v->n; i++) {
        Sym *s = v->v[i];
        int isarr = (s->kind == SY_ARRAY || s->kind == SY_ARRPARAM || s->kind == SY_MAP);
        if (isarr != kind_array || strcmp(s->name, name) != 0)
            continue;
        if (s->kind == SY_CONST || (s->kind == SY_MAP && (want == TY_NONE || want == TY_INT)))
            return s;
        if (want == TY_NONE) {
            if (s->declared == 2)       /* AS type */
                return s;
        } else if (s->ty.k == want)
            return s;
    }
    {
        Type t = default_type(name, suffix);
        for (i = 0; i < v->n; i++) {
            Sym *s = v->v[i];
            int isarr = (s->kind == SY_ARRAY || s->kind == SY_ARRPARAM);
            if (isarr == kind_array && strcmp(s->name, name) == 0 && s->ty.k == t.k && s->declared != 2)
                return s;
        }
    }
    return NULL;
}

static int shared_in(Proc *p, const char *name)
{
    int i;
    for (i = 0; i < p->shared.n; i++)
        if (strcmp(p->shared.v[i], name) == 0)
            return 1;
    return 0;
}

/* finds a variable or array visible in the current procedure */
static Sym *lookup(const char *name, int suffix, int array)
{
    Sym *s;
    if (cur != G->main) {
        s = search(&cur->syms, array, name, suffix);
        if (s)
            return s;
        s = search(&G->globals, array, name, suffix);
        if (s && (s->kind == SY_CONST || s->kind == SY_MAP || cur->is_deffn || s->shared || shared_in(cur, name)))
            return s;
        return NULL;
    }
    return search(&G->globals, array, name, suffix);
}

static Sym *new_sym(int kind, const char *name, Type ty, int global, int line)
{
    Sym *s = xcalloc(1, sizeof(Sym));
    s->kind = kind;
    s->name = xstrdup(name);
    s->ty = ty;
    s->global = global;
    s->line = line;
    s->cname = xprintf("%c%s_%c", global ? 'g' : 'l', cident(name), tychar(ty));
    if (ty.k == TY_REC && ty.rec)
        s->cname = xprintf("%c%s_r%s", global ? 'g' : 'l', cident(name), cident(ty.rec->name));
    if (kind == SY_ARRAY)
        s->cname = xprintf("%sA", s->cname);
    vec_push(global ? &G->globals : &cur->syms, s);
    return s;
}

/* a variable the program uses without DIM: made in the current scope */
static Sym *implicit_var(const char *name, int suffix, int line)
{
    Sym *s = lookup(name, suffix, 0);
    if (s)
        return s;
    return new_sym(SY_VAR, name, default_type(name, suffix), cur == G->main, line);
}

/* ---- expressions -------------------------------------------------------------- */

static void check(Expr *e);

/* the statements that take a whole array do not take a TILEMAP: it lives in ROM */
static int is_map(Sym *s, const char *what, int line)
{
    if (!s || s->kind != SY_MAP)
        return 0;
    error_at(line, "%s: %s is a TILEMAP, not an array; read it as %s(row, column)", what, s->name, s->name);
    return 1;
}

static Expr *conv(Expr *e, int k)
{
    Expr *c;
    if (e->ty.k == k)
        return e;
    if (!isnum(e->ty) || (k != TY_INT && k != TY_SNG)) {
        error_at(e->line, "type mismatch: %s where a %s is wanted", tyname(e->ty), tyname(ty_of(k)));
        return e;
    }
    if (e->kind == E_INT && k == TY_SNG) {
        e->kind = E_FLT;
        e->fval = (double)e->ival;
        e->text = NULL;
        e->ty = ty_of(TY_SNG);
        return e;
    }
    c = xcalloc(1, sizeof(Expr));
    c->kind = E_CONV;
    c->line = e->line;
    c->a = e;
    c->ty = ty_of(k);
    return c;
}

static void want_num(Expr *e)
{
    if (!isnum(e->ty))
        error_at(e->line, "type mismatch: a number is wanted, not a %s", tyname(e->ty));
}

static void want_str(Expr *e)
{
    if (e->ty.k != TY_STR)
        error_at(e->line, "type mismatch: a STRING is wanted, not a %s", tyname(e->ty));
}

/* name.field.field where name is a record variable: turn the dotted name into E_FIELD nodes */
static int split_dotted(Expr *e)
{
    char *dot = strchr(e->text, '.');
    char *base;
    Sym *s;
    if (!dot)
        return 0;
    base = xcalloc(dot - e->text + 1, 1);
    memcpy(base, e->text, dot - e->text);
    s = lookup(base, 0, e->kind == E_APPLY);
    if (!s || s->ty.k != TY_REC) {
        free(base);
        return 0;
    }
    {
        /* rebuild: e becomes the last field, its base the rest */
        Expr *b = xcalloc(1, sizeof(Expr));
        char *rest = xstrdup(dot + 1);
        char *p;
        *b = *e;
        b->text = base;
        b->suffix = 0;
        for (p = strtok(rest, "."); p; p = strtok(NULL, ".")) {
            Expr *f = xcalloc(1, sizeof(Expr));
            f->kind = E_FIELD;
            f->line = e->line;
            f->a = b;
            f->text = xstrdup(p);
            b = f;
        }
        /* the suffix belongs to the last field */
        b->suffix = e->suffix;
        *e = *b;
    }
    return 1;
}

static void check_args(Expr *e, const char *spec)
{
    int i, n = e->args.n;
    int min = 0, max = (int)strlen(spec);
    for (i = 0; spec[i]; i++)
        if (spec[i] == 'n' || spec[i] == 's' || spec[i] == 'i')
            min++;
    if (n < min || n > max) {
        error_at(e->line, "%s%s takes %d argument%s", e->text, e->suffix == '$' ? "$" : "",
                 min == max ? min : max, max == 1 ? "" : "s");
        return;
    }
    for (i = 0; i < n; i++) {
        Expr *a = e->args.v[i];
        char c = spec[i] | 0x20;
        if (c == 's')
            want_str(a);
        else if (c == 'i')
            e->args.v[i] = conv(a, TY_INT);
        else
            want_num(a);
    }
}

static void check_builtin(Expr *e, int bi)
{
    const Builtin *b = &builtins[bi];
    int i;
    e->builtin = bi + 1;
    if (strcmp(b->name, "LBOUND") == 0 || strcmp(b->name, "UBOUND") == 0) {
        /* LBOUND(array[, dimension]): the array by its bare name (or name()) */
        Expr *a = e->args.n ? e->args.v[0] : NULL;
        Sym *s = NULL;
        e->ty = ty_of(TY_INT);
        if (e->args.n < 1 || e->args.n > 2) {
            error_at(e->line, "%s takes an array and an optional dimension", b->name);
            return;
        }
        if ((a->kind == E_NAME || (a->kind == E_APPLY && a->noargs)) && !strchr(a->text, '.'))
            s = lookup(a->text, a->suffix, 1);
        if (!s) {
            error_at(e->line, "%s needs an array, written name or name()", b->name);
            return;
        }
        if (is_map(s, b->name, e->line))
            return;
        a->sym = s;
        a->ty = s->ty;
        if (e->args.n == 2) {
            check(e->args.v[1]);
            want_num(e->args.v[1]);
            e->args.v[1] = conv(e->args.v[1], TY_INT);
        }
        return;
    }
    if (strcmp(b->name, "FILEEXISTS") == 0 || strcmp(b->name, "CARDSTATE") == 0 ||
        strcmp(b->name, "CARDFREE") == 0 || strcmp(b->name, "CARDFILE") == 0)
        G->uses_card = 1;
    if (strcmp(b->name, "POINT") == 0)
        G->uses_shadow = 1;
    if (strcmp(b->name, "STRIG") == 0)
        G->uses_strig = 1;
    if (strcmp(b->name, "EOF") == 0 || strcmp(b->name, "FREEFILE") == 0 ||
        (strcmp(b->name, "INPUT") == 0 && e->args.n == 2))
        G->uses_files = G->uses_card = 1;
    if ((strcmp(b->name, "TONE") == 0 || strcmp(b->name, "SYNTHPLAYING") == 0) && !G->synth_line)
        G->synth_line = e->line;
    for (i = 0; i < e->args.n; i++)
        check(e->args.v[i]);
    if (strcmp(b->args, "*") == 0) {
        if (strcmp(b->name, "INSTR") == 0) {
            if (e->args.n == 2) {
                want_str(e->args.v[0]);
                want_str(e->args.v[1]);
            } else if (e->args.n == 3) {
                e->args.v[0] = conv(e->args.v[0], TY_INT);
                want_str(e->args.v[1]);
                want_str(e->args.v[2]);
            } else
                error_at(e->line, "INSTR takes 2 or 3 arguments");
        } else if (strcmp(b->name, "TEXTURE") == 0 || strcmp(b->name, "SOUNDFILE") == 0) {
            /* TEXTURE("file.png"), SOUNDFILE("file.wav"): a cartridge texture or sound,
             * numbered at compile time */
            int snd = b->name[0] == 'S';
            Vec *files = snd ? &G->sounds : &G->textures;
            int most = snd ? 1024 : 256;
            Expr *a = e->args.n == 1 ? e->args.v[0] : NULL;
            int k;
            if (!a || a->kind != E_STR || a->paren) {
                error_at(e->line, "%s takes one quoted file name: %s", b->name,
                         snd ? "SOUNDFILE(\"sfx/jump.wav\")" : "TEXTURE(\"gfx/ship.png\")");
                e->ival = 0;
            } else if (a->len == 0 || strlen(a->text) != (size_t)a->len || strchr(a->text, '"') ||
                       strchr(a->text, '\\')) {
                error_at(e->line, "%s: the file name cannot be empty or hold \" or \\", b->name);
                e->ival = 0;
            } else {
                for (k = 0; k < files->n; k++)
                    if (strcmp(files->v[k], a->text) == 0)
                        break;
                if (k == files->n) {
                    if (k == most)
                        error_at(e->line, "%s: a cartridge holds at most %d %s", b->name, most,
                                 snd ? "sounds" : "textures");
                    vec_push(files, a->text);
                }
                e->ival = k;
            }
        } else if (strcmp(b->name, "TONE") == 0) {
            /* TONE("theme"): a song, sound effect or instrument of a '$TONE file, by name */
            Expr *a = e->args.n == 1 ? e->args.v[0] : NULL;
            const char *exact;
            int t;
            e->ival = 0;
            if (!a || a->kind != E_STR || a->paren)
                error_at(e->line, "TONE takes one quoted name from a '$TONE file: TONE(\"theme\")");
            else if (!G->tones.n) {
                if (!meta_tones.n)      /* else the '$TONE line has its error already */
                    error_at(e->line, "TONE(\"%s\"): the program has no '$TONE: 'file.tone' line", a->text);
            }
            else if ((t = find_tone_name(G, a->text, &exact)) >= 0) {
                /* a small number, not the address: it stays exact in a SINGLE variable */
                V32SDoc *d = ((Tone *)G->tones.v[t])->doc;
                char *c = xprintf("bas_tone%d_%s", t, exact);
                int k;
                for (k = 0; k < G->tone_uses.n; k++)
                    if (strcmp(G->tone_uses.v[k], c) == 0)
                        break;
                if (k == G->tone_uses.n) {
                    vec_push(&G->tone_uses, c);
                    vec_push(&G->tone_kinds, (void *)(intptr_t)(v32s_find_song(d, exact) >= 0 ? 's' : 'i'));
                } else
                    free(c);
                e->ival = k + 1;
            } else {
                if (exact)
                    error_at(e->line, "TONE(\"%s\"): two names match (%s ...); write it as the file does",
                             a->text, exact);
                else if (G->tones.n == 1)
                    error_at(e->line, "TONE(\"%s\"): %s has no song, sound effect or instrument of that name",
                             a->text, ((Tone *)G->tones.v[0])->name);
                else
                    error_at(e->line, "TONE(\"%s\"): no '$TONE file has a song, sound effect or instrument "
                             "of that name", a->text);
            }
        } else if (strcmp(b->name, "VARPTR") == 0 || strcmp(b->name, "SADD") == 0) {
            /* the address of a variable, an array element or a field (SADD: of a string's characters) */
            Expr *a = e->args.n == 1 ? e->args.v[0] : NULL;
            int is_place = a && !a->paren &&
                ((a->kind == E_NAME && a->sym && a->sym->kind != SY_CONST) ||
                 (a->kind == E_APPLY && a->sym) || a->kind == E_FIELD);
            if (!is_place)
                error_at(e->line, "%s takes one variable, array element or field", b->name);
            else if (b->name[0] == 'S' && a->ty.k != TY_STR)
                error_at(e->line, "SADD takes a string variable");
        } else {        /* STRING$(n, code or string) */
            if (e->args.n != 2)
                error_at(e->line, "STRING$ takes 2 arguments");
            else {
                Expr *a = e->args.v[1];
                e->args.v[0] = conv(e->args.v[0], TY_INT);
                if (a->ty.k != TY_STR)
                    e->args.v[1] = conv(a, TY_INT);
            }
        }
    } else
        check_args(e, b->args);
    if (b->ret == TY_NONE)
        e->ty = e->args.n ? ((Expr *)e->args.v[0])->ty : ty_of(TY_SNG);
    else
        e->ty = ty_of(b->ret);
    if (e->ty.k == TY_NONE)
        e->ty = ty_of(TY_SNG);
}

static void check_call_args(Expr *e, Proc *p, Vec *args, int line)
{
    int i;
    if (args->n != p->params.n) {
        error_at(line, "%s takes %d argument%s, not %d", p->name, p->params.n, p->params.n == 1 ? "" : "s",
                 args->n);
        return;
    }
    (void)e;
    for (i = 0; i < args->n; i++) {
        Expr *a = args->v[i];
        Param *pa = p->params.v[i];
        if (pa->is_array) {
            if (a->kind == E_APPLY && a->noargs) {
                Sym *s = lookup(a->text, a->suffix, 1);
                if (!s)
                    error_at(line, "%s() is not an array", a->text);
                else if (is_map(s, p->name, line))
                    ;
                else if (s->ty.k != pa->ty.k)
                    error_at(line, "array %s() is %s but %s wants %s", a->text, tyname(s->ty), p->name,
                             tyname(pa->ty));
                a->sym = s;
                a->ty = s ? s->ty : ty_of(TY_SNG);
            } else
                error_at(line, "argument %d of %s must be an array, written name()", i + 1, p->name);
            continue;
        }
        check(a);
        if (pa->ty.k == TY_STR)
            want_str(a);
        else if (pa->ty.k == TY_REC) {
            if (a->ty.k != TY_REC || a->ty.rec != pa->ty.rec)
                error_at(line, "argument %d of %s must be a %s", i + 1, p->name, tyname(pa->ty));
        } else {
            want_num(a);
            if (isnum(a->ty) && a->ty.k != pa->ty.k)
                args->v[i] = conv(a, pa->ty.k);
        }
    }
}

static void check_apply_array(Expr *e, Sym *s)
{
    int i;
    e->sym = s;
    e->ty = s->ty;
    if (s->ndims == 0)
        s->ndims = e->args.n;
    else if (s->ndims != e->args.n)
        error_at(e->line, "%s has %d dimension%s, not %d", e->text, s->ndims, s->ndims == 1 ? "" : "s", e->args.n);
    for (i = 0; i < e->args.n; i++) {
        check(e->args.v[i]);
        want_num(e->args.v[i]);
        e->args.v[i] = conv(e->args.v[i], TY_INT);
    }
}

static void check(Expr *e)
{
    switch (e->kind) {
    case E_INT:
        e->ty = ty_of(TY_INT);
        return;
    case E_FLT:
        e->ty = ty_of(TY_SNG);
        return;
    case E_STR:
        e->ty = ty_of(TY_STR);
        return;
    case E_CONV:
        return;
    case E_NAME: {
        Sym *s;
        Proc *p;
        int bi;
        if (split_dotted(e)) {
            check(e);
            return;
        }
        /* inside a FUNCTION, its own name is the result */
        if (cur->is_func && strcmp(e->text, cur->name) == 0) {
            e->sym = (Sym *)cur->syms.v[0];
            e->ty = e->sym->ty;
            return;
        }
        s = lookup(e->text, e->suffix, 0);
        if (s) {
            e->sym = s;
            e->ty = s->ty;
            return;
        }
        p = find_proc(e->text);
        if (p && p->is_func) {
            e->kind = E_APPLY;
            e->proc = p;
            e->ty = p->ret;
            if (p->params.n)
                error_at(e->line, "%s takes %d argument%s", p->name, p->params.n, p->params.n == 1 ? "" : "s");
            return;
        }
        bi = find_builtin(e->text, e->suffix);
        if (bi >= 0 && strchr("NI", builtins[bi].args[0] ? builtins[bi].args[0] : 'N')) {
            e->kind = E_APPLY;
            check_builtin(e, bi);
            return;
        }
        if (bi >= 0) {
            error_at(e->line, "%s%s needs arguments", e->text, e->suffix == '$' ? "$" : "");
            e->ty = ty_of(builtins[bi].ret ? builtins[bi].ret : TY_SNG);
            return;
        }
        if (p) {
            error_at(e->line, "SUB %s used as a value", p->name);
            e->ty = ty_of(TY_SNG);
            return;
        }
        refuse_qbasic_function(e->text, e->suffix, e->line);
        s = implicit_var(e->text, e->suffix, e->line);
        e->sym = s;
        e->ty = s->ty;
        return;
    }
    case E_APPLY: {
        Sym *s;
        Proc *p;
        int bi;
        if (split_dotted(e)) {
            check(e);
            return;
        }
        s = lookup(e->text, e->suffix, 1);
        if (s) {
            check_apply_array(e, s);
            return;
        }
        p = find_proc(e->text);
        if (p) {
            if (!p->is_func)
                error_at(e->line, "SUB %s used as a value", p->name);
            e->proc = p;
            e->ty = p->ret;
            check_call_args(e, p, &e->args, e->line);
            return;
        }
        bi = find_builtin(e->text, e->suffix);
        if (bi >= 0) {
            check_builtin(e, bi);
            return;
        }
        /* an array never DIM'd: QBasic makes it with 11 elements per dimension (0 to 10) */
        refuse_qbasic_function(e->text, e->suffix, e->line);
        s = new_sym(SY_ARRAY, e->text, default_type(e->text, e->suffix), cur == G->main, e->line);
        s->ndims = e->args.n;
        check_apply_array(e, s);
        return;
    }
    case E_FIELD: {
        int i;
        RecDef *r;
        check(e->a);
        if (e->a->ty.k != TY_REC) {
            error_at(e->line, ".%s on something that is not a TYPE", e->text);
            e->ty = ty_of(TY_SNG);
            return;
        }
        r = e->a->ty.rec;
        for (i = 0; i < r->fields.n; i++) {
            Field *f = r->fields.v[i];
            if (strcmp(f->name, e->text) == 0) {
                e->field = f;
                e->ty = f->ty;
                return;
            }
        }
        error_at(e->line, "TYPE %s has no field %s", r->name, e->text);
        e->ty = ty_of(TY_SNG);
        return;
    }
    case E_UN:
        check(e->a);
        if (e->op == '-') {
            want_num(e->a);
            e->ty = e->a->ty;
        } else {        /* NOT */
            want_num(e->a);
            e->a = conv(e->a, TY_INT);
            e->ty = ty_of(TY_INT);
        }
        return;
    case E_BIN: {
        int op = e->op;
        check(e->a);
        check(e->b);
        if (op == '+' && e->a->ty.k == TY_STR && e->b->ty.k == TY_STR) {
            e->ty = ty_of(TY_STR);
            return;
        }
        if (op == '=' || op == '<' || op == '>' || op == OP_NE || op == OP_LE || op == OP_GE) {
            if (e->a->ty.k == TY_STR || e->b->ty.k == TY_STR) {
                want_str(e->a);
                want_str(e->b);
            } else {
                want_num(e->a);
                want_num(e->b);
                if (e->a->ty.k != e->b->ty.k) {
                    e->a = conv(e->a, TY_SNG);
                    e->b = conv(e->b, TY_SNG);
                }
            }
            e->ty = ty_of(TY_INT);
            return;
        }
        want_num(e->a);
        want_num(e->b);
        if (!isnum(e->a->ty) || !isnum(e->b->ty)) {
            e->ty = ty_of(TY_SNG);
            return;
        }
        switch (op) {
        case '/':
        case '^':
            e->a = conv(e->a, TY_SNG);
            e->b = conv(e->b, TY_SNG);
            e->ty = ty_of(TY_SNG);
            return;
        case '+': case '-': case '*':
            if (e->a->ty.k == TY_INT && e->b->ty.k == TY_INT)
                e->ty = ty_of(TY_INT);
            else {
                e->a = conv(e->a, TY_SNG);
                e->b = conv(e->b, TY_SNG);
                e->ty = ty_of(TY_SNG);
            }
            return;
        default:        /* \ MOD AND OR XOR EQV IMP: integers */
            e->a = conv(e->a, TY_INT);
            e->b = conv(e->b, TY_INT);
            e->ty = ty_of(TY_INT);
            return;
        }
    }
    }
}

/* an assignable place */
static void check_lvalue(Expr *e)
{
    if (!e)
        return;
    if (e->kind == E_NAME) {
        Sym *s;
        if (split_dotted(e)) {
            check_lvalue(e);
            return;
        }
        if (cur->is_func && strcmp(e->text, cur->name) == 0) {
            e->sym = (Sym *)cur->syms.v[0];
            e->ty = e->sym->ty;
            return;
        }
        s = lookup(e->text, e->suffix, 0);
        if (!s)
            s = implicit_var(e->text, e->suffix, e->line);
        if (s->kind == SY_CONST)
            error_at(e->line, "%s is a constant", e->text);
        e->sym = s;
        e->ty = s->ty;
        return;
    }
    if (e->kind == E_APPLY) {
        Sym *s;
        if (split_dotted(e)) {
            check_lvalue(e);
            return;
        }
        s = lookup(e->text, e->suffix, 1);
        if (s && s->kind == SY_MAP)
            error_at(e->line, "%s is a TILEMAP: it can be read, not assigned", e->text);
        if (!s) {
            if (find_proc(e->text) || find_builtin(e->text, e->suffix) >= 0) {
                error_at(e->line, "%s cannot be assigned to", e->text);
                e->ty = ty_of(TY_SNG);
                return;
            }
            s = new_sym(SY_ARRAY, e->text, default_type(e->text, e->suffix), cur == G->main, e->line);
            s->ndims = e->args.n;
        }
        check_apply_array(e, s);
        return;
    }
    if (e->kind == E_FIELD) {
        check(e);
        return;
    }
    error_at(e->line, "this cannot be assigned to");
}

/* ---- statements ------------------------------------------------------------------ */

static void check_block(Vec *b);

static Type dim_type(DimItem *d)
{
    Type t = d->ty;
    if (t.k == TY_NONE)
        return default_type(d->name, d->suffix);
    if (t.k == TY_REC) {
        t.rec = find_rec(d->recname);
        if (!t.rec) {
            error_at(d->line, "unknown TYPE %s", d->recname);
            t.k = TY_SNG;
        }
    }
    if (d->suffix && type_of_suffix(d->suffix) != t.k)
        error_at(d->line, "%s%c AS %s: the suffix and the type differ", d->name, d->suffix, tyname(t));
    return t;
}

static void check_dim(Stmt *s)
{
    int i, j;
    for (i = 0; i < s->items.n; i++) {
        DimItem *d = s->items.v[i];
        Type t = dim_type(d);
        int global = (cur == G->main);
        Sym *sym;
        if (global && d->is_array && s->kind != S_SHARED) {
            Sym *m = search(&G->globals, 1, d->name, 0);
            if (m && is_map(m, s->kind == S_REDIM ? "REDIM" : "DIM", d->line))
                continue;
        }
        if (d->shared && !global && s->kind != S_SHARED)
            error_at(d->line, "DIM SHARED is only allowed at module level");
        if (s->kind == S_SHARED) {
            /* SHARED name inside a procedure: use the module's (made there if the module never uses it) */
            vec_push(&cur->shared, d->name);
            if (!search(&G->globals, d->is_array, d->name, d->suffix)) {
                Proc *save = cur;
                Sym *g;
                cur = G->main;
                g = new_sym(d->is_array ? SY_ARRAY : SY_VAR, d->name, t, 1, d->line);
                if (d->ty.k != TY_NONE)
                    g->declared = 2;
                g->dimmed = 1;
                cur = save;
            }
            continue;
        }
        for (j = 0; j < d->hi.n; j++) {
            if (d->lo.v[j]) {
                check(d->lo.v[j]);
                want_num(d->lo.v[j]);
                d->lo.v[j] = conv(d->lo.v[j], TY_INT);
            }
            check(d->hi.v[j]);
            want_num(d->hi.v[j]);
            d->hi.v[j] = conv(d->hi.v[j], TY_INT);
        }
        sym = global ? search(&G->globals, d->is_array, d->name, d->suffix)
                     : search(&cur->syms, d->is_array, d->name, d->suffix);
        if (sym && d->ty.k != TY_NONE && sym->declared != 2)
            sym = NULL;
        if (sym && (sym->ty.k != t.k || sym->ty.rec != t.rec))
            sym = NULL;
        if (!sym) {
            sym = new_sym(d->is_array ? SY_ARRAY : SY_VAR, d->name, t, global, d->line);
            if (d->ty.k != TY_NONE)
                sym->declared = 2;
            if (d->is_array)
                sym->ndims = d->hi.n;
        } else if (d->is_array && sym->ndims && d->hi.n && sym->ndims != d->hi.n)
            error_at(d->line, "%s was used with %d dimensions", d->name, sym->ndims);
        if (d->is_array && !sym->ndims)
            sym->ndims = d->hi.n;
        if (d->is_array)
            sym->dimmed = 1;
        if (d->shared)
            sym->shared = 1;
        d->sym = sym;
    }
}

/* a number for a statement: checked, then converted (a string is reported once) */
static Expr *num_arg(Expr *e, int k)
{
    check(e);
    want_num(e);
    return isnum(e->ty) ? conv(e, k) : e;
}

static void check_const(Stmt *c)
{
    Sym *s;
    check(c->a);
    s = xcalloc(1, sizeof(Sym));
    s->kind = SY_CONST;
    s->name = c->text;
    s->value = c->a;
    s->ty = c->ival ? ty_of(type_of_suffix((int)c->ival)) : c->a->ty;
    if (c->ival && isnum(s->ty) && isnum(c->a->ty))
        s->value = conv(c->a, s->ty.k);
    else if (c->ival && s->ty.k != c->a->ty.k)
        error_at(c->line, "CONST %s: type mismatch", c->text);
    s->global = (cur == G->main);
    s->cname = xstrdup("");
    vec_push(s->global ? &G->globals : &cur->syms, s);
}

/* ASM: {name} becomes the C name of a numeric variable, {&name} the label of a SUB or FUNCTION
 * (or the address of a variable, as v32cc reads {&x}) */
static char *asm_operands(const char *t, int line)
{
    Buf b = {0};
    while (*t) {
        const char *q;
        char name[64];
        int n = 0, amp = 0, suffix = 0;
        Sym *s = NULL;
        Proc *p;
        if (*t != '{') {
            buf_putc(&b, *t++);
            continue;
        }
        q = t + 1;
        if (*q == '&') {
            amp = 1;
            q++;
        }
        while ((isalnum((unsigned char)*q) || *q == '_') && n < 62)
            name[n++] = (char)toupper((unsigned char)*q++);
        name[n] = 0;
        if (*q && strchr("%&!#$", *q))
            suffix = *q++;
        if (*q != '}' || n == 0 || !isalpha((unsigned char)name[0])) {
            error_at(line, "ASM: expected {name} or {&name} in \"%s\"", t);
            return b.s ? b.s : xstrdup("");
        }
        t = q + 1;
        p = amp ? find_proc(name) : NULL;
        if (p && (!suffix || suffix == p->suffix)) {
            buf_printf(&b, "{&%s_%s}", p->is_deffn ? "fn" : "proc", cident(p->name));
            continue;
        }
        name[n] = 0;        /* the bare name for the lookups, the suffixed one (shown) for messages */
        if (cur->is_func && strcmp(name, cur->name) == 0 && cur->syms.n)
            s = cur->syms.v[0];
        else
            s = lookup(name, suffix, 0);
        if (!s)
            s = implicit_var(name, suffix, line);
        if (suffix) {
            name[n] = (char)suffix;
            name[n + 1] = 0;
        }
        if (s->kind == SY_CONST)
            error_at(line, "ASM: %s is a constant; it has no storage", name);
        else if (s->kind == SY_PARAM && !s->byval)
            error_at(line, "ASM: %s is passed by reference; copy it to a local variable (or make it BYVAL)", name);
        else if (s->ty.k != TY_INT && s->ty.k != TY_SNG)
            error_at(line, "ASM: %s is not a number; {name} takes INTEGER, LONG or SINGLE variables", name);
        buf_printf(&b, "{%s%s}", amp ? "&" : "", s->cname);
    }
    return b.s ? b.s : xstrdup("");
}

static void check_stmt(Stmt *s)
{
    int i;
    switch (s->kind) {
    case S_LET:
        check_lvalue(s->a);
        check(s->b);
        if (s->a->ty.k == TY_STR)
            want_str(s->b);
        else if (s->a->ty.k == TY_REC) {
            if (s->b->ty.k != TY_REC || s->b->ty.rec != s->a->ty.rec)
                error_at(s->line, "type mismatch in the assignment of a %s", tyname(s->a->ty));
        } else {
            want_num(s->b);
            if (isnum(s->b->ty))
                s->b = conv(s->b, s->a->ty.k);
        }
        return;
    case S_PRINT:
        if (s->d) {
            s->d = num_arg(s->d, TY_INT);
            G->uses_files = G->uses_card = 1;
        }
        if (s->c) {
            check(s->c);
            want_str(s->c);
        }
        for (i = 0; i < s->items.n; i++) {
            PrintItem *it = s->items.v[i];
            if (it->e) {
                check(it->e);
                if (it->func && s->c)
                    error_at(s->line, "PRINT USING takes no TAB or SPC");
                if (it->func) {
                    want_num(it->e);
                    it->e = conv(it->e, TY_INT);
                } else if (it->e->ty.k == TY_REC)
                    error_at(s->line, "a TYPE cannot be printed");
            }
        }
        return;
    case S_INPUT:
    case S_LINEINPUT:
    case S_READ:
        if (s->d) {
            s->d = num_arg(s->d, TY_INT);
            G->uses_files = G->uses_card = 1;
        }
        for (i = 0; i < s->items.n; i++) {
            Expr *e = s->items.v[i];
            check_lvalue(e);
            if (e->ty.k == TY_REC)
                error_at(s->line, "a TYPE cannot be read");
            if (s->kind == S_LINEINPUT)
                want_str(e);
        }
        return;
    case S_IF:
        check(s->a);
        want_num(s->a);
        check_block(&s->body);
        for (i = 0; i < s->elifs.n; i++)
            check_stmt(s->elifs.v[i]);
        check_block(&s->elseb);
        return;
    case S_FOR:
        check_lvalue(s->a);
        want_num(s->a);
        check(s->b);
        check(s->c);
        want_num(s->b);
        want_num(s->c);
        if (isnum(s->a->ty)) {
            s->b = conv(s->b, s->a->ty.k);
            s->c = conv(s->c, s->a->ty.k);
        }
        if (s->d) {
            check(s->d);
            want_num(s->d);
            if (isnum(s->a->ty))
                s->d = conv(s->d, s->a->ty.k);
        }
        check_block(&s->body);
        return;
    case S_WHILE:
    case S_DO:
        if (s->a) {
            check(s->a);
            want_num(s->a);
        }
        check_block(&s->body);
        return;
    case S_ONGOTO:
        check(s->a);
        want_num(s->a);
        s->a = conv(s->a, TY_INT);
        return;
    case S_SELECT:
        check(s->a);
        if (s->a->ty.k == TY_REC)
            error_at(s->line, "SELECT CASE on a TYPE");
        for (i = 0; i < s->items.n; i++) {
            CaseClause *c = s->items.v[i];
            int j;
            for (j = 0; j < c->tests.n; j++) {
                CaseTest *t = c->tests.v[j];
                Expr **ab[2];
                int k;
                ab[0] = &t->a;
                ab[1] = &t->b;
                for (k = 0; k < 2; k++) {
                    if (!*ab[k])
                        continue;
                    check(*ab[k]);
                    if (s->a->ty.k == TY_STR)
                        want_str(*ab[k]);
                    else {
                        want_num(*ab[k]);
                        if (isnum((*ab[k])->ty))
                            *ab[k] = conv(*ab[k], s->a->ty.k);
                    }
                }
                if (t->kind == 2 && !(t->op == '=' || t->op == '<' || t->op == '>' || t->op == OP_NE ||
                                      t->op == OP_LE || t->op == OP_GE))
                    error_at(s->line, "CASE IS needs a comparison");
            }
            check_block(&c->body);
        }
        return;
    case S_DIM:
    case S_REDIM:
    case S_SHARED:
        check_dim(s);
        return;
    case S_CONST:
        for (i = 0; i < s->items.n; i++)
            check_const(s->items.v[i]);
        return;
    case S_ERASE:
        for (i = 0; i < s->items.n; i++) {
            Expr *e = s->items.v[i];
            Sym *sym = lookup(e->text, e->suffix, 1);
            if (!sym)
                error_at(s->line, "%s is not an array", e->text);
            is_map(sym, "ERASE", s->line);
            e->sym = sym;
        }
        return;
    case S_CALL: {
        Proc *p = find_proc(s->text);
        if (!p) {
            error_at(s->line, "no SUB named %s", s->text);
            return;
        }
        if (p->is_func)
            error_at(s->line, "%s is a FUNCTION: use its value", p->name);
        s->proc = p;
        check_call_args(NULL, p, &s->items, s->line);
        return;
    }
    case S_EXIT:
        if ((s->flag == KW_SUB && (cur == G->main || cur->is_func)) ||
            (s->flag == KW_FUNCTION && !cur->is_func) || (s->flag == KW_DEF && !cur->is_deffn))
            error_at(s->line, "EXIT %s outside a %s", kw_names[s->flag], kw_names[s->flag]);
        return;
    case S_LOCATE:
    case S_COLOR:
    case S_CLS:
    case S_VIEWPRINT:
    case S_RANDOMIZE:
    case S_SLEEP:
    case S_PALETTE:
    case S_PAINT:
        if (s->kind == S_PALETTE || s->kind == S_PAINT)
            G->uses_shadow = 1;
        /* fall through */
    case S_PSET:
    case S_LINE:
    case S_SCREEN: {
        Expr **es[4];
        int k;
        es[0] = &s->a;
        es[1] = &s->b;
        es[2] = &s->c;
        es[3] = &s->d;
        for (k = 0; k < 4; k++)
            if (*es[k]) {
                check(*es[k]);
                want_num(*es[k]);
                *es[k] = conv(*es[k], (s->kind == S_RANDOMIZE || s->kind == S_SLEEP) ? TY_SNG : TY_INT);
            }
        for (k = 0; k < s->items.n; k++) {
            check(s->items.v[k]);
            want_num(s->items.v[k]);
            s->items.v[k] = conv(s->items.v[k], TY_INT);
        }
        return;
    }
    case S_CIRCLE:
        s->a = num_arg(s->a, TY_INT);
        s->b = num_arg(s->b, TY_INT);
        s->c = num_arg(s->c, TY_INT);
        if (s->d)
            s->d = num_arg(s->d, TY_INT);
        for (i = 0; i < s->items.n; i++)
            if (s->items.v[i])
                s->items.v[i] = num_arg(s->items.v[i], TY_SNG);
        return;
    case S_GET:
    case S_PUT: {
        Expr *a = s->items.n ? s->items.v[0] : NULL;
        Sym *y = NULL;
        G->uses_shadow = 1;
        s->a = num_arg(s->a, TY_INT);
        s->b = num_arg(s->b, TY_INT);
        if (s->kind == S_GET) {
            s->c = num_arg(s->c, TY_INT);
            s->d = num_arg(s->d, TY_INT);
        }
        if (a && (a->kind == E_NAME || (a->kind == E_APPLY && a->noargs)))
            y = lookup(a->text, a->suffix, 1);
        if (is_map(y, s->kind == S_GET ? "GET" : "PUT", s->line))
            return;
        if (!y || (y->ty.k != TY_INT && y->ty.k != TY_SNG)) {
            error_at(s->line, "%s needs a DIM'd numeric array, written name or name()",
                     s->kind == S_GET ? "GET" : "PUT");
            return;
        }
        a->sym = y;
        a->ty = y->ty;
        return;
    }
    case S_PLAY:
        check(s->a);
        want_str(s->a);
        G->uses_play = 1;
        return;
    case S_SOUND:
        s->a = num_arg(s->a, TY_SNG);
        s->b = num_arg(s->b, TY_SNG);
        G->uses_play = 1;
        return;
    case S_OPEN:
        check(s->a);
        want_str(s->a);
        if (s->b)
            s->b = num_arg(s->b, TY_INT);
        G->uses_files = G->uses_card = 1;
        return;
    case S_CLOSE:
        for (i = 0; i < s->items.n; i++)
            s->items.v[i] = num_arg(s->items.v[i], TY_INT);
        G->uses_files = G->uses_card = 1;
        return;
    case S_WRITE:
        if (s->d) {
            s->d = num_arg(s->d, TY_INT);
            G->uses_files = G->uses_card = 1;
        }
        for (i = 0; i < s->items.n; i++) {
            Expr *e = s->items.v[i];
            check(e);
            if (e->ty.k == TY_REC)
                error_at(s->line, "a TYPE cannot be written");
        }
        return;
    case S_MIDSET:
        if (s->a->kind != E_NAME && s->a->kind != E_APPLY && s->a->kind != E_FIELD) {
            error_at(s->line, "MID$ statement: the first argument must be a string variable");
            return;
        }
        check_lvalue(s->a);
        if (s->a->ty.k != TY_STR)
            error_at(s->line, "MID$ statement: the first argument must be a string variable");
        check(s->c);
        want_num(s->c);
        s->c = conv(s->c, TY_INT);
        if (s->d) {
            check(s->d);
            want_num(s->d);
            s->d = conv(s->d, TY_INT);
        }
        check(s->b);
        want_str(s->b);
        return;
    case S_SPRITEDEF:
    case S_SPRITE: {
        int k;
        s->a = num_arg(s->a, TY_INT);
        s->b = num_arg(s->b, s->kind == S_SPRITE ? TY_SNG : TY_INT);
        if (s->c)
            s->c = num_arg(s->c, TY_SNG);
        /* SPRITE: scale x, scale y and angle are SINGLE, the tint an integer */
        for (k = 0; k < s->items.n; k++)
            if (s->items.v[k])
                s->items.v[k] = num_arg(s->items.v[k], (s->kind == S_SPRITE && k < 3) ? TY_SNG : TY_INT);
        return;
    }
    case S_DRAWTEXT: {
        int k;
        s->b = num_arg(s->b, TY_SNG);
        s->c = num_arg(s->c, TY_SNG);
        check(s->a);
        want_str(s->a);
        /* scale, tint */
        for (k = 0; k < s->items.n; k++)
            if (s->items.v[k])
                s->items.v[k] = num_arg(s->items.v[k], k == 0 ? TY_SNG : TY_INT);
        return;
    }
    case S_PLAYSOUND: {
        int k;
        s->a = num_arg(s->a, TY_INT);
        /* channel, volume, speed, loop */
        for (k = 0; k < s->items.n; k++)
            if (s->items.v[k])
                s->items.v[k] = num_arg(s->items.v[k], (k == 1 || k == 2) ? TY_SNG : TY_INT);
        return;
    }
    case S_SOUNDCMD:
        if (s->a)
            s->a = num_arg(s->a, TY_INT);
        return;
    case S_SOUNDVOLUME:
    case S_SOUNDSPEED:
        s->a = num_arg(s->a, TY_SNG);
        if (s->b)
            s->b = num_arg(s->b, TY_INT);
        return;
    case S_SYNTH:
        if (!G->synth_line)
            G->synth_line = s->line;
        if (s->a)
            s->a = num_arg(s->a, TY_INT);
        if (s->ival == 5) {     /* SYNTHVOICEVOLUME voice, level */
            if (s->b)
                s->b = num_arg(s->b, TY_INT);
            return;
        }
        if (s->b) {         /* SYNTHVOLUME level, group */
            s->b = num_arg(s->b, TY_INT);
            if (s->b->kind == E_INT && s->b->ival != 1 && s->b->ival != 2)
                error_at(s->line, "SYNTHVOLUME: the group is 1 (music) or 2 (effects)");
        }
        for (i = 0; i < s->items.n; i++)
            if (s->items.v[i])
                s->items.v[i] = num_arg(s->items.v[i], TY_INT);
        return;
    case S_KILL:
        G->uses_card = 1;
        check(s->a);
        want_str(s->a);
        return;
    case S_SAVEDATA:
    case S_LOADDATA: {
        const char *what = s->kind == S_SAVEDATA ? "SAVEDATA" : "LOADDATA";
        G->uses_card = 1;
        check(s->a);
        want_str(s->a);
        for (i = 0; i < s->items.n; i++) {
            Expr *e = s->items.v[i];
            if (e->kind == E_APPLY && e->noargs && !strchr(e->text, '.')) {
                Sym *a = lookup(e->text, e->suffix, 1);     /* a whole array: name() */
                if (!a) {
                    error_at(e->line, "%s: %s() is not an array", what, e->text);
                    continue;
                }
                if (is_map(a, what, e->line))
                    continue;
                e->sym = a;
                e->ty = a->ty;
            } else if (s->kind == S_SAVEDATA)
                check(e);
            else
                check_lvalue(e);
            if (e->ty.k == TY_REC)
                error_at(e->line, "%s: a TYPE cannot be saved or loaded; list its fields", what);
        }
        return;
    }
    case S_POKE:
        check(s->a);
        want_num(s->a);
        s->a = conv(s->a, TY_INT);
        check(s->b);
        want_num(s->b);
        s->b = conv(s->b, TY_INT);
        return;
    case S_ASM: {
        int k;
        for (k = 0; k < s->items.n; k++)
            s->items.v[k] = asm_operands(s->items.v[k], s->line);
        return;
    }
    case S_SWAP:
        check_lvalue(s->a);
        check_lvalue(s->b);
        if (s->a && s->b && (s->a->ty.k != s->b->ty.k || s->a->ty.rec != s->b->ty.rec))
            error_at(s->line, "SWAP needs two variables of the same type");
        return;
    default:
        return;
    }
}

static void check_block(Vec *b)
{
    int i;
    for (i = 0; i < b->n; i++)
        check_stmt(b->v[i]);
}

/* labels: GOTO/GOSUB/RESTORE targets exist in the right procedure */
static void collect_labels(Vec *b, Vec *labels)
{
    int i, j;
    for (i = 0; i < b->n; i++) {
        Stmt *s = b->v[i];
        if (s->kind == S_LABEL) {
            for (j = 0; j < labels->n; j++)
                if (strcmp(((Stmt *)labels->v[j])->text, s->text) == 0)
                    error_at(s->line, "label %s is defined twice", s->text);
            vec_push(labels, s);
        }
        collect_labels(&s->body, labels);
        collect_labels(&s->elseb, labels);
        for (j = 0; j < s->elifs.n; j++)
            collect_labels(&((Stmt *)s->elifs.v[j])->body, labels);
        if (s->kind == S_SELECT)
            for (j = 0; j < s->items.n; j++)
                collect_labels(&((CaseClause *)s->items.v[j])->body, labels);
    }
}

static int has_label(Vec *labels, const char *name)
{
    int i;
    for (i = 0; i < labels->n; i++)
        if (strcmp(((Stmt *)labels->v[i])->text, name) == 0)
            return 1;
    return 0;
}

static Vec main_labels;

static void check_targets(Vec *b, Vec *labels)
{
    int i, j;
    for (i = 0; i < b->n; i++) {
        Stmt *s = b->v[i];
        if ((s->kind == S_GOTO || s->kind == S_GOSUB || (s->kind == S_RETURN && s->text)) &&
            !has_label(labels, s->text))
            error_at(s->line, "no line or label %s in this %s", s->text, cur == G->main ? "program" : "procedure");
        if (s->kind == S_RESTORE && s->text && !has_label(&main_labels, s->text))
            error_at(s->line, "no line or label %s at module level", s->text);
        if (s->kind == S_ONGOTO)
            for (j = 0; j < s->targets.n; j++)
                if (!has_label(labels, s->targets.v[j]))
                    error_at(s->line, "no line or label %s", (char *)s->targets.v[j]);
        check_targets(&s->body, labels);
        check_targets(&s->elseb, labels);
        for (j = 0; j < s->elifs.n; j++)
            check_targets(&((Stmt *)s->elifs.v[j])->body, labels);
        if (s->kind == S_SELECT)
            for (j = 0; j < s->items.n; j++)
                check_targets(&((CaseClause *)s->items.v[j])->body, labels);
    }
}

static void check_proc(Proc *p)
{
    int i;
    Vec labels = {0};
    cur = p;
    p->cname = (p == G->main) ? xstrdup("bas_main") : xprintf("%s_%s", p->is_deffn ? "fn" : "proc", cident(p->name));
    if (p != G->main) {
        if (p->is_func) {
            if (p->ret.k == TY_NONE)
                p->ret = default_type(p->name, p->suffix);
            /* syms[0]: the result */
            Sym *r = xcalloc(1, sizeof(Sym));
            r->kind = SY_VAR;
            r->name = p->name;
            r->ty = p->ret;
            r->cname = xstrdup("result");
            vec_push(&p->syms, r);
        }
        for (i = 0; i < p->params.n; i++) {
            Param *pa = p->params.v[i];
            Sym *s;
            Type t = pa->ty;
            if (t.k == TY_NONE)
                t = default_type(pa->name, pa->suffix);
            if (t.k == TY_REC) {
                t.rec = find_rec(pa->recname);
                if (!t.rec) {
                    error_at(pa->line, "unknown TYPE %s", pa->recname);
                    t.k = TY_SNG;
                }
            }
            pa->ty = t;
            s = new_sym(pa->is_array ? SY_ARRPARAM : SY_PARAM, pa->name, t, 0, pa->line);
            s->byval = pa->byval;
            if (pa->ty.k != TY_NONE && (pa->suffix == 0))
                s->declared = 2;
            s->cname = xprintf("p%s_%c", cident(pa->name), tychar(t));
        }
    }
    if (p->deffn_expr) {
        check(p->deffn_expr);
        if (p->ret.k == TY_STR)
            want_str(p->deffn_expr);
        else {
            want_num(p->deffn_expr);
            if (isnum(p->deffn_expr->ty))
                p->deffn_expr = conv(p->deffn_expr, p->ret.k);
        }
    }
    check_block(&p->body);
    collect_labels(&p->body, &labels);
    if (p == G->main)
        main_labels = labels;
    check_targets(&p->body, &labels);
}

/* ---- '$TONE files (V32SYNTH) -------------------------------------------------- */

/* the bank holding name: an exact match first, else the one match ignoring case (BASIC's
   names are); -1 when none or several (then *exact names one of them) */
int find_tone_name(Program *p, const char *name, const char **exact)
{
    int t, k, found = -1, nfound = 0;
    *exact = NULL;
    for (t = 0; t < p->tones.n; t++) {
        V32SDoc *d = ((Tone *)p->tones.v[t])->doc;
        for (k = 0; k < d->nsongs + d->ninst; k++) {
            const char *n = k < d->nsongs ? d->songs[k].name : d->inst[k - d->nsongs].name;
            if (strcmp(n, name) == 0) {
                *exact = n;
                return t;
            }
        }
    }
    for (t = 0; t < p->tones.n; t++) {
        V32SDoc *d = ((Tone *)p->tones.v[t])->doc;
        for (k = 0; k < d->nsongs + d->ninst; k++) {
            const char *n = k < d->nsongs ? d->songs[k].name : d->inst[k - d->nsongs].name;
            if (strcasecmp(n, name) == 0) {
                if (nfound++ == 0)
                    found = t;
                *exact = n;
            }
        }
    }
    if (nfound == 1)
        return found;
    if (nfound == 0)
        *exact = NULL;
    return -1;
}

/* read each '$TONE file; its waveforms become cartridge sounds (v32synth_<wave>.wav, written
   beside the tone file, as v32cc's #tone does) */
static void load_tones(Program *p)
{
    int t, w, k;
    for (t = 0; t < meta_tones.n; t++) {
        const char *name = meta_tones.v[t];
        int line = (int)(intptr_t)meta_tone_lines.v[t];
        const char *slash = strrchr(name, '/');
        char *path = name[0] == '/' || !g_src_dir ? xstrdup(name) : xprintf("%s/%s", g_src_dir, name);
        char *dir = slash ? xprintf("%.*s", (int)(slash - name), name) : NULL;
        char err[512];
        unsigned used;
        Tone *tn;
        V32SDoc *doc = v32s_load(path, err, sizeof err);
        if (!doc) {
            error_at(line, "$TONE: %s", err);
            free(path);
            free(dir);
            continue;
        }
        tn = xcalloc(1, sizeof *tn);
        tn->name = xstrdup(name);
        tn->doc = doc;
        tn->line = line;
        used = v32s_waves_used(doc);
        for (w = 0; w < V32S_WAVES; w++) {
            char *wav, *wpath;
            tn->wave_sound[w] = -1;
            if (!(used & (1u << w)))
                continue;
            wav = dir ? xprintf("%s/v32synth_%s.wav", dir, v32s_wave_name(w))
                      : xprintf("v32synth_%s.wav", v32s_wave_name(w));
            wpath = wav[0] == '/' || !g_src_dir ? xstrdup(wav) : xprintf("%s/%s", g_src_dir, wav);
            if (!v32s_write_wave_wav(w, wpath))
                error_at(line, "$TONE: cannot write %s", wpath);
            free(wpath);
            for (k = 0; k < p->sounds.n; k++)
                if (strcmp(p->sounds.v[k], wav) == 0)
                    break;
            if (k == p->sounds.n)
                vec_push(&p->sounds, wav);
            else
                free(wav);
            tn->wave_sound[w] = k;
        }
        /* a name in two files would be ambiguous in TONE() */
        for (k = 0; k < p->tones.n; k++) {
            V32SDoc *o = ((Tone *)p->tones.v[k])->doc;
            int i, j;
            for (i = 0; i < doc->nsongs + doc->ninst; i++) {
                const char *n = i < doc->nsongs ? doc->songs[i].name : doc->inst[i - doc->nsongs].name;
                for (j = 0; j < o->nsongs + o->ninst; j++)
                    if (strcasecmp(n, j < o->nsongs ? o->songs[j].name : o->inst[j - o->nsongs].name) == 0)
                        error_at(line, "$TONE: %s and %s both have a %s; rename one", name,
                                 ((Tone *)p->tones.v[k])->name, n);
            }
        }
        vec_push(&p->tones, tn);
        free(path);
        free(dir);
    }
}

/* PLAY and SOUND: one looped square wave (32 samples a cycle, 41 cycles, 44100 Hz stereo), played at the
   note's speed; written beside the program and listed as a cartridge sound */
static void add_play_tone(Program *p)
{
    enum { N = 32 * 41 };
    static const unsigned char head[44] = {'R','I','F','F', 0xA4,0x14,0,0, 'W','A','V','E', 'f','m','t',' ',
        16,0,0,0, 1,0, 2,0, 0x44,0xAC,0,0, 0x10,0xB1,2,0, 4,0, 16,0, 'd','a','t','a', 0x80,0x14,0,0};
    const char *name = "v32basic_tone.wav";
    char *path = g_src_dir ? xprintf("%s/%s", g_src_dir, name) : xstrdup(name);
    FILE *f = fopen(path, "wb");
    int i, k, ok = f != NULL;
    if (f) {
        ok = fwrite(head, 1, sizeof head, f) == sizeof head;
        for (i = 0; i < N; i++)
            for (k = 0; k < 2; k++) {
                int v = (i % 32) < 16 ? 9000 : -9000;
                fputc(v & 255, f);
                fputc((v >> 8) & 255, f);
            }
        ok = fclose(f) == 0 && ok;
    }
    if (!ok)
        fatal("cannot write %s", path);
    free(path);
    for (k = 0; k < p->sounds.n; k++)
        if (strcmp(p->sounds.v[k], name) == 0)
            return;
    vec_push(&p->sounds, xstrdup(name));
}

/* each TILEMAP's file is read for its size (v32cc reads it again for the tiles): an array in ROM and
   four constants, known everywhere in the program */
static void load_maps(Program *p)
{
    static const char *const suffix[] = {"WIDTH", "HEIGHT", "TILE_WIDTH", "TILE_HEIGHT"};
    int i, k;
    for (i = 0; i < p->maps.n; i++) {
        TileMap *m = p->maps.v[i];
        TmxLayer layer;
        Sym *s;
        char error[512], *q;
        int drive = m->file[0] && m->file[1] == ':';
        if (search(&G->globals, 1, m->name, 0) || find_proc(m->name)) {
            error_at(m->line, "TILEMAP %s: the name is taken already", m->name);
            continue;
        }
        m->path = m->file[0] == '/' || drive || !g_src_dir ? xstrdup(m->file) : xprintf("%s/%s", g_src_dir, m->file);
        m->vmap = vmap_named(m->file);
        if (m->vmap ? vmap_read(m->path, m->width, m->height, &layer, error, sizeof error)
                    : tmx_read(m->path, m->layer, &layer, error, sizeof error)) {
            error_at(m->line, "TILEMAP: %s", error);
            layer.width = layer.height = layer.tile_width = layer.tile_height = 1;  /* go on checking */
        } else {
            if (layer.flipped > 0)
                warn_at(m->line, "TILEMAP \"%s\": flip marks dropped; %d tiles", m->file, layer.flipped);
            m->width = layer.width;
            m->height = layer.height;
            m->tile_width = layer.tile_width;
            m->tile_height = layer.tile_height;
            tmx_free(&layer);
        }
        /* the C file is usually beside the program, and v32cc looks from there (main.c changes the others) */
        m->path = xstrdup(m->file);
        for (q = m->path; *q; q++)
            if (*q == '\\')
                *q = '/';
        s = new_sym(SY_MAP, m->name, ty_of(TY_INT), 1, m->line);
        s->map = m;
        s->ndims = 2;
        s->declared = 1;
        s->cname = xprintf("BAS_MAP%d", i);
        for (k = 0; k < (m->vmap ? 2 : 4); k++) {       /* a .vmap does not say how large a tile is */
            Sym *c = xcalloc(1, sizeof(Sym));
            Expr *v = xcalloc(1, sizeof(Expr));
            v->kind = E_INT;
            v->line = m->line;
            v->ty = ty_of(TY_INT);
            v->ival = k == 0 ? m->width : k == 1 ? m->height : k == 2 ? m->tile_width : m->tile_height;
            c->kind = SY_CONST;
            c->name = xprintf("%s_%s", m->name, suffix[k]);
            c->value = v;
            c->ty = v->ty;
            c->global = 1;
            c->line = m->line;
            c->cname = xstrdup("");
            vec_push(&G->globals, c);
        }
    }
}

void sema_program(Program *p)
{
    int i;
    G = p;
    load_tones(p);
    load_maps(p);
    /* procedures' signatures first (their return types are needed by callers) */
    for (i = 0; i < p->procs.n; i++) {
        Proc *pr = p->procs.v[i];
        int j;
        if (pr->is_func && pr->ret.k == TY_NONE)
            pr->ret = default_type(pr->name, pr->suffix);
        for (j = 0; j < pr->params.n; j++) {
            Param *pa = pr->params.v[j];
            if (pa->ty.k == TY_NONE)
                pa->ty = default_type(pa->name, pa->suffix);
            else if (pa->ty.k == TY_REC)
                pa->ty.rec = find_rec(pa->recname);
        }
        if (!pr->defined)
            error_at(pr->line, "%s is declared but never defined", pr->name);
    }
    /* module level before the procedures: DIM SHARED and CONST must be known there */
    {
        Vec labels = {0};
        collect_labels(&p->main->body, &labels);
        main_labels = labels;
    }
    check_proc(p->main);
    for (i = 0; i < p->procs.n; i++)
        check_proc(p->procs.v[i]);
    if (p->uses_play)
        add_play_tone(p);
    if (p->synth_line && !p->tones.n && !meta_tones.n)
        error_at(p->synth_line, "the synth needs a tone file: add '$TONE: 'music.tone' to the program");
}
