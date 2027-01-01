/* V32BASIC.h -- shared declarations of the V32BASIC compiler.
 *
 * V32BASIC reads a QBasic-style BASIC program and writes C99 for v32cc
 * (--hosted). The pipeline is lex.c (tokens) -> parse.c (a tree per
 * procedure) -> sema.c (names, types, implicit conversions) -> emit.c (C).
 * main.c is the command line and, when asked, runs v32cc and v32as. */
#ifndef V32BASIC_H
#define V32BASIC_H

#include <stdio.h>
#include <stdarg.h>
#include <stdint.h>

#define V32BASIC_VERSION "20270101-release"

/* ---- util.c ------------------------------------------------------------- */
typedef struct {
    char *s;
    int len, cap;
} Buf;

void  buf_putc(Buf *b, int c);
void  buf_puts(Buf *b, const char *s);
void  buf_printf(Buf *b, const char *fmt, ...);
char *xstrdup(const char *s);
char *xprintf(const char *fmt, ...);
void *xcalloc(size_t n, size_t sz);
void *xrealloc(void *p, size_t sz);

/* a growable array of pointers */
typedef struct {
    void **v;
    int n, cap;
} Vec;
void vec_push(Vec *v, void *p);

extern const char *g_file;          /* the source file, for messages */
/* A token's or statement's line number also says which file it is in: the file's index
   ('$INCLUDE files count from 1; 0 is g_file) times LINE_FILE, plus the line. */
#define LINE_FILE 0x100000
#define MAX_FILES 64
extern const char *g_files[MAX_FILES];  /* [0] unused: g_file; the '$INCLUDE files after it */
extern int g_nfiles;
const char *line_file(int line);    /* the file of a line, for messages */
int line_no(int line);              /* the line within its file */
extern int g_errors;
extern int g_warn_error;
void error_at(int line, const char *fmt, ...);
void warn_at(int line, const char *fmt, ...);
#if defined(__GNUC__) || defined(__clang__)
__attribute__((noreturn))
#endif
void fatal(const char *fmt, ...);

/* ---- lex.c -------------------------------------------------------------- */
enum {
    TK_EOF, TK_NL, TK_COLON, TK_INT, TK_FLT, TK_STR, TK_ID, TK_KW, TK_OP, TK_DATA, TK_REM
};

/* keywords: statements and operators (built-in functions are identifiers) */
#define KEYWORDS(X) \
    X(AND) X(AS) X(BASE) X(BYVAL) X(CALL) X(CASE) X(CLS) X(COLOR) X(CONST) X(DATA) X(DECLARE) \
    X(DEF) X(DEFINT) X(DEFLNG) X(DEFSNG) X(DEFDBL) X(DEFSTR) X(DIM) X(DO) X(DOUBLE) X(ELSE) \
    X(ELSEIF) X(END) X(EQV) X(ERASE) X(EXIT) X(FOR) X(FUNCTION) X(GOSUB) X(GOTO) X(IF) X(IMP) \
    X(INPUT) X(INTEGER) X(IS) X(LET) X(LINE) X(LOCATE) X(LONG) X(LOOP) X(MOD) X(NEXT) X(NOT) \
    X(ON) X(OPTION) X(OR) X(PRINT) X(PSET) X(PRESET) X(CIRCLE) X(RANDOMIZE) X(READ) X(REDIM) \
    X(REM) X(RESTORE) X(RETURN) X(SCREEN) X(SELECT) X(SHARED) X(SINGLE) X(SLEEP) X(STATIC) X(STEP) \
    X(STOP) X(STRING) X(SUB) X(SWAP) X(THEN) X(TO) X(TYPE) X(UNTIL) X(USING) X(WEND) X(WHILE) \
    X(XOR) X(BEEP) X(VSYNC) X(WIDTH) X(KEY) X(DEFFN_UNUSED) X(POKE) X(ASM) X(SPRITE) X(SPRITEDEF) \
    X(PLAYSOUND) X(STOPSOUND) X(PAUSESOUND) X(RESUMESOUND) X(SOUNDVOLUME) X(SOUNDSPEED) \
    X(SAVEDATA) X(LOADDATA) X(KILL) X(DRAWTEXT) \
    X(SYNTHPLAY) X(SYNTHSFX) X(SYNTHSTOP) X(SYNTHNOTE) X(SYNTHVOLUME) X(VIEW) \
    X(SYNTHVOICEVOLUME) X(OPEN) X(CLOSE) X(WRITE) X(PALETTE) X(PAINT) X(GET) X(PUT) X(PLAY) X(SOUND)

