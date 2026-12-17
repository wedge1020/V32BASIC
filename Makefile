# v32basic -- a QBasic-style BASIC to C translator for v32cc (Vircon32)
# The version: the V32BASIC_VERSION line of inc/v32basic.h is the single source. `make version`
# prints it and stamps it where it is repeated (the man page's .TH line, the README's Version
# line); `make version VERSION=YYYYMMDD-status` (or V=...) first rewrites it in the header.
# MANDATE is the man page's date (default: today). No `sed -i` (BSD sed differs).
VERSION := $(shell sed -n 's/^\#define[[:space:]]*V32BASIC_VERSION[[:space:]]*"\(.*\)".*/\1/p' inc/v32basic.h | head -n 1)
ifeq ($(origin V),command line)
  VERSION := $(V)
endif
MANDATE ?= $(shell LC_ALL=C date '+%B %-d, %Y')
# the date part (YYYYMMDD) of the version names the project archive
ARCHDATE = $(shell echo '$(VERSION)' | cut -c1-8)
ARCHIVE = ../v32basic-project-$(ARCHDATE).zip
CC ?= cc
CFLAGS ?= -O2 -g -Wall -Wextra -Wno-unused-parameter -Wno-sign-compare -std=gnu99
PREFIX ?= /usr/local

SRCS = src/util.c src/lex.c src/parse.c src/sema.c src/emit.c src/scripts.c src/main.c src/v32synth.c
OBJS = $(SRCS:src/%.c=build/%.o)

all: bin/v32basic

build/%.o: src/%.c inc/v32basic.h inc/v32synth.h
	@mkdir -p build
	$(CC) $(CFLAGS) -Iinc -c $< -o $@

bin/v32basic: $(OBJS)
	@mkdir -p bin
	$(CC) $(CFLAGS) $(OBJS) -o $@ -lm

# tests/run.sh needs v32cc, v32as and v32sim (V32CC, V32AS, V32SIM or PATH)
check: bin/v32basic
	sh tests/run.sh

version:
	@v='$(VERSION)'; \
	if [ -z "$$v" ]; then echo "make version: no V32BASIC_VERSION in inc/v32basic.h" >&2; exit 1; fi; \
	case "$$v" in *[!A-Za-z0-9._+-]*) echo "make version: '$$v' is not a valid version (letters, digits and . _ + - only)" >&2; exit 1 ;; esac
	@sed 's/^\(#define[[:space:]]*V32BASIC_VERSION[[:space:]]*\)"[^"]*"/\1"$(VERSION)"/' inc/v32basic.h > inc/v32basic.h.tmp && \
	    if cmp -s inc/v32basic.h inc/v32basic.h.tmp; then rm -f inc/v32basic.h.tmp; else mv inc/v32basic.h.tmp inc/v32basic.h; echo "stamped inc/v32basic.h"; fi
	@for f in man/man1/v32basic.1; do \
	    sed 's/^\(\.TH [^ ]* [^ ]*\) "[^"]*" "V32BASIC [^"]*"/\1 "$(MANDATE)" "V32BASIC $(VERSION)"/' "$$f" > "$$f.tmp" || exit 1; \
	    if cmp -s "$$f" "$$f.tmp"; then rm -f "$$f.tmp"; else mv "$$f.tmp" "$$f"; echo "stamped $$f"; fi; \
	done
	@sed 's/^Version: `[^`]*`/Version: `$(VERSION)`/' README.md > README.md.tmp && \
	    if cmp -s README.md README.md.tmp; then rm -f README.md.tmp; else mv README.md.tmp README.md; echo "stamped README.md"; fi
	@echo "V32BASIC $(VERSION)"
	@grep -H '^#define[[:space:]]*V32BASIC_VERSION' inc/v32basic.h
	@grep -H '^\.TH' man/man1/v32basic.1
	@grep -H '^Version:' README.md

install: bin/v32basic
	install -d $(DESTDIR)$(PREFIX)/bin $(DESTDIR)$(PREFIX)/lib/v32basic $(DESTDIR)$(PREFIX)/share/man/man1
	install -m 755 bin/v32basic $(DESTDIR)$(PREFIX)/bin/
	install -m 644 lib/v32basic/basrt.h lib/v32basic/basrt.c $(DESTDIR)$(PREFIX)/lib/v32basic/
	install -m 644 man/man1/v32basic.1 $(DESTDIR)$(PREFIX)/share/man/man1/

clean:
	rm -rf build bin tests/out
	rm -f tests/tone/v32synth_*.wav

# archive: a zip of the project beside it, named by the version's date (../v32basic-project-YYYYMMDD.zip)
archive: clean
	@rm -f $(ARCHIVE)
	@zip -qr $(ARCHIVE) . -x '.git' '.git/*' 'build/*' 'bin/*' 'tests/out/*' '*.zip' '*.patch' '*.vbin' \
	    '*.o' '*~' '.*.sw[op]' '*.DS_Store' '*.tmp'
	@echo "wrote $(ARCHIVE)"

.PHONY: all check version install clean archive
