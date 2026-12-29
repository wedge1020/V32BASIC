#!/bin/sh
# tests/run.sh -- builds each test and sample with V32BASIC, v32cc and v32as, runs it in
# v32sim and compares the text screen with tests/expected/NAME.txt.
#   sh tests/run.sh [V32BASIC]: the translator to test (default: bin/V32BASIC, the build's)
#   V32CC, V32AS, V32SIM: the tools (default: from PATH, then the builds of the sibling folders
#     ../v32cc, ../v32as and ../v32sim, as v32tools lays the tools out under tools/)
#   OPTIONAL=1: when a tool (or python3) is missing, only translate the samples and tests to C,
#     say what was skipped and pass (make test; make check needs them all)
#   UPDATE=1: write the expected files instead of comparing
set -u
here=$(cd "$(dirname "$0")" && pwd)
top=$(cd "$here/.." && pwd)
basic=${1:-"$top/bin/V32BASIC"}
[ -f "$basic" ] || [ ! -f "$basic.exe" ] || basic="$basic.exe"
case "$basic" in /*) ;; */*) basic="$(pwd)/$basic" ;; esac
sibling() {   # NAME: NAME on PATH, else ../NAME/bin/NAME[.exe] beside this project, else NAME
    if command -v "$1" >/dev/null 2>&1; then echo "$1"; return; fi
    for f in "$top/../$1/bin/$1" "$top/../$1/bin/$1.exe"; do
        [ -f "$f" ] && [ -x "$f" ] && { (cd "$(dirname "$f")" && echo "$(pwd)/$(basename "$f")"); return; }
    done
    echo "$1"
}
V32CC=${V32CC:-$(sibling v32cc)}; V32AS=${V32AS:-$(sibling v32as)}; V32SIM=${V32SIM:-$(sibling v32sim)}
export V32CC V32AS
out="$here/out"
mkdir -p "$out" "$here/expected"
pass=0; fail=0

missing=
for tool in "$V32CC" "$V32AS" "$V32SIM" python3; do
    command -v "$tool" >/dev/null 2>&1 || missing="$missing $tool"
