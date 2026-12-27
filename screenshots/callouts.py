#!/usr/bin/env python3
"""Draws callouts on a screenshot: numbered hints around it, each with a line to
its place on the screen.

Usage: callouts.py <tape> <text> <png> <svg>

<text> is ntrecord's text output of the tape, <png> its screenshot of the same
screen. The SVG holds the screenshot, so it's one file. Comments in the tape say
what to point at, in the order of their numbers:

    # callout <side> "<hint>" <regex>

    side    where the hint goes: top, bottom, left or right
    hint    a few words; " | " starts a new line
    regex   finds the place, by the text of a screen row. A group in it is the
            place itself, <image> stands for a picture, such as the logo.

A regex that isn't on the screen is an error, so a hint can't point at the wrong
place after the screen has changed.
"""

import base64
import re
import struct
import sys
import unicodedata
from html import escape

# The frame that settings.tape has ntrecord draw around the cells.
CELL_W, CELL_H = 9, 18
LEFT, TOP = 15, 57
RIGHT, BOTTOM = 15, 15

FONT = 20
LINE_H = 24
RADIUS = 13
GAP = 8  # between a number and its hint
PAD = 14  # between hints, and around them
REACH = 20  # from the screenshot to the numbers
MARK = "#ff9f1a"
FRAME = "#2b2b2b"
IMAGE_CELL = "\U0010eeee"
IMAGE = "\ue000"

# Helvetica's widths in 1/1000 em, for the characters that aren't about 556 wide.
WIDTHS = dict.fromkeys(" !,./:;I[\\]ft", 278)
WIDTHS |= dict.fromkeys("'ijl|", 222) | dict.fromkeys('()-r"`', 340)
WIDTHS |= dict.fromkeys("cksvxyzJ", 500) | dict.fromkeys("FTZ", 611)
WIDTHS |= dict.fromkeys("ABEKPSVXY&", 667) | dict.fromkeys("CDHNRUw", 722)
WIDTHS |= dict.fromkeys("GOQ", 778) | dict.fromkeys("Mm", 833) | {"W": 944}


def text_width(text):
    return sum(WIDTHS.get(c, 556) for c in text) * FONT / 1000


class Callout:
    def __init__(self, number, side, hint, pattern):
        self.number, self.side, self.pattern = number, side, pattern
        self.lines = [line.strip() for line in hint.split("|")]
        self.box = None  # the place on the screenshot: left, top, right, bottom
        self.at = 0.0  # where the number is along its side

    @property
    def upright(self):
        return self.side in ("left", "right")

    @property
    def text_w(self):
        return max(text_width(line) for line in self.lines)

    @property
    def target(self):
        """The middle of the place, along the side the hint is on."""
        left, top, right, bottom = self.box
        return (top + bottom) / 2 if self.upright else (left + right) / 2

    @property
    def extent(self):
        """The room it takes along its side, before and after the number's middle."""
        if self.upright:
            half = max(RADIUS, len(self.lines) * LINE_H / 2)
            return half, half
        return RADIUS, RADIUS + GAP + self.text_w


def fail(message):
    sys.exit(f"callouts.py: {message}")


def read_callouts(tape):
    callouts = []
    with open(tape, encoding="utf-8") as file:
        for line in file:
            if not line.startswith("# callout "):
                continue
            match = re.fullmatch(r'# callout (top|bottom|left|right) "([^"]+)" (.+)', line.strip())
            if not match:
                fail(f"{tape}: can't read: {line.strip()}")
            callouts.append(Callout(len(callouts) + 1, *match.groups()))
    if not callouts:
        fail(f"{tape} has no callouts")
    return callouts


def read_screen(path):
    """Returns the last screen in the text output, a string of one character per cell
    for each row."""
    with open(path, encoding="utf-8") as file:
        screens = file.read().split("\u2500" * 80 + "\n")
    rows = []
    for line in screens[-2].splitlines():
        cells = ""
        for char in line:
            if unicodedata.category(char) in ("Mn", "Me", "Cf"):
                continue
            cells += IMAGE if char == IMAGE_CELL else char
            if unicodedata.east_asian_width(char) in "WF":
                cells += "\0"
        rows.append(cells)
    return rows


def find(callout, rows, tape):
    pattern = re.compile(callout.pattern.replace("<image>", IMAGE + "+"))
    for y, row in enumerate(rows):
        match = pattern.search(row)
        if not match:
            continue
        start, end = match.span(1 if pattern.groups else 0)
        last = y
        while IMAGE in row[start:end] and IMAGE in rows[last + 1][start:end]:
            last += 1
        return (LEFT + start * CELL_W, TOP + y * CELL_H, LEFT + end * CELL_W, TOP + (last + 1) * CELL_H)
    return fail(f"{tape}: hint {callout.number} ({' '.join(callout.lines)}): nothing on the screen matches {callout.pattern}")


