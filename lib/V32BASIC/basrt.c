/* basrt.c -- the V32BASIC run-time library.
 *
 * Included at the end of every program V32BASIC writes (see basrt.h), and
 * compiled with it by v32cc --hosted. Text goes to the v32term 80x24
 * screen through a cursor of its own (so CSRLIN, POS and LOCATE work);
 * keys come from a v32kbd keyboard (bas_kbd_port, or any port but 0), with gamepad 0 as a
 * fallback for INKEY$ and the on-screen keyboard for INPUT. */

/* ---- frames ------------------------------------------------------------------ */

/* every wait for the next frame goes through here: with a '$TONE file the synth advances one
   frame first, so music keeps time whatever the program waits in (VSYNC, SLEEP, INPUT, ...) */
static void kb_probe_keys(void);

static void bas_end_frame(void)
{
#ifdef BAS_USE_SYNTH
    synth_update();
#endif
    end_frame();
    kb_probe_keys();    /* the keyboard reports one event a frame: read it whatever the program waits in */
}

/* ---- errors ------------------------------------------------------------------ */

static void bas_msg_end(const char *msg);

void bas_error(int code)
{
    const char *m;
    switch (code) {
    case BAS_ERR_SYNTAX: m = "Syntax error"; break;
    case BAS_ERR_RETURN: m = "RETURN without GOSUB"; break;
    case BAS_ERR_DATA: m = "Out of DATA"; break;
    case BAS_ERR_ILLEGAL: m = "Illegal function call"; break;
    case BAS_ERR_OVERFLOW: m = "Overflow"; break;
    case BAS_ERR_MEMORY: m = "Out of memory"; break;
    case BAS_ERR_SUBSCRIPT: m = "Subscript out of range"; break;
    case BAS_ERR_DIVZERO: m = "Division by zero"; break;
    case BAS_ERR_TYPE: m = "Type mismatch"; break;
    case BAS_ERR_STRSPACE: m = "Out of string space"; break;
    case BAS_ERR_STACK: m = "Out of stack space"; break;
    case BAS_ERR_FILENAME: m = "Bad file name"; break;
    case BAS_ERR_NOFILE: m = "File not found"; break;
    case BAS_ERR_DISKFULL: m = "Disk full"; break;
    case BAS_ERR_PASTEND: m = "Input past end of file"; break;
    case BAS_ERR_NODEVICE: m = "Device unavailable"; break;
    case BAS_ERR_DENIED: m = "Permission denied"; break;
    default: m = "Run-time error"; break;
    }
    bas_msg_end(m);
}

/* ---- the string scratch area ----------------------------------------------------- */

char bas_tmp[BAS_TMP_WORDS];
int bas_tmp_top = 0;

static char *bas_talloc(int n)
{
    char *p;
    if (n < 0)
        n = 0;
    if (bas_tmp_top + n > BAS_TMP_WORDS)
        bas_error(BAS_ERR_STRSPACE);
    p = &bas_tmp[bas_tmp_top];
    bas_tmp_top += n;
    return p;
}

static bstr bas_mk(char *p, int n)
{
    bstr r;
    r.len = n;
    r.cap = 0;
    r.p = p;
    return r;
}

/* ---- strings ---------------------------------------------------------------- */

void bas_sset(bstr *d, bstr s)
{
    if (s.len > d->cap) {
        int cap = (s.len + 8) & ~7;
        char *np = (char *)malloc(cap);
        if (!np)
            bas_error(BAS_ERR_MEMORY);
        memcpy(np, s.p, s.len);
        if (d->cap > 0)
            free(d->p);
        d->p = np;
        d->cap = cap;
    } else if (s.len > 0 && d->p != s.p)
        memmove(d->p, s.p, s.len);
    d->len = s.len;
}

/* MID$(d$, start, n) = s$: overwrites characters in place; the length of d$ never changes */
void bas_midset(bstr *d, int start, int n, bstr s)
{
    int room;
    if (start < 1 || start > d->len || n < -1)
        bas_error(BAS_ERR_ILLEGAL);
    room = d->len - start + 1;
    if (n < 0 || n > s.len)
        n = s.len;
    if (n > room)
        n = room;
    if (n <= 0)
        return;
    if (d->cap == 0) {      /* a borrowed buffer (a literal): take a copy before writing */
        bstr old = *d;
        d->len = 0;
        bas_sset(d, old);
    }
    memmove(d->p + start - 1, s.p, n);
}

void bas_sfree(bstr *d)
{
    if (d->cap > 0)
        free(d->p);
    d->p = 0;
    d->len = 0;
    d->cap = 0;
}

void bas_sswap(bstr *a, bstr *b)
{
    bstr t = *a;
    *a = *b;
    *b = t;
}

bstr bas_cat(bstr a, bstr b)
{
    char *p = bas_talloc(a.len + b.len);
    memcpy(p, a.p, a.len);
    memcpy(p + a.len, b.p, b.len);
    return bas_mk(p, a.len + b.len);
}

/* a string expression passed to a by-reference parameter: a copy of its
 * descriptor in the scratch area, as QBasic passes a copy */
bstr *bas_sref(bstr s)
{
    bstr *d = (bstr *)bas_talloc(sizeof(bstr));
    *d = s;
    return d;
}

int bas_scmp(bstr a, bstr b)
{
    int i, n = a.len < b.len ? a.len : b.len;
    for (i = 0; i < n; i++) {
        int x = a.p[i] & 255, y = b.p[i] & 255;
        if (x != y)
            return x < y ? -1 : 1;
    }
    return a.len < b.len ? -1 : (a.len > b.len ? 1 : 0);
}

/* a string FUNCTION's value, moved down to the caller's mark in the scratch area */
bstr bas_tret(bstr s, int mark)
{
    if (mark + s.len > BAS_TMP_WORDS)
        bas_error(BAS_ERR_STRSPACE);
    memmove(&bas_tmp[mark], s.p, s.len);
    bas_tmp_top = mark + s.len;
    return bas_mk(&bas_tmp[mark], s.len);
}

bstr bas_tret_free(bstr *s, int mark)
{
    bstr r = bas_tret(*s, mark);
    bas_sfree(s);
    return r;
}

int bas_len(bstr s)
{
    return s.len;
}

int bas_asc(bstr s)
{
    if (s.len == 0)
        bas_error(BAS_ERR_ILLEGAL);
    return s.p[0] & 255;
}

/* ASC(s$, n): the code of the nth character (from 1), as QB64 has it; no string is made */
int bas_ascat(bstr s, int pos)
{
    if (pos < 1 || pos > s.len)
        bas_error(BAS_ERR_ILLEGAL);
    return s.p[pos - 1] & 255;
}

static int bas_isdig(int c)
{
    return c >= '0' && c <= '9';
}

/* VAL: leading spaces and spaces inside the number are skipped, as QBasic does */
float bas_val(bstr s)
{
    char buf[64];
    int i, n = 0, neg = 0;
    for (i = 0; i < s.len && n < 63; i++)
        if (s.p[i] != ' ' && s.p[i] != '\t' && s.p[i] != '\n')
            buf[n++] = s.p[i];
    buf[n] = 0;
    if (n >= 2 && buf[0] == '&') {
        int base = 8, v = 0, c;
        i = 1;
        if (buf[1] == 'H' || buf[1] == 'h')
            base = 16, i = 2;
        else if (buf[1] == 'O' || buf[1] == 'o')
            i = 2;
        for (; buf[i]; i++) {
            c = buf[i];
            if (bas_isdig(c))
                c -= '0';
            else if (c >= 'a' && c <= 'f')
                c -= 'a' - 10;
            else if (c >= 'A' && c <= 'F')
                c -= 'A' - 10;
            else
                break;
            if (c >= base)
                break;
            v = v * base + c;
        }
        return (float)v;
    }
    {
        /* sign, digits, point, digits, exponent */
        float v = 0, scale = 1;
        int seen = 0, e = 0, eneg = 0;
        i = 0;
        if (buf[i] == '-' || buf[i] == '+')
            neg = (buf[i++] == '-');
        while (bas_isdig(buf[i])) {
            v = v * 10 + (buf[i++] - '0');
            seen = 1;
        }
        if (buf[i] == '.') {
            i++;
            while (bas_isdig(buf[i])) {
                scale /= 10;
                v += (buf[i++] - '0') * scale;
                seen = 1;
            }
        }
        if (seen && (buf[i] == 'E' || buf[i] == 'e' || buf[i] == 'D' || buf[i] == 'd')) {
            int j = i + 1;
            if (buf[j] == '-' || buf[j] == '+')
                eneg = (buf[j++] == '-');
            if (bas_isdig(buf[j])) {
                while (bas_isdig(buf[j]))
                    e = e * 10 + (buf[j++] - '0');
                if (e > 60)
                    e = 60;
                while (e-- > 0)
                    v = eneg ? v / 10 : v * 10;
            }
        }
        return neg ? -v : v;
    }
}

int bas_instr(int start, bstr a, bstr b)
{
    int i, j;
    if (start < 1)
        bas_error(BAS_ERR_ILLEGAL);
    if (start > a.len)
        return 0;
    if (b.len == 0)
        return start;
    for (i = start - 1; i + b.len <= a.len; i++) {
        for (j = 0; j < b.len && a.p[i + j] == b.p[j]; j++)
            ;
        if (j == b.len)
            return i + 1;
    }
    return 0;
}

static bstr bas_copy(const char *s, int n)
{
    char *p = bas_talloc(n);
    memcpy(p, s, n);
    return bas_mk(p, n);
}

bstr bas_left(bstr s, int n)
{
    if (n < 0)
        bas_error(BAS_ERR_ILLEGAL);
    if (n > s.len)
        n = s.len;
    return bas_copy(s.p, n);
}

bstr bas_right(bstr s, int n)
{
    if (n < 0)
        bas_error(BAS_ERR_ILLEGAL);
    if (n > s.len)
        n = s.len;
    return bas_copy(s.p + s.len - n, n);
}

bstr bas_mid(bstr s, int start, int n)
{
    if (start < 1)
        bas_error(BAS_ERR_ILLEGAL);
    if (start > s.len)
        return BAS_LIT(0, "");
    if (n < 0 || n > s.len - start + 1)
        n = s.len - start + 1;
    return bas_copy(s.p + start - 1, n);
}