done
if [ -n "$missing" ]; then
    if [ "${OPTIONAL:-0}" != 1 ]; then
        echo "run.sh: not found:$missing (set V32CC, V32AS, V32SIM, or put them on PATH)"; exit 2
    fi
    # translation only: every sample and test program must become C (the tests of error
    # messages are left to the full run)
    for f in "$top"/samples/*.bas "$here"/*.bas; do
        n=$(basename "$f" .bas)
        case $n in compile_errors|include_errors|include_meta_errors|meta_errors|type_errors|\
                   synth_errors|synth_syntax|synth_notone|view_errors|view_type_errors|newstmt_errors|on_errors|tilemap_errors|tilemap_syntax|tilemap_use_errors) continue ;; esac
        if "$basic" "$f" -o "$out/$n.c" >"$out/$n.log" 2>&1; then pass=$((pass + 1))
        else fail=$((fail + 1)); echo "FAIL $n (translation)"; sed 's/^/    /' "$out/$n.log"; fi
    done
    echo "$pass translated, $fail failed; the cartridge tests were skipped (not found:$missing)"
    [ "$fail" -eq 0 ]; exit
fi

unhere() {   # FILE [g]: take the tests folder out of the paths in FILE (no sed -i: BSD sed differs)
    sed "s|$here/||${2-}" "$1" >"$1.tmp" && mv "$1.tmp" "$1"
}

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
    if ! "$basic" "$src" -o "$out/$name.vbin" >"$out/$name.txt" 2>&1; then
        echo "FAIL $name (build)"; cat "$out/$name.txt"; fail=$((fail + 1)); return
    fi
    python3 -I "$here/mkcart.py" "$out/$name.vbin" "$out/$name.v32"
    "$V32SIM" -r -q --fast --max-frames="$frames" --console "$@" "$out/$name.v32" >"$out/$name.txt" 2>&1
    check "$name"
}

# the same game with the keyboard on each port it may be on: it is found
for p in 1 2 3; do
    cp "$here/expected/guess.txt" "$here/expected/kbdport$p.txt" 2>/dev/null
    run kbdport$p "$top/samples/guess.bas" 1500 --v32kbd=$p --kbd-sync --kbd-input="$top/samples/guess.keys"
done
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
run subscript_low "$here/subscript_low.bas" 100
run data_read "$here/data_read.bas" 100
run subscript_erased "$here/subscript_erased.bas" 100
run subscript_2d "$here/subscript_2d.bas" 100
run include   "$here/include.bas"        100
# TILEMAP: the sums of the layers in the cartridge; the same from another folder's .c, and unchecked
run tilemap   "$here/tilemap.bas"         60
mkdir -p "$out/nocheck"
if "$basic" "$here/tilemap.bas" --no-bounds-check -o "$out/nocheck/tilemap.vbin" >"$out/tilemap_nocheck.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/nocheck/tilemap.vbin" "$out/tilemap_nocheck.v32"; then
    "$V32SIM" -r -q --fast --max-frames=60 --console "$out/tilemap_nocheck.v32" >"$out/tilemap_nocheck.txt" 2>&1
fi
check tilemap_nocheck

# sprites: a texture in the cartridge; the screen, then the draws of each sprite (texture:region)
if "$basic" "$here/sprites.bas" -o "$out/sprites.vbin" --rom-xml="$out/sprites.xml" --no-build-scripts >"$out/sprites.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/sprites.vbin" "$out/sprites.v32" "$here/gfx/sheet.png"; then
    "$V32SIM" -r -q --fast --max-frames=60 --console --frame-stats="$out/sprites.csv" --frame-stats-top=64 \
        "$out/sprites.v32" >"$out/sprites.txt" 2>"$out/sprites.err"
    grep -E '^\[frame-stats\] +[0-9]+:[0-9]+ ' "$out/sprites.err" | awk '{print "sprite", $2, "draws", $3}' |
        sort >>"$out/sprites.txt"
    grep -E 'rom type=|texture path=' "$out/sprites.xml" | sed 's/^ *//' >>"$out/sprites.txt"
fi
check sprites

if "$basic" "$top/samples/sprites.bas" -o "$out/spritesample.vbin" >"$out/spritesample.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/spritesample.vbin" "$out/spritesample.v32" "$top/samples/gfx/sheet.png"; then
    "$V32SIM" -r -q --fast --max-frames=200 --console --input='RIGHT@20-60,DOWN@60-90' \
        "$out/spritesample.v32" >"$out/spritesample.txt" 2>&1
fi
check spritesample

# a game's frame loop: DRAWTEXT, PADPRESSED, string space in a SUB called every frame; the screen,
# then the draws of the BIOS font's H and I (DRAWTEXT "HI" once a frame)
if "$basic" "$here/frameloop.bas" -o "$out/frameloop.vbin" >"$out/frameloop.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/frameloop.vbin" "$out/frameloop.v32"; then
    "$V32SIM" -r -q --fast --max-frames=3100 --console --input='A@10-30,A@40-50' --input2='START@60-61' \
        --frame-stats="$out/frameloop.csv" --frame-stats-top=64 "$out/frameloop.v32" >"$out/frameloop.txt" 2>"$out/frameloop.err"
    grep -E '^\[frame-stats\] +-1:7[23] ' "$out/frameloop.err" | awk '{print "glyph", $2, "draws", $3}' |
        sort >>"$out/frameloop.txt"
fi
check frameloop

