/* basrt.h -- the V32BASIC run-time library, declarations.
 *
 * Every C file V32BASIC writes starts with #include "basrt.h" and ends with
 * #include "basrt.c": the program and its run time are one translation unit
 * for v32cc --hosted, so the program's sizes (BAS_TMP_WORDS, the DATA
 * table) reach the run time without a link step.
 *
 * Strings are descriptors {len, cap, p}. cap > 0: p is malloc'd and owned
 * (a variable or an array element). cap == 0: p is borrowed (a literal, or
 * a temporary in bas_tmp[], valid until the statement that made it ends).
 * Assigning copies into the destination's own storage (bas_sset). */
#ifndef BASRT_H
#define BASRT_H

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>
#include <math.h>
#include <time.h>
#include <video.h>
#include <input.h>
#include <audio.h>
#include <v32term.h>

#ifndef BAS_TMP_WORDS
#define BAS_TMP_WORDS 16384
#endif
#ifndef BAS_GOSUB_DEPTH
#define BAS_GOSUB_DEPTH 64
#endif

/* '$PADKEYS: 'OFF': gamepad 0 does not type into INKEY$ */
#ifndef BAS_PAD_KEYS
#define BAS_PAD_KEYS 1
#endif

typedef struct {
    int len;
    int cap;
    char *p;
} bstr;

/* PEEK and POKE: one 32-bit word at a word address (RAM 0..0x3FFFFF, BIOS 0x10000000,
   cartridge ROM 0x20000000, memory card 0x30000000) */
#define bas_peek(a) (*(volatile int *)(a))
#define bas_poke(a, v) (*(volatile int *)(a) = (v))

#define BAS_LIT(n, s) ((bstr){(n), 0, (char *)(s)})

/* arrays */
#define BAS_MAXDIMS 8
typedef struct {
    char *data;
    int ndims;
    int lo[BAS_MAXDIMS];
    int n[BAS_MAXDIMS];
    int esz;
    int isstr;
    int total;
} bas_arr;

typedef struct {
    int len;
    const char *text;
    float num;
    int isnum;                  /* 0: a word or a quoted string, which READ into a number refuses */
} bas_datum;

/* run-time errors (QBasic's numbers) */
enum {
    BAS_ERR_SYNTAX = 2,         /* Syntax error (READ of a word into a number) */
    BAS_ERR_RETURN = 3,         /* RETURN without GOSUB */
    BAS_ERR_DATA = 4,           /* Out of DATA */
    BAS_ERR_ILLEGAL = 5,        /* Illegal function call */
    BAS_ERR_OVERFLOW = 6,
    BAS_ERR_MEMORY = 7,         /* Out of memory */
    BAS_ERR_SUBSCRIPT = 9,      /* Subscript out of range */
    BAS_ERR_DIVZERO = 11,       /* Division by zero */
    BAS_ERR_TYPE = 13,          /* Type mismatch */
    BAS_ERR_STRSPACE = 14,      /* Out of string space */
    BAS_ERR_STACK = 28,         /* Out of stack space (GOSUB too deep) */
    BAS_ERR_FILENAME = 52,      /* Bad file name or number */
    BAS_ERR_NOFILE = 53,        /* File not found */
    BAS_ERR_FILEMODE = 54,      /* Bad file mode */
    BAS_ERR_FILEOPEN = 55,      /* File already open */
    BAS_ERR_DISKFULL = 61,      /* Disk full */
    BAS_ERR_PASTEND = 62,       /* Input past end of file */
    BAS_ERR_NODEVICE = 68,      /* Device unavailable */
    BAS_ERR_DENIED = 70         /* Permission denied */
};

extern int bas_tmp_top;
void bas_error(int code);

/* GOSUB: a stack of return-point numbers, local to each procedure */
#define BAS_GOSUB_STACK() int _gs[BAS_GOSUB_DEPTH]; int _gsp = 0
#define BAS_GS_PUSH(id) do { if (_gsp >= BAS_GOSUB_DEPTH) bas_error(BAS_ERR_STACK); _gs[_gsp++] = (id); } while (0)
#define BAS_GS_POP() (_gsp > 0 ? _gs[--_gsp] : (bas_error(BAS_ERR_RETURN), 0))

