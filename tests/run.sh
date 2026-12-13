#!/bin/sh
# tests/run.sh -- builds each test and sample with v32basic, v32cc and v32as, runs it in
# v32sim and compares the text screen with tests/expected/NAME.txt.
#   V32CC, V32AS, V32SIM: the tools (default: from PATH)
#   UPDATE=1: write the expected files instead of comparing
set -u
here=$(cd "$(dirname "$0")" && pwd)
top=$(cd "$here/.." && pwd)
v32basic="$top/bin/v32basic"
V32CC=${V32CC:-v32cc}; V32AS=${V32AS:-v32as}; V32SIM=${V32SIM:-v32sim}
export V32CC V32AS
out="$here/out"
mkdir -p "$out" "$here/expected"
pass=0; fail=0

for tool in "$V32CC" "$V32AS" "$V32SIM"; do
    command -v "$tool" >/dev/null 2>&1 || { echo "run.sh: $tool not found (set V32CC, V32AS, V32SIM)"; exit 2; }
done

check() {   # NAME: compare $out/NAME.txt with expected/NAME.txt
    name=$1
    if [ "${UPDATE:-0}" = 1 ]; then
        cp "$out/$name.txt" "$here/expected/$name.txt"
        echo "updated $name"; pass=$((pass + 1)); return
    fi
    if cmp -s "$out/$name.txt" "$here/expected/$name.txt"; then
        echo "ok   $name"; pass=$((pass + 1))
    else
        echo "FAIL $name"; diff "$here/expected/$name.txt" "$out/$name.txt" | head -20; fail=$((fail + 1))
    fi
}

# run NAME SOURCE FRAMES [v32sim options...]
run() {
    name=$1; src=$2; frames=$3; shift 3
    if ! "$v32basic" "$src" -o "$out/$name.vbin" >"$out/$name.txt" 2>&1; then
        echo "FAIL $name (build)"; cat "$out/$name.txt"; fail=$((fail + 1)); return
    fi
    python3 -I "$here/mkcart.py" "$out/$name.vbin" "$out/$name.v32"
    "$V32SIM" -r -q --fast --max-frames="$frames" --console "$@" "$out/$name.v32" >"$out/$name.txt" 2>&1
    check "$name"
}

run classic   "$top/samples/classic.bas" 200
run guess     "$top/samples/guess.bas"   1500 --v32kbd=1 --kbd-sync --kbd-input="$top/samples/guess.keys"
run shapes    "$top/samples/shapes.bas"  200 --input='RIGHT@40-44,RIGHT@50-54,DOWN@70-74,B@120'
run features  "$here/features.bas"       300
run features2 "$here/features2.bas"      300
run features3 "$here/features3.bas"       200
run features4 "$here/features4.bas"       200
run features5 "$here/features5.bas"       200
run lowlevel  "$here/lowlevel.bas"        100
run runtime_error "$here/runtime_error.bas" 100

# sprites: a texture in the cartridge; the screen, then the draws of each sprite (texture:region)
if "$v32basic" "$here/sprites.bas" -o "$out/sprites.vbin" --rom-xml="$out/sprites.xml" >"$out/sprites.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/sprites.vbin" "$out/sprites.v32" "$here/gfx/sheet.png"; then
    "$V32SIM" -r -q --fast --max-frames=60 --console --frame-stats="$out/sprites.csv" --frame-stats-top=64 \
        "$out/sprites.v32" >"$out/sprites.txt" 2>"$out/sprites.err"
    grep -E '^\[frame-stats\] +[0-9]+:[0-9]+ ' "$out/sprites.err" | awk '{print "sprite", $2, "draws", $3}' |
        sort >>"$out/sprites.txt"
    grep -E 'rom type=|texture path=' "$out/sprites.xml" | sed 's/^ *//' >>"$out/sprites.txt"
fi
check sprites

if "$v32basic" "$top/samples/sprites.bas" -o "$out/spritesample.vbin" >"$out/spritesample.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/spritesample.vbin" "$out/spritesample.v32" "$top/samples/gfx/sheet.png"; then
    "$V32SIM" -r -q --fast --max-frames=200 --console --input='RIGHT@20-60,DOWN@60-90' \
        "$out/spritesample.v32" >"$out/spritesample.txt" 2>&1
fi
check spritesample

# options that change the output: no bounds checks must give the same screen
"$v32basic" --no-bounds-check "$here/features.bas" -o "$out/nb.vbin" && python3 -I "$here/mkcart.py" "$out/nb.vbin" "$out/nb.v32" &&
    "$V32SIM" -r -q --fast --max-frames=300 --console "$out/nb.v32" >"$out/nobounds.txt" 2>&1
cp "$here/expected/features.txt" "$here/expected/nobounds.txt" 2>/dev/null
check nobounds

# diagnostics
"$v32basic" "$here/compile_errors.bas" -o "$out/compile_errors.c" >"$out/compile_errors.txt" 2>&1
echo "exit $?" >>"$out/compile_errors.txt"
sed -i "s|$here/||" "$out/compile_errors.txt"
check compile_errors

"$v32basic" "$here/type_errors.bas" -o "$out/type_errors.c" >"$out/type_errors.txt" 2>&1
echo "exit $?" >>"$out/type_errors.txt"
sed -i "s|$here/||" "$out/type_errors.txt"
check type_errors

"$v32basic" "$here/meta_errors.bas" -o "$out/meta_errors.c" >"$out/meta_errors.txt" 2>&1
echo "exit $?" >>"$out/meta_errors.txt"
sed -i "s|$here/||" "$out/meta_errors.txt"
check meta_errors

# the C alone, then by hand through v32cc (what the docs show)
"$v32basic" "$top/samples/classic.bas" -o "$out/classic_by_hand.c" &&
    "$V32CC" --hosted -I "$top/lib/v32basic" "$out/classic_by_hand.c" -o "$out/classic_by_hand.asm" &&
    "$V32AS" "$out/classic_by_hand.asm" -o "$out/classic_by_hand.vbin" &&
    python3 -I "$here/mkcart.py" "$out/classic_by_hand.vbin" "$out/classic_by_hand.v32" &&
    "$V32SIM" -r -q --fast --max-frames=200 --console "$out/classic_by_hand.v32" >"$out/classic_by_hand.txt" 2>&1
cp "$here/expected/classic.txt" "$here/expected/classic_by_hand.txt" 2>/dev/null
check classic_by_hand

echo "$pass passed, $fail failed"
[ "$fail" = 0 ]