def place(callouts, low, high, tape):
    """Puts the hints of one side next to their places, moved apart where they'd overlap."""
    if not callouts:
        return
    callouts.sort(key=lambda c: c.target)
    edge = low
    for c in callouts:
        before, after = c.extent
        c.at = max(c.target, edge + before)
        edge = c.at + after + PAD
    edge = high
    for c in reversed(callouts):
        before, after = c.extent
        c.at = min(c.at, edge - after)
        edge = c.at - before - PAD
    if edge + PAD < low - 0.5:
        fail(f"{tape}: the hints at the {callouts[0].side} don't fit")


def draw(callouts, png, size):
    width, height = size
    sides = {side: [c for c in callouts if c.side == side] for side in ("top", "bottom", "left", "right")}
    band = dict.fromkeys(sides, 0.0)
    for side, group in sides.items():
        if group and side in ("left", "right"):
            band[side] = REACH + RADIUS + GAP + max(c.text_w for c in group) + PAD
        elif group:
            band[side] = REACH + max(len(c.lines) for c in group) * LINE_H / 2 + PAD

    total_w = band["left"] + width + band["right"]
    total_h = band["top"] + height + band["bottom"]
    hints = "; ".join(f"{c.number}: {' '.join(c.lines)}" for c in callouts)
    out = [
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{-band["left"]:.0f} {-band["top"]:.0f} {total_w:.0f} {total_h:.0f}"'
        f' width="{total_w:.0f}" height="{total_h:.0f}" role="img" aria-label="{escape(hints)}">',
        "<style>",
        f"text{{font:{FONT}px Helvetica,Arial,'Liberation Sans',sans-serif;fill:#fff}}",
        f".number{{font-weight:bold;font-size:{FONT - 3}px;fill:#000;text-anchor:middle}}",
        f".mark{{fill:none;stroke:{MARK};stroke-width:2.5}}",
        ".edge{fill:none;stroke:#000;stroke-opacity:.4;stroke-width:5}",
        "</style>",
        f'<rect x="{-band["left"]:.0f}" y="{-band["top"]:.0f}" width="{total_w:.0f}" height="{total_h:.0f}" rx="10" fill="{FRAME}"/>',
        f'<image width="{width}" height="{height}" href="data:image/png;base64,{base64.b64encode(png).decode()}"/>',
    ]
    for c in callouts:
        left, top, right, bottom = (c.box[0] - 5, c.box[1] - 2, c.box[2] + 5, c.box[3] + 2)
        middle_x, middle_y = (left + right) / 2, (top + bottom) / 2
        if c.side == "top":
            number, end = (c.at, -REACH), (middle_x, top)
        elif c.side == "bottom":
            number, end = (c.at, height + REACH), (middle_x, bottom)
        elif c.side == "left":
            number, end = (-REACH, c.at), (left, middle_y)
        else:
            number, end = (width + REACH, c.at), (right, middle_y)
        x, y = number
        shape = (
            f'<path d="M{x:.1f} {y:.1f}L{end[0]:.1f} {end[1]:.1f}"/>'
            f'<rect x="{left:.1f}" y="{top:.1f}" width="{right - left:.1f}" height="{bottom - top:.1f}" rx="5"/>'
        )
        out.append(f"<g><title>{escape(' '.join(c.lines))}</title>")
        out.append(f'<g class="edge">{shape}</g><g class="mark">{shape}</g>')
        out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{RADIUS}" fill="{MARK}"/>')
        out.append(f'<text class="number" x="{x:.1f}" y="{y + 6:.1f}">{c.number}</text>')
        anchor, text_x = ("end", x - RADIUS - GAP) if c.side == "left" else ("start", x + RADIUS + GAP)
        first = y + 7 - (len(c.lines) - 1) * LINE_H / 2
        for i, line in enumerate(c.lines):
            out.append(f'<text x="{text_x:.1f}" y="{first + i * LINE_H:.1f}" text-anchor="{anchor}">{escape(line)}</text>')
        out.append("</g>")
    out.append("</svg>")
    return "\n".join(out) + "\n"


def main():
    if len(sys.argv) != 5:
        sys.exit(__doc__)
    tape, text, png_path, svg = sys.argv[1:]
    with open(png_path, "rb") as file:
        png = file.read()
    width, height = struct.unpack(">II", png[16:24])
    rows = read_screen(text)
    if height != TOP + len(rows) * CELL_H + BOTTOM:
        fail(f"{png_path} isn't framed as in settings.tape")

    callouts = read_callouts(tape)
    for c in callouts:
        c.box = find(c, rows, tape)
    for side in ("top", "bottom", "left", "right"):
        group = [c for c in callouts if c.side == side]
        high = height if side in ("left", "right") else width
        place(group, 0, high, tape)
    with open(svg, "w", encoding="utf-8", newline="\n") as file:
        file.write(draw(callouts, png, (width, height)))


if __name__ == "__main__":
    main()
