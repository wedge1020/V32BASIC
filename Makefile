# V32BASIC -- a QBasic-style BASIC to C translator for v32cc (Vircon32)
#
#   make              build bin/V32BASIC
#   make check        run the tests (tests/run.sh: needs v32cc, v32as and v32sim, from V32CC, V32AS
#                     and V32SIM or PATH, and python3); `make test` is the same
#   make mancheck     lint the man page
#   make install      install the translator, its run time, the man page and the documents
#                     (default: ~/bin, ~/share/V32BASIC/lib, ~/man and ~/share/doc/V32BASIC; with
#                     PREFIX=... the v32tools layout below; DESTDIR, BINDIR, LIBDIR, MANDIR and DOCDIR
#                     are honoured)
#   make uninstall    remove what install put there
#   make sysinstall   make install PREFIX=/usr/local (or the PREFIX you give; may need sudo):
#                         $(PREFIX)/bin/V32BASIC
#                         $(PREFIX)/Vircon32/v32tools/include/V32BASIC/   basrt.h, basrt.c (the run time)
#                         $(PREFIX)/Vircon32/v32tools/docs/V32BASIC/      README.md, CHANGELOG.md, LICENSE, docs/USAGE.md
#                         $(PREFIX)/share/man/man1/V32BASIC.1
#                     the same layout `cmake --install` uses (see CMakeLists.txt)
#   make sysuninstall the reverse
#   make version      stamp the version of inc/V32BASIC.h where it is repeated (the man page's .TH
#                     line, the README's Version line); VERSION=YYYYMMDD-status (or V=) writes that
#                     one first [MANDATE="Month d, yyyy"]
#   make dist         pack what is built (run make first) into V32BASIC-<version>-<os>-<arch>.zip, laid
#                     out for unpacking into <Program Files>/Vircon32/v32tools (DISTZIP=name, DIST_OS=,
#                     DIST_ARCH=; needs zip)
#   make archive      zip the sources to ../V32BASIC-project-YYYYMMDD.zip
#
# The version: the V32BASIC_VERSION line of inc/V32BASIC.h is the single source. No `sed -i`
# (BSD sed differs).

PROJ    = V32BASIC
VERSION := $(shell sed -n 's/^\#define[[:space:]]*V32BASIC_VERSION[[:space:]]*"\(.*\)".*/\1/p' inc/$(PROJ).h | head -n 1)
ifeq ($(origin V),command line)
  VERSION := $(V)
endif
MANDATE ?= $(shell LC_ALL=C date '+%B %-d, %Y')
# the date part (YYYYMMDD) of the version names the project archive
ARCHDATE = $(shell echo '$(VERSION)' | cut -c1-8)
ARCHIVE ?= ../$(PROJ)-project-$(ARCHDATE).zip
CC     ?= cc
CFLAGS ?= -O2 -g -Wall -Wextra -Wno-unused-parameter -Wno-sign-compare -std=gnu99
BUILD  ?= build
ifneq ($(or $(filter Windows_NT,$(OS)),$(filter MINGW% MSYS% CLANG% UCRT%,$(shell uname -s))),)
  EXE = .exe
endif
BIN    ?= bin/$(PROJ)$(EXE)

# ---- where install puts things ------------------------------------------------------------------
# Without PREFIX: your own folders (a ~/bin in PATH, man-db's ~/man). With PREFIX (sysinstall:
# /usr/local) the Vircon32 tools layout the other v32 tools use, with the run time under
# v32tools/include. V32BASIC finds its run time relative to itself in either layout (see
# find_runtime in src/main.c); LIBDIR is also built into the binary as the last place to look.
ifdef PREFIX
  VROOT  ?= $(PREFIX)/Vircon32/v32tools
  BINDIR ?= $(PREFIX)/bin
  LIBDIR ?= $(VROOT)/include/$(PROJ)
  MANDIR ?= $(PREFIX)/share/man
  DOCDIR ?= $(VROOT)/docs/$(PROJ)
else
  BINDIR ?= $(HOME)/bin
  LIBDIR ?= $(HOME)/share/$(PROJ)/lib
  MANDIR ?= $(HOME)/man
  DOCDIR ?= $(HOME)/share/doc/$(PROJ)
endif
SYSPREFIX = $(if $(PREFIX),$(PREFIX),/usr/local)