bstr bas_chr(int c)
{
    char *p;
    if (c < 0 || c > 255)
        bas_error(BAS_ERR_ILLEGAL);
    p = bas_talloc(1);
    p[0] = c;
    return bas_mk(p, 1);
}

/* QBasic's number text, without the leading blank: 7 significant digits,
 * no leading zero before the point, E for exponents */
static int bas_numtext(float v, char *out)
{
    char buf[40];
    int i = 0, n = 0;
    if (v == 0) {
        out[0] = '0';
        out[1] = 0;
        return 1;
    }
    snprintf(buf, sizeof buf, "%.7g", v);
    if (buf[0] == '-') {
        out[n++] = '-';
        i = 1;
    }
    if (buf[i] == '0' && buf[i + 1] == '.')
        i++;
    for (; buf[i]; i++)
        out[n++] = (buf[i] == 'e') ? 'E' : buf[i];
    out[n] = 0;
    return n;
}

bstr bas_str(float v)
{
    char buf[48];
    int n;
    buf[0] = ' ';
    n = bas_numtext(v, buf + 1);
    if (buf[1] == '-')
        return bas_copy(buf + 1, n);
    return bas_copy(buf, n + 1);
}

static int bas_inttext(int v, char *out)
{
    char tmp[16];
    int n = 0, i = 0;
    unsigned u = (v < 0) ? 0u - (unsigned)v : (unsigned)v;
    do {
        tmp[n++] = '0' + (int)(u % 10);
        u /= 10;
    } while (u);
    if (v < 0)
        out[i++] = '-';
    while (n)
        out[i++] = tmp[--n];
    out[i] = 0;
    return i;
}

bstr bas_istr(int v)
{
    char buf[20];
    int n;
    buf[0] = ' ';
    n = bas_inttext(v, buf + 1);
    if (v < 0)
        return bas_copy(buf + 1, n);
    return bas_copy(buf, n + 1);
}

bstr bas_ucase(bstr s)
{
    bstr r = bas_copy(s.p, s.len);
    int i;
    for (i = 0; i < r.len; i++)
        if (r.p[i] >= 'a' && r.p[i] <= 'z')
            r.p[i] -= 32;
    return r;
}

bstr bas_lcase(bstr s)
{
    bstr r = bas_copy(s.p, s.len);
    int i;
    for (i = 0; i < r.len; i++)
        if (r.p[i] >= 'A' && r.p[i] <= 'Z')
            r.p[i] += 32;
    return r;
}

bstr bas_ltrim(bstr s)
{
    int i = 0;
    while (i < s.len && s.p[i] == ' ')
        i++;
    return bas_copy(s.p + i, s.len - i);
}

bstr bas_rtrim(bstr s)
{
    int n = s.len;
    while (n > 0 && s.p[n - 1] == ' ')
        n--;
    return bas_copy(s.p, n);
}

bstr bas_string(int n, int c)
{
    char *p;
    int i;
    if (n < 0 || c < 0 || c > 255)
        bas_error(BAS_ERR_ILLEGAL);
    p = bas_talloc(n);
    for (i = 0; i < n; i++)
        p[i] = c;
    return bas_mk(p, n);
}

bstr bas_space(int n)
{
    return bas_string(n, ' ');
}

static bstr bas_radix(int v, int shift)
{
    char tmp[16];
    int n = 0, i;
    unsigned u = (unsigned)v, mask = (1u << shift) - 1;
    char *p;
    do {
        tmp[n++] = "0123456789ABCDEF"[u & mask];
        u >>= shift;
    } while (u);
    p = bas_talloc(n);
    for (i = 0; i < n; i++)
        p[i] = tmp[n - 1 - i];
    return bas_mk(p, n);
}

bstr bas_hex(int v)
{
    return bas_radix(v, 4);
}

bstr bas_oct(int v)
{
    return bas_radix(v, 3);
}

/* ---- numbers ---------------------------------------------------------------- */

/* round half to even, as QBasic does */
int bas_cint(float x)
{
    float f = floorf(x), d = x - f;
    int i = (int)f;
    if (d > 0.5f || (d == 0.5f && (i & 1)))
        i++;
    return i;
}

int bas_idiv(int a, int b)
{
    if (b == 0)
        bas_error(BAS_ERR_DIVZERO);
    return a / b;
}

int bas_mod(int a, int b)
{
    if (b == 0)
        bas_error(BAS_ERR_DIVZERO);
    return a % b;
}

float bas_fdiv(float a, float b)
{
    if (b == 0)
        bas_error(BAS_ERR_DIVZERO);
    return a / b;
}

float bas_pow(float a, float b)
{
    if (b == floorf(b) && b > -64 && b < 64) {
        int n = (int)b, neg = n < 0;
        float r = 1, x = a;
        if (neg)
            n = -n;
        while (n) {
            if (n & 1)
                r *= x;
            x *= x;
            n >>= 1;
        }
        return neg ? 1 / r : r;
    }
    if (a < 0)
        bas_error(BAS_ERR_ILLEGAL);
    return powf(a, b);
}

int bas_iabs(int a)
{
    return a < 0 ? -a : a;
}

int bas_isgn(int a)
{
    return a > 0 ? 1 : (a < 0 ? -1 : 0);
}

int bas_sgn(float a)
{
    return a > 0 ? 1 : (a < 0 ? -1 : 0);
}

float bas_sqr(float a)
{
    if (a < 0)
        bas_error(BAS_ERR_ILLEGAL);
    return sqrtf(a);
}

float bas_log(float a)
{
    if (a <= 0)
        bas_error(BAS_ERR_ILLEGAL);
    return logf(a);
}

/* QBasic's generator: a 24-bit linear congruential sequence */
static int bas_seed = 327680;
static float bas_last_rnd = 0;

float bas_rnd(float n)
{
    if (n < 0) {
        int k = (int)n;
        bas_seed = (k ^ (k >> 8) ^ (k << 4)) & 0xFFFFFF;
    }
    if (n == 0)
        return bas_last_rnd;
    bas_seed = (bas_seed * 0xFD43FD + 0xC39EC3) & 0xFFFFFF;
    bas_last_rnd = (float)bas_seed / 16777216.0f;
    return bas_last_rnd;
}

void bas_randomize(float seed)
{
    int k = (int)seed ^ (int)((seed - floorf(seed)) * 65536.0f);
    bas_seed = ((bas_seed & 0xFF) | ((k & 0xFFFF) << 8)) & 0xFFFFFF;
}

static int bas_t0, bas_f0;

float bas_timer(void)
{
    float t = (float)bas_t0 + (float)(get_frame_counter() - bas_f0) / 60.0f;
    while (t >= 86400.0f)
        t -= 86400.0f;
    return t;
}

int bas_frames(void)
{
    return get_frame_counter();
}

/* ---- arrays ------------------------------------------------------------------- */

/* LBOUND and UBOUND: dimension d counts from 1 */
int bas_lbound(bas_arr *a, int d)
{
    if (!a->data || d < 1 || d > a->ndims)
        bas_error(BAS_ERR_SUBSCRIPT);
    return a->lo[d - 1];
}

int bas_ubound(bas_arr *a, int d)
{
    if (!a->data || d < 1 || d > a->ndims)
        bas_error(BAS_ERR_SUBSCRIPT);
    return a->lo[d - 1] + a->n[d - 1] - 1;
}

/* The translator knows each array's number of dimensions, so only the subscripts and an array that
   is not dimensioned (n[0] is 0 then, after ERASE or before REDIM) are checked here. A subscript
   below the lower bound becomes a huge unsigned number, so one comparison per dimension does both
   ends. */
int bas_ix1(bas_arr *a, int i)
{
    i -= a->lo[0];
    if ((unsigned)i >= (unsigned)a->n[0])
        bas_error(BAS_ERR_SUBSCRIPT);
    return i;
}

int bas_ix2(bas_arr *a, int i, int j)
{
    i -= a->lo[0];
    j -= a->lo[1];
    if ((unsigned)i >= (unsigned)a->n[0] || (unsigned)j >= (unsigned)a->n[1])
        bas_error(BAS_ERR_SUBSCRIPT);
    return i * a->n[1] + j;
}

int bas_ixn(bas_arr *a, int n, ...)
{
    va_list ap;
    int k, ix = 0, i;
    if (!a->data || a->ndims != n)
        bas_error(BAS_ERR_SUBSCRIPT);
    va_start(ap, n);
    for (k = 0; k < n; k++) {
        i = va_arg(ap, int) - a->lo[k];
        if ((unsigned)i >= (unsigned)a->n[k])
            bas_error(BAS_ERR_SUBSCRIPT);
        ix = ix * a->n[k] + i;
    }
    va_end(ap);
    return ix;
}

void bas_erase(bas_arr *a)
{
    int i;
    if (a->data && a->isstr)
        for (i = 0; i < a->total; i++)
            bas_sfree(&((bstr *)a->data)[i]);
    if (a->data)
        free(a->data);
    memset(a, 0, sizeof *a);
}

void bas_dim(bas_arr *a, int isstr, int esz, int nd, ...)
{
    va_list ap;
    int k, total = 1;
    bas_erase(a);
    if (nd > BAS_MAXDIMS)
        bas_error(BAS_ERR_SUBSCRIPT);
    va_start(ap, nd);
    for (k = 0; k < nd; k++) {
        int lo = va_arg(ap, int), hi = va_arg(ap, int);
        if (hi < lo)
            bas_error(BAS_ERR_SUBSCRIPT);
        a->lo[k] = lo;
        a->n[k] = hi - lo + 1;
        total *= a->n[k];
    }
    va_end(ap);
    a->ndims = nd;
    a->esz = esz;
    a->isstr = isstr;
    a->total = total;
    a->data = (char *)calloc(total, esz);
    if (!a->data)
        bas_error(BAS_ERR_MEMORY);
}

/* ---- DATA -------------------------------------------------------------------- */

static int bas_data_pos = 0;

float bas_read_n(void)
{
    if (bas_data_pos >= bas_data_count)
        bas_error(BAS_ERR_DATA);
    if (!bas_data_table[bas_data_pos].isnum)
        bas_error(BAS_ERR_SYNTAX);      /* QBasic's answer to READ n with DATA HELLO or "12" */
    return bas_data_table[bas_data_pos++].num;
}

