/* main.c -- the v32basic command line.
 *
 *   v32basic [options] PROGRAM.bas [-o OUT]
 *
 * OUT ending in .c (the default, PROGRAM.c) is the C for v32cc. Ending in
 * .asm, v32basic also runs v32cc --hosted on it; ending in .vbin, v32as
 * after that. */
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <limits.h>
#include "v32basic.h"

static void usage(FILE *f)
{
    fputs("Usage: v32basic [options] PROGRAM.bas\n"
          "  Translates a V32BASIC (QBasic-style) program to C for v32cc --hosted, and on\n"
          "  request compiles and assembles it (man v32basic, docs/USAGE.md).\n"
          "\n"
          "Output:\n"
          "  -o FILE            FILE.c: the C (the default is PROGRAM.c)\n"
          "                     FILE.asm: also run v32cc --hosted\n"
          "                     FILE.vbin: also run v32cc and v32as\n"
          "  -g                 #line markers to the .bas source (on by default with\n"
          "                     .c output) and v32cc -g / v32as -g on the later steps\n"
          "  --no-line-markers  no #line markers\n"
          "  --keep-c           keep PROGRAM.c when the output is .asm or .vbin\n"
          "  --cc=PATH          v32cc to run (default: $V32CC, beside v32basic, or PATH)\n"
          "  --as=PATH          v32as to run (default: $V32AS, beside v32basic, or PATH)\n"
          "  --cc-opt=OPT       pass OPT to v32cc (repeatable)\n"
          "  --rom-xml=FILE     with .asm or .vbin output: have v32cc write packrom's ROM\n"
          "                     definition (title, version, TEXTURE and SOUNDFILE files)\n"
          "                     to FILE, and write Make.sh and Make.bat beside the program\n"
          "  --no-build-scripts with --rom-xml: do not write Make.sh and Make.bat\n"
          "\n"
          "Run-time options (costs that are off unless asked for are marked):\n"
          "  --bounds-check     check array subscripts (the default)\n"
          "  --no-bounds-check  index arrays without checks: faster, unsafe\n"
          "  --kbd-port=N       gamepad port of the v32kbd keyboard (default 1; 0: none,\n"
          "                     INKEY$ then reads no gamepad either)\n"
          "  --tmp-words=N      words of string scratch space (default 16384)\n"
          "  --gosub-depth=N    GOSUB nesting per procedure (default 64)\n"
          "\n"
          "Diagnostics:\n"
          "  -Werror            treat warnings as errors\n"
          "  --version          print the version\n"
          "  --help             this text\n",
          f);
}

static int ends_with(const char *s, const char *suf)
{
    size_t a = strlen(s), b = strlen(suf);
    return a >= b && strcmp(s + a - b, suf) == 0;
}

static char *replace_ext(const char *path, const char *ext)
{
    const char *slash = strrchr(path, '/');
    const char *dot = strrchr(path, '.');
    size_t n = (dot && (!slash || dot > slash)) ? (size_t)(dot - path) : strlen(path);
    return xprintf("%.*s%s", (int)n, path, ext);
}

static char *self_dir(void)
{
    char buf[PATH_MAX];
    ssize_t n = readlink("/proc/self/exe", buf, sizeof buf - 1);
    char *slash;
    if (n <= 0)
        return NULL;
    buf[n] = 0;
    slash = strrchr(buf, '/');
    if (!slash)
        return NULL;
    *slash = 0;
    return xstrdup(buf);
}

static int is_file(const char *p)
{
    struct stat st;
    return stat(p, &st) == 0 && S_ISREG(st.st_mode);
}

static int is_dir(const char *p)
{
    struct stat st;
    return stat(p, &st) == 0 && S_ISDIR(st.st_mode);
}

/* the run-time directory: $V32BASIC_LIB, ../lib/v32basic from the binary, or the source tree's lib */
static char *find_runtime(void)
{
    const char *env = getenv("V32BASIC_LIB");
    char *dir = self_dir(), *c;
    if (env && *env)
        return xstrdup(env);
    if (dir) {
        c = xprintf("%s/../lib/v32basic", dir);
        if (is_file(xprintf("%s/basrt.h", c)))
            return c;
        c = xprintf("%s/lib/v32basic", dir);
        if (is_file(xprintf("%s/basrt.h", c)))
            return c;
    }
    return xstrdup("lib/v32basic");
}

static char *find_tool(const char *given, const char *envname, const char *name)
{
    const char *env = getenv(envname);
    char *dir = self_dir(), *c;
    if (given)
        return xstrdup(given);
    if (env && *env)
        return xstrdup(env);
    if (dir) {
        c = xprintf("%s/%s", dir, name);
        if (is_file(c))
            return c;
    }
    return xstrdup(name);   /* from PATH */
}

