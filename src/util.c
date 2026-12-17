/* util.c -- buffers, allocation and diagnostics for V32BASIC. */
#include <stdlib.h>
#include <string.h>
#include "V32BASIC.h"

const char *g_file = "<input>";
const char *g_src_dir;
const char *g_files[MAX_FILES];
int g_nfiles = 1;

const char *line_file(int line)
{
    int f = line / LINE_FILE;
    return f > 0 && f < g_nfiles ? g_files[f] : g_file;
}

int line_no(int line)
{
    return line % LINE_FILE;
}
int g_errors;
int g_warn_error;

void *xcalloc(size_t n, size_t sz)
{
    void *p = calloc(n ? n : 1, sz ? sz : 1);
    if (!p)
        fatal("out of memory");
    return p;
}

void *xrealloc(void *p, size_t sz)
{
    p = realloc(p, sz ? sz : 1);
    if (!p)
        fatal("out of memory");
    return p;
}

char *xstrdup(const char *s)
{
    size_t n = strlen(s) + 1;
    char *d = xcalloc(n, 1);
    memcpy(d, s, n);
    return d;
}

char *xprintf(const char *fmt, ...)
{
    va_list ap;
    int n;
    char *s;
    va_start(ap, fmt);
    n = vsnprintf(NULL, 0, fmt, ap);
    va_end(ap);
    s = xcalloc(n + 1, 1);
    va_start(ap, fmt);
    vsnprintf(s, n + 1, fmt, ap);
    va_end(ap);
    return s;
}

void buf_putc(Buf *b, int c)
{
    if (b->len + 2 > b->cap) {
        b->cap = b->cap ? b->cap * 2 : 256;
        b->s = xrealloc(b->s, b->cap);
    }
    b->s[b->len++] = (char)c;
    b->s[b->len] = 0;
}

void buf_puts(Buf *b, const char *s)
{
    while (*s)
        buf_putc(b, *s++);
}

void buf_printf(Buf *b, const char *fmt, ...)
{
    va_list ap;
    char *s;
    int n;
    va_start(ap, fmt);
    n = vsnprintf(NULL, 0, fmt, ap);
    va_end(ap);
    s = xcalloc(n + 1, 1);
    va_start(ap, fmt);
    vsnprintf(s, n + 1, fmt, ap);
    va_end(ap);
    buf_puts(b, s);
    free(s);
}

void vec_push(Vec *v, void *p)
{
    if (v->n == v->cap) {
        v->cap = v->cap ? v->cap * 2 : 8;
        v->v = xrealloc(v->v, v->cap * sizeof(void *));
    }
    v->v[v->n++] = p;
}

void error_at(int line, const char *fmt, ...)
{
    va_list ap;
    fprintf(stderr, "%s:%d: error: ", line_file(line), line_no(line));
    va_start(ap, fmt);
    vfprintf(stderr, fmt, ap);
    va_end(ap);
    fputc('\n', stderr);
    if (++g_errors >= 50)
        fatal("too many errors");
}

void warn_at(int line, const char *fmt, ...)
{
    va_list ap;
    fprintf(stderr, "%s:%d: %s: ", line_file(line), line_no(line), g_warn_error ? "error" : "warning");
    va_start(ap, fmt);
    vfprintf(stderr, fmt, ap);
    va_end(ap);
    fputc('\n', stderr);
    if (g_warn_error)
        g_errors++;
}

void fatal(const char *fmt, ...)
{
    va_list ap;
    fprintf(stderr, "V32BASIC: ");
    va_start(ap, fmt);
    vfprintf(stderr, fmt, ap);
    va_end(ap);
    fputc('\n', stderr);
    exit(1);
}