bstr bas_read_s(void)
{
    const bas_datum *d;
    if (bas_data_pos >= bas_data_count)
        bas_error(BAS_ERR_DATA);
    d = &bas_data_table[bas_data_pos++];
    return BAS_LIT(d->len, d->text);
}

void bas_restore(int index)
{
    bas_data_pos = index;
}

/* ---- the screen ----------------------------------------------------------------- */

static int bas_row, bas_col;          /* 0-based cursor */
static int bas_fg = 7, bas_bg = 0;
static int bas_attr;
static int bas_vtop = 0, bas_vbot = V32TERM_ROWS - 1;   /* VIEW PRINT's rows: the ones that scroll */
static int bas_scr_text = 1;     /* has text been put on the terminal since the last CLS? */

/* the 16 CGA colours, as Vircon32 colours (0xAABBGGRR) */
static const int bas_cga[16] = {
    0xFF000000, 0xFFAA0000, 0xFF00AA00, 0xFFAAAA00, 0xFF0000AA, 0xFFAA00AA, 0xFF0055AA, 0xFFAAAAAA,
    0xFF555555, 0xFFFF5555, 0xFF55FF55, 0xFFFFFF55, 0xFF5555FF, 0xFFFF55FF, 0xFF55FFFF, 0xFFFFFFFF
};

static void bas_scroll(void)
{
    int i;
    int first = bas_vtop * V32TERM_COLS, last = bas_vbot * V32TERM_COLS;    /* the last row's first cell */
    for (i = first; i < last; i++)
        v32term_want[i] = v32term_want[i + V32TERM_COLS];
    for (i = last; i < last + V32TERM_COLS; i++)
        v32term_want[i] = ' ' | bas_attr;
    v32term_dirty_range(first, last + V32TERM_COLS - 1);
}

static void bas_newline(void)
{
    bas_col = 0;
    if (bas_row == bas_vbot)
        bas_scroll();
    else if (bas_row < V32TERM_ROWS - 1)    /* below the text window nothing scrolls */
        bas_row++;
}

static void bas_putc(int c)
{
    c &= 255;
    if (c == '\n' || c == '\r') {
        bas_newline();
        return;
    }
    if (bas_col >= V32TERM_COLS)
        bas_newline();
    if (c == 7)
        return;
    if (c < 32 && c != 17 && c != 18 && c != 19 && c != 20)
        c = ' ';
    if (c > 127)
        c = '?';
    v32term_set(bas_row, bas_col, c | bas_attr);
    bas_scr_text = 1;
    bas_col++;
}

static void bas_puts(const char *s)
{
    while (*s)
        bas_putc(*s++);
}

void bas_ps(bstr s)
{
    int i;
    for (i = 0; i < s.len; i++)
        bas_putc(s.p[i]);
}

/* ---- PRINT USING ------------------------------------------------------------------ */

/* The format of the PRINT USING being printed: it lives until the end of the statement, as
   the scratch area does. */
static bstr bas_ufmt;
static int bas_upos;            /* where the next scan starts */
static int bas_ufields;         /* fields found since the format was set */

typedef struct {
    int kind;                   /* 'n' number, '!' first character, '\\' n characters, '&' all */
    int width;
    int ipos, dec, dot;         /* number: digit positions left of the point, right of it, a point */
    int plus_lead, trail;       /* leading '+'; trailing '+' or '-' (or 0) */
    int star, dollar, comma, expo;  /* "**", "$$", ',', exponent digits (0, 2 or 3) */
} bas_ufield;

static int bas_uat(int i)
{
    return i < bas_ufmt.len ? (unsigned char)bas_ufmt.p[i] : 0;
}

/* m >= 0 with dec decimals, rounded half away from zero as QBasic does (printf rounds a
   tie such as 4.25 to even) */
static void bas_ufixed(char *out, int size, float m, int dec)
{
    char buf[64];
    int i, dp, last, n;
    snprintf(buf, sizeof buf, "%.*f", dec + 3, (double)m);
    dp = (int)(strchr(buf, '.') - buf);
    last = dec ? dp + dec : dp - 1;     /* the last digit kept */
    n = last + 1;
    if (buf[dp + dec + 1] >= '5') {
        for (i = last; i >= 0; i--) {
            if (buf[i] == '.')
                continue;
            if (buf[i] < '9') {
                buf[i]++;
                break;
            }
            buf[i] = '0';
        }
        if (i < 0) {    /* 9.99 -> 10.00 */
            memmove(buf + 1, buf, n);
            buf[0] = '1';
            n++;
        }
    }
    buf[n] = 0;
    snprintf(out, size, "%s", buf);
}

/* the length of a numeric field that starts at i, or 0 */
static int bas_unum_at(int i)
{
    int c = bas_uat(i), d = bas_uat(i + 1);
    if (c == '+')
        return (d == '#' || (d == '.' && bas_uat(i + 2) == '#') || (d == '*' && bas_uat(i + 2) == '*') ||
                (d == '$' && bas_uat(i + 2) == '$')) ? 1 : 0;
    return c == '#' || (c == '.' && d == '#') || (c == '*' && d == '*') || (c == '$' && d == '$');
}

/* the field at i, or 0 when i starts literal text */
static int bas_ufield_at(int i, bas_ufield *f)
{
    int c = bas_uat(i), j = i;
    memset(f, 0, sizeof *f);
    if (c == '!' || c == '&') {
        f->kind = c;
        f->width = 1;
        return 1;
    }
    if (c == '\\') {
        j = i + 1;
        while (bas_uat(j) == ' ')
            j++;
        if (bas_uat(j) != '\\')
            return 0;
        f->kind = '\\';
        f->width = j - i + 1;
        return 1;
    }
    if (!bas_unum_at(i))
        return 0;
    f->kind = 'n';
    if (bas_uat(j) == '+') {
        f->plus_lead = 1;
        j++;
    }
    if (bas_uat(j) == '*' && bas_uat(j + 1) == '*' && bas_uat(j + 2) == '$') {
        f->star = f->dollar = 1;
        f->ipos += 2;
        j += 3;
    } else if (bas_uat(j) == '*' && bas_uat(j + 1) == '*') {
        f->star = 1;
        f->ipos += 2;
        j += 2;
    } else if (bas_uat(j) == '$' && bas_uat(j + 1) == '$') {
        f->dollar = 1;
        f->ipos += 1;
        j += 2;
    }
    while (bas_uat(j) == '#' || (bas_uat(j) == ',' && f->ipos > 0)) {
        if (bas_uat(j) == ',')
            f->comma = 1;
        f->ipos++;
        j++;
    }
    if (bas_uat(j) == '.') {
        f->dot = 1;
        j++;
        while (bas_uat(j) == '#') {
            f->dec++;
            j++;
        }
    }
    if (bas_uat(j) == '^' && bas_uat(j + 1) == '^' && bas_uat(j + 2) == '^' && bas_uat(j + 3) == '^') {
        f->expo = 2;
        j += 4;
        if (bas_uat(j) == '^') {
            f->expo = 3;
            j++;
        }
    }
    if (!f->plus_lead && (bas_uat(j) == '+' || bas_uat(j) == '-')) {
        f->trail = bas_uat(j);
        j++;
    }
    f->width = j - i;
    return 1;
}

/* prints literal text up to the next field; returns 1 with the field (and moves past it), or 0
   at the end of the format */
static int bas_unext(bas_ufield *f)
{
    while (bas_upos < bas_ufmt.len) {
        int c = bas_uat(bas_upos);
        if (bas_ufield_at(bas_upos, f)) {
            bas_upos += f->width;
            bas_ufields++;
            return 1;
        }
        if (c == '_' && bas_upos + 1 < bas_ufmt.len)
            bas_upos++;
        bas_putc(bas_uat(bas_upos));
        bas_upos++;
    }
    return 0;
}

/* the field for the next value: the format starts again from the top when it runs out */
static void bas_ufield_next(bas_ufield *f)
{
    if (bas_unext(f))
        return;
    if (bas_ufields == 0)
        bas_error(BAS_ERR_ILLEGAL);         /* a format with no field */
    bas_upos = 0;
    bas_unext(f);
}

void bas_using_begin(bstr fmt)
{
    if (fmt.len == 0)
        bas_error(BAS_ERR_ILLEGAL);
    bas_ufmt = fmt;
    bas_upos = 0;
    bas_ufields = 0;
}

void bas_using_str(bstr s)
{
    bas_ufield f;
    int i, n;
    bas_ufield_next(&f);
    if (f.kind == 'n')
        bas_error(BAS_ERR_TYPE);
    n = f.kind == '&' ? s.len : f.kind == '!' ? 1 : f.width;
    for (i = 0; i < n; i++)
        bas_putc(i < s.len ? s.p[i] : ' ');
}