static int run(char **argv)
{
    pid_t pid = fork();
    int st;
    if (pid < 0)
        fatal("cannot start %s", argv[0]);
    if (pid == 0) {
        execvp(argv[0], argv);
        fprintf(stderr, "v32basic: cannot run %s\n", argv[0]);
        _exit(127);
    }
    if (waitpid(pid, &st, 0) < 0)
        return 1;
    return WIFEXITED(st) ? WEXITSTATUS(st) : 1;
}

/* makes the folders of a file's path that are missing (obj/ in -o obj/game.vbin) */
static void make_parent(const char *path)
{
    char *d = xstrdup(path), *p;
    for (p = d + 1; *p; p++)
        if (*p == '/') {
            *p = 0;
            if (!is_dir(d))
                mkdir(d, 0777);
            *p = '/';
        }
    free(d);
}

/* the folder of a path, resolved; NULL if it cannot be */
static char *real_dir(const char *path)
{
    const char *slash = strrchr(path, '/');
    char *d = slash ? xprintf("%.*s", (int)(slash - path) + (slash == path), path) : xstrdup(".");
    char *r = realpath(d, NULL);
    free(d);
    return r;
}

/* TEXTURE("file") names a file beside the program; v32cc looks for it beside the C file.
 * Where the two folders differ, make the name absolute. */
/* cartridge files (TEXTURE, SOUNDFILE) are named from the .bas file's folder: when the .c goes
 * elsewhere, give v32cc absolute paths */
static void file_paths(Program *prog, const char *in, const char *cfile)
{
    Vec *lists[2];
    char *din, *dc;
    int i, k;
    lists[0] = &prog->textures;
    lists[1] = &prog->sounds;
    if (!prog->textures.n && !prog->sounds.n)
        return;
    din = real_dir(in);
    dc = real_dir(cfile);
    if (din && dc && strcmp(din, dc) != 0)
        for (k = 0; k < 2; k++)
            for (i = 0; i < lists[k]->n; i++) {
                char *t = lists[k]->v[i];
                if (t[0] != '/')
                    lists[k]->v[i] = xprintf("%s/%s", din, t);
            }
    free(din);
    free(dc);
}

