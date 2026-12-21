/* lex.c -- BASIC source to tokens.
 *
 * BASIC is line oriented: a newline ends a statement (TK_NL) and ':' separates
 * statements on one line. Keywords and names are case-insensitive and are
 * kept in upper case. A name may end in a type suffix (% & ! # $), which is
 * kept apart from the name. REM and ' comments are dropped; DATA keeps the
 * rest of its statement as raw text (TK_DATA), split into items by parse.c.
 * A comment may hold a metacommand, as in QBasic: '$TITLE: 'text' and
 * '$VERSION: '1.0' set the cartridge title and version, '$SAVEID: 'name' the
 * memory card signature. '$INCLUDE: 'file' puts the lines of another file in
 * place of the comment (the path is relative to the file that names it).
 * '$TONE: 'file.tone' adds a V32SYNTH tone file (named, like TEXTURE and
 * SOUNDFILE files, from the program's folder); sema.c reads it. */
#include <ctype.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "V32BASIC.h"

const char *kw_names[] = {
#define KWNAME(n) #n,
    KEYWORDS(KWNAME)
#undef KWNAME
};

static void push(TokList *l, Token t)
{
    if (l->n == l->cap) {
        l->cap = l->cap ? l->cap * 2 : 1024;
        l->t = xrealloc(l->t, l->cap * sizeof(Token));
    }
    l->t[l->n++] = t;
}

char *meta_title;
char *meta_version;
char *meta_saveid;
int meta_padkeys = 1;
int meta_dos_arrows;
Vec meta_tones;                     /* '$TONE: char* file names, in order */
Vec meta_tone_lines;                /* their lines (intptr_t) */

/* a comment's text, after ' or REM: a metacommand, or nothing to do. For '$INCLUDE the
   result is the file's name (the caller reads it), else NULL. */
static char *metacommand(const char *p, int line)
{
    static const char *names[] = {"$TITLE", "$VERSION", "$SAVEID", "$INCLUDE", "$TONE", "$PADKEYS", "$ARROWKEYS"};
    char *include = NULL, *tone = NULL, *padkeys = NULL, *arrows = NULL;
    char **dest[] = {&meta_title, &meta_version, &meta_saveid, &include, &tone, &padkeys, &arrows};
    int i;
    while (*p == ' ' || *p == '\t')
        p++;
    if (*p != '$')
        return NULL;
    for (i = 0; i < 7; i++) {
        size_t n = strlen(names[i]);
        const char *q;
        Buf b = {0};
        int quote;
        if (strncasecmp(p, names[i], n) != 0 || isalnum((unsigned char)p[n]))
            continue;
        q = p + n;
        while (*q == ' ' || *q == '\t')
            q++;
        if (*q != ':') {
            error_at(line, "%s needs a colon and a quoted value: %s: 'text'", names[i], names[i]);
            return NULL;
        }
        q++;
        while (*q == ' ' || *q == '\t')
            q++;
        quote = *q;
        if (quote != '\'' && quote != '"') {
            error_at(line, "%s: put the value in quotes: %s: 'text'", names[i], names[i]);
            return NULL;
        }
        q++;
        while (*q && *q != quote && *q != '\n' && *q != '\r')
            buf_putc(&b, *q++);
        if (*q != quote) {
            error_at(line, "%s: the value has no closing quote", names[i]);
            free(b.s);
            return NULL;
        }
        if (!b.s || !b.s[0]) {
            error_at(line, "%s: the value is empty", names[i]);
            free(b.s);
            return NULL;
        }
        if (i == 1 && !strchr(b.s, '.'))
            error_at(line, "$VERSION wants major.minor, such as '1.0'");
        if (i == 0 && strlen(b.s) > 63)
            warn_at(line, "$TITLE: only the first 63 characters are kept");
        if (i == 2 && strlen(b.s) > 20)
            warn_at(line, "$SAVEID: only the first 20 characters tell games apart");
        if (i == 3)
            return b.s;
        if (strchr(b.s, '"') || strchr(b.s, '\\'))
            error_at(line, "%s: the value cannot hold \" or \\", names[i]);
        if (i == 4) {
            int k;
            for (k = 0; k < meta_tones.n; k++)
                if (strcmp(meta_tones.v[k], b.s) == 0)
                    break;
            if (k < meta_tones.n)
                free(b.s);
            else {
                vec_push(&meta_tones, b.s);
                vec_push(&meta_tone_lines, (void *)(intptr_t)line);
            }
            return NULL;
        }
        if (i == 5) {
            if (strcasecmp(b.s, "ON") == 0 || strcasecmp(b.s, "OFF") == 0)
                meta_padkeys = (b.s[1] | 32) == 'n';
            else
                error_at(line, "$PADKEYS wants 'ON' or 'OFF'");
            free(b.s);
            return NULL;
        }
        if (i == 6) {
            if (strcasecmp(b.s, "V32DOS") == 0 || strcasecmp(b.s, "QBASIC") == 0)
                meta_dos_arrows = (b.s[0] | 32) == 'v';
            else
                error_at(line, "$ARROWKEYS wants 'QBASIC' or 'V32DOS'");
            free(b.s);
            return NULL;
        }
        free(*dest[i]);
        *dest[i] = b.s;
        return NULL;
    }
    /* other $ comments ($DYNAMIC, $STATIC ...): QBasic metacommands with no meaning here */
    return NULL;
}