# Make.sh and Make.bat: written beside the program with --rom-xml, with the options passed on;
# never over a script V32BASIC did not write; none with --no-build-scripts
bs="$out/buildscripts"
rm -rf "$bs"; mkdir -p "$bs/a/gfx" "$bs/a/sfx" "$bs/b/gfx"
cp "$here/sprites.bas" "$bs/a/game.bas"; cp "$here/gfx/sheet.png" "$bs/a/gfx/"
{
    printf 'CONST S = SOUNDFILE("sfx/beep.wav")\n'; cat "$here/sprites.bas"
} >"$bs/a/game.bas"; cp "$here/sfx/beep.wav" "$bs/a/sfx/"
cp "$here/sprites.bas" "$bs/b/game.bas"; cp "$here/gfx/sheet.png" "$bs/b/gfx/"
{
    ( cd "$bs/a" && "$basic" game.bas --no-bounds-check -o obj/game.vbin --rom-xml=obj/game.xml -g --tmp-words=4096 ) || echo "build a failed"
    ls "$bs/a" | tr '\n' ' '; echo
    grep -E '^"\$V32BASIC"|^v32as|^"\$(TEXCONV|SNDCONV|PACKROM)"' "$bs/a/Make.sh"
    tr -d '\r' <"$bs/a/Make.bat" | grep -E '^"%V32BASIC%"|^"%(TEXCONV|SNDCONV|PACKROM)%"'
    [ -x "$bs/a/Make.sh" ] && echo "Make.sh is executable"
    echo 'echo my own' >"$bs/b/Make.sh"
    ( cd "$bs/b" && "$basic" game.bas -o obj/game.vbin --rom-xml=obj/game.xml ) 2>&1 | sed "s|$bs/||"
    cat "$bs/b/Make.sh"
    rm -f "$bs/b/Make.sh" "$bs/b/Make.bat"
    ( cd "$bs/b" && "$basic" game.bas -o obj/game.vbin --rom-xml=obj/game.xml --no-build-scripts ) || echo "build b failed"
    ls "$bs/b" | tr '\n' ' '; echo
    # a script that V32BASIC wrote while it was still spelled v32basic is its own: replaced
    printf '#!/bin/bash\n# Generated by v32basic. Edit game.bas\necho old\n' >"$bs/b/Make.sh"
    ( cd "$bs/b" && "$basic" game.bas -o obj/game.vbin --rom-xml=obj/game.xml ) || echo "build b2 failed"
    head -n 2 "$bs/b/Make.sh" | cut -c1-30
} >"$out/buildscripts.txt" 2>&1
check buildscripts

# sound: a WAV in the cartridge; the screen, then how many times a channel started playing
if "$basic" "$here/sound.bas" -o "$out/sound.vbin" >"$out/sound.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/sound.vbin" "$out/sound.v32" "$here/sfx/beep.wav"; then
    "$V32SIM" -r -q --fast --max-frames=120 --console --frame-stats="$out/sound.csv" \
        "$out/sound.v32" >"$out/sound.txt" 2>"$out/sound.err"
    grep -E '^\[frame-stats\] spu\.plays ' "$out/sound.err" | awk '{print "spu.plays", $NF}' >>"$out/sound.txt"
fi
check sound

# V32SYNTH: '$TONE writes the waveforms beside the tone file (nestri, square, pulse25 in sound
# order); the screen, then how many notes the SPU started
if "$basic" "$here/synth.bas" -o "$out/synth.vbin" >"$out/synth.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/synth.vbin" "$out/synth.v32" "$here/tone/v32synth_nestri.wav" \
        "$here/tone/v32synth_square.wav" "$here/tone/v32synth_pulse25.wav"; then
    "$V32SIM" -r -q --fast --max-frames=300 --console --frame-stats="$out/synth.csv" \
        "$out/synth.v32" >"$out/synth.txt" 2>"$out/synth.err" </dev/null
    grep -E '^\[frame-stats\] spu\.plays ' "$out/synth.err" | awk '{print "spu.plays", $NF}' >>"$out/synth.txt"
fi
check synth

# V32SYNTH music and effects volumes: SYNTHNOTE holds voices 1, 8, 9 and 12 (SPU channels 4, 11,
# 12, 15) at volume 1; the screen, then their channel volumes whenever they change
if "$basic" "$here/volume.bas" -o "$out/volume.vbin" >"$out/volume.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/volume.vbin" "$out/volume.v32" "$here/tone/v32synth_square.wav"; then
    "$V32SIM" -r -q --fast --max-frames=60 --console --spu-trace="$out/volume.trace" \
        "$out/volume.v32" >"$out/volume.txt" 2>"$out/volume.err" </dev/null
    "$V32SIM" --trace-dump="$out/volume.trace" 2>/dev/null | python3 -I "$here/spuvol.py" 4 11 12 15 >>"$out/volume.txt"
