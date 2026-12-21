# Shared by every tape: a 156x56 grid in a window frame, 1434x1080 in all at
# font size 15 (9x18 cells), and DS2's ANSI palette (xterm's defaults, as in
# DS2's colorutil.go).
# Width:  156*9 + 2*(Padding+Margin) = 1404 + 30 = 1434
# Height: 56*18 + WindowBarSize + 2*(Padding+Margin) = 1008 + 42 + 30 = 1080
# Padding 7 keeps the 10 px corners clear of the grid. Fewer columns than a
# 16:9 frame make the text bigger on the site; long editor lines wrap.
Set Shell bash
Set FontSize 15
Set Columns 156
Set Rows 56
Set WindowBar Colorful
Set WindowBarSize 42
Set Padding 7
Set Margin 8
Set MarginFill "#2b2b2b"
Set BorderRadius 10
Set TypingSpeed 0ms
Set WaitTimeout 60s
Set Theme {
  "name": "DockSTARTer2 ANSI",
  "black": "#000000", "red": "#cd0000", "green": "#00cd00", "yellow": "#cdcd00",
  "blue": "#0000ee", "magenta": "#cd00cd", "cyan": "#00cdcd", "white": "#e5e5e5",
  "brightBlack": "#7f7f7f", "brightRed": "#ff0000", "brightGreen": "#00ff00", "brightYellow": "#ffff00",
  "brightBlue": "#5c5cff", "brightMagenta": "#ff00ff", "brightCyan": "#00ffff", "brightWhite": "#ffffff",
  "background": "#000000", "foreground": "#e5e5e5", "cursor": "#ffffff"
}