void bas_using_num(float v, int isint, int iv)
{
    bas_ufield f;
    char digits[48], body[80];
    int neg, n = 0, i, k, len, e = 0;
    bas_ufield_next(&f);
    if (f.kind != 'n')
        bas_error(BAS_ERR_TYPE);
    neg = isint ? iv < 0 : v < 0;
    if (f.expo) {
        /* mantissa with `lead` digits before the point; QBasic keeps one place for the sign */
        float m = isint ? (float)iv : v;
        int lead = f.ipos - (f.plus_lead || f.trail ? 0 : 1);
        float scale;
        if (m < 0)
            m = -m;
        if (lead < 0)
            lead = 0;
        if (m != 0) {
            e = (int)floorf(log10f(m)) - (lead - 1);
            scale = powf(10.0f, (float)-e);
            m *= scale;
            /* rounding may carry into one more digit */
            if (floorf(m * powf(10.0f, (float)f.dec) + 0.5f) >= powf(10.0f, (float)(lead + f.dec))) {
                e++;
                m /= 10.0f;
            }
        }
        bas_ufixed(digits, sizeof digits, m, f.dec);
        if (lead == 0 && digits[0] == '0')
            memmove(digits, digits + 1, strlen(digits));
    } else if (isint && f.dec == 0) {
        unsigned int u = neg ? 0u - (unsigned int)iv : (unsigned int)iv;
        snprintf(digits, sizeof digits, "%u", u);
    } else {
        float m = isint ? (float)iv : v;
        bas_ufixed(digits, sizeof digits, m < 0 ? -m : m, f.dec);
        if (f.dot && f.dec == 0)
            strcat(digits, ".");
        if (f.ipos == 0 && digits[0] == '0' && digits[1] == '.')
            memmove(digits, digits + 1, strlen(digits));
    }
    if (neg) {      /* -0.00 prints as 0.00 */
        for (i = 0; digits[i] && (digits[i] == '0' || digits[i] == '.'); i++)
            ;
        if (!digits[i])
            neg = 0;
    }
    /* the sign, the dollar, the integer digits with commas, the rest */
    if (f.plus_lead)
        body[n++] = neg ? '-' : '+';
    else if (neg && !f.trail)
        body[n++] = '-';
    if (f.dollar)
        body[n++] = '$';
    for (k = 0; digits[k] && digits[k] != '.'; k++)
        ;
    for (i = 0; i < k; i++) {
        body[n++] = digits[i];
        if (f.comma && !f.expo && (k - 1 - i) > 0 && (k - 1 - i) % 3 == 0)
            body[n++] = ',';
    }
    for (i = k; digits[i]; i++)
        body[n++] = digits[i];
    if (f.expo)
        n += snprintf(body + n, sizeof body - n, "E%c%0*d", e < 0 ? '-' : '+', f.expo, e < 0 ? -e : e);
    if (f.trail == '+')
        body[n++] = neg ? '-' : '+';
    else if (f.trail == '-')
        body[n++] = neg ? '-' : ' ';
    body[n] = 0;
    len = n;
    if (len > f.width)
        bas_putc('%');      /* it does not fit: QBasic prints all of it after a % */
    else
        for (i = len; i < f.width; i++)
            bas_putc(f.star ? '*' : ' ');
    for (i = 0; i < len; i++)
        bas_putc(body[i]);
}

/* after the last value: the literal text up to the next field */
void bas_using_end(void)
{
    bas_ufield f;
    while (bas_upos < bas_ufmt.len && !bas_ufield_at(bas_upos, &f)) {
        if (bas_uat(bas_upos) == '_' && bas_upos + 1 < bas_ufmt.len)
            bas_upos++;
        bas_putc(bas_uat(bas_upos));
        bas_upos++;
    }
}

void bas_pi(int v)
{
    char buf[20];
    bas_inttext(v, buf);
    if (v >= 0)
        bas_putc(' ');
    bas_puts(buf);
    bas_putc(' ');
}

void bas_pf(float v)
{
    char buf[40];
    bas_numtext(v, buf);
    if (buf[0] != '-')
        bas_putc(' ');
    bas_puts(buf);
    bas_putc(' ');
}

void bas_pcomma(void)
{
    int next = (bas_col / 14 + 1) * 14;
    if (next >= V32TERM_COLS - 1) {
        bas_newline();
        return;
    }
    while (bas_col < next)
        bas_putc(' ');
}

void bas_ptab(int n)
{
    n = ((n - 1) % V32TERM_COLS + V32TERM_COLS) % V32TERM_COLS;
    if (bas_col > n)
        bas_newline();
    while (bas_col < n)
        bas_putc(' ');
}

void bas_pspc(int n)
{
    if (n < 0)
        n = 0;
    n %= V32TERM_COLS;
    while (n-- > 0)
        bas_putc(' ');
}

void bas_pend(void)
{
    v32term_flush();
}

void bas_pnl(void)
{
    bas_newline();
    v32term_flush();
}

int bas_csrlin(void)
{
    return bas_row + 1;
}

int bas_pos(void)
{
    return bas_col >= V32TERM_COLS ? V32TERM_COLS : bas_col + 1;
}

void bas_locate(int hr, int r, int hc, int c)
{
    if (hr) {
        if (r < 1 || r > 25)
            bas_error(BAS_ERR_ILLEGAL);
        bas_row = (r > V32TERM_ROWS ? V32TERM_ROWS : r) - 1;
    }
    if (hc) {
        if (c < 1 || c > V32TERM_COLS)
            bas_error(BAS_ERR_ILLEGAL);
        bas_col = c - 1;
    }
}

static int bas_gfg = 15;

void bas_color(int hf, int f, int hb, int b)
{
    if (hf) {
        if (f < 0 || f > 31)
            bas_error(BAS_ERR_ILLEGAL);
        bas_fg = f & 15;
        bas_gfg = f;
        bas_attr = V32TERM_INK(bas_fg);
    }
    if (hb) {
        /* 0..15, or a colour from RGB / RGBA (16..255 are not text colours) */
        if (b > 15 && b < 256)
            bas_error(BAS_ERR_ILLEGAL);
        if (b != bas_bg) {
            /* one background for the whole screen: v32term draws every
             * cell on the same paper */
            bas_bg = b;
            v32term_paper = bas_gcolor(b);
            v32term_redraw();
        }
    }
}

/* VIEW PRINT top TO bottom: the rows that PRINT scrolls; with nothing (!has): the whole screen again. The cursor goes to
   the window's first row, as in QBasic; LOCATE may still go to any row of the screen. */
void bas_viewprint(int has, int top, int bottom)
{
    if (!has) {
        top = 1;
        bottom = V32TERM_ROWS;
    } else if (bottom == 25)
        bottom = V32TERM_ROWS;      /* QBasic's last row, as LOCATE has it */
    if (top < 1 || bottom < top || bottom > V32TERM_ROWS)
        bas_error(BAS_ERR_ILLEGAL);
    bas_vtop = top - 1;
    bas_vbot = bottom - 1;
    bas_row = bas_vtop;
    bas_col = 0;
}

static void g_rect_px(int x, int y, int w, int h, int col);

/* CLS 2, and CLS with no number while VIEW PRINT has a window: its rows only. CLS 0, CLS 1 (there is no
   graphics window) and CLS with no window: the whole screen. */
void bas_cls(int what)
{
    int i;
    if (what != BAS_CLS_BARE && (what < 0 || what > 2))
        bas_error(BAS_ERR_ILLEGAL);
    if ((what == 2 || what == BAS_CLS_BARE) && (bas_vtop > 0 || bas_vbot < V32TERM_ROWS - 1)) {
        for (i = bas_vtop * V32TERM_COLS; i < (bas_vbot + 1) * V32TERM_COLS; i++)
            v32term_want[i] = ' ';
        v32term_dirty_range(bas_vtop * V32TERM_COLS, (bas_vbot + 1) * V32TERM_COLS - 1);
        g_rect_px(0, bas_vtop * V32TERM_CELL_H, 640, (bas_vbot - bas_vtop + 1) * V32TERM_CELL_H, v32term_paper);
        bas_row = bas_vtop;
        bas_col = 0;
        return;
    }
    /* the cleared screen already shows every cell blank on the paper: mark the
     * cells drawn, so a game that clears each frame redraws only its own text;
     * a frame loop that prints nothing skips the 1920 cells */
    if (bas_scr_text) {
        for (i = 0; i < V32TERM_CELLS; i++)
            v32term_want[i] = v32term_shown[i] = ' ';
        bas_scr_text = 0;
    }
    v32term_dirty = 0;
    clear_screen(v32term_paper);
    bas_row = bas_vtop;
    bas_col = 0;
}

/* ---- keyboard ----------------------------------------------------------------- */

/* A v32kbd keyboard on a gamepad port, read as v32cxx's v32::Keyboard does:
 * the 11 gamepad controls are bits; Left|Right are a strobe that alternates
 * per event, Up = pressed, Down = released, and the key code is bits 4-10. */
static int bas_kbd_port = -1;           /* 1 to 3; 0: no keyboard; -1: the port it is found on */
static int kb_port;                     /* the keyboard's port; 0: not found yet */
static int kb_seen[4], kb_was[4];       /* a device was there last frame, and its controls */
static int kb_conn, kb_side, kb_page, kb_page_frame, kb_caps, kb_frame = -1, kb_pad_frame = -1;
static char kb_held[128];
#define BAS_KQ 64
static int kb_q[BAS_KQ];
static int kb_qhead, kb_qn;
/* gamepad 0 as a fallback for INKEY$ */
static int gp_prev[11];
static int rep_key, rep_frame;          /* typematic repeat of a held arrow */

/* keys in the queue: a character, or 256 + an extended code (CHR$(0) + CHR$(code)) */
static void kb_push(int k)
{
    if (kb_qn < BAS_KQ) {
        kb_q[(kb_qhead + kb_qn) % BAS_KQ] = k;
        kb_qn++;
    }
}

static int kb_pop(void)
{
    int k;
    if (kb_qn == 0)
        return 0;
    k = kb_q[kb_qhead];
    kb_qhead = (kb_qhead + 1) % BAS_KQ;
    kb_qn--;
    return k;
}

static int kb_symbol(int key)
{
    int shift = kb_held[6] || kb_held[7];
    if (key >= 'a' && key <= 'z')
        return (shift != kb_caps) ? key - 32 : key;
    if (!shift)
        return key;
    switch (key) {
    case '1': return '!';
    case '2': return '@';
    case '3': return '#';
    case '4': return '$';
    case '5': return '%';
    case '6': return '^';
    case '7': return '&';
    case '8': return '*';
    case '9': return '(';
    case '0': return ')';
    case '-': return '_';
    case '=': return '+';
    case '[': return '{';
    case ']': return '}';
    case '\\': return '|';
    case ';': return ':';
    case '\'': return '"';
    case ',': return '<';
    case '.': return '>';
    case '/': return '?';
    case '`': return '~';
    }
    return key;
}

/* a device key code as what INKEY$ returns; 0 = nothing (shift, ctrl...) */
static int kb_translate(int key)
{
    switch (key) {
    case 1: return 256 + 'H';
    case 2: return 256 + 'P';
    case 3: return 256 + 'K';
    case 4: return 256 + 'M';
    case 8: return 8;
    case 9: return 9;
    case 13: return 13;
    case 27: return 27;
    case 127: return 256 + 'S';
    }
    if (key >= 14 && key <= 23)
        return 256 + 59 + (key - 14);   /* F1..F10 */
    if (key == 24 || key == 25)
        return 256 + 133 + (key - 24);  /* F11, F12 */
    if (key >= 32 && key < 127)
        return kb_symbol(key);
    return 0;
}