fi
check volume

# VIEW PRINT and CLS 2: one scenario a run (the button held at the start picks it), the text screen of each;
# the Illegal function calls of VIEW PRINT and CLS, one a run
if "$basic" "$here/view.bas" -o "$out/view.vbin" >"$out/view.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/view.vbin" "$out/view.v32"; then
    for pick in none DOWN A B X Y L; do
        echo "-- $pick"
        if [ $pick = none ]; then in=; else in=--input=$pick@0-20; fi
        # shellcheck disable=SC2086
        "$V32SIM" -r -q --fast --max-frames=60 --console $in "$out/view.v32"
    done >"$out/view.txt" 2>&1
fi
check view
if "$basic" "$here/view_run_errors.bas" -o "$out/view_run_errors.vbin" >"$out/view_run_errors.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/view_run_errors.vbin" "$out/view_run_errors.v32"; then
    for pick in none LEFT RIGHT UP DOWN A B X; do
        echo "-- $pick"
        if [ $pick = none ]; then in=; else in=--input=$pick@0-20; fi
        # shellcheck disable=SC2086
        "$V32SIM" -r -q --fast --max-frames=60 --console $in "$out/view_run_errors.v32"
    done >"$out/view_run_errors.txt" 2>&1
fi
check view_run_errors

# '$PADKEYS: 'OFF': the same keys from gamepad 0 (--input) and a v32kbd keyboard on port 1; the default
# types the pad into INKEY$, OFF only the keyboard (the pad is still read with PAD)
for name in padkeys_on padkeys_off; do
    if "$basic" "$here/$name.bas" -o "$out/$name.vbin" >"$out/$name.txt" 2>&1 &&
        python3 -I "$here/mkcart.py" "$out/$name.vbin" "$out/$name.v32"; then
        "$V32SIM" -r -q --fast --max-frames=400 --console --v32kbd=1 --kbd-sync --kbd-input="$here/kbd/padkeys.keys" \
            --input='UP@20-24,A@40-44,B@60-64,X@80-84,RIGHT@100-102' "$out/$name.v32" >"$out/$name.txt" 2>&1
    fi
    check "$name"
done

# type-ahead: keys that arrive while the program only waits (VSYNC) are kept for INKEY$ and INPUT; pad
# presses made meanwhile are not turned into keys
if "$basic" "$here/typeahead.bas" -o "$out/typeahead.vbin" >"$out/typeahead.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/typeahead.vbin" "$out/typeahead.v32"; then
    "$V32SIM" -r -q --fast --max-frames=400 --console --v32kbd=1 --kbd-sync --kbd-input="$here/kbd/typeahead.keys" \
        --input='A@5-10,START@20-25,UP@30-35' "$out/typeahead.v32" >"$out/typeahead.txt" 2>&1
fi
check typeahead

# SELECT CASE: a jump table and the chain of comparisons give the same results; then how many C
# switch statements the translator wrote (the constant ones only)
if "$basic" "$here/selectcase.bas" -o "$out/selectcase.vbin" >"$out/selectcase.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/selectcase.vbin" "$out/selectcase.v32"; then
    "$V32SIM" -r -q --fast --max-frames=200 --console "$out/selectcase.v32" >"$out/selectcase.txt" 2>&1
    "$basic" "$here/selectcase.bas" -o "$out/selectcase.c" >/dev/null 2>&1
    echo "switch statements: $(grep -c 'switch (' "$out/selectcase.c")" >>"$out/selectcase.txt"
fi
check selectcase