enum {
#define KWENUM(n) KW_##n,
    KEYWORDS(KWENUM)
#undef KWENUM
    KW_COUNT
};
extern const char *kw_names[];

/* two-character operators */
enum { OP_NE = 256, OP_LE, OP_GE };

typedef struct {
    int kind;
    int kw;                 /* TK_KW */
    int op;                 /* TK_OP: a character or OP_* */
    char *text;             /* TK_ID (upper case, no suffix), TK_STR, TK_DATA, number text */
    int suffix;             /* TK_ID: 0 % & ! # $ */
    long ival;              /* TK_INT */
    double fval;            /* TK_FLT, and TK_INT too */
    int line;
    int bol;                /* first token on its source line */
} Token;

typedef struct {
    Token *t;
    int n, cap;
} TokList;

void lex_file(const char *src, TokList *out);
char *read_source(const char *path, int line);    /* a file, or NULL after an error at line */
extern char *meta_title;           /* '$TITLE: metacommand, or NULL */
extern char *meta_version;         /* '$VERSION: */
extern int meta_dos_arrows;       /* '$ARROWKEYS: 'V32DOS' */
extern int meta_padkeys;           /* '$PADKEYS: 'OFF' gives 0: gamepad 0 does not type into INKEY$ */
extern char *meta_saveid;          /* '$SAVEID: the memory card signature */
extern Vec meta_tones;              /* '$TONE: tone file names (char*), relative to the program's folder */
extern Vec meta_tone_lines;         /* their lines (intptr_t) */
extern const char *g_src_dir;       /* the program's folder (main.c), for reading tone files */

/* ---- types --------------------------------------------------------------- */
enum { TY_NONE, TY_INT, TY_SNG, TY_STR, TY_REC };

typedef struct RecDef RecDef;
typedef struct {
    int k;
    RecDef *rec;
} Type;

typedef struct {
    char *name;
    Type ty;
} Field;

struct RecDef {
    char *name;
    Vec fields;             /* Field* */
    int line;
};

/* ---- the tree ------------------------------------------------------------ */
enum {
    E_INT, E_FLT, E_STR,    /* literals */
    E_NAME,                 /* a bare name (variable, function without arguments, constant) */
    E_APPLY,                /* name(args): array element, function call or built-in */
    E_FIELD,                /* base.field */
    E_UN, E_BIN,
    E_CONV                  /* implicit conversion to e->ty, added by sema */
};

typedef struct Sym Sym;
typedef struct Proc Proc;
typedef struct Expr Expr;

struct Expr {
    int kind;
    int line;
    Type ty;                /* set by sema */
    long ival;
    double fval;
    char *text;             /* E_STR text, E_NAME/E_APPLY name, E_FIELD field name */
    int len;                /* E_STR length */
    int suffix;             /* E_NAME/E_APPLY */
    int op;                 /* E_UN/E_BIN: a character, OP_*, or KW_* + 1000 */
    Expr *a, *b;            /* operands; E_FIELD base in a */
    Vec args;               /* E_APPLY */
    int noargs;             /* E_APPLY written name() (array parameter) */
    int paren;              /* written in parentheses (BASIC's by-value argument) */
    /* resolved */
    Sym *sym;               /* variable, array or constant */
    Proc *proc;             /* user function */
    int builtin;            /* built-in function, index + 1 */
    Field *field;
};