SRCS = src/util.c src/lex.c src/parse.c src/sema.c src/emit.c src/scripts.c src/main.c src/v32synth.c
OBJS = $(SRCS:src/%.c=$(BUILD)/%.o)
RUNTIME = lib/$(PROJ)/basrt.h lib/$(PROJ)/basrt.c
DOCS    = README.md CHANGELOG.md LICENSE docs/USAGE.md
MANPAGE = man/man1/$(PROJ).1

all: $(BIN)

$(BUILD)/%.o: src/%.c inc/$(PROJ).h inc/v32synth.h
	@mkdir -p $(BUILD)
	$(CC) $(CFLAGS) -Iinc -c $< -o $@

# the run-time folder is built into main.o: rebuild it when LIBDIR changes
$(BUILD)/main.o: override CFLAGS += -DV32BASIC_LIBDIR='"$(LIBDIR)"'
$(BUILD)/main.o: $(BUILD)/libdir.stamp
$(BUILD)/libdir.stamp: FORCE
	@mkdir -p $(BUILD)
	@echo '$(LIBDIR)' | cmp -s - $@ || echo '$(LIBDIR)' > $@

$(BIN): $(OBJS)
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $(LDFLAGS) $(OBJS) -o $@ -lm

# tests/run.sh needs v32cc, v32as, v32sim and python3 (V32CC, V32AS, V32SIM, PATH, or the builds in
# the sibling folders ../v32cc, ../v32as, ../v32sim, as v32tools has them under tools/).
# check: all of it, or fail; test: the same when they are there, else translation only and the man
# page lint (what `make test` in v32tools runs)
check: $(BIN)
	sh tests/run.sh $(BIN)
test: $(BIN) mancheck
	OPTIONAL=1 sh tests/run.sh $(BIN)

mancheck:
	@sh tests/mancheck.sh $(MANPAGE)

version:
	@v='$(VERSION)'; \
	if [ -z "$$v" ]; then echo "make version: no V32BASIC_VERSION in inc/$(PROJ).h" >&2; exit 1; fi; \
	case "$$v" in *[!A-Za-z0-9._+-]*) echo "make version: '$$v' is not a valid version (letters, digits and . _ + - only)" >&2; exit 1 ;; esac
	@sed 's/^\(#define[[:space:]]*V32BASIC_VERSION[[:space:]]*\)"[^"]*"/\1"$(VERSION)"/' inc/$(PROJ).h > inc/$(PROJ).h.tmp && \
	    if cmp -s inc/$(PROJ).h inc/$(PROJ).h.tmp; then rm -f inc/$(PROJ).h.tmp; else mv inc/$(PROJ).h.tmp inc/$(PROJ).h; echo "stamped inc/$(PROJ).h"; fi
	@for f in $(MANPAGE); do \
	    sed 's/^\(\.TH [^ ]* [^ ]*\) "[^"]*" "V32BASIC [^"]*"/\1 "$(MANDATE)" "V32BASIC $(VERSION)"/' "$$f" > "$$f.tmp" || exit 1; \
	    if cmp -s "$$f" "$$f.tmp"; then rm -f "$$f.tmp"; else mv "$$f.tmp" "$$f"; echo "stamped $$f"; fi; \
	done
	@sed 's/^Version: `[^`]*`/Version: `$(VERSION)`/' README.md > README.md.tmp && \
	    if cmp -s README.md README.md.tmp; then rm -f README.md.tmp; else mv README.md.tmp README.md; echo "stamped README.md"; fi
	@echo "V32BASIC $(VERSION)"
	@grep -H '^#define[[:space:]]*V32BASIC_VERSION' inc/$(PROJ).h
	@grep -H '^\.TH' $(MANPAGE)
	@grep -H '^Version:' README.md