int main(int argc, char **argv)
{
    const char *in = NULL, *out = NULL, *cc = NULL, *as = NULL, *romxml = NULL;
    Vec ccopts = {0}, passed = {0}, tex0 = {0}, snd0 = {0};
    EmitOpts o;
    int i, debug = 0, keep_c = 0, no_markers = 0;
    char *src, *cfile;
    TokList toks = {0};
    Program *prog;
    FILE *f;
    int want_asm, want_vbin, scripts = 1;

    memset(&o, 0, sizeof o);
    o.bounds_check = 1;
    o.line_markers = 1;
    o.kbd_port = 1;
    o.tmp_words = 16384;
    o.gosub_depth = 64;

    for (i = 1; i < argc; i++) {
        const char *a = argv[i];
        if (!strcmp(a, "--help") || !strcmp(a, "-h")) {
            usage(stdout);
            return 0;
        } else if (!strcmp(a, "--version")) {
            printf("V32BASIC %s\n", V32BASIC_VERSION);
            return 0;
        } else if (!strcmp(a, "-o")) {
            if (++i >= argc)
                fatal("-o needs a file name");
            out = argv[i];
        } else if (!strcmp(a, "-g"))
            debug = 1;
        else if (!strcmp(a, "--build-scripts"))
            scripts = 1;
        else if (!strcmp(a, "--no-build-scripts"))
            scripts = 0;
        else if (!strcmp(a, "--no-line-markers"))
            no_markers = 1;
        else if (!strcmp(a, "--keep-c"))
            keep_c = 1;
        else if (!strcmp(a, "--bounds-check"))
            o.bounds_check = 1;
        else if (!strcmp(a, "--no-bounds-check"))
            o.bounds_check = 0;
        else if (!strncmp(a, "--kbd-port=", 11))
            o.kbd_port = atoi(a + 11);
        else if (!strncmp(a, "--tmp-words=", 12))
            o.tmp_words = atoi(a + 12);
        else if (!strncmp(a, "--gosub-depth=", 14))
            o.gosub_depth = atoi(a + 14);
        else if (!strncmp(a, "--cc=", 5))
            cc = a + 5;
        else if (!strncmp(a, "--as=", 5))
            as = a + 5;
        else if (!strncmp(a, "--rom-xml=", 10)) {
            romxml = a + 10;
            if (!*romxml)
                fatal("--rom-xml needs a file name: --rom-xml=game.xml");
        } else if (!strncmp(a, "--cc-opt=", 9))
            vec_push(&ccopts, (void *)(a + 9));
        else if (!strcmp(a, "-Werror"))
            g_warn_error = 1;
        else if (a[0] == '-' && a[1]) {
            fprintf(stderr, "v32basic: unknown option %s\n", a);
            usage(stderr);
            return 2;
        } else if (in)
            fatal("only one program at a time (%s and %s)", in, a);
        else
            in = a;
    }
    if (!in) {
        usage(stderr);
        return 2;
    }
    if (o.kbd_port < 0 || o.kbd_port > 3)
        fatal("--kbd-port takes 0 to 3");
    if (o.tmp_words < 256)
        fatal("--tmp-words is at least 256");
    if (o.gosub_depth < 1)
        fatal("--gosub-depth is at least 1");
    if (!out)
        out = replace_ext(in, ".c");
    /* the options Make.sh passes on: all but the files and what the script sets itself */
    for (i = 1; i < argc; i++) {
        const char *a = argv[i];
        if (!strcmp(a, "-o")) {
            i++;
            continue;
        }
        if (a == in || !strncmp(a, "--rom-xml=", 10) || !strcmp(a, "--build-scripts") ||
            !strcmp(a, "--no-build-scripts") || !strcmp(a, "--keep-c"))
            continue;
        vec_push(&passed, (void *)a);
    }
    want_vbin = ends_with(out, ".vbin");
    want_asm = want_vbin || ends_with(out, ".asm");
    if (!want_asm && !ends_with(out, ".c"))
        fatal("the output must end in .c, .asm or .vbin: %s", out);
    if (romxml && !want_asm)
        fatal("--rom-xml needs .asm or .vbin output (with .c output, give v32cc --rom-xml yourself)");
    if (no_markers)
        o.line_markers = 0;
    else if (want_asm && !debug)
        o.line_markers = 0;     /* without -g, plain C lines are as good */

    g_file = in;
    {
        const char *slash = strrchr(in, '/');
        o.src_name = slash ? slash + 1 : in;
        g_src_dir = slash ? xprintf("%.*s", (int)(slash - in) + (slash == in), in) : ".";
    }
    src = read_source(in, 0);
    lex_file(src, &toks);
    if (g_errors)
        return 1;
    prog = parse_program(&toks);
    if (g_errors)
        return 1;
    sema_program(prog);
    if (g_errors)
        return 1;

    cfile = want_asm ? replace_ext(out, ".c") : xstrdup(out);
    make_parent(cfile);
    if (romxml)
        make_parent(romxml);
    for (i = 0; i < prog->textures.n; i++)
        vec_push(&tex0, prog->textures.v[i]);
    for (i = 0; i < prog->sounds.n; i++)
        vec_push(&snd0, prog->sounds.v[i]);
    file_paths(prog, in, cfile);
    f = fopen(cfile, "w");
    if (!f)
        fatal("cannot write %s", cfile);
    emit_program(prog, f, &o);
    if (fclose(f) != 0 || g_errors) {
        remove(cfile);
        return 1;
    }
    if (!want_asm)
        return 0;

    {
        char *rt = find_runtime();
        char *asmfile = want_vbin ? replace_ext(out, ".asm") : xstrdup(out);
        char *args[64];
        int n = 0, rc, k;
        if (!is_dir(rt))
            fatal("cannot find the run-time library (basrt.h); set V32BASIC_LIB");
        args[n++] = find_tool(cc, "V32CC", "v32cc");
        args[n++] = "--hosted";
        args[n++] = "-I";
        args[n++] = rt;
        if (debug)
            args[n++] = "-g";
        if (romxml) {
            args[n++] = "--rom-xml";
            args[n++] = (char *)romxml;
            args[n++] = "--no-build-scripts";
        }
        for (k = 0; k < ccopts.n && n < 56; k++)
            args[n++] = ccopts.v[k];
        args[n++] = cfile;
        args[n++] = "-o";
        args[n++] = asmfile;
        args[n] = NULL;
        rc = run(args);
        if (!keep_c)
            remove(cfile);
        if (rc != 0)
            return rc;
        if (romxml && scripts)
            write_build_scripts(in, &passed, &tex0, &snd0, romxml, debug);
        if (!want_vbin)
            return 0;
        n = 0;
        args[n++] = find_tool(as, "V32AS", "v32as");
        if (debug)
            args[n++] = "-g";
        args[n++] = asmfile;
        args[n++] = "-o";
        args[n++] = (char *)out;
        args[n] = NULL;
        return run(args);
    }
}
