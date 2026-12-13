#!/usr/bin/env python3
"""mkcart.py IN.vbin OUT.v32 -- wraps a VBIN in a V32 cartridge with no textures and
no sounds, enough for v32sim to run the tests. Real cartridges are made with packrom."""
import struct, sys

def main():
    if len(sys.argv) != 3:
        sys.exit("usage: mkcart.py IN.vbin OUT.v32")
    vbin = open(sys.argv[1], "rb").read()
    hdr = b"V32-CART" + struct.pack("<II", 1, 0) + b"v32basic test".ljust(64, b"\0")
    hdr += struct.pack("<II", 1, 0)            # ROM version and revision
    hdr += struct.pack("<II", 0, 0)            # textures, sounds
    prog = 128
    end = prog + len(vbin)
    hdr += struct.pack("<IIIIII", prog, len(vbin), end, 0, end, 0)
    hdr = hdr.ljust(128, b"\0")
    open(sys.argv[2], "wb").write(hdr + vbin)

main()