enum {
    S_LET, S_PRINT, S_INPUT, S_LINEINPUT, S_IF, S_FOR, S_WHILE, S_DO, S_GOTO, S_GOSUB, S_RETURN,
    S_ONGOTO, S_SELECT, S_DIM, S_REDIM, S_ERASE, S_CALL, S_END, S_STOP, S_EXIT, S_LABEL,
    S_CLS, S_LOCATE, S_COLOR, S_DATA, S_READ, S_RESTORE, S_RANDOMIZE, S_SWAP, S_SLEEP,
    S_PSET, S_LINE, S_CIRCLE, S_BEEP, S_VSYNC, S_SCREEN, S_NOP, S_CONST, S_SHARED,
    S_POKE, S_ASM, S_MIDSET, S_SPRITEDEF, S_SPRITE, S_DRAWTEXT, S_PLAYSOUND, S_SOUNDCMD, S_SOUNDVOLUME,
    S_SOUNDSPEED, S_SAVEDATA, S_LOADDATA, S_KILL, S_SYNTH, S_VIEWPRINT,
    S_PALETTE, S_PAINT, S_GET, S_PUT, S_PLAY, S_SOUND, S_OPEN, S_CLOSE, S_WRITE
};

typedef struct Stmt Stmt;

typedef struct {            /* one PRINT item */
    Expr *e;                /* NULL for a bare separator */
    int sep;                /* ';' ',' or 0 after the item */
    int func;               /* 0, 'T' TAB(e), 'S' SPC(e) */
} PrintItem;

typedef struct {            /* one CASE clause test */
    int kind;               /* 0 value, 1 range a TO b, 2 IS op a */
    int op;
    Expr *a, *b;
} CaseTest;

typedef struct {
    Vec tests;              /* CaseTest*; empty for CASE ELSE */
    int is_else;
    Vec body;               /* Stmt* */
} CaseClause;

typedef struct {            /* one DIM'd name */
    char *name;
    int suffix;
    Type ty;                /* from AS, or TY_NONE: by suffix / DEFtype */
    char *recname;          /* AS name of a TYPE, resolved by sema */
    Vec lo, hi;             /* Expr*: bounds (lo entries may be NULL: OPTION BASE) */
    int is_array;
    int shared;
    Sym *sym;
    int line;
} DimItem;

struct Stmt {
    int kind;
    int line;
    Expr *a, *b, *c, *d;    /* LET: a = b; FOR: var a, from b, to c, step d; IF/WHILE/DO: cond a */
    Vec body, elseb;        /* blocks */
    Vec elifs;              /* S_IF: Stmt* (S_IF with a and body) for ELSEIF */
    Vec items;              /* PRINT items, INPUT/READ targets, DIM items, SELECT clauses, args, ON targets */
    char *text;             /* label name, INPUT prompt, CALL name, GOTO target */
    int len;
    int flag;               /* INPUT: 1 = no "? "; DO: 1 cond at top, 2 at bottom; +4 UNTIL; EXIT: kw; LINE: 1 B, 2 BF */
    int ival;               /* ON ... GOTO (0) / GOSUB (1) */
    int has[4];             /* optional arguments present (graphics, COLOR, LOCATE) */
    int id;                 /* unique number, for labels in the output */
    Proc *proc;             /* CALL */
    Vec targets;            /* ON GOTO: char* */
};

/* TILEMAP name, "level.tmx" [, "layer"], or "ground.vmap", width [, height]: a layer of a Tiled map, read as
 * name(row, column) */
typedef struct {
    char *name;             /* upper case */
    char *file, *layer;     /* as written; layer NULL: the first */
    char *path;             /* what the C's #tilemap says */
    int vmap;               /* a .vmap: the size is in the statement, and tiles have none in pixels */
    int width, height, tile_width, tile_height;     /* read by sema */
    int line;
} TileMap;

/* symbols */
enum { SY_VAR, SY_ARRAY, SY_CONST, SY_PARAM, SY_ARRPARAM, SY_MAP };

struct Sym {
    int kind;
    char *name;             /* upper case, no suffix */
    Type ty;
    char *cname;            /* name in the C output */
    int global;             /* module level */
    int ndims;              /* arrays */
    int declared;           /* DIM'd (else made on first use) */
    Expr *value;            /* SY_CONST */
    TileMap *map;           /* SY_MAP */
    int byval;              /* SY_PARAM passed by value */
    int shared;             /* DIM SHARED at module level */
    int dimmed;             /* an array named in DIM/REDIM (else made on first use, 0 to 10) */
    int line;
};

