# Editing Variables

Your settings are variables in text files in `~/.config/compose`:

- `.env` has the [global variables](env-var-info.md), followed by the ones DockSTARTer2 uses for each app, such as its ports.
- `.env.app.<appname>` has the ones that the app itself reads. Each app you add has one of these files.

To change them, open **Configuration**, and then **Edit Global Variables** or **Configure Applications**. You can also go straight to a file from the command line:

```bash
ds2 --edit-global
ds2 --edit-app dozzle
```

[![The variables of Dozzle in the editor, with eight numbered parts](../assets/guide_editor.svg)](../assets/guide_editor.svg)

1. **The files**, with a tab for each. An app's `.env` tab only shows that app's part of the file.
2. **A mark** in front of each line you changed: `~` for a changed value, `+` for a new variable, `-` for one that will be deleted, `M` for one you moved and `!` for a mistake to fix before you can save.
3. **Refresh, help and close.**
4. **The layout.** The left icon switches between showing the files side by side and stacked, and the right one shows one file at a time.
5. **Close this file.** What you changed in it is kept. Click its tab to open it again.
6. **`INS` or `OVR`** says whether typing inserts characters or overwrites them. Click it, or press `Insert`, to switch.
7. **Save** writes all the files. Nothing changes before that.
8. **Refresh** sorts and lines up the files the way DockSTARTer2 saves them, and keeps your changes.

What you're on is explained in the line below the editor, and `F1` shows the app's page.

After you save, choose **Start All Applications** in the **Configuration** menu, or run `ds2 -c`, to restart the apps whose settings changed.

> Note: You can use any other text editor too. The files are read again each time you run `ds2 -c`.

## Picking a Value

Right-click a variable to pick from its usual values, or press `F2` on it to see them all with what they mean.

[![The values to pick from for the storage folder, with four numbered parts](../assets/guide_set_value.svg)](../assets/guide_set_value.svg)

1. Type a value, or
2. pick one. **Original Value** is what the variable had, and **Default Value** is what DockSTARTer2 suggests. It's called **System Value** if it was found on your system, such as your timezone.
3. **Done** goes back to the editor with the value, where you still have to save it.
4. **Reset** goes back to the value from before.

To change a single variable this way without opening the editor, run `ds2 --env-edit` with its name. **Done** then saves it:

```bash
ds2 --env-edit TZ
ds2 --env-edit DOZZLE__PORT_8080
```

## Adding a Variable

Press `Alt+A` in the editor.

[![Adding a variable for Dozzle, with four numbered parts](../assets/guide_add_variable.svg)](../assets/guide_add_variable.svg)

1. Type the name. In `.env`, an app's variables start with its name and two underscores, such as `DOZZLE__`.
2. Or start from one of these, for a variable that you use in your [override file](../overrides/introduction.md): **Environment**, **Port** and **Volume** are for the sections with those names, **IP Address** is for the address that a port is open on, and **Generic** is for anything else.
3. **Stock Variables** are the ones that DockSTARTer2 knows for any app, such as its container's name. Pick one that the app doesn't have yet.
4. **Create** adds it. If the variable is there already, this button is called **Go To** and takes you to it.

Which file a new variable belongs in depends on what it's for:

- To set something **in the app**, add it to `.env.app.<appname>`. The app gets every variable in that file.
- To use it **in your override file**, add it to `.env`. A variable there does nothing until something refers to it.

## Deleting a Variable

Press `Alt+D` on a line to mark it, and again to keep it after all. It's deleted when you save. A variable that comes with an app returns with its default value the next time your files are updated, so deleting one is a way to reset it.

## Keys in the Editor

| Key | What it does |
| --- | --- |
| `F2` | Shows the values to pick from |
| `Alt+A` | Adds a variable |
| `Alt+D` | Marks a variable to be deleted, or unmarks it |
| `Alt+↑` `Alt+↓` | Moves a variable that you added yourself up or down |
| `Alt+←` `Alt+→` | Goes to the previous or next file |
| `Alt+O` | Adds an empty line |
| `Ctrl+Z` `Ctrl+Y` | Undoes and redoes a change |
| `F5` | Refreshes the files |
| `F6` | Changes the layout |
| `F8` | Lets the arrow keys change how much room each file gets |
| `Alt+Q` | Closes the file you're in |

## Changing Variables from the Command Line

| Command | What it does |
| --- | --- |
| `ds2 --env-get TZ` | Shows a variable's value |
| `ds2 --env-set TZ=Europe/Paris` | Sets a variable |
| `ds2 --env-get dozzle:DOZZLE_LEVEL` | Shows a variable from `.env.app.dozzle`. The app's name goes in front for the other commands too |
| `ds2 --env-appvars-lines dozzle` | Shows all of an app's variables in `.env` |
| `ds2 -e` | Adds variables that are new in the app templates to your files, and sorts the files |