static int bas_read_pad(int port, int *bits)
{
    int conn;
    select_gamepad(port);
    conn = gamepad_is_connected();
    if (conn) {
        bits[0] = gamepad_left() > 0;
        bits[1] = gamepad_right() > 0;
        bits[2] = gamepad_up() > 0;
        bits[3] = gamepad_down() > 0;
        bits[4] = gamepad_button_start() > 0;
        bits[5] = gamepad_button_a() > 0;
        bits[6] = gamepad_button_b() > 0;
        bits[7] = gamepad_button_x() > 0;
        bits[8] = gamepad_button_y() > 0;
        bits[9] = gamepad_button_l() > 0;
        bits[10] = gamepad_button_r() > 0;
    }
    select_gamepad(0);
    return conn;
}

/* the keyboard's controls as they are now (raw): a new event goes into the queue */
static void kb_decode(int raw, int frame)
{
    int side = raw & 3, key;
    if (side != 0 && side != kb_side) {
        kb_side = side;
        key = (raw >> 4) & 127;
        if (kb_page) {
            if (frame - kb_page_frame <= 30) {
                int ch = kb_page == 30 ? key + 128 : key;
                if (ch > 0)
                    kb_push(ch > 127 ? '?' : ch);
                key = -1;
            }
            kb_page = 0;
        }
        if (key == 30 || key == 31) {
            kb_page = key;
            kb_page_frame = frame;
        } else if (key > 0) {
            int pressed = (raw & 4) != 0;
            kb_held[key] = pressed;
            if (pressed) {
                int k;
                if (key == 5)
                    kb_caps = !kb_caps;
                k = kb_translate(key);
                if (k)
                    kb_push(k);
                if (key >= 1 && key <= 4) {
                    rep_key = key;
                    rep_frame = frame;
                }
            }
        }
    }
    if (rep_key && kb_held[rep_key] && frame - rep_frame > 20 && ((frame - rep_frame) & 3) == 0 && kb_qn == 0)
        kb_push(kb_translate(rep_key));
}

/* this frame's event of the keyboard, into the queue. With --kbd-port=auto (bas_kbd_port < 0) the keyboard is the
   device on gamepad ports 1 to 3 that sends a key event: one side of the strobe, pressed or released but not both,
   and a key code. A gamepad there is taken for one only by a diagonal pressed together with a button. */
static void kb_probe_keys(void)
{
    int bits[11], raw, i, side, port, conn, frame = get_frame_counter();
    int first = bas_kbd_port < 0 ? 1 : bas_kbd_port, last = bas_kbd_port < 0 ? 3 : bas_kbd_port;
    if (frame == kb_frame)
        return;
    kb_frame = frame;
    if (bas_kbd_port == 0)
        return;
    kb_conn = 0;
    for (port = first; port <= last; port++) {
        conn = bas_read_pad(port, bits);
        if (!conn) {
            kb_seen[port] = 0;
            kb_was[port] = 0;
            if (port == kb_port && bas_kbd_port < 0)
                kb_port = 0;                /* unplugged: it may come back on another port */
            continue;
        }
        kb_conn = 1;
        raw = 0;
        for (i = 0; i < 11; i++)
            raw |= bits[i] << i;
        side = raw & 3;
        if (port != kb_port &&
            (bas_kbd_port > 0 || ((side == 1 || side == 2) && side != (kb_was[port] & 3) &&
                                  ((raw & 12) == 4 || (raw & 12) == 8) && (raw >> 4) != 0))) {
            kb_port = port;
            kb_side = kb_page = 0;
        } else if (port == kb_port && !kb_seen[port])
            kb_side = kb_page = 0;          /* plugged in again */
        kb_seen[port] = 1;
        kb_was[port] = raw;
        if (port == kb_port)
            kb_decode(raw, frame);
    }
}

static void kb_probe(void)
{
    int i, frame = get_frame_counter();
    kb_probe_keys();
    if (frame == kb_pad_frame)
        return;
    kb_pad_frame = frame;
    /* gamepad 0: the d-pad as arrow keys, A and START as Enter, B as Escape, X as Space */
    if (BAS_PAD_KEYS && bas_kbd_port != 0) {
        static const int map[11] = {256 + 'K', 256 + 'M', 256 + 'H', 256 + 'P', 13, 13, 27, ' ', 0, 0, 0};
        int now[11];
        for (i = 0; i < 11; i++)
            now[i] = 0;
        if (bas_read_pad(0, now)) {
            for (i = 0; i < 11; i++) {
                if (now[i] && !gp_prev[i] && map[i]) {
                    kb_push(map[i]);
                    if (i < 4) {
                        rep_key = 100 + i;
                        rep_frame = frame;
                    }
                }
                gp_prev[i] = now[i];
            }
            if (rep_key >= 100 && now[rep_key - 100] && frame - rep_frame > 20 && ((frame - rep_frame) & 3) == 0 &&
                kb_qn == 0)
                kb_push(map[rep_key - 100]);
        }
    }
}

bstr bas_inkey(void)
{
    int k;
    kb_probe();
    if (kb_qn == 0) {
        /* nothing waiting: show the screen and give the frame back */
        v32term_flush();
        bas_end_frame();
        kb_probe();
    }
    k = kb_pop();
    if (k == 0)
        return BAS_LIT(0, "");
    if (k >= 256) {
        char *p = bas_talloc(2);
        p[0] = 0;
        p[1] = k - 256;
        return bas_mk(p, 2);
    }
    return bas_chr(k);
}

int bas_keydown(int key)
{
    kb_probe();
    if (key >= 'A' && key <= 'Z')
        key += 32;
    if (key <= 0 || key >= 128)
        return 0;
    return kb_held[key] ? -1 : 0;
}

int bas_pad(int button, int port)
{
    int bits[11], i, b;
    static const int order[11] = {0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 4};   /* V32PAD numbering -> read order */
    if (button < 0 || button > 10 || port < 0 || port > 3)
        bas_error(BAS_ERR_ILLEGAL);
    for (i = 0; i < 11; i++)
        bits[i] = 0;
    if (!bas_read_pad(port, bits))
        return 0;
    b = order[button];
    return bits[b] ? -1 : 0;
}

/* the console's count for a control: frames held (> 0), or frames since it was let go (<= 0) */
static int bas_pad_count(int button, int port)
{
    int v = 0;
    if (button < 0 || button > 10 || port < 0 || port > 3)
        bas_error(BAS_ERR_ILLEGAL);
    select_gamepad(port);
    if (gamepad_is_connected()) {
        switch (button) {
        case 0: v = gamepad_left(); break;
        case 1: v = gamepad_right(); break;
        case 2: v = gamepad_up(); break;
        case 3: v = gamepad_down(); break;
        case 4: v = gamepad_button_a(); break;
        case 5: v = gamepad_button_b(); break;
        case 6: v = gamepad_button_x(); break;
        case 7: v = gamepad_button_y(); break;
        case 8: v = gamepad_button_l(); break;
        case 9: v = gamepad_button_r(); break;
        case 10: v = gamepad_button_start(); break;
        }
    }
    select_gamepad(0);
    return v;
}

/* -1 on the frame a button goes down: the count is 1 on the first one */
int bas_padpressed(int button, int port)
{
    return bas_pad_count(button, port) == 1 ? -1 : 0;
}

/* how many frames a button has been held: 1 on the first, 0 while it is up */
int bas_padheld(int button, int port)
{
    int v = bas_pad_count(button, port);
    return v > 0 ? v : 0;
}

/* is any button of gamepad 0 pressed? */
static int bas_any_button(void)
{
    int bits[11], i;
    if (bas_read_pad(0, bits))
        for (i = 0; i < 11; i++)
            if (bits[i])
                return 1;
    return 0;
}

/* one key for a line of input: the keyboard when it is plugged in, else the on-screen keyboard */
static int bas_getkey_line(void)
{
    int k;
    bas_scr_text = 1;
    kb_probe();
    if (bas_kbd_port != 0 && kb_conn) {
        for (;;) {
            if (!kb_port && bas_any_button()) {
                /* what is plugged in may be a second gamepad: the on-screen keyboard, once the button is up */
                while (bas_any_button())
                    bas_end_frame();
                kb_probe();
                kb_qn = 0;
                break;
            }
            k = kb_pop();
            if (k)
                return k >= 256 ? 0 : k;
            v32term_flush();
            bas_end_frame();
            kb_probe();
        }
    }
    k = v32osk_getkey();
    if (k == '\n')
        k = 13;
    return k;
}

/* ---- INPUT -------------------------------------------------------------------- */

static char bas_line_buf[256];
static int bas_line_len;
static int bas_fld_start[64], bas_fld_len[64], bas_nfld;

static void bas_readline(void)
{
    int n = 0, k;
    for (;;) {
        /* a cursor */
        if (bas_col < V32TERM_COLS)
            v32term_set(bas_row, bas_col, '_' | bas_attr);
        v32term_flush();
        k = bas_getkey_line();
        if (bas_col < V32TERM_COLS)
            v32term_set(bas_row, bas_col, ' ' | bas_attr);
        if (k == 13 || k == 27 && n == 0)
            break;
        if (k == 8 || k == 127) {
            if (n > 0) {
                n--;
                if (bas_col == 0 && bas_row > 0) {
                    bas_row--;
                    bas_col = V32TERM_COLS;
                }
                bas_col--;
                v32term_set(bas_row, bas_col, ' ' | bas_attr);
            }
            continue;
        }
        if (k == 27) {
            while (n > 0) {
                n--;
                bas_col--;
                v32term_set(bas_row, bas_col, ' ' | bas_attr);
            }
            continue;
        }
        if (k < 32 || k > 126 || n >= 255)
            continue;
        bas_line_buf[n++] = k;
        bas_putc(k);
    }
    bas_line_len = n;
    bas_newline();
    v32term_flush();
}