# the memory card: card.bas saves on a blank card, then loads on the second run; card_errors.bas
# meets one error with no card, this card, a blank card and another game's card
python3 -I "$here/mkcart.py" --blank-card "$out/card.memc"
python3 -I "$here/mkcart.py" --blank-card "$out/blank.memc"
python3 -I -c 'import struct, sys; sig = b"".join(struct.pack("<I", ord(c)) for c in "ANOTHER GAME")
open(sys.argv[1], "wb").write(b"V32-MEMC" + sig + bytes(4 * 262144 - len(sig)))' "$out/foreign.memc"
cp "$out/foreign.memc" "$out/foreign.orig"
if "$basic" "$here/card.bas" -o "$out/card.vbin" >"$out/card.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/card.vbin" "$out/card.v32"; then
    for run in 1 2; do
        "$V32SIM" -r -q --fast --max-frames=60 --console -M "$out/card.memc" "$out/card.v32"
    done >"$out/card.txt" 2>&1
fi
check card
if "$basic" "$here/card_errors.bas" -o "$out/card_errors.vbin" >"$out/card_errors.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/card_errors.vbin" "$out/card_errors.v32"; then
    for card in "" "-M $out/card.memc" "-M $out/blank.memc" "-M $out/foreign.memc"; do
        # shellcheck disable=SC2086
        "$V32SIM" -r -q --fast --max-frames=30 --console $card "$out/card_errors.v32"
    done >"$out/card_errors.txt" 2>&1
    cmp -s "$out/foreign.memc" "$out/foreign.orig" || echo "another game's card was written" >>"$out/card_errors.txt"
fi
check card_errors

# CARDFILE$ and CARDFREE: a blank card (three files saved, one killed, then the error of CARDFILE$(0)),
# no card and another game's card (no files, no room)
python3 -I "$here/mkcart.py" --blank-card "$out/files.memc"
if "$basic" "$here/card_files.bas" -o "$out/card_files.vbin" >"$out/card_files.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/card_files.vbin" "$out/card_files.v32"; then
    {
        for run in 1 2 3; do
            echo "-- run $run"
            "$V32SIM" -r -q --fast --max-frames=30 --console -M "$out/files.memc" "$out/card_files.v32"
        done
        echo "-- no card"
        "$V32SIM" -r -q --fast --max-frames=30 --console "$out/card_files.v32"
        echo "-- another game's card"
        "$V32SIM" -r -q --fast --max-frames=30 --console -M "$out/foreign.memc" "$out/card_files.v32"
    } >"$out/card_files.txt" 2>&1
    cmp -s "$out/foreign.memc" "$out/foreign.orig" || echo "another game's card was written" >>"$out/card_files.txt"
fi
check card_files

# the catch sample: three coins caught, the best score saved, then loaded on the second game
python3 -I "$here/mkcart.py" --blank-card "$out/catch.memc"
if "$basic" "$top/samples/catch.bas" -o "$out/catch.vbin" >"$out/catch.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/catch.vbin" "$out/catch.v32" "$top/samples/gfx/sheet.png" \
        "$top/samples/sfx/coin.wav" "$top/samples/sfx/jump.wav"; then
    for run in 1 2; do
        "$V32SIM" -r -q --fast --max-frames=700 --console -M "$out/catch.memc" \
            --input='RIGHT@10-26,RIGHT@100-111,RIGHT@180-193' "$out/catch.v32"
    done >"$out/catch.txt" 2>&1
fi
check catch

# V32LOGO (samples/logo), typed from tests/logo/*.keys: the language, procedures, error messages, room
# for lists and words, pages on the memory card; then a procedure written and run with the gamepad alone
logo="$top/samples/logo"
if "$basic" "$logo/logo.bas" -o "$out/logo.vbin" >"$out/logo_language.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/logo.vbin" "$out/logo.v32" "$logo/gfx/shapes.png" \
        "$logo/music/v32synth_sine.wav" "$logo/music/v32synth_triangle.wav" \
        "$logo/music/v32synth_saw.wav" "$logo/music/v32synth_square.wav"; then
    python3 -I "$here/mkcart.py" --blank-card "$out/logo.memc"
    for t in language procedures errors room pages; do
        "$V32SIM" -r -q --fast --max-frames=8000 --console -M "$out/logo.memc" --v32kbd=1 --kbd-sync \
            --kbd-input="$here/logo/$t.keys" "$out/logo.v32" >"$out/logo_$t.txt" 2>&1
    done
    "$V32SIM" -r -q --fast --max-frames=900 --console --input="$(cat "$here/logo/gamepad.pad")" \
        "$out/logo.v32" >"$out/logo_gamepad.txt" 2>&1 </dev/null