/* array elements: checked and unchecked */
int bas_mapix(int i, int n);
int bas_ix1(bas_arr *a, int i);
int bas_ix2(bas_arr *a, int i, int j);
int bas_ixn(bas_arr *a, int n, ...);
#define BAS_E1(T, a, i)      (((T *)(a).data)[bas_ix1(&(a), (i))])
#define BAS_E2(T, a, i, j)   (((T *)(a).data)[bas_ix2(&(a), (i), (j))])
#define BAS_EN(T, a, n, ...) (((T *)(a).data)[bas_ixn(&(a), (n), __VA_ARGS__)])
#define BAS_U1(T, a, i)      (((T *)(a).data)[(i) - (a).lo[0]])
#define BAS_U2(T, a, i, j)   (((T *)(a).data)[((i) - (a).lo[0]) * (a).n[1] + ((j) - (a).lo[1])])
#define BAS_UN(T, a, n, ...) (((T *)(a).data)[bas_ixn(&(a), (n), __VA_ARGS__)])
void bas_dim(bas_arr *a, int isstr, int esz, int nd, ...);
void bas_erase(bas_arr *a);
int bas_lbound(bas_arr *a, int d);
int bas_ubound(bas_arr *a, int d);

/* strings */
void bas_sset(bstr *d, bstr s);
void bas_midset(bstr *d, int start, int n, bstr s);
void bas_sfree(bstr *d);
void bas_sswap(bstr *a, bstr *b);
bstr bas_cat(bstr a, bstr b);
bstr *bas_sref(bstr s);
int  bas_scmp(bstr a, bstr b);
bstr bas_tret(bstr s, int mark);
bstr bas_tret_free(bstr *s, int mark);
int  bas_len(bstr s);
int  bas_asc(bstr s);
int  bas_ascat(bstr s, int pos);
float bas_val(bstr s);
int  bas_instr(int start, bstr a, bstr b);
bstr bas_left(bstr s, int n);
bstr bas_right(bstr s, int n);
bstr bas_mid(bstr s, int start, int n);
bstr bas_chr(int c);
bstr bas_str(float v);
bstr bas_istr(int v);
bstr bas_ucase(bstr s);
bstr bas_lcase(bstr s);
bstr bas_ltrim(bstr s);
bstr bas_rtrim(bstr s);
bstr bas_space(int n);
bstr bas_string(int n, int c);
bstr bas_hex(int v);
bstr bas_oct(int v);

/* numbers */
int   bas_cint(float x);
int   bas_idiv(int a, int b);
int   bas_mod(int a, int b);
float bas_fdiv(float a, float b);
float bas_pow(float a, float b);
int   bas_iabs(int a);
int   bas_isgn(int a);
int   bas_sgn(float a);
float bas_sqr(float a);
float bas_log(float a);
float bas_rnd(float n);
void  bas_randomize(float seed);
float bas_timer(void);