/* splits the line at commas outside quotes; checks each field against types ('s' 'n') */
static int bas_split(const char *types)
{
    int i = 0, want = (int)strlen(types);
    bas_nfld = 0;
    for (;;) {
        int start, len, quoted = 0;
        while (i < bas_line_len && bas_line_buf[i] == ' ')
            i++;
        if (i < bas_line_len && bas_line_buf[i] == '"' && types[bas_nfld < want ? bas_nfld : 0] == 's') {
            quoted = 1;
            start = ++i;
            while (i < bas_line_len && bas_line_buf[i] != '"')
                i++;
            len = i - start;
            if (i < bas_line_len)
                i++;
            while (i < bas_line_len && bas_line_buf[i] == ' ')
                i++;
            if (i < bas_line_len && bas_line_buf[i] != ',')
                return 0;
        } else {
            start = i;
            while (i < bas_line_len && bas_line_buf[i] != ',')
                i++;
            len = i - start;
            while (len > 0 && bas_line_buf[start + len - 1] == ' ')
                len--;
        }
        if (bas_nfld >= 64 || bas_nfld >= want)
            return 0;
        bas_fld_start[bas_nfld] = start;
        bas_fld_len[bas_nfld] = len;
        if (types[bas_nfld] == 'n' && !quoted) {
            /* a number, all of it */
            int j = start, end = start + len, digits = 0;
            if (j < end && (bas_line_buf[j] == '-' || bas_line_buf[j] == '+'))
                j++;
            if (j + 1 < end && bas_line_buf[j] == '&') {
                j = end;
                digits = 1;
            }
            while (j < end && bas_isdig(bas_line_buf[j]))
                j++, digits = 1;
            if (j < end && bas_line_buf[j] == '.')
                for (j++; j < end && bas_isdig(bas_line_buf[j]); j++)
                    digits = 1;
            if (digits && j < end && (bas_line_buf[j] == 'E' || bas_line_buf[j] == 'e' || bas_line_buf[j] == 'D' ||
                                      bas_line_buf[j] == 'd')) {
                j++;
                if (j < end && (bas_line_buf[j] == '-' || bas_line_buf[j] == '+'))
                    j++;
                while (j < end && bas_isdig(bas_line_buf[j]))
                    j++;
            }
            if (j != end || (len > 0 && !digits))
                return 0;
        } else if (types[bas_nfld] == 'n')
            return 0;
        bas_nfld++;
        if (i >= bas_line_len)
            break;
        i++;    /* the comma */
    }
    return bas_nfld == want;
}

void bas_input(bstr prompt, int has, int noq, const char *types)
{
    for (;;) {
        if (has)
            bas_ps(prompt);
        if (!has || !noq)
            bas_puts("? ");
        bas_readline();
        if (bas_split(types))
            return;
        bas_puts("Redo from start");
        bas_newline();
    }
}

void bas_lineinput(bstr prompt, int has)
{
    if (has)
        bas_ps(prompt);
    bas_readline();
    bas_nfld = 1;
    bas_fld_start[0] = 0;
    bas_fld_len[0] = bas_line_len;
}

bstr bas_in_s(int i)
{
    return bas_mk(bas_line_buf + bas_fld_start[i], bas_fld_len[i]);
}

float bas_in_n(int i)
{
    return bas_val(bas_in_s(i));
}

/* ---- waiting --------------------------------------------------------------------- */

static int bas_any_key(void)
{
    kb_probe();
    return kb_pop() != 0;
}

void bas_sleep(float s)
{
    int frames = s > 0 ? (int)(s * 60.0f) : -1;
    v32term_flush();
    kb_probe();
    kb_qn = 0;
    for (;;) {
        bas_end_frame();
        if (bas_any_key())
            return;
        if (frames > 0 && --frames == 0)
            return;
    }
}

void bas_vsync(void)
{
    v32term_flush();
    bas_end_frame();
}

void bas_beep(void)
{
    select_sound(-1);           /* PLAYSOUND -1, , , , 1 may have left the BIOS sound looping */
    set_sound_loop(0);
    play_sound(-1);
}

/* ---- sound ------------------------------------------------------------------- */

static int bas_nsounds(void)
{
    asm { "in R0, CAR_NumberOfSounds" }
}

static void bas_check_channel(int ch)
{
    if (ch < 0 || ch >= sound_channels)
        bas_error(BAS_ERR_ILLEGAL);
}

/* channels PLAYSOUND picks from, and STOPSOUND (PAUSESOUND, RESUMESOUND) with no channel acts on:
   all 16, or 0..3 when the V32SYNTH player has 4..15 */
#ifdef BAS_USE_SYNTH
#define BAS_FREE_CHANNELS 4
#else
#define BAS_FREE_CHANNELS sound_channels
#endif

/* PLAYSOUND snd [, [channel] [, [volume] [, [speed] [, loop]]]]: sound -1 is the BIOS sound; with no
   channel (or -1) the first stopped one plays it, and with none stopped nothing plays */
void bas_playsound(int snd, int hch, int ch, int hv, float vol, int hs, float speed, int hl, int loop)
{
    if (snd < -1 || snd >= bas_nsounds())
        bas_error(BAS_ERR_ILLEGAL);
    if (!hch || ch == -1) {
        for (ch = 0; ch < BAS_FREE_CHANNELS; ch++)
            if (get_channel_state(ch) == channel_stopped)
                break;
        if (ch == BAS_FREE_CHANNELS)
            return;
    } else
        bas_check_channel(ch);
    stop_channel(ch);
    select_sound(snd);
    set_sound_loop(hl && loop != 0);    /* a channel takes its loop setting from the sound when it starts */
    assign_channel_sound(ch, snd);
    select_channel(ch);
    set_channel_volume(hv ? vol : 1);
    set_channel_speed(hs ? speed : 1);
    play_channel(ch);
}

/* STOPSOUND (0), PAUSESOUND (1), RESUMESOUND (2) [channel]: one channel, or all of them */
void bas_soundcmd(int what, int has, int ch)
{
    if (!has) {
#ifdef BAS_USE_SYNTH
        /* the synth's channels (4..15) are left to SYNTHSTOP */
        for (ch = 0; ch < BAS_FREE_CHANNELS; ch++)
            bas_soundcmd(what, 1, ch);
#else
        if (what == 0)
            stop_all_channels();
        else if (what == 1)
            pause_all_channels();
        else
            resume_all_channels();
#endif
        return;
    }
    bas_check_channel(ch);
    if (what == 0)
        stop_channel(ch);
    else if (what == 1) {
        if (get_channel_state(ch) == channel_playing)
            pause_channel(ch);
    } else if (get_channel_state(ch) == channel_paused)
        play_channel(ch);
}

void bas_soundvolume(float v, int has, int ch)
{
    if (!has) {
        set_global_volume(v);
        return;
    }
    bas_check_channel(ch);
    select_channel(ch);
    set_channel_volume(v);
}

void bas_soundspeed(float sp, int ch)
{
    bas_check_channel(ch);
    select_channel(ch);
    set_channel_speed(sp);
}

/* SOUNDSTATE(channel): 0 stopped, 1 paused, 2 playing */
int bas_soundstate(int ch)
{
    bas_check_channel(ch);
    return get_channel_state(ch) - channel_stopped;
}

#ifdef BAS_USE_SYNTH
/* a TONE() handle (1..BAS_NTONES) of the kind wanted ('s' a song or sound effect, 'i' an
   instrument), as the player's address */
static const int *bas_tone(int h, int kind)
{
    if (h < 1 || h > BAS_NTONES || bas_tone_kind[h - 1] != kind)
        bas_error(BAS_ERR_ILLEGAL);
    return bas_tone_table[h - 1];
}

/* SYNTHPLAY (0), SYNTHSFX (1), SYNTHSTOP [cue] (2), SYNTHVOLUME level [, group] (4: has
   says there is a group, 1 music, 2 effects; none: the master) */
void bas_synth(int what, int has, int v, int group)
{
    switch (what) {
    case 0: synth_play(bas_tone(v, 's')); break;
    case 1: synth_sfx(bas_tone(v, 's')); break;
    case 2:
        if (has)
            synth_stop(bas_tone(v, 's'));
        else
            synth_stop_music();
        break;
    default:
        if (v < 0 || v > 15)
            bas_error(BAS_ERR_ILLEGAL);
        if (!has)
            synth_volume(v);
        else if (group == 1)
            synth_volume_music(v);
        else if (group == 2)
            synth_volume_sfx(v);
        else
            bas_error(BAS_ERR_ILLEGAL);
    }
}

/* SYNTHNOTE voice, instrument, note [, frames [, volume]] */
void bas_synthnote(int voice, int inst, int note, int frames, int hv, int vol)
{
    const int *in = bas_tone(inst, 'i');
    if (voice < 1 || voice > 12 || note < 0 || note > 127 || frames < 0 || vol < 0 || vol > 15)
        bas_error(BAS_ERR_ILLEGAL);
    synth_note(voice, in, note, frames, vol);
}

/* SYNTHPLAYING(cue): -1 while a voice plays it; SYNTHPLAYING: -1 while any music plays */
int bas_synthplaying(int has, int cue)
{
    if (has)
        return synth_playing(bas_tone(cue, 's')) ? -1 : 0;
    return synth_music_playing() ? -1 : 0;
}
#endif

/* ---- graphics --------------------------------------------------------------- */

#define BAS_REG_PIX 1200        /* clear of v32term's regions (256..1150) */

static float g_scale = 1, g_offx = 0, g_offy = 0;
static int g_lastx, g_lasty, g_mode;

static int bas_gpu_room(void)
{
    asm { "in R0, GPU_RemainingPixels" }
}

static int bas_region_min_x(void)
{
    asm { "in R0, GPU_RegionMinX" }
}

static int bas_region_min_y(void)
{
    asm { "in R0, GPU_RegionMinY" }
}

int bas_gcolor(int c)
{
    if (c < 0 || c > 255)
        return c;               /* a colour made by RGB or RGBA */
    if (c < 16)
        return bas_cga[c];
    /* other indexes: a fixed 3-3-2 colour cube */
    return (int)(0xFF000000 | (((c & 3) * 85) << 16) | ((((c >> 2) & 7) * 36) << 8) | (((c >> 5) & 7) * 36));
}

