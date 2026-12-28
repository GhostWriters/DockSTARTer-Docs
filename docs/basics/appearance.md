# Themes and Appearance

You can change DockSTARTer2's theme, its colors and how its menus are drawn. Open **Options** and then **Appearance**, pick it from the [Options icon's right-click menu](menus.md#the-screen), or run `ds2 -M appearance`.

[![The appearance settings, with ten numbered parts](../assets/guide_appearance.svg)](../assets/guide_appearance.svg)

1. **Theme**, **Tint** and **Overrides** are three lists: the [themes](#themes), the [tints](#tints) and [single colors](#changing-a-single-color). In a smaller window, an arrow goes on to the ones that don't fit. If there's enough room, `[▥]` and `[▤]` show all three at once, side by side or stacked.
2. **Find** shows only the themes with the words you type.
3. **Load Defaults** has a theme also set the options that go with it, such as borders and shadows. Turn it off to keep yours.
4. **Connections** shows a tab for each way to open DockSTARTer2: in a terminal, [over SSH and in a browser](../advanced/server.md). Each has its own settings.
5. **Elements** shows a tab for the menus, for the output of commands inside the menus, and for commands you run outside of them. Each can have its own [tint](#tints).
6. **The themes.** Click one to try it: the preview shows it right away.
7. **Filters** narrow the list, for example to dark themes, or to your own.
8. **Options** change how the menus are drawn. See [Options](#options).
9. **Apply** saves your changes.
10. **The preview** shows how it will look.

If your terminal window is too small for the preview, press `Alt+Page Down` to show it and `Alt+Page Up` to go back.

## Themes

A theme sets the color and style of everything in the menus. DockSTARTer2 comes with more than a dozen.

| Command | What it does |
| --- | --- |
| `ds2 --theme-table` | Lists the themes with their descriptions |
| `ds2 --theme` | Shows the theme you're using |
| `ds2 --theme ZenFocus` | Applies a theme |
| `ds2 --theme ZenFocus web` | Applies it only in a browser. The others are `local`, for a terminal, and `ssh` |

You can add `local`, `ssh` or `web` to the other commands on this page too. Without one, they change all three.

## Tints

Themes are built on the 16 standard colors that every terminal has, so they look a little different in each terminal. A tint replaces those colors with a color scheme, such as Dracula, Gruvbox or Solarized, whatever your terminal uses.

There are several hundred, from the [tinted-theming](https://github.com/tinted-theming/schemes) project. DockSTARTer2 downloads them the first time you use one, or when you choose **Download schemes** in the **Tint** list.

| Command | What it does |
| --- | --- |
| `ds2 --tint-table gruvbox` | Lists the color schemes with a word in their names |
| `ds2 --tint gruvbox-dark` | Applies one |
| `ds2 --tint none:` | Goes back to your terminal's own colors |

The theme called **TintedTheming** is made for tints, and shows more of a scheme's colors than the others do.

### Changing a Single Color

The **Overrides** list replaces single colors, on top of the tint if there is one. This makes blue easier to read on a black background:

```bash
ds2 --ansi-override blue 5c5cff
```

Use `none` in place of the color to undo it.

## Options

| Option | What it changes |
| --- | --- |
| Borders, Large Buttons, Large Title Bars | Turning these off makes everything take less room, for a small window |
| Line Characters | Turn this off if lines and arrows show up as odd characters |
| Logo | Shows the name and the Options icon in the status bar as pictures, if your terminal can, or as text |
| Status Bar Size | How many rows the status bar has: one, two or three |
| Shadows, Shadow Level, Border Color | How the menus stand out from the background |
| Scrollbars, Spinners | Whether these are shown |
| Show Preview | Whether the preview on this screen is shown |
| Theme/Tint Layout, Tab Layout | Whether this screen's lists, and the files in the [editor](editing-variables.md), start side by side, stacked or one at a time |
| Menu Brackets, Line Number Brackets, Checkbox Brackets, Radio Brackets | Where brackets mark what you're on, or what is ticked |
| Dialog Title, Submenu Title, Panel Title | Whether titles are on the left or in the center |
| Panel Mode | What the panel at the bottom is: [the log or a console](menus.md#the-log-and-the-console) |
| Hyperlinks, Markdown Hyperlinks | Whether names, such as an app's, are links that you can click |
| Refresh Rate, Spinner Speed | How often the screen and the spinners are drawn, in milliseconds. A higher number is easier on a slow connection |

Each option also has a command, such as `ds2 --theme-no-shadows`. `ds2 --help --theme` lists them.

## Making Your Own Theme

Your own themes go in `~/.config/dockstarter2/user/themes`, and show up in the list with the others. Start from a copy of one that comes with DockSTARTer2:

```bash
ds2 --theme-extract DockSTARTer user: MyTheme
```

This creates `MyTheme.ds2theme` in that folder. Change it in a text editor, and then apply it:

```bash
ds2 --theme user:MyTheme
```

A theme file has these parts:

| Part | What it has |
| --- | --- |
| `[metadata]` | The theme's name, its description and who made it |
| `[palette]` | Names for the colors you use, so that you only have to change each in one place |
| `[styles]` | The color and style of each thing in the menus. Leave out what you don't want to change |
| `[defaults]` | The options that go with the theme, for **Load Defaults** |

`.TEMPLATE.ds2theme`, in the same folder, has every style there is, with what it's for and its default. DockSTARTer2 replaces that file when it starts, so work on a copy of it.

### Your Own Tints

Color schemes of your own go in `~/.config/dockstarter2/user/tints`. They are `.yaml` files in tinted-theming's [base16 or base24 format](https://github.com/tinted-theming/home/blob/main/styling.md), the same as the ones DockSTARTer2 downloads.