fi
for t in language procedures errors room pages gamepad; do check "logo_$t"; done

# a BIOS may leave its own variables in RAM: the same screens with RAM full of junk at the start
# (v32sim 20261218-dev --dirty-ram; skipped with an older v32sim)
if "$V32SIM" --help 2>/dev/null | grep -q -- --dirty-ram; then
    for junk in 0xFFFFFFFF random; do
        "$V32SIM" -r -q --fast --max-frames=8000 --console --dirty-ram=$junk -M "$out/logo.memc" --v32kbd=1 --kbd-sync \
            --kbd-input="$here/logo/language.keys" "$out/logo.v32" >"$out/dirtyram.txt" 2>&1
        cp "$here/expected/logo_language.txt" "$here/expected/dirtyram.txt" 2>/dev/null
        check dirtyram
    done
fi

# options that change the output: no bounds checks must give the same screen
"$basic" --no-bounds-check "$here/features.bas" -o "$out/nb.vbin" && python3 -I "$here/mkcart.py" "$out/nb.vbin" "$out/nb.v32" &&
    "$V32SIM" -r -q --fast --max-frames=300 --console "$out/nb.v32" >"$out/nobounds.txt" 2>&1
cp "$here/expected/features.txt" "$here/expected/nobounds.txt" 2>/dev/null
check nobounds

# diagnostics
"$basic" "$here/compile_errors.bas" -o "$out/compile_errors.c" >"$out/compile_errors.txt" 2>&1
echo "exit $?" >>"$out/compile_errors.txt"
unhere "$out/compile_errors.txt"
check compile_errors

"$basic" "$here/type_errors.bas" -o "$out/type_errors.c" >"$out/type_errors.txt" 2>&1
echo "exit $?" >>"$out/type_errors.txt"
unhere "$out/type_errors.txt"
check type_errors

"$basic" "$here/meta_errors.bas" -o "$out/meta_errors.c" >"$out/meta_errors.txt" 2>&1
echo "exit $?" >>"$out/meta_errors.txt"
unhere "$out/meta_errors.txt"
check meta_errors

"$basic" "$here/include_errors.bas" -o "$out/include_errors.c" >"$out/include_errors.txt" 2>&1
echo "exit $?" >>"$out/include_errors.txt"
unhere "$out/include_errors.txt" g
check include_errors

"$basic" "$here/include_meta_errors.bas" -o "$out/include_meta_errors.c" >"$out/include_meta_errors.txt" 2>&1
echo "exit $?" >>"$out/include_meta_errors.txt"
unhere "$out/include_meta_errors.txt" g
check include_meta_errors

"$basic" "$here/synth_errors.bas" -o "$out/synth_errors.c" >"$out/synth_errors.txt" 2>&1
echo "exit $?" >>"$out/synth_errors.txt"
unhere "$out/synth_errors.txt" g
check synth_errors

"$basic" "$here/synth_syntax.bas" -o "$out/synth_syntax.c" >"$out/synth_syntax.txt" 2>&1
echo "exit $?" >>"$out/synth_syntax.txt"
unhere "$out/synth_syntax.txt" g
check synth_syntax

"$basic" "$here/synth_notone.bas" -o "$out/synth_notone.c" >"$out/synth_notone.txt" 2>&1
echo "exit $?" >>"$out/synth_notone.txt"
unhere "$out/synth_notone.txt" g
check synth_notone

"$basic" "$here/view_errors.bas" -o "$out/view_errors.c" >"$out/view_errors.txt" 2>&1
echo "exit $?" >>"$out/view_errors.txt"
unhere "$out/view_errors.txt"
check view_errors

