# Using the Legacy Menus

!!! warning "Legacy DockSTARTer"
    This page is about the original DockSTARTer, which you run with `ds`. For DockSTARTer2, see [Using the Menus](../basics/menus.md).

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

DockSTARTer's menus were first drawn by a program called `whiptail`. In 2025 they moved to `dialog`, which the other pictures on these pages show. To get the `whiptail` menus back, use **Display Engine** in the **Options** menu, or run `ds --config-display-engine whiptail`. DockSTARTer also uses `whiptail` if `dialog` isn't installed.

This is the screen for [changing a value](editing-variables.md#changing-a-value) in `whiptail`:

[![The screen for a value in whiptail, with three numbered parts](../assets/legacy_guide_whiptail.svg)](../assets/legacy_guide_whiptail.svg)

1. **DELETE** deletes the variable. The list of variables has no **Remove** button for that.
2. **`<CUSTOM VALUE>`** lets you type a value, because there's no **Edit** button.
3. **Two buttons** are all that `whiptail` can show. So the other menus have no **Exit** either: go **Back** to the main menu, and choose **Exit** there.

Themes don't change the colors of `whiptail`, and of the **Display Options**, only **Large Buttons** is for it.
