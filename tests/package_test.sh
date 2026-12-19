#!/bin/sh
# usage: package_test.sh PACKAGE_DIR VERSION
# The release zip (make dist), unpacked into PACKAGE_DIR, as a user would have it: every file is
# there, the translator runs from there, names its version, finds the run time packed beside it
# (include/V32BASIC) and translates a program to C. With V32CC set (or v32cc in PATH) the C is
# also compiled against that run time.
unset V32BASIC_LIB   # the packed run time, not one named in the environment
[ $# -eq 2 ] || { echo "usage: package_test.sh PACKAGE_DIR VERSION" >&2; exit 2; }
P=$(cd "$1" && pwd) || exit 2
V=$2
if [ -f "$P/V32BASIC.exe" ]; then X=.exe; else X=; fi
T=$(mktemp -d "${TMPDIR:-/tmp}/v32bpkg.XXXXXX") || exit 2
trap 'rm -rf "$T"' EXIT
pass=0 fail=0
ok()  { pass=$((pass + 1)); }
bad() { fail=$((fail + 1)); echo "FAIL: $*"; }
there() { if [ -f "$P/$1" ]; then ok; else bad "missing from the package: $1"; fi; }

for f in V32BASIC$X LICENSE include/V32BASIC/basrt.h include/V32BASIC/basrt.c \
         docs/V32BASIC/README.md docs/V32BASIC/CHANGELOG.md docs/V32BASIC/docs/USAGE.md \
         docs/V32BASIC/man/man1/V32BASIC.1 \
         docs/V32BASIC/README.es.md docs/V32BASIC/README.fr.md docs/V32BASIC/docs/USAGE.es.md docs/V32BASIC/docs/USAGE.fr.md \
         docs/V32BASIC/man/es/man1/V32BASIC.1 docs/V32BASIC/man/fr/man1/V32BASIC.1; do
    there "$f"
done

out=$("$P/V32BASIC$X" --version 2>&1)
case "$out" in
    "V32BASIC $V") ok ;;
    *) bad "--version: wanted 'V32BASIC $V', got: $out" ;;
esac

# the run time it uses must be the packed one (V32BASIC_LIB unset, run from another folder)
cd "$T" || exit 2
rt=$("$P/V32BASIC$X" --print-runtime-dir 2>&1)
if [ -f "$rt/basrt.h" ] && cmp -s "$rt/basrt.h" "$P/include/V32BASIC/basrt.h"; then ok; else bad "--print-runtime-dir gave '$rt', not the packed include/V32BASIC"; fi

printf 'PRINT "HELLO"\nEND\n' >hello.bas
if "$P/V32BASIC$X" hello.bas >log 2>&1 && grep -q '#include "basrt.h"' hello.c; then ok
else bad "V32BASIC hello.bas"; cat log; fi

V32CC=${V32CC:-v32cc}
if command -v "$V32CC" >/dev/null 2>&1; then
    if "$P/V32BASIC$X" hello.bas -o hello.asm >log 2>&1 && [ -s hello.asm ]; then ok
    else bad "V32BASIC hello.bas -o hello.asm (with $V32CC)"; cat log; fi
else
    echo "package_test.sh: no v32cc: the C was not compiled"
fi

echo "package_test.sh: $pass passed, $fail failed"
[ "$fail" = 0 ]