void bas_screen(int mode)
{
    int w = 640, h = 360;
    float sx, sy;
    g_mode = mode;
    switch (mode) {
    case 1: case 7: case 13: w = 320; h = 200; break;
    case 2: case 8: w = 640; h = 200; break;
    case 9: case 10: w = 640; h = 350; break;
    case 11: case 12: w = 640; h = 480; break;
    }
    sx = 640.0f / w;
    sy = 360.0f / h;
    g_scale = sx < sy ? sx : sy;
    g_offx = (640 - w * g_scale) / 2;
    g_offy = (360 - h * g_scale) / 2;
    bas_gfg = (mode == 0) ? bas_fg : 15;
}

static void g_room(void)
{
    if (bas_gpu_room() < 4000) {
        v32term_flush();
        bas_end_frame();
    }
}

/* a filled rectangle in screen pixels, whatever SCREEN says */
static void g_rect_px(int x, int y, int w, int h, int col)
{
    if (bas_gpu_room() < w * h + 100)
        bas_end_frame();
    select_texture(-1);
    select_region(BAS_REG_PIX);
    set_multiply_color(col);
    set_drawing_scale(w, h);
    draw_region_zoomed_at(x, y);
    set_drawing_scale(1, 1);
    set_multiply_color(0xFFFFFFFF);
}

static void g_rect(float x1, float y1, float x2, float y2, int col)
{
    float t;
    if (x2 < x1)
        t = x1, x1 = x2, x2 = t;
    if (y2 < y1)
        t = y1, y1 = y2, y2 = t;
    g_room();
    select_texture(-1);
    select_region(BAS_REG_PIX);
    set_multiply_color(col);
    set_drawing_scale((x2 - x1 + 1) * g_scale, (y2 - y1 + 1) * g_scale);
    draw_region_zoomed_at((int)(g_offx + x1 * g_scale), (int)(g_offy + y1 * g_scale));
    set_drawing_scale(1, 1);
    set_multiply_color(0xFFFFFFFF);
}

static void g_seg(float x1, float y1, float x2, float y2, int col)
{
    float dx, dy, len;
    if (x1 == x2 || y1 == y2) {
        g_rect(x1, y1, x2, y2, col);
        return;
    }
    dx = (x2 - x1) * g_scale;
    dy = (y2 - y1) * g_scale;
    len = sqrtf(dx * dx + dy * dy);
    g_room();
    select_texture(-1);
    select_region(BAS_REG_PIX);
    set_multiply_color(col);
    set_drawing_scale(len + g_scale, g_scale);
    set_drawing_angle(atan2f(dy, dx));
    draw_region_rotozoomed_at((int)(g_offx + x1 * g_scale), (int)(g_offy + y1 * g_scale));
    set_drawing_angle(0);
    set_drawing_scale(1, 1);
    set_multiply_color(0xFFFFFFFF);
}

void bas_pset(int x, int y, int hc, int c, int preset)
{
    int col = hc ? c : (preset ? bas_bg : bas_gfg);
    g_rect(x, y, x, y, bas_gcolor(col));
    g_lastx = x;
    g_lasty = y;
}

void bas_line(int h1, int x1, int y1, int x2, int y2, int hc, int c, int box)
{
    int col = bas_gcolor(hc ? c : bas_gfg);
    if (!h1) {
        x1 = g_lastx;
        y1 = g_lasty;
    }
    if (box == 2)
        g_rect(x1, y1, x2, y2, col);
    else if (box == 1) {
        g_rect(x1, y1, x2, y1, col);
        g_rect(x1, y2, x2, y2, col);
        g_rect(x1, y1, x1, y2, col);
        g_rect(x2, y1, x2, y2, col);
    } else
        g_seg(x1, y1, x2, y2, col);
    g_lastx = x2;
    g_lasty = y2;
}

void bas_circle(int x, int y, int r, int hc, int c)
{
    int col = bas_gcolor(hc ? c : bas_gfg);
    int i, n = (int)(r * g_scale);
    float px, py;
    if (n < 12)
        n = 12;
    if (n > 64)
        n = 64;
    px = x + (float)r;
    py = y;
    for (i = 1; i <= n; i++) {
        float a = 6.2831853f * i / n;
        float qx = x + r * cosf(a), qy = y + r * sinf(a);
        g_seg(px, py, qx, qy, col);
        px = qx;
        py = qy;
    }
    g_lastx = x;
    g_lasty = y;
}

/* ---- sprites: regions of cartridge textures ------------------------------------ */

#define BAS_SPRITES 4096        /* a texture has 4096 regions; sprite n is region n of its texture */
static short bas_spr_tex[BAS_SPRITES];  /* texture + 1; 0: not defined */
static short bas_spr_w[BAS_SPRITES], bas_spr_h[BAS_SPRITES];

static int bas_ntextures(void)
{
    asm { "in R0, CAR_NumberOfTextures" }
}

void bas_spritedef(int n, int tex, int x1, int y1, int x2, int y2, int hh, int hx, int hy)
{
    int t;
    if (n < 0 || n >= BAS_SPRITES || tex < 0 || tex >= bas_ntextures())
        bas_error(BAS_ERR_ILLEGAL);
    if (x2 < x1)
        t = x1, x1 = x2, x2 = t;
    if (y2 < y1)
        t = y1, y1 = y2, y2 = t;
    if (x1 < 0 || y1 < 0 || x2 > 1023 || y2 > 1023)
        bas_error(BAS_ERR_ILLEGAL);
    if (!hh)
        hx = hy = 0;
    select_texture(tex);
    select_region(n);
    define_region(x1, y1, x2, y2, x1 + hx, y1 + hy);
    bas_spr_tex[n] = (short)(tex + 1);
    bas_spr_w[n] = (short)(x2 - x1 + 1);
    bas_spr_h[n] = (short)(y2 - y1 + 1);
}

void bas_sprite(int n, float x, float y, int hsx, float sx, int hsy, float sy, int ha, float angle, int ht, int tint)
{
    float zx, zy, need;
    int px, py;
    if (n < 0 || n >= BAS_SPRITES || !bas_spr_tex[n])
        bas_error(BAS_ERR_ILLEGAL);
    if (hsx && !hsy)
        sy = sx;                /* one scale: both ways */
    zx = sx * g_scale;
    zy = sy * g_scale;
    need = bas_spr_w[n] * zx * bas_spr_h[n] * zy;
    if (need < 0)
        need = -need;
    if (bas_gpu_room() < need + 100) {
        v32term_flush();
        bas_end_frame();
    }
    px = (int)(g_offx + x * g_scale);
    py = (int)(g_offy + y * g_scale);
    select_texture(bas_spr_tex[n] - 1);
    select_region(n);
    if (ht)
        set_multiply_color(bas_gcolor(tint));
    if (ha && angle != 0) {
        set_drawing_scale(zx, zy);
        set_drawing_angle(angle);
        draw_region_rotozoomed_at(px, py);
        set_drawing_angle(0);
        set_drawing_scale(1, 1);
    } else if (zx != 1 || zy != 1) {
        set_drawing_scale(zx, zy);
        draw_region_zoomed_at(px, py);
        set_drawing_scale(1, 1);
    } else
        draw_region_at(px, py);
    if (ht)
        set_multiply_color(0xFFFFFFFF);
}

/* text in the console's own font (10x20 glyphs, the BIOS texture's regions 0..255) */
void bas_drawtext(float x, float y, bstr text, int hs, float scale, int ht, int tint)
{
    float z = scale * g_scale, need;
    int i, px, py, step;
    if (text.len <= 0)
        return;
    need = 200 * z * z * text.len;
    if (need < 0)
        need = -need;
    if (bas_gpu_room() < need + 100) {
        v32term_flush();
        bas_end_frame();
    }
    px = (int)(g_offx + x * g_scale);
    py = (int)(g_offy + y * g_scale);
    step = (int)(10 * z);
    select_texture(-1);
    if (ht)
        set_multiply_color(bas_gcolor(tint));
    if (z != 1)
        set_drawing_scale(z, z);
    for (i = 0; i < text.len; i++) {
        select_region((unsigned char)text.p[i]);
        if (z != 1)
            draw_region_zoomed_at(px, py);
        else
            draw_region_at(px, py);
        px += step;
    }
    if (z != 1)
        set_drawing_scale(1, 1);
    if (ht)
        set_multiply_color(0xFFFFFFFF);
    (void)hs;
}

/* ---- start and end --------------------------------------------------------------- */

void bas_init(int kbd_port)
{
    int i, x, y;
    v32_exit_prompt = 0;
    v32term_init();
    for (i = 0; i < 16; i++)
        v32term_palette[i] = bas_cga[i];
    v32term_paper = bas_cga[0];
    bas_attr = V32TERM_INK(7);
    for (i = 0; i < V32TERM_CELLS; i++)
        v32term_want[i] = ' ';
    clear_screen(v32term_paper);
    v32term_redraw();
    /* a one-pixel region of the solid block (BIOS character 20), for graphics */
    select_texture(-1);
    select_region(20);
    x = bas_region_min_x();
    y = bas_region_min_y();
    select_region(BAS_REG_PIX);
    define_region(x + 1, y + 1, x + 1, y + 1, x + 1, y + 1);
    bas_screen(0);
    bas_kbd_port = kbd_port;
    bas_t0 = get_time();
    bas_f0 = get_frame_counter();
    kb_probe();
    kb_qn = 0;
}

static void bas_wait_end(void)
{
    v32term_flush();
    kb_probe();
    kb_qn = 0;
    for (;;) {
        int b[11];
        bas_end_frame();
        if (bas_any_key())
            break;
        b[4] = 0;
        if (bas_read_pad(0, b) && b[4])
            break;
    }
    bas_end_frame();
    v32_restart();
}

void bas_end(void)
{
    int a = bas_attr;
    if (bas_col > 0)
        bas_newline();
    bas_attr = V32TERM_INK(14);
    bas_puts("Press any key to continue");
    bas_attr = a;
    bas_wait_end();
}

static void bas_msg_end(const char *msg)
{
    if (bas_col > 0)
        bas_newline();
    bas_attr = V32TERM_INK(12);
    bas_puts(msg);
    bas_newline();
    bas_attr = V32TERM_INK(14);
    bas_puts("Press any key to continue");
    bas_wait_end();
}

