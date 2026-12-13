"""Render the label brand mark (same geometry as inventory-web LabelMark/favicon) to PNG.

Pure stdlib: the mark is axis-aligned rectangles, so per-pixel coverage is exact.
Run: python tool/gen_brand_assets.py
"""
import struct
import zlib
from pathlib import Path

PAPER = (0xF7, 0xF7, 0xF4)
INK = (0x15, 0x15, 0x15)
STICKER = (0xFF, 0x5A, 0x1F)

# (x, y, w, h, color) in the 32-unit viewBox; stroke of the outer label drawn as two rects.
MARK = [
    (2, 5, 28, 22, INK),
    (4, 7, 24, 18, PAPER),
    (7, 10, 9, 9, INK),
    (9, 12, 2, 2, PAPER),
    (12, 15, 2, 2, PAPER),
    (19, 10, 6, 3, STICKER),
    (19, 16, 6, 2, INK),
    (7, 21, 18, 1.5, INK),
]


def overlap(a0, a1, b0, b1):
    return max(0.0, min(a1, b1) - max(a0, b0))


def render(size, mark_fraction, background):
    """background None = transparent. Mark occupies mark_fraction of the canvas, centered."""
    px = [[list(background or (0, 0, 0)) + [255 if background else 0] for _ in range(size)] for _ in range(size)]
    scale = size * mark_fraction / 32
    off = (size - 32 * scale) / 2
    for x, y, w, h, color in MARK:
        x0, y0 = off + x * scale, off + y * scale
        x1, y1 = x0 + w * scale, y0 + h * scale
        for py in range(int(y0), min(size, int(y1) + 1)):
            cy = overlap(py, py + 1, y0, y1)
            if not cy:
                continue
            row = px[py]
            for pxi in range(int(x0), min(size, int(x1) + 1)):
                a = cy * overlap(pxi, pxi + 1, x0, x1)
                if not a:
                    continue
                p = row[pxi]
                da = p[3] / 255
                oa = a + da * (1 - a)
                for c in range(3):
                    p[c] = round((color[c] * a + p[c] * da * (1 - a)) / oa) if oa else 0
                p[3] = round(oa * 255)
    return px


def write_png(path, px):
    size = len(px)
    raw = b''.join(b'\x00' + bytes(v for p in row for v in p) for row in px)

    def chunk(tag, data):
        return struct.pack('>I', len(data)) + tag + data + struct.pack('>I', zlib.crc32(tag + data) & 0xFFFFFFFF)

    png = b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', size, size, 8, 6, 0, 0, 0))
    png += chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b'')
    Path(path).write_bytes(png)
    print(path, len(png))


if __name__ == '__main__':
    out = Path(__file__).resolve().parent.parent / 'assets' / 'images'
    write_png(out / 'app-icon.png', render(1024, 0.78, PAPER))
    # Adaptive icon foreground must sit inside the 66% safe zone.
    write_png(out / 'app-icon-foreground.png', render(1024, 0.56, None))
    # Android 12 splash crops to a circle of ~2/3 the canvas.
    write_png(out / 'splash.png', render(1152, 0.45, None))
