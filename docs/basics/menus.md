# Using the Menus

Run `ds2` by itself to open the menus. Everything in them works with the keyboard and with the mouse, and `F1` or `?` shows help for whatever you're on.

## The Screen

[![The main menu and the Options icon's right-click menu, with eleven numbered parts](../assets/guide_main.svg)](../assets/guide_main.svg)

1. **The Options icon** opens the [Options](#options) menu from any screen. On a screen that you opened from there, another click takes you back to where you were. The icon is the DS logo if your terminal can show pictures, or else a small box.
2. **The Options icon's right-click menu**, which is open in the picture, goes straight to one of those screens, or changes the [session flags](#session-flags).
3. **The name of the computer** (its hostname) that DockSTARTer2 is running on, so you can tell sessions on different computers apart.
4. **The session flags** change how commands run until you exit. See [Session Flags](#session-flags).
5. **The name DockSTARTer2**, shown as a logo or as text, opens this site.
6. **The version of DockSTARTer2.** Click it to check for updates and install them. A `•` in front means there is an update. A `✓` means one is installed already, and clicking it restarts DockSTARTer2 with it.
7. **The version of the app templates**, which works the same way.
8. **The title bar icons**: `[?]` opens help and `[×]` closes the screen. Screens with settings also have `[↺]`, which undoes the changes you haven't saved.
9. **A menu item.** Click it, or move to it with the arrow keys and press `Enter`.
10. **What the item does.** This line always describes what you're on.
11. **The log.** Click it to see what DockSTARTer2 is doing. See [The Log and the Console](#the-log-and-the-console).

> Note: Click a picture on this site to see it in full size.

## What's in the Menus

### Configuration

| Item | What it does |
| --- | --- |
| Full Setup | Takes you through the next three items, one after another |
| Edit Global Variables | Opens the settings that all your apps share, such as your timezone and folders. They are explained in [.env Variable Info](env-var-info.md) |
| Select Applications | Adds and removes apps, and turns them on and off. See [Choosing Apps](choosing-apps.md) |
| Configure Applications | Lists the apps you added, to edit the variables of each. See [Editing Variables](editing-variables.md) |
| Start All Applications | Creates your `docker-compose.yml`, gets newer images and starts the apps that are turned on, like `ds2 -c` |
| Stop All Applications | Asks whether to only stop your containers, or to remove them too. Your settings and your apps' files stay either way |
| Prune Docker System | Removes the Docker resources that nothing uses, like [`ds2 -p`](command-line-usage.md#cleanup-unused-docker-resources) |

### Update

This updates DockSTARTer2 and the app templates, like `ds2 -u`.

### Options

| Item | What it does |
| --- | --- |
| Appearance | Changes the theme, the colors and how the menus look. See [Themes and Appearance](appearance.md) |
| Server | Lets you open the menus from another computer, over SSH or in a browser. See [SSH and Web Server](../advanced/server.md) |
| Flags | Changes the [session flags](#session-flags) |

## Keys

| Key | What it does |
| --- | --- |
| `↑` `↓` `Page Up` `Page Down` `Home` `End` | Move in a list |
| A letter | Goes to the next item that starts with it |
| `←` `→` | Move between the buttons, or along the status bar |
| `Enter` | Presses the highlighted button |
| `Space` | Ticks an item, or changes a setting |
| `Alt+←` `Alt+→` | Move between columns or tabs |
| `Tab` | Goes to the next part of the screen, `Shift+Tab` to the previous one |
| `Esc` | Goes back |
| `F1` or `?` | Opens help |
| `F3` | Opens the right-click menu of what you're on |
| `F9` | Goes to the icons in the title bar |
| `F10` | Opens and closes the log |
| `Alt+N` `Alt+P` | Move between the menu, the log and the status bar at the top |

`Ctrl` works in place of `Alt` wherever your terminal doesn't use the combination itself. The help on each screen lists the keys that only work there.

## Right-Click Menus

Right-click something, or press `F3`, to see what you can do with it. That works for apps, variables, menu items and text boxes, and for everything in the status bar, such as the Options icon.

[![The right-click menu of an app, with four numbered parts](../assets/guide_right_click.svg)](../assets/guide_right_click.svg)

1. **What a click does**, in words.
2. **More that you can do with it.** For an app: rename an instance, turn the app on or off, open its page on this site, or copy the link to that page.
3. **Copy and paste.** For an app, this copies its name or its description.
4. **Help** on what you clicked.

## The Log and the Console

The panel at the bottom shows DockSTARTer2's log. It can also be a console, where you run commands without leaving the menus. To turn it into one, set **Panel Mode** in [Appearance](appearance.md), or run:

```bash
ds2 --config-panel console
```

[![The console, with four numbered parts](../assets/guide_console.svg)](../assets/guide_console.svg)

1. Click the name of the panel, or press `F10`, to open and close it.
2. These arrows change its height. You can also drag its top edge.
3. The log, and what your commands print.
4. Type a command here, without the `ds2` in front, and press `Enter`.

| Panel Mode | What you get |
| --- | --- |
| None | No panel |
| Log | The log, which is the default |
| Console | The log, and a box to run DockSTARTer2's commands in |
| System Console | The same, and it also runs other programs: type `!` in front of a command, or `!!` to run it with `sudo` |

The System Console can only be turned on in Appearance. In a session [over SSH or in a browser](../advanced/server.md), it always asks for the `sudo` password, and only runs a list of common programs, such as `ls`, `cat` and `ping`.

## Session Flags

Click the `||` in the status bar, or open **Options** and then **Flags**. To change just one, right-click the `||`. The flags only last until you exit, and they are the same as these on the command line:

| Flag | On the command line | What it does |
| --- | --- | --- |
| VERBOSE | `-v`, `-vv` | Shows more output: level 1 adds details, and level 2 also shows the layers of Docker images |
| YES | `-y` | Answers yes to every question |
| FORCE | `-f` | Runs updates and similar steps even if they aren't needed |
| DEBUG | `-x` | Adds messages that help to find a problem in DockSTARTer2 itself |

## One Session at a Time

You can have DockSTARTer2 open more than once, but only one session at a time can change your settings. In the others, the items that would change something are marked with `×` until the first one is done, and commands that would change something stop with a message that says who is editing.

If you left a session open somewhere else, close it with:

```bash
ds2 --disconnect
```

Changes that weren't saved in that session are lost.