/* ---- the memory card --------------------------------------------------------------
 * SAVEDATA and LOADDATA keep files on the card with v32cc's <v32card.h>: up to 16 files, each named with up to
 * 23 characters, on a card signed with BAS_SAVEID (the program's '$SAVEID, else its title or name).  A file
 * holds a magic word, then one tagged item after another: a tag (1 INTEGER, 2 SINGLE, 3 STRING, plus 256 for
 * a whole array, followed by its element count), then the values; a string is its length and one character a
 * word.  LOADDATA checks the whole file against its variables before it changes any of them. */
#ifdef BAS_USE_CARD
#include <errno.h>
#include <sys/stat.h>
#include <v32card.h>

#ifndef BAS_SAVEID
#define BAS_SAVEID "V32BASIC"
#endif
#define BAS_SAVE_MAGIC 0x56334253       /* "V3BS" */
#define BAS_TAG_ARRAY 256

static int bas_card_on;
static char bas_fname[V32CARD_NAME_LEN + 1];
static FILE *bas_sf;
static int bas_sf_bad;
static int *bas_lbuf, bas_llen, bas_lpos;

int bas_cardstate(void)
{
    if (!bas_card_on) {
        v32_card_use(BAS_SAVEID);
        bas_card_on = 1;
    }
    return v32_card_state();
}

/* CARDFREE: words still free for SAVEDATA: 0 with no card or another game's */
int bas_cardfree(void)
{
    int state = bas_cardstate();
    return state == V32CARD_READY || state == V32CARD_BLANK ? v32_card_free_words() : 0;
}

/* CARDFILE$(n): the name of the card's nth file (from 1), "" past the last */
bstr bas_cardfile(int n)
{
    char *p;
    if (n < 1)
        bas_error(BAS_ERR_ILLEGAL);
    bas_cardstate();
    p = bas_talloc(V32CARD_NAME_LEN);
    if (v32_card_file(n - 1, p) < 0)
        return BAS_LIT(0, "");
    return bas_mk(p, (int)strlen(p));
}

/* a file name as a C string: 1 to 23 characters */
static const char *bas_cname(bstr name)
{
    int i;
    if (name.len < 1 || name.len >= V32CARD_NAME_LEN)  /* the card keeps 23 and an end */
        bas_error(BAS_ERR_FILENAME);
    for (i = 0; i < name.len; i++) {
        if (name.p[i] == 0)
            bas_error(BAS_ERR_FILENAME);
        bas_fname[i] = name.p[i];
    }
    bas_fname[i] = 0;
    return bas_fname;
}

static void bas_card_error(int dflt)
{
    switch (errno) {
    case ENODEV: bas_error(BAS_ERR_NODEVICE);
    case EACCES: bas_error(BAS_ERR_DENIED);
    case ENOSPC: bas_error(BAS_ERR_DISKFULL);
    case ENOENT: bas_error(BAS_ERR_NOFILE);
    case ENOMEM: bas_error(BAS_ERR_MEMORY);
    }
    bas_error(dflt);
}

int bas_fileexists(bstr name)
{
    struct stat st;
    const char *n = bas_cname(name);
    if (bas_cardstate() != V32CARD_READY)
        return 0;
    return stat(n, &st) == 0 ? -1 : 0;
}

void bas_kill(bstr name)
{
    const char *n = bas_cname(name);
    int state = bas_cardstate();
    if (state == V32CARD_NONE)
        bas_error(BAS_ERR_NODEVICE);
    if (state == V32CARD_FOREIGN)
        bas_error(BAS_ERR_DENIED);
    if (remove(n) != 0)
        bas_error(BAS_ERR_NOFILE);
}

/* ---- SAVEDATA ---- */

static void bas_sw(int w)
{
    if (fwrite(&w, sizeof(int), 1, bas_sf) != 1)
        bas_sf_bad = 1;
}

void bas_save_begin(bstr name)
{
    const char *n = bas_cname(name);
    bas_cardstate();
    bas_sf = fopen(n, "w");
    if (!bas_sf)
        bas_card_error(BAS_ERR_NODEVICE);
    bas_sf_bad = 0;
    bas_sw(BAS_SAVE_MAGIC);
}

void bas_save_i(int v)
{
    bas_sw(1);
    bas_sw(v);
}

static int bas_fbits(float v)
{
    union { float f; int i; } u;
    u.f = v;
    return u.i;
}

static float bas_bitsf(int v)
{
    union { float f; int i; } u;
    u.i = v;
    return u.f;
}

void bas_save_f(float v)
{
    bas_sw(2);
    bas_sw(bas_fbits(v));
}

static void bas_save_chars(bstr s)
{
    int i;
    bas_sw(s.len);
    for (i = 0; i < s.len; i++)
        bas_sw((unsigned char)s.p[i]);
}

void bas_save_s(bstr s)
{
    bas_sw(3);
    bas_save_chars(s);
}

void bas_save_arr(bas_arr *a, int kind)
{
    int i;
    if (!a->data)
        bas_error(BAS_ERR_SUBSCRIPT);
    bas_sw(kind | BAS_TAG_ARRAY);
    bas_sw(a->total);
    for (i = 0; i < a->total; i++) {
        if (kind == 1)
            bas_sw(((int *)a->data)[i]);
        else if (kind == 2)
            bas_sw(bas_fbits(((float *)a->data)[i]));
        else
            bas_save_chars(((bstr *)a->data)[i]);
    }
}

void bas_save_end(void)
{
    int r = fclose(bas_sf);
    bas_sf = NULL;
    if (r != 0 || bas_sf_bad)
        bas_card_error(BAS_ERR_DISKFULL);
}

/* ---- LOADDATA: begin reads the file, want checks it item by item, go starts over to assign ---- */

static void bas_load_free(void)
{
    free(bas_lbuf);
    bas_lbuf = NULL;
    bas_llen = bas_lpos = 0;
}

static int bas_lw(void)
{
    if (bas_lpos >= bas_llen) {
        bas_load_free();
        bas_error(BAS_ERR_PASTEND);
    }
    return bas_lbuf[bas_lpos++];
}

void bas_load_begin(bstr name)
{
    const char *n = bas_cname(name);
    FILE *f;
    int cap = 0, got;
    bas_cardstate();
    bas_load_free();
    f = fopen(n, "r");
    if (!f)
        bas_card_error(BAS_ERR_NOFILE);
    do {
        if (bas_llen == cap) {
            int *nb;
            cap = cap ? cap * 2 : 256;
            nb = (int *)realloc(bas_lbuf, cap * sizeof(int));
            if (!nb) {
                fclose(f);
                bas_load_free();
                bas_error(BAS_ERR_MEMORY);
            }
            bas_lbuf = nb;
        }
        got = (int)fread(bas_lbuf + bas_llen, sizeof(int), cap - bas_llen, f);
        bas_llen += got;
    } while (got > 0);
    fclose(f);
    if (bas_llen < 1 || bas_lbuf[0] != BAS_SAVE_MAGIC) {
        bas_load_free();
        bas_error(BAS_ERR_TYPE);        /* not a SAVEDATA file */
    }
    bas_lpos = 1;
}

/* a tag that suits a variable of this kind: INTEGER and SINGLE take each other's numbers */
static void bas_load_tag(int kind, int array)
{
    int tag = bas_lw();
    int want = array ? BAS_TAG_ARRAY : 0;
    if ((tag & BAS_TAG_ARRAY) != want || (tag & 255) < 1 || (tag & 255) > 3 ||
        (((tag & 255) == 3) != (kind == 3))) {
        bas_load_free();
        bas_error(BAS_ERR_TYPE);
    }
}

static void bas_load_skip(int tag)
{
    if (tag == 3) {
        int n = bas_lw();
        if (n < 0 || n > bas_llen - bas_lpos) {
            bas_load_free();
            bas_error(BAS_ERR_PASTEND);
        }
        bas_lpos += n;
    } else
        bas_lw();
}

void bas_load_want(int kind, bas_arr *a)
{
    int tagpos = bas_lpos, i, n;
    bas_load_tag(kind, a != NULL);
    if (!a) {
        bas_load_skip(bas_lbuf[tagpos] & 255);
        return;
    }
    n = bas_lw();
    if (!a->data || n != a->total) {
        bas_load_free();
        bas_error(BAS_ERR_SUBSCRIPT);   /* DIM the array to the size it was saved with */
    }
    for (i = 0; i < n; i++)
        bas_load_skip(bas_lbuf[tagpos] & 255);
}

void bas_load_go(void)
{
    bas_lpos = 1;
}

static float bas_load_num(void)
{
    int tag = bas_lbuf[bas_lpos++];
    int v = bas_lbuf[bas_lpos++];
    return tag == 2 ? bas_bitsf(v) : (float)v;
}

int bas_load_i(void)
{
    int tag = bas_lbuf[bas_lpos];
    if (tag == 1) {
        bas_lpos++;
        return bas_lbuf[bas_lpos++];
    }
    return bas_cint(bas_load_num());
}

float bas_load_f(void)
{
    return bas_load_num();
}

static bstr bas_load_chars(void)
{
    int n = bas_lbuf[bas_lpos++], i;
    char *p = bas_talloc(n);
    for (i = 0; i < n; i++)
        p[i] = (char)bas_lbuf[bas_lpos++];
    return bas_mk(p, n);
}

bstr bas_load_s(void)
{
    bas_lpos++;
    return bas_load_chars();
}

void bas_load_arr(bas_arr *a, int kind)
{
    int tag = bas_lbuf[bas_lpos] & 255, n, i;
    bas_lpos += 2;
    n = a->total;
    for (i = 0; i < n; i++) {
        if (kind == 3) {
            int mark = bas_tmp_top;
            bas_sset(&((bstr *)a->data)[i], bas_load_chars());
            bas_tmp_top = mark;
        } else {
            int v = bas_lbuf[bas_lpos++];
            float f = tag == 2 ? bas_bitsf(v) : (float)v;
            if (kind == 1)
                ((int *)a->data)[i] = tag == 1 ? v : bas_cint(f);
            else
                ((float *)a->data)[i] = f;
        }
    }
}

void bas_load_end(void)
{
    bas_load_free();
}
#endif
