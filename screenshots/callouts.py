#!/usr/bin/env python3
"""Draws callouts on a screenshot: numbered hints around it, each with a line to
its place on the screen.

Usage: callouts.py <tape> <text> <png> <svg>

<text> is ntrecord's text output of the tape, <png> its screenshot of the same
screen. The SVG holds the screenshot, so it's one file. Comments in the tape say
what to point at, in the order of their numbers:

    # callout <side> "<hint>" <regex>
    # callout <side> "<hint>" <regex> ... <regex>

    side    where the hint goes: top, bottom, left or right. The nearest is best.
    hint    a few words; " | " starts a new line
    regex   finds the place, by the text of a screen row. A group in it is the
            place itself, <image> stands for a picture, such as the logo. With
            two of them, the hint is about all from the first to the second, and
            its line ends in a bracket.

The line goes straight to the place, or around the text in its way.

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

# The page shrinks a picture to its own width. All screenshots are drawn this
# wide, so that the hints are equally large on each page.
WIDTH = 930
FONT = 20
LINE_H = 24
RADIUS = 13
GAP = 8  # between a number and its hint
PAD = 14  # around the hints, and between two that are side by side
ROW_PAD = 10  # between two that are above each other, and on a side without any
REACH = 26  # from the screenshot to the numbers
DOT = 4.5
SPACE = 8, 6  # from a dot to its place, beside it and above or below it
BRACKET_SPACE = 5, 0
TICK = 7  # the ends of a bracket
INSET = 2  # keeps the brackets of neighboring rows apart
DETOUR = 144  # how far a line goes around text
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


def fail(message):
    sys.exit(f"callouts.py: {message}")


def text_width(text):
    return sum(WIDTHS.get(c, 556) for c in text) * FONT / 1000


class Screen:
    def __init__(self, png, text):
        with open(png, "rb") as file:
            self.png = file.read()
        width, height = struct.unpack(">II", self.png[16:24])
        self.zoom = WIDTH / width
        self.width, self.height = WIDTH, height * self.zoom
        self.columns, more_w = divmod(width - LEFT - RIGHT, CELL_W)
        count, more_h = divmod(height - TOP - BOTTOM, CELL_H)
        self.rows = read_rows(text, self.columns)
        if more_w or more_h or len(self.rows) > count:
            fail(f"{png} isn't framed as in settings.tape")
        # The text leaves out empty rows at the bottom.
        self.rows += [" " * self.columns] * (count - len(self.rows))

    def x(self, column):
        return (LEFT + column * CELL_W) * self.zoom

    def y(self, row):
        return (TOP + row * CELL_H) * self.zoom


def read_rows(path, columns):
    """Returns the last screen in the text output, a string of one character per cell
    for each row."""
    with open(path, encoding="utf-8") as file:
        screens = re.split("^\u2500{80}\n", file.read(), flags=re.MULTILINE)
    rows = []
    for line in screens[-2].splitlines():
        cells = ""
        for char in line:
            if unicodedata.category(char) in ("Mn", "Me", "Cf"):
                continue
            cells += IMAGE if char == IMAGE_CELL else char
            if unicodedata.east_asian_width(char) in "WF":
                cells += "\0"
        rows.append(cells.ljust(columns))
    return rows


class Callout:
    def __init__(self, number, side, hint, place):
        self.number, self.side = number, side
        self.lines = [line.strip() for line in hint.split("|")]
        self.patterns = place.split(" ... ")
        self.cells = None  # the place on the screen: left, top, and right and bottom after the last
        self.box = None  # the same in the picture, with some space around it
        self.way = 0.0  # where the line runs over the screen, along the hint's side
        self.turns = False  # whether it turns there to get to the place
        self.at = 0.0  # where the number is, along its side

    @property
    def upright(self):
        return self.side in ("left", "right")

    @property
    def before(self):
        return self.side in ("left", "top")

    @property
    def grouped(self):
        return len(self.patterns) > 1

    @property
    def in_row(self):
        """Whether it's about things next to each other, with the hint beside them."""
        return self.grouped and self.upright and self.cells[3] - self.cells[1] == 1

    @property
    def text_w(self):
        return max(text_width(line) for line in self.lines)

    @property
    def extent(self):
        """The room it takes along its side, before and after the number's middle."""
        if self.upright:
            half = max(RADIUS, len(self.lines) * LINE_H / 2)
            return half, half
        return RADIUS, RADIUS + GAP + self.text_w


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