typedef struct {
    char *name;
    int suffix;
    Type ty;
    int is_array;
    int byval;
    char *recname;
    int line;
} Param;

struct Proc {
    char *name;             /* upper case, no suffix */
    int suffix;
    int is_func;            /* FUNCTION or DEF FN */
    int is_deffn;
    Type ret;
    Vec params;             /* Param* */
    Vec body;               /* Stmt* */
    Expr *deffn_expr;       /* single-line DEF FN */
    int line;
    int defined;
    /* sema */
    Vec syms;               /* Sym* local to this procedure */
    Vec shared;             /* char* names declared SHARED inside */
    char *cname;
    int uses_gosub;
    int nlabels;
};

typedef struct {
    Proc *main;             /* module-level code */
    Vec procs;              /* Proc* */
    Vec recs;               /* RecDef* */
    Vec globals;            /* Sym* */
    Vec data;               /* DATA items: Stmt* S_DATA, each with items of char* */
    int option_base;
    char deftype[26];       /* TY_* per first letter */
    Vec maps;               /* TileMap*: the TILEMAP statements */
    Vec textures;           /* char*: TEXTURE("file") paths, in order of first use */
    Vec sounds;             /* char*: SOUNDFILE("file") paths */
    int uses_card;          /* SAVEDATA, LOADDATA, KILL, CARDSTATE, FILEEXISTS, OPEN */
    int uses_shadow;        /* POINT, PAINT, GET, PUT, PALETTE: the screen is kept in RAM too */
    int uses_play;          /* PLAY, SOUND: the square-wave tone goes into the cartridge */
    int uses_files;         /* OPEN and the file statements */
    int uses_strig;         /* STRIG: the triggers are latched every frame */
    Vec tones;              /* Tone*: '$TONE files, read by sema */
    Vec tone_uses;          /* char*: the C names TONE() hands out, handle = index + 1 */
    Vec tone_kinds;         /* intptr_t per use: 's' song or sound effect, 'i' instrument */
    int synth_line;         /* the first SYNTH... statement or TONE()/SYNTHPLAYING, or 0 */
} Program;

/* a '$TONE file (V32SYNTH): the bank is v32synth_bank_bas_toneN, its names bas_toneN_name */

typedef struct {
    char *name;             /* as written in '$TONE */
    void *doc;              /* V32SDoc * (v32synth.h) */
    int wave_sound[32];     /* cartridge sound of each waveform (-1: unused); at least V32S_WAVES (checked in sema.c) */
    int line;
} Tone;
/* TONE("name"): the bank and the name as the file writes it, or -1 (sema.c) */
int find_tone_name(Program *p, const char *name, const char **exact);

/* ---- parse.c, sema.c, emit.c -------------------------------------------- */
Program *parse_program(TokList *toks);
void sema_program(Program *p);

typedef struct {
    int bounds_check;       /* --bounds-check (default on) */
    int line_markers;       /* #line (default on) */
    int kbd_port;           /* --kbd-port */
    int tmp_words;          /* --tmp-words: string scratch per statement */
    int gosub_depth;
    const char *src_name;   /* for #line */
} EmitOpts;

void emit_program(Program *p, FILE *out, EmitOpts *o);

/* scripts.c: Make.sh and Make.bat that rebuild the cartridge, beside the program */
void write_build_scripts(const char *bas, Vec *opts, Vec *textures, Vec *sounds, const char *romxml, int debug);

/* built-in functions, sema.c */
typedef struct {
    const char *name;
    int suffix;             /* 0 or '$' */
    int ret;                /* TY_* */
    const char *args;       /* "n" number, "s" string, "i" integer; upper case = optional */
    const char *cfunc;      /* runtime function */
} Builtin;
extern const Builtin builtins[];
int find_builtin(const char *name, int suffix);

Type ty_of(int k);
int type_of_suffix(int suffix);

#endif
