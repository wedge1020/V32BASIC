#!/usr/bin/env python3
"""spuvol.py CHANNEL... < trace-dump text -- prints "frame N: volumes" for each frame in which the
volume of one of the SPU channels changed, the last one written in the frame, as 0.000..1.000.
tests/run.sh feeds it `v32sim --trace-dump` of the volume test's --spu-trace file."""
import re, struct, sys

want = [int(a) for a in sys.argv[1:]]
vol = {c: None for c in want}
sel = 0
frame = 0
shown = None
for line in sys.stdin:
    m = re.match(r"W 0x([0-9A-F]+) \w+ = 0x([0-9A-F]+)", line)
    if m:
        port, value = int(m.group(1), 16), int(m.group(2), 16)
        if port == 0x303:
            sel = value
        elif port == 0x30A and sel in vol:
            vol[sel] = struct.unpack("<f", struct.pack("<I", value))[0]
    elif line.startswith("F "):
        now = tuple(vol[c] for c in want)
        if now != shown and None not in now:
            print("frame %d:" % frame, " ".join("%.3f" % v for v in now))
            shown = now
        frame += 1
