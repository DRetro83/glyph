#!/usr/bin/env python3
"""The picture behind the stick's BIOS boot menu (isolinux), 640x480:
Glyph's dark background with scan lines, corner marks and GLYPH in pixel letters.
  make-splash.py palette.env out.png        (no extra Python packages needed)"""
import struct
import sys
import zlib
from pathlib import Path

W, H = 640, 480
pal = {}
for line in Path(sys.argv[1]).read_text().splitlines():
    if line.startswith("GLYPH_") and "=" in line:
        k, v = line.split("=", 1)
        v = v.strip().strip('"').lstrip("#")
        pal[k[6:].lower()] = tuple(int(v[i:i + 2], 16) for i in (0, 2, 4))
LO = pal.get("lo", (12, 11, 10))
PANEL = pal.get("panel", (26, 23, 20))
DIM = pal.get("dim", (168, 156, 136))
TEXT = pal.get("text", (230, 218, 196))
AMBER = pal.get("amber", (255, 179, 64))

FONT = {
    "G": ["01110", "10001", "10000", "10111", "10001", "10001", "01111"],
    "L": ["10000", "10000", "10000", "10000", "10000", "10000", "11111"],
    "Y": ["10001", "10001", "01010", "00100", "00100", "00100", "00100"],
    "P": ["11110", "10001", "10001", "11110", "10000", "10000", "10000"],
    "H": ["10001", "10001", "10001", "11111", "10001", "10001", "10001"],
}

px = [[LO if y % 4 else PANEL for x in range(W)] for y in range(H)]


def rect(x0, y0, x1, y1, c):
    for y in range(max(0, y0), min(H, y1)):
        row = px[y]
        for x in range(max(0, x0), min(W, x1)):
            row[x] = c


# corner marks, as on the desktop
m, L, t = 16, 26, 2
for cx, cy, dx, dy in ((m, m, 1, 1), (W - m, m, -1, 1), (m, H - m, 1, -1), (W - m, H - m, -1, -1)):
    rect(min(cx, cx + dx * L), cy - (t if dy < 0 else 0), max(cx, cx + dx * L), cy + (t if dy > 0 else 0), DIM)
    rect(cx - (t if dx < 0 else 0), min(cy, cy + dy * L), cx + (t if dx > 0 else 0), max(cy, cy + dy * L), DIM)

# GLYPH in pixel letters, near the top (the menu sits below it)
p = 8
word = "GLYPH"
w = len(word) * 6 * p - p
x = (W - w) // 2
y = 56
rect(x - 3 * p, y, x - 2 * p, y + p, AMBER)
for ch in word:
    for r, row in enumerate(FONT[ch]):
        for c, v in enumerate(row):
            if v == "1":
                rect(x + c * p, y + r * p, x + (c + 1) * p, y + (r + 1) * p, TEXT)
    x += 6 * p

raw = b"".join(b"\x00" + bytes(v for c in row for v in c) for row in px)
chunk = lambda t, d: struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d) & 0xffffffff)
Path(sys.argv[2]).write_bytes(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", W, H, 8, 2, 0, 0, 0))
                              + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))
