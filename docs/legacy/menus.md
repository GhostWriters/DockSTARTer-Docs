# Using the Legacy Menus

> Note: This page is about the original DockSTARTer, which you run with `ds`. For DockSTARTer2, see [Using the Menus](../basics/menus.md).

Run `ds` by itself to open the menus. They work with the keyboard, and in most terminals you can click the items and the buttons too.

## The Screen

[![The main menu, with six numbered parts](../assets/legacy_guide_main.svg)](../assets/legacy_guide_main.svg)

1. **The name of the computer** (its hostname) that DockSTARTer is running on.
2. **The version of DockSTARTer.** A `*` in front means there is an update. To install it, choose **Update DockSTARTer**.
3. **The version of the app templates**, which works the same way.
4. **A menu item**, and what it does. Move to it with the arrow keys.
5. **Select** opens the highlighted item.
6. **Exit** leaves DockSTARTer. The other menus also have **Back**, which goes to the previous one.

## What's in the Menus

### Configuration

| Item | What it does |
| --- | --- |
| Full Setup | Takes you through the next three items, one after another |
| Edit Global Variables | Opens the settings that all your apps share, such as your timezone and folders. They are explained in [.env Variable Info](../basics/env-var-info.md) |
| Select Applications | Adds and removes apps. See [Choosing Apps](choosing-apps.md) |
| Configure Applications | Lists the apps you added, to edit the variables of each. See [Editing Variables](editing-variables.md) |
| Start All Applications | Creates your `docker-compose.yml`, gets newer images and starts the apps that are turned on, like `ds -c` |
| Stop All Applications | Asks whether to only stop your containers, or to remove them too (**Down**). Your settings and your apps' files stay either way |
| Prune Docker System | Removes the Docker resources that nothing uses, like `ds -p` |

### Install Dependencies

This installs Docker and the programs that DockSTARTer needs, like `ds -i`.

### Update DockSTARTer

This updates DockSTARTer and the app templates, like `ds -u`.

### Options

| Item | What it does |
| --- | --- |
| Display Engine | Chooses the program that draws the menus. See [Whiptail](#whiptail) |
| Choose Theme | Changes the colors, and then shows you an example of them |
| Display Options | Turns lines, borders, scrollbars and shadows on and off |
| Package Manager | Chooses the package manager that installs the dependencies. `<Autodetect>` finds the right one |

## Keys

| Key | What it does |
| --- | --- |
| `↑` `↓` `Page Up` `Page Down` `Home` `End` | Move in a list |
| A letter | Goes to the next item that starts with it |
| `←` `→` or `Tab` | Move between the buttons |
| `Space` | Marks the highlighted item, in a list with `[ ]` or `( )` in front of the items |
| `Enter` | Presses the highlighted button |
| `Esc` | Goes back. In the main menu, it leaves DockSTARTer |

In a list with `[ ]` or `( )`, such as the themes, `Enter` uses the item that is marked, not the one you're on. Press `Space` first to mark it.

## Whiptail

DockSTARTer draws its menus with a program called `dialog`, as in the pictures on these pages. If that isn't installed, it uses `whiptail`, which can only show two buttons. Some things are in a different place then:

| With `dialog` | With `whiptail` |
| --- | --- |
| **Exit** in every menu | Go **Back** to the main menu, and choose **Exit** there |
| **Edit**, to type a value | Choose `<CUSTOM VALUE>` in the list |
| **Remove**, to delete a variable | Open the variable, and choose **DELETE** in the list |

To choose between them, use **Display Engine** in the **Options** menu.

If the keys do nothing on a screen that `whiptail` draws, press `Tab` first, to get from the text to the list.