# ---- installation -------------------------------------------------------------------------------
install: all
	install -d $(DESTDIR)$(BINDIR) $(DESTDIR)$(LIBDIR) $(DESTDIR)$(MANDIR)/man1 $(DESTDIR)$(DOCDIR)/docs
	install -m 755 $(BIN) $(DESTDIR)$(BINDIR)/
	install -m 644 $(RUNTIME) $(DESTDIR)$(LIBDIR)/
	install -m 644 $(MANPAGE) $(DESTDIR)$(MANDIR)/man1/
	install -m 644 README.md CHANGELOG.md LICENSE $(DESTDIR)$(DOCDIR)/
	install -m 644 docs/USAGE.md $(DESTDIR)$(DOCDIR)/docs/
	@echo "installed: $(DESTDIR)$(BINDIR)/$(PROJ)$(EXE), its run time in $(DESTDIR)$(LIBDIR),"
	@echo "the man page in $(DESTDIR)$(MANDIR)/man1 and the documents in $(DESTDIR)$(DOCDIR)"

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/$(PROJ)$(EXE)
	rm -f $(addprefix $(DESTDIR)$(LIBDIR)/,$(notdir $(RUNTIME)))
	rm -f $(DESTDIR)$(MANDIR)/man1/$(PROJ).1
	rm -f $(addprefix $(DESTDIR)$(DOCDIR)/,$(DOCS))
	-@rmdir $(DESTDIR)$(LIBDIR) $(DESTDIR)$(DOCDIR)/docs $(DESTDIR)$(DOCDIR) 2>/dev/null; true

# system-wide: PREFIX (default /usr/local) and DESTDIR are honoured
sysinstall: all
	$(MAKE) install PREFIX=$(SYSPREFIX)

sysuninstall:
	$(MAKE) uninstall PREFIX=$(SYSPREFIX)

clean:
	rm -rf $(BUILD) build-* bin bin-* dist tests/out
	rm -f tests/tone/v32synth_*.wav samples/logo/music/v32synth_*.wav

# make dist [DIST_OS=linux DIST_ARCH=x86_64]: a release zip, laid out for unpacking into
# <Program Files>/Vircon32/v32tools (or /usr/local/Vircon32/v32tools), like the other v32 tools:
#     V32BASIC[.exe]              the translator (stripped by the release workflow)
#     include/V32BASIC/           basrt.h, basrt.c: the run time (V32BASIC finds it here, beside itself)
#     LICENSE
#     docs/V32BASIC/              README.md, CHANGELOG.md, docs/USAGE.md
#     docs/V32BASIC/man/man1/     V32BASIC.1
# DISTKEEP=1 leaves the staging folder dist/ in place. It packs what is built and builds nothing.
DIST_OS   ?= $(shell uname -s | tr 'A-Z' 'a-z' | sed -e 's/^darwin$$/macos/' -e 's/^mingw.*/windows/' -e 's/^msys.*/windows/' -e 's/^ucrt.*/windows/' -e 's/^clang.*/windows/')
DIST_ARCH ?= $(shell uname -m | sed 's/^aarch64$$/arm64/;s/^amd64$$/x86_64/')
DISTZIP   ?= $(PROJ)-$(VERSION)-$(DIST_OS)-$(DIST_ARCH).zip

dist:
	@test -f $(BIN) || { echo "make dist: $(BIN) is not built (run make first)" >&2; exit 1; }
	@test -n "$(VERSION)" || { echo "make dist: no version in inc/$(PROJ).h" >&2; exit 1; }
	rm -rf dist $(DISTZIP)
	mkdir -p dist/include/$(PROJ) dist/docs/$(PROJ)/docs dist/docs/$(PROJ)/man/man1
	cp $(BIN) dist/
	cp $(RUNTIME) dist/include/$(PROJ)/
	cp LICENSE dist/
	cp README.md CHANGELOG.md dist/docs/$(PROJ)/
	cp docs/USAGE.md dist/docs/$(PROJ)/docs/
	cp $(MANPAGE) dist/docs/$(PROJ)/man/man1/
	cd dist && zip -qry $(abspath $(DISTZIP)) .
	@if [ -z "$(DISTKEEP)" ]; then rm -rf dist; fi
	@echo "built $(DISTZIP)"

# archive: a zip of the project beside it, named by the version's date (../V32BASIC-project-YYYYMMDD.zip)
archive: clean
	@rm -f $(ARCHIVE)
	@zip -qr $(ARCHIVE) . -x '.git' '.git/*' 'build/*' 'build-*/*' 'bin/*' 'dist/*' 'tests/out/*' '*.zip' '*.patch' '*.vbin' \
	    '*.o' '*~' '.*.sw[op]' '*.DS_Store' '*.tmp'
	@echo "wrote $(ARCHIVE)"

FORCE:

.PHONY: all check test mancheck version install uninstall sysinstall sysuninstall clean dist archive FORCE