/* screen and keyboard */
void bas_init(int kbd_port);
void bas_end(void);
void bas_ps(bstr s);
void bas_using_begin(bstr fmt);
void bas_using_num(float v, int isint, int iv);
void bas_using_str(bstr s);
void bas_using_end(void);
void bas_pi(int v);
void bas_pf(float v);
void bas_pcomma(void);
void bas_ptab(int n);
void bas_pspc(int n);
void bas_pnl(void);
void bas_pend(void);
void bas_input(bstr prompt, int has, int noq, const char *types);
void bas_lineinput(bstr prompt, int has);
bstr bas_in_s(int i);
float bas_in_n(int i);
bstr bas_inkey(void);
int  bas_csrlin(void);
int  bas_pos(void);
int  bas_pad(int button, int port);
int  bas_padpressed(int button, int port);
int  bas_padheld(int button, int port);
int  bas_keydown(int key);
int  bas_frames(void);
#define BAS_CLS_BARE (-2147483647 - 1)    /* CLS with no number */
void bas_cls(int what);
void bas_viewprint(int has, int top, int bottom);
void bas_locate(int hr, int r, int hc, int c);
void bas_color(int hf, int f, int hb, int b);
void bas_sleep(float s);
void bas_vsync(void);
void bas_beep(void);
void bas_screen(int mode);
void bas_pset(int x, int y, int hc, int c, int preset);
void bas_line(int h1, int x1, int y1, int x2, int y2, int hc, int c, int box);
void bas_circle(int x, int y, int r, int hc, int c);
int  bas_gcolor(int c);
#define bas_rgb(r, g, b) ((int)(0xFF000000 | (((b) & 255) << 16) | (((g) & 255) << 8) | ((r) & 255)))
#define bas_rgba(r, g, b, a) ((int)((((a) & 255) << 24) | (((b) & 255) << 16) | (((g) & 255) << 8) | ((r) & 255)))
void bas_spritedef(int n, int tex, int x1, int y1, int x2, int y2, int hh, int hx, int hy);
void bas_drawtext(float x, float y, bstr text, int hs, float scale, int ht, int tint);
void bas_sprite(int n, float x, float y, int hsx, float sx, int hsy, float sy, int ha, float angle, int ht, int tint);

/* sound: cartridge sounds on the 16 SPU channels */
void bas_playsound(int snd, int hch, int ch, int hv, float vol, int hs, float speed, int hl, int loop);
void bas_soundcmd(int what, int has, int ch);
void bas_soundvolume(float v, int has, int ch);
void bas_soundspeed(float s, int ch);
int  bas_soundstate(int ch);

/* the V32SYNTH player ('$TONE; BAS_USE_SYNTH): v32cc's <v32synth.h> on channels 4..15 */
#ifdef BAS_USE_SYNTH
void bas_synth(int what, int has, int v, int group);
void bas_synthnote(int voice, int inst, int note, int frames, int hv, int vol);
int  bas_synthplaying(int has, int cue);
#endif

/* the memory card: files of numbers and strings (BAS_USE_CARD is defined only by programs that use it) */
#ifdef BAS_USE_CARD
int  bas_cardstate(void);
int  bas_cardfree(void);
bstr bas_cardfile(int n);
int  bas_fileexists(bstr name);
void bas_kill(bstr name);
void bas_save_begin(bstr name);
void bas_save_i(int v);
void bas_save_f(float v);
void bas_save_s(bstr s);
void bas_save_arr(bas_arr *a, int kind);
void bas_save_end(void);
void bas_load_begin(bstr name);
void bas_load_want(int kind, bas_arr *a);
void bas_load_go(void);
int  bas_load_i(void);
float bas_load_f(void);
bstr bas_load_s(void);
void bas_load_arr(bas_arr *a, int kind);
void bas_load_end(void);
#endif

/* DATA */
float bas_read_n(void);
bstr bas_read_s(void);
void bas_restore(int index);

/* PALETTE, PAINT, GET, PUT, POINT and CIRCLE's arcs (BAS_USE_SHADOW keeps the screen in RAM) */
void bas_arc(int x, int y, int r, int hc, int c, int hs, float a0, int he, float a1, int ha, float aspect);
void bas_palette(int has, int attr, int color);
void bas_paint(int x, int y, int hc, int c, int hb, int border);
void bas_get(int x1, int y1, int x2, int y2, bas_arr *a);
void bas_put(int x, int y, bas_arr *a, int action);
int  bas_point(int x, int y);

/* PLAY and SOUND (BAS_USE_PLAY) */
void bas_play(bstr music);
void bas_sound(float hz, float ticks);

/* files on the memory card (BAS_USE_FILES) */
void bas_open(bstr name, int mode, int n);
void bas_close(int n);
void bas_close_all(void);
void bas_fsel_out(int n);
void bas_fsel_end(void);
void bas_fin(int n, int whole_line);
int  bas_eof(int n);
int  bas_freefile(void);
bstr bas_inputs(int n, int file);
void bas_wstr(bstr s);
void bas_wnum(bstr s);
void bas_wsep(void);

/* QBasic's joystick, from the d-pad and the A and B buttons */
int  bas_stick(int n);
int  bas_strig(int n);

#endif