char *read_source(const char *path, int line)
{
    FILE *f = fopen(path, "rb");
    long n;
    char *s;
    if (!f) {
        if (line)
            error_at(line, "$INCLUDE: cannot open %s", path);
        else
            fatal("cannot open %s", path);
        return NULL;
    }
    fseek(f, 0, SEEK_END);
    n = ftell(f);
    fseek(f, 0, SEEK_SET);
    s = xcalloc(1, n + 2);
    if (n > 0 && fread(s, 1, n, f) != (size_t)n)
        fatal("cannot read %s", path);
    fclose(f);
    return s;
}

static void lex_src(const char *src, TokList *out, int file, int depth);
static int lexing[17];              /* the files being read, outermost first: an include cycle is refused */

/* '$INCLUDE: the tokens of the file, in place of the comment that names it */
static void include_file(char *name, int line, TokList *out, int depth)
{
    const char *from = line_file(line);
    const char *slash = strrchr(from, '/');
    char *path, *src;
    Token t;
    int i, file;
    if (name[0] == '/' || !slash)
        path = xstrdup(name);
    else
        path = xprintf("%.*s/%s", (int)(slash - from), from, name);
    free(name);
    if (depth >= 16) {
        error_at(line, "$INCLUDE: more than 16 files inside each other");
        return;
    }
    if (strcmp(path, g_file) == 0) {
        error_at(line, "$INCLUDE: %s includes itself", path);
        return;
    }
    for (i = 1; i < g_nfiles; i++)
        if (strcmp(g_files[i], path) == 0)
            break;
    {
        int d;
        for (d = 1; d <= depth; d++)
            if (lexing[d] == i) {
                error_at(line, "$INCLUDE: %s includes itself", path);
                return;
            }
    }
    if (i == g_nfiles) {
        if (g_nfiles == MAX_FILES) {
            error_at(line, "$INCLUDE: more than %d files", MAX_FILES - 1);
            return;
        }
        g_files[g_nfiles++] = path;
    }
    file = i;
    lexing[depth + 1] = file;
    src = read_source(path, line);
    if (!src)
        return;
    memset(&t, 0, sizeof t);        /* the included lines start on a line of their own */
    t.kind = TK_NL;
    t.line = line;
    push(out, t);
    lex_src(src, out, file, depth + 1);
}

static int find_kw(const char *s)
{
    int i;
    for (i = 0; i < KW_COUNT; i++)
        if (strcmp(kw_names[i], s) == 0 && i != KW_DEFFN_UNUSED)
            return i;
    return -1;
}

void lex_file(const char *src, TokList *out)
{
    Token t;
    lex_src(src, out, 0, 0);
    memset(&t, 0, sizeof t);
    t.kind = TK_EOF;
    push(out, t);
}

