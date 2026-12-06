#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Robutler
# SPDX-License-Identifier: Apache-2.0
"""Turn a configuration listing (.cfg) into a 76-bit bitstream (.bit) for this fabric, using the configuration map.

A listing has one line per setting; every setting it does not name stays 0:
  mux  <destination>  <select>  <source>   a multiplexer, by its destination wire; <source> must be input <select>
  lut  <LUT>          <table>              a truth table, as a number 0..15 (bit a is the output for address a,
                                           a = I1 * 2 + I0)
Blank lines, lines starting with # and the header lines (the format name, the part) are ignored.

usage: python3 make_bit.py LISTING.cfg OUT.bit [CONFIG_MAP]   (CONFIG_MAP defaults to ../src/demo/config_map.json)

The .bit file is 8 bytes "REDAFB01", the bit count as a little-endian 32-bit integer, the 32-byte SHA-256 of the fabric
spec (from the configuration map), then the bits: bit i is bit (i mod 8) of byte 44 + i // 8."""
import json
import os
import sys


def build(listing, cmap):
    muxes = {m["dst"]: m for m in cmap["muxes"]}
    luts = {l["bel"]: l for l in cmap["luts"]}
    bits = [0] * cmap["bits"]
    for n, line in enumerate(open(listing), 1):
        f = line.split()
        if not f or f[0].startswith("#") or f[0] == "part" or (len(f) == 1 and "/" in f[0]):
            continue  # blank, comment, or a header line (the format name, the part)
        if f[0] == "mux":
            dst, sel = f[1], int(f[2])
            m = muxes[dst]
            assert 0 <= sel < len(m["inputs"]), f"line {n}: {dst} has {len(m['inputs'])} inputs"
            if len(f) > 3:
                assert m["inputs"][sel] == f[3], f"line {n}: input {sel} of {dst} is {m['inputs'][sel]}, not {f[3]}"
            for w in range(m["width"]):
                bits[m["bit"] + w] = (sel >> w) & 1
        elif f[0] == "lut":
            l = luts[f[1]]
            t = int(f[2], 0)
            assert 0 <= t < 1 << (1 << l["k"]), f"line {n}: table {t} out of range"
            for a in range(1 << l["k"]):
                bits[l["bit"] + a] = (t >> a) & 1
        else:
            raise SystemExit(f"line {n}: unknown setting {f[0]!r}")
    return bits


def write(bits, spec_sha256, out):
    body = bytearray((len(bits) + 7) // 8)
    for i, b in enumerate(bits):
        body[i // 8] |= b << (i % 8)
    data = b"REDAFB01" + len(bits).to_bytes(4, "little") + bytes.fromhex(spec_sha256) + bytes(body)
    open(out, "wb").write(data)


if __name__ == "__main__":
    here = os.path.dirname(os.path.abspath(__file__))
    cm = sys.argv[3] if len(sys.argv) > 3 else os.path.join(here, "..", "src", "demo", "config_map.json")
    cmap = json.load(open(cm))
    bits = build(sys.argv[1], cmap)
    write(bits, cmap["spec_sha256"], sys.argv[2])
    print(f"{sys.argv[2]}: {len(bits)} bits, {sum(bits)} set: {''.join(map(str, bits))}")
