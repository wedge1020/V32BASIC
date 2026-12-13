/* lex.c -- BASIC source to tokens.
 *
 * BASIC is line oriented: a newline ends a statement (TK_NL) and ':' separates
 * statements on one line. Keywords and names are case-insensitive and are
 * kept in upper case. A name may end in a type suffix (% & ! # $), which is
 * kept apart from the name. REM and ' comments are dropped; DATA keeps the
 * rest of its statement as raw text (TK_DATA), split into items by parse.c.
 * A comment may hold a metacommand, as in QBasic: '$TITLE: 'text' and
 * '$VERSION: '1.0' set the cartridge title and version, '$SAVEID: 'name' the
 * memory card signature. */
#include <ctype.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "v32basic.h"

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

/* a comment's text, after ' or REM: a metacommand, or nothing to do */
static void metacommand(const char *p, int line)
{
    static const char *names[] = {"$TITLE", "$VERSION", "$SAVEID"};
    char **dest[] = {&meta_title, &meta_version, &meta_saveid};
    int i;
    while (*p == ' ' || *p == '\t')
        p++;
    if (*p != '$')
        return;
    for (i = 0; i < 3; i++) {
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
            return;
        }
        q++;
        while (*q == ' ' || *q == '\t')
            q++;
        quote = *q;
        if (quote != '\'' && quote != '"') {
            error_at(line, "%s: put the value in quotes: %s: 'text'", names[i], names[i]);
            return;
        }
        q++;
        while (*q && *q != quote && *q != '\n' && *q != '\r')
            buf_putc(&b, *q++);
        if (*q != quote) {
            error_at(line, "%s: the value has no closing quote", names[i]);
            free(b.s);
            return;
        }
        if (!b.s || !b.s[0]) {
            error_at(line, "%s: the value is empty", names[i]);
            free(b.s);
            return;
        }
        if (i == 1 && !strchr(b.s, '.'))
            error_at(line, "$VERSION wants major.minor, such as '1.0'");
        if (i == 0 && strlen(b.s) > 63)
            warn_at(line, "$TITLE: only the first 63 characters are kept");
        if (i == 2 && strlen(b.s) > 20)
            warn_at(line, "$SAVEID: only the first 20 characters tell games apart");
        if (strchr(b.s, '"') || strchr(b.s, '\\'))
            error_at(line, "%s: the value cannot hold \" or \\", names[i]);
        free(*dest[i]);
        *dest[i] = b.s;
        return;
    }
    /* other $ comments ($DYNAMIC, $STATIC ...): QBasic metacommands with no meaning here */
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
    const char *p = src;
    int line = 1, bol = 1;
    Token t;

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
            metacommand(p + 1, line);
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
                metacommand(p, line);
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
    t.kind = TK_EOF;
    push(out, t);
}