static void lex_src(const char *src, TokList *out, int file, int depth)
{
    const char *p = src;
    int line = file * LINE_FILE + 1, bol = 1;
    Token t;
    char *inc;

    while (*p) {
        memset(&t, 0, sizeof t);
        t.line = line;
        t.bol = bol;
        if (*p == '\r') {
            p++;
            continue;
        }
        if (*p == '\n') {
            t.kind = TK_NL;
            push(out, t);
            p++;
            line++;
            bol = 1;
            continue;
        }
        if (*p == ' ' || *p == '\t') {
            p++;
            continue;
        }
        if (*p == '_' && (p[1] == '\n' || (p[1] == '\r' && p[2] == '\n'))) {
            /* line continuation */
            p += (p[1] == '\r') ? 3 : 2;
            line++;
            continue;
        }
        bol = 0;
        if (*p == '\'') {
            inc = metacommand(p + 1, line);
            if (inc)
                include_file(inc, line, out, depth);
            while (*p && *p != '\n')
                p++;
            continue;
        }
        if (*p == '"') {
            Buf b = {0};
            p++;
            while (*p && *p != '"' && *p != '\n')
                buf_putc(&b, *p++);
            if (*p == '"')
                p++;
            else
                error_at(line, "string without its closing quote");
            t.kind = TK_STR;
            t.text = b.s ? b.s : xstrdup("");
            push(out, t);
            continue;
        }
        if (isdigit((unsigned char)*p) || (*p == '.' && isdigit((unsigned char)p[1]))) {
            const char *s = p;
            int isflt = 0;
            char *num;
            while (isdigit((unsigned char)*p))
                p++;
            if (*p == '.') {
                isflt = 1;
                p++;
                while (isdigit((unsigned char)*p))
                    p++;
            }
            if ((*p == 'E' || *p == 'e' || *p == 'D' || *p == 'd') &&
                (isdigit((unsigned char)p[1]) ||
                 ((p[1] == '+' || p[1] == '-') && isdigit((unsigned char)p[2])))) {
                isflt = 1;
                p += 2;
                while (isdigit((unsigned char)*p))
                    p++;
            }
            num = xcalloc(p - s + 1, 1);
            memcpy(num, s, p - s);
            {
                char *q;
                for (q = num; *q; q++)
                    if (*q == 'D' || *q == 'd')
                        *q = 'E';
            }
            t.text = num;
            t.fval = strtod(num, NULL);
            if (*p == '!' || *p == '#') {
                isflt = 1;
                p++;
            } else if (*p == '%' || *p == '&') {
                p++;
            }
            if (!isflt && t.fval > 2147483647.0)
                isflt = 1;
            t.kind = isflt ? TK_FLT : TK_INT;
            t.ival = (long)t.fval;
            push(out, t);
            continue;
        }
        if (*p == '&' && (p[1] == 'H' || p[1] == 'h' || p[1] == 'O' || p[1] == 'o')) {
            int base = (p[1] == 'H' || p[1] == 'h') ? 16 : 8;
            unsigned long v = 0;
            p += 2;
            while (isxdigit((unsigned char)*p) && (base == 16 || (*p >= '0' && *p <= '7'))) {
                v = v * base + (isdigit((unsigned char)*p) ? *p - '0' : (toupper((unsigned char)*p) - 'A' + 10));
                p++;
            }
            if (*p == '&' || *p == '%')
                p++;
            t.kind = TK_INT;
            t.ival = (long)(int)(unsigned)v;
            t.fval = (double)t.ival;
            t.text = xprintf("%ld", t.ival);
            push(out, t);
            continue;
        }
        if (isalpha((unsigned char)*p)) {
            Buf b = {0};
            int kw;
            while (isalnum((unsigned char)*p) || *p == '.' || *p == '_')
                buf_putc(&b, toupper((unsigned char)*p++));
            if (*p == '%' || *p == '&' || *p == '!' || *p == '#' || *p == '$')
                t.suffix = *p;
            kw = (t.suffix == 0 || t.suffix == '$') ? find_kw(b.s) : -1;
            /* STRING$ is a function, STRING a keyword; the other keywords take no suffix */
            if (kw >= 0 && t.suffix == '$')
                kw = -1;
            if (kw == KW_REM) {
                inc = metacommand(p, line);
                if (inc)
                    include_file(inc, line, out, depth);
                while (*p && *p != '\n')
                    p++;
                free(b.s);
                continue;
            }
            if (t.suffix)
                p++;
            if (kw >= 0) {
                t.kind = TK_KW;
                t.kw = kw;
                t.text = b.s;
                push(out, t);
                if (kw == KW_DATA) {
                    /* the rest of the statement, raw */
                    Buf d = {0};
                    int inq = 0;
                    while (*p == ' ' || *p == '\t')
                        p++;
                    while (*p && *p != '\n' && *p != '\r' && (inq || *p != ':')) {
                        if (*p == '"')
                            inq = !inq;
                        buf_putc(&d, *p++);
                    }
                    memset(&t, 0, sizeof t);
                    t.kind = TK_DATA;
                    t.line = line;
                    t.text = d.s ? d.s : xstrdup("");
                    push(out, t);
                }
                continue;
            }
            t.kind = TK_ID;
            t.text = b.s;
            push(out, t);
            continue;
        }
        if (*p == ':') {
            t.kind = TK_COLON;
            push(out, t);
            p++;
            continue;
        }
        t.kind = TK_OP;
        if (p[0] == '<' && p[1] == '>') {
            t.op = OP_NE;
            p += 2;
        } else if (p[0] == '<' && p[1] == '=') {
            t.op = OP_LE;
            p += 2;
        } else if (p[0] == '>' && p[1] == '=') {
            t.op = OP_GE;
            p += 2;
        } else if (p[0] == '=' && p[1] == '<') {
            t.op = OP_LE;
            p += 2;
        } else if (p[0] == '=' && p[1] == '>') {
            t.op = OP_GE;
            p += 2;
        } else if (strchr("+-*/\\^=<>(),;.#?", *p)) {
            t.op = *p++;
        } else {
            error_at(line, "unexpected character '%c'", *p);
            p++;
            continue;
        }
        if (t.op == '?') {          /* ? is PRINT */
            t.kind = TK_KW;
            t.kw = KW_PRINT;
            t.op = 0;
        }
        push(out, t);
    }
    memset(&t, 0, sizeof t);
    t.kind = TK_NL;
    t.line = line;
    push(out, t);
}