"$basic" "$here/view_type_errors.bas" -o "$out/view_type_errors.c" >"$out/view_type_errors.txt" 2>&1
echo "exit $?" >>"$out/view_type_errors.txt"
unhere "$out/view_type_errors.txt"
check view_type_errors

# the screen kept in RAM: POINT, PAINT, GET, PUT, PALETTE
run screen_ram "$here/screen_ram.bas" 600
# error: a file opened FOR OUTPUT cannot be read
python3 -I "$here/mkcart.py" --blank-card "$out/newfiles.memc"
if "$basic" "$here/filemode.bas" -o "$out/filemode.vbin" >"$out/filemode.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/filemode.vbin" "$out/filemode.v32"; then
    "$V32SIM" -r -q --fast --max-frames=60 --console -M "$out/newfiles.memc" "$out/filemode.v32" >"$out/filemode.txt" 2>&1
fi
check filemode
# sequential files on a blank card
python3 -I "$here/mkcart.py" --blank-card "$out/newfiles.memc"
if "$basic" "$here/files.bas" -o "$out/files.vbin" >"$out/files.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/files.vbin" "$out/files.v32"; then
    "$V32SIM" -r -q --fast --max-frames=60 --console -M "$out/newfiles.memc" "$out/files.v32" >"$out/files.txt" 2>&1
fi
check files
# numbered CASE, INPUT$, the DOS arrows, STICK, STRIG, SOUND, PLAY (on SPU channel 3)
if "$basic" "$here/newstmts.bas" -o "$out/newstmts.vbin" >"$out/newstmts.txt" 2>&1 &&
    python3 -I "$here/mkcart.py" "$out/newstmts.vbin" "$out/newstmts.v32" "$here/tone/v32synth_nestri.wav" \
        "$here/tone/v32synth_square.wav" "$here/tone/v32synth_pulse25.wav" "$here/v32basic_tone.wav"; then
    "$V32SIM" -r -q --fast --max-frames=600 --console --v32kbd=1 --kbd-sync --kbd-input="$here/kbd/newstmts.keys" \
        --spu-trace="$out/newstmts.trace" "$out/newstmts.v32" >"$out/newstmts.txt" 2>&1
    "$V32SIM" --trace-dump="$out/newstmts.trace" | grep -c 'SPU_ChannelSpeed' | sed 's/^/notes and volume: speed writes /' >>"$out/newstmts.txt"
fi
check newstmts

"$basic" "$here/newstmt_errors.bas" -o "$out/newstmt_errors.c" >"$out/newstmt_errors.txt" 2>&1
echo "exit $?" >>"$out/newstmt_errors.txt"
unhere "$out/newstmt_errors.txt"
check newstmt_errors
"$basic" "$here/on_errors.bas" -o "$out/on_errors.c" >"$out/on_errors.txt" 2>&1
echo "exit $?" >>"$out/on_errors.txt"
unhere "$out/on_errors.txt"
check on_errors

for n in tilemap_errors tilemap_syntax tilemap_use_errors; do
    "$basic" "$here/$n.bas" -o "$out/$n.c" >"$out/$n.txt" 2>&1
    echo "exit $?" >>"$out/$n.txt"
    unhere "$out/$n.txt" g
    check $n
done

# the C alone, then by hand through v32cc (what the docs show)
"$basic" "$top/samples/classic.bas" -o "$out/classic_by_hand.c" &&
    "$V32CC" --hosted -I "$top/lib/V32BASIC" "$out/classic_by_hand.c" -o "$out/classic_by_hand.asm" &&
    "$V32AS" "$out/classic_by_hand.asm" -o "$out/classic_by_hand.vbin" &&
    python3 -I "$here/mkcart.py" "$out/classic_by_hand.vbin" "$out/classic_by_hand.v32" &&
    "$V32SIM" -r -q --fast --max-frames=200 --console "$out/classic_by_hand.v32" >"$out/classic_by_hand.txt" 2>&1
cp "$here/expected/classic.txt" "$here/expected/classic_by_hand.txt" 2>/dev/null
check classic_by_hand

echo "$pass passed, $fail failed"
[ "$fail" = 0 ]
