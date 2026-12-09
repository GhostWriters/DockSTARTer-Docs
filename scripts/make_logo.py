"""Builds the DockSTARTer2 logo files: the original logo plus a white "2" with a blue outline.

Usage: python make_logo.py <logo.png> <font file> <output folder> [variation name]
The variation name selects a style in a variable font, e.g. "Black Italic".
Needs Pillow and NumPy (pip install pillow numpy). Writes ds2-logo.png, ds2-wordmark.png and ds2-two.png.
The published files come from:
    python scripts/make_logo.py docs/assets/logo.png C:/Windows/Fonts/seguibli.ttf docs/assets
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

STROKE = 13  # outline width at the 307 px logo height
LETTER_GAP = 20  # closest distance from the 2's outline to the r
WORDMARK_LEFT = 376  # first column of the wordmark's "D"


def main():
    logo_path, font_path, out_dir = sys.argv[1:4]
    variation = sys.argv[4].encode() if len(sys.argv) > 4 else None
    logo = Image.open(logo_path).convert("RGBA")
    width, height = logo.size
    px = logo.load()

    # Cap height and baseline from the wordmark's "D" stem
    rows = [y for y in range(height) if any(px[x, y][3] > 128 for x in range(380, 400))]
    top, base = rows[0], rows[-1]
    cap = base - top + 1
    blue = px[390, (top + base) // 2][:3]
    right = max(x for x in range(width) for y in range(0, height, 2) if px[x, y][3] > 128)

    def load(size):
        font = ImageFont.truetype(font_path, size)
        if variation:
            font.set_variation_by_name(variation)
        return font

    # Size the font so the 2 is exactly cap height
    size = cap
    for _ in range(6):
        l, t, r, b = load(size).getbbox("2")
        size = max(8, round(size * cap / (b - t)))
    font = load(size)

    # The 2 on its own layer
    l, t, r, b = font.getbbox("2", stroke_width=STROKE)
    two = Image.new("RGBA", (r - l, b - t), (0, 0, 0, 0))
    ImageDraw.Draw(two).text(
        (-l, -t), "2", font=font, fill=(255, 255, 255, 255), stroke_width=STROKE, stroke_fill=blue + (255,)
    )
    glyph_bottom = font.getbbox("2")[3] - t
    y = base - glyph_bottom
    x = closest_x(np.array(logo)[..., 3] > 128, np.array(two)[..., 3] > 128, right, y)

    full = Image.new("RGBA", (x + two.width + 2, height), (0, 0, 0, 0))
    full.alpha_composite(logo)
    full.alpha_composite(two, (x, y))

    os.makedirs(out_dir, exist_ok=True)
    full.save(os.path.join(out_dir, "ds2-logo.png"))
    wordmark = full.crop((WORDMARK_LEFT, 0, full.width, height))
    wordmark = wordmark.crop(wordmark.getbbox())
    wordmark.save(os.path.join(out_dir, "ds2-wordmark.png"))
    two.save(os.path.join(out_dir, "ds2-two.png"))
    print(f"logo {full.size}, wordmark {wordmark.size}, two {two.size} at {(x, y)}")


def edge(mask):
    """Pixel positions on the mask's boundary, as (y, x) rows."""
    inner = mask.copy()
    inner[1:, :] &= mask[:-1, :]
    inner[:-1, :] &= mask[1:, :]
    inner[:, 1:] &= mask[:, :-1]
    inner[:, :-1] &= mask[:, 1:]
    return np.argwhere(mask & ~inner).astype(float)


def closest_x(logo_mask, two_mask, right, y):
    """Leftmost x for the 2 that keeps its outline LETTER_GAP from the wordmark."""
    near = logo_mask.copy()
    near[:, : right - two_mask.shape[1] - LETTER_GAP] = False
    logo_edge = edge(near)
    two_edge = edge(two_mask) + (y, 0)
    x = right + 1
    while True:
        d = two_edge + (0, x - 1) - logo_edge[:, None, :]
        if np.sqrt((d**2).sum(axis=2)).min() < LETTER_GAP - 0.01:
            return x
        x -= 1


if __name__ == "__main__":
    main()
