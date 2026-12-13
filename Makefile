# v32basic -- a QBasic-style BASIC to C translator for v32cc (Vircon32)
VERSION = 20261213-dev
CC ?= cc
CFLAGS ?= -O2 -g -Wall -Wextra -Wno-unused-parameter -Wno-sign-compare -std=gnu99
PREFIX ?= /usr/local

SRCS = src/util.c src/lex.c src/parse.c src/sema.c src/emit.c src/main.c
OBJS = $(SRCS:src/%.c=build/%.o)

all: bin/v32basic

build/%.o: src/%.c inc/v32basic.h
	@mkdir -p build
	$(CC) $(CFLAGS) -Iinc -c $< -o $@

bin/v32basic: $(OBJS)
	@mkdir -p bin
	$(CC) $(CFLAGS) $(OBJS) -o $@ -lm

# tests/run.sh needs v32cc, v32as and v32sim (V32CC, V32AS, V32SIM or PATH)
check: bin/v32basic
	sh tests/run.sh

version:
	@echo $(VERSION)

install: bin/v32basic
	install -d $(DESTDIR)$(PREFIX)/bin $(DESTDIR)$(PREFIX)/lib/v32basic $(DESTDIR)$(PREFIX)/share/man/man1
	install -m 755 bin/v32basic $(DESTDIR)$(PREFIX)/bin/
	install -m 644 lib/v32basic/basrt.h lib/v32basic/basrt.c $(DESTDIR)$(PREFIX)/lib/v32basic/
	install -m 644 man/man1/v32basic.1 $(DESTDIR)$(PREFIX)/share/man/man1/

clean:
	rm -rf build bin tests/out

.PHONY: all check version install clean