def find(callout, rows, tape):
    """Returns the cells of the place."""
    left, top, right, bottom = len(rows[0]), len(rows), 0, 0
    y, end = 0, 0
    for pattern in callout.patterns:
        regex = re.compile(pattern.replace("<image>", IMAGE + "+"))
        match = regex.search(rows[y], end)
        while not match:
            y += 1
            if y == len(rows):
                fail(f"{tape}: hint {callout.number} ({' '.join(callout.lines)}): nothing on the screen matches {pattern}")
            match = regex.search(rows[y])
        start, end = match.span(1 if regex.groups else 0)
        left, top, right = min(left, start), min(top, y), max(right, end)
        while IMAGE in rows[y][start:end] and y + 1 < len(rows) and IMAGE in rows[y + 1][start:end]:
            y += 1
        bottom = y + 1
    return left, top, right, bottom


def is_text(cells):
    """Whether there's more than borders, shadows and scrollbars."""
    return any(not (c in " ▴▾" or "\u2500" <= c <= "\u259f") for c in cells)


def route(callout, rows):
    """Finds a way for the line that doesn't cover text, if there is one. Returns where
    it runs, in cells, and whether it turns there to get to the place."""
    left, top, right, bottom = callout.cells
    if callout.in_row:
        # Along the edge of the row, so its end is the bracket under the place, or over it.
        above, below = ("".join(row[left:right] for row in part) for part in (rows[:top][-1:], rows[bottom:][:1]))
        return (top if is_text(below) and not is_text(above) else bottom), False

    borders, size = "─━", CELL_H
    if not callout.upright:
        # A line down a column is one along a row of the screen on its side.
        rows = ["".join(column) for column in zip(*rows)]
        left, top, right, bottom = top, left, bottom, right
        borders, size = "│┃", CELL_W

    def run(row, start, end):
        """The cells that the line covers in this row, from the hint's side to its end."""
        return rows[row][:start] if callout.before else rows[row][end:]

    # Straight to the place, near its middle.
    middle = (top + bottom) / 2
    free = [row for row in range(top, bottom) if not is_text(run(row, left, right))]
    if {int(middle - 0.25), int(middle + 0.25)} <= set(free):
        return middle, False
    if free:
        return min((row + 0.5 for row in free), key=lambda way: abs(way - middle)), False

    # Along the nearest free row beside the place, and from there up or down to it.
    turn = (left + right) // 2
    for distance in range(1, DETOUR // size + 1):
        for row, between in ((bottom - 1 + distance, range(bottom, bottom + distance)), (top - distance, range(top - distance, top))):
            if not 0 < row < len(rows) - 1:
                continue
            beside = [row] if callout.upright else [row - 1, row, row + 1]
            if any(is_text(run(r, turn, turn)) for r in beside) or set(borders) & set(run(row, turn, turn)):
                continue
            if not is_text(rows[r][turn] for r in between):
                # On the far side of a row, so that the last bit isn't too short to see.
                away = 0.3 if callout.upright else 0
                return row + 0.5 + (away if row >= bottom else -away), True
    return middle, False


def place(callouts, length, tape):
    """Puts the hints of one side next to their lines, moved apart where they'd overlap."""
    if not callouts:
        return
    callouts.sort(key=lambda c: c.way)
    low, high, pad = (ROW_PAD, length - ROW_PAD, ROW_PAD) if callouts[0].upright else (0, length, PAD)
    edge = low
    for c in callouts:
        before, after = c.extent
        c.at = max(c.way, edge + before)
        edge = c.at + after + pad
    edge = high
    for c in reversed(callouts):
        before, after = c.extent
        c.at = min(c.at, edge - after)
        edge = c.at - before - pad
    if edge + pad < low - 0.5:
        fail(f"{tape}: the hints at the {callouts[0].side} don't fit")


def lines(callout, screen):
    """Returns the points of the line, from the number to the place, and of the
    bracket at its end."""
    left, top, right, bottom = callout.box
    start, end, length = screen.x(0), screen.x(screen.columns), screen.width
    if not callout.upright:
        left, top, right, bottom = top, left, bottom, right
        start, end, length = screen.y(0), screen.y(len(screen.rows)), screen.height
    way = callout.way
    if callout.before:
        near, far, inward = left, right, TICK
        line = [(-REACH, callout.at), (start - 4, way)]
    else:
        near, far, inward = right, left, -TICK
        line = [(length + REACH, callout.at), (end + 4, way)]
    bracket = []
    if callout.turns:
        middle = (left + right) / 2
        line += [(middle, way), (middle, bottom if way > bottom else top)]
    else:
        line.append((near, way))
        if callout.in_row:
            tick = way - TICK if way > (top + bottom) / 2 else way + TICK
            bracket = [(near, tick), (near, way), (far, way), (far, tick)]
        elif callout.grouped:
            top, bottom = top + INSET, bottom - INSET
            bracket = [(near + inward, top), (near, top), (near, bottom), (near + inward, bottom)]
    if callout.upright:
        return line, bracket
    return [(x, y) for y, x in line], [(x, y) for y, x in bracket]


def draw(callouts, screen):
    width, height = screen.width, screen.height
    band = {}
    for side in ("top", "bottom", "left", "right"):
        group = [c for c in callouts if c.side == side]
        if not group:
            band[side] = ROW_PAD
        elif side in ("left", "right"):
            band[side] = REACH + RADIUS + GAP + max(c.text_w for c in group) + PAD
        else:
            band[side] = REACH + max(len(c.lines) for c in group) * LINE_H / 2 + PAD

    total_w = band["left"] + width + band["right"]
    total_h = band["top"] + height + band["bottom"]
    hints = "; ".join(f"{c.number}: {' '.join(c.lines)}" for c in callouts)
    out = [
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{-band["left"]:.0f} {-band["top"]:.0f} {total_w:.0f} {total_h:.0f}"'
        f' width="{total_w / screen.zoom:.0f}" height="{total_h / screen.zoom:.0f}" role="img" aria-label="{escape(hints)}">',
        "<style>",
        f"text{{font:{FONT}px Helvetica,Arial,'Liberation Sans',sans-serif;fill:#fff}}",
        f".number{{font-weight:bold;font-size:{FONT - 3}px;fill:#000;text-anchor:middle}}",
        f".mark{{fill:none;stroke:{MARK};stroke-width:2.5;stroke-linejoin:round}}",
        ".edge{fill:none;stroke:#000;stroke-opacity:.4;stroke-width:5;stroke-linejoin:round}",
        f".mark .dot{{fill:{MARK};stroke:none}}",
        "</style>",
        f'<rect x="{-band["left"]:.0f}" y="{-band["top"]:.0f}" width="{total_w:.0f}" height="{total_h:.0f}" rx="10" fill="{FRAME}"/>',
        f'<image width="{width}" height="{height:.1f}" href="data:image/png;base64,{base64.b64encode(screen.png).decode()}"/>',
    ]
    for c in callouts:
        line, bracket = lines(c, screen)
        path = "".join("M" + "L".join(f"{x:.1f} {y:.1f}" for x, y in points) for points in (line, bracket) if points)
        shape = f'<path d="{path}"/>'
        if not c.grouped:
            shape += f'<circle class="dot" cx="{line[-1][0]:.1f}" cy="{line[-1][1]:.1f}" r="{DOT}"/>'
        x, y = line[0]
        out.append(f"<g><title>{escape(' '.join(c.lines))}</title>")
        out.append(f'<g class="edge">{shape}</g><g class="mark">{shape}</g>')
        out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{RADIUS}" fill="{MARK}"/>')
        out.append(f'<text class="number" x="{x:.1f}" y="{y + 6:.1f}">{c.number}</text>')
        anchor, text_x = ("end", x - RADIUS - GAP) if c.side == "left" else ("start", x + RADIUS + GAP)
        first = y + 7 - (len(c.lines) - 1) * LINE_H / 2
        for i, text in enumerate(c.lines):
            out.append(f'<text x="{text_x:.1f}" y="{first + i * LINE_H:.1f}" text-anchor="{anchor}">{escape(text)}</text>')
        out.append("</g>")
    out.append("</svg>")
    return "\n".join(out) + "\n"


def main():
    if len(sys.argv) != 5:
        sys.exit(__doc__)
    tape, text, png, svg = sys.argv[1:]
    screen = Screen(png, text)
    callouts = read_callouts(tape)
    for c in callouts:
        c.cells = left, top, right, bottom = find(c, screen.rows, tape)
        x, y = BRACKET_SPACE if c.grouped else SPACE
        c.box = (screen.x(left) - x, screen.y(top) - y, screen.x(right) + x, screen.y(bottom) + y)
        way, c.turns = route(c, screen.rows)
        c.way = screen.y(way) if c.upright else screen.x(way)
    for side in ("top", "bottom", "left", "right"):
        length = screen.height if side in ("left", "right") else screen.width
        place([c for c in callouts if c.side == side], length, tape)
    with open(svg, "w", encoding="utf-8", newline="\n") as file:
        file.write(draw(callouts, screen))


if __name__ == "__main__":
    main()
