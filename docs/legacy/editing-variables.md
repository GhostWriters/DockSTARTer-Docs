# Editing Variables in Legacy DockSTARTer

!!! warning "Legacy DockSTARTer"
    This page is about the original DockSTARTer, which you run with `ds`. For DockSTARTer2, see [Editing Variables](../basics/editing-variables.md).

Your settings are variables in text files in `~/.config/compose`:

- `.env` has the [global variables](../basics/env-var-info.md), followed by the ones DockSTARTer uses for each app, such as its ports.
- `.env.app.<appname>` has the ones that the app itself reads. Each app you add has one of these files.

To change them, open **Configuration**, and then **Edit Global Variables** or **Configure Applications**.

## In Short

To change a value, starting from the list of variables:

1. Highlight the variable and press `Enter`.
2. Press `→` twice to get to **Edit**, and then `Enter`.
3. Press `Ctrl+U` to empty the box, type the new value and press `Enter`.
4. Press `→` three times to get to **Done**, and then `Enter`.
5. Press `←` to get to **Save**, and then `Enter`.

Nothing is saved before the last step. With a mouse, click the variable and the buttons instead.

When you're done with your variables, choose **Start All Applications** in the **Configuration** menu, or run `ds -c`, to restart the apps whose settings changed.

## The List of Variables

[![The variables of Dozzle, with eight numbered parts](../assets/legacy_guide_variables.svg)](../assets/legacy_guide_variables.svg)

1. **The file** that the lines below it are in. An app's other files follow further down in the same list.
2. **Comments.** They come from DockSTARTer, and you can't change them here.
3. **The variables.** One that has its default value looks different from one that you changed.
4. **`<ADD VARIABLE>`** at the end of each file [adds a variable](#adding-a-variable) to it.
5. **What the variable is for.** This line always explains the one you're on.
6. **Select** opens the variable, to change its value.
7. **Remove** deletes the variable, after asking. One that comes with the app returns with its default value, so this is a way to reset it.
8. **Back** goes to your list of apps.

## Changing a Value

[![The value of a port being changed, with seven numbered parts](../assets/legacy_guide_value.svg)](../assets/legacy_guide_value.svg)

1. **The value it had, and the one it will get.** Here, the port is being changed from 8080 to 8081.
2. **Current Value** is what will be saved, whichever row you're on.
3. **Values to pick from.** **Default Value** is what DockSTARTer suggests, and **Original Value** is what the variable had. Some variables have more rows, such as **Enabled** and **Disabled**, or **System Value** for what DockSTARTer found on your computer.
4. **DELETE** deletes the variable.
5. **Select** copies the row you're on to **Current Value**. It doesn't save it.
6. **Edit** lets you type in the row you're on.
7. **Done** asks whether to save, and leaves.

> Note: In a small terminal window, this screen leaves out some of the text at the top. With fewer than about 30 rows, each value is on one line, and **Edit** opens a box to type in.

So there are two ways to set a value:

- **To pick one**, highlight its row and press `Enter`. It's now the current value.
- **To type one**, choose **Edit**. The cursor starts in front of the old value: press `End` to go to the end of it, or `Ctrl+U` to empty the box. Press `Enter` when you're done typing.

Values are usually in quotes. You need them if the value has spaces or special characters in it, as in `'/mnt/my media'`.

> Note: An empty box means that the variable will be deleted. For a variable with nothing in it, type two quotes: `''`

### Saving It

**Done** then asks you what to do:

[![The question whether to save, with two numbered parts](../assets/legacy_guide_save.svg)](../assets/legacy_guide_save.svg)

1. **Save** makes a [backup](../advanced/backups.md) of your files, writes the new value and returns to the list.
2. **Back** returns to the value, to go on editing.

**Back** is highlighted at first, so press `←` before `Enter`. If you only press `Enter`, you're back at the value and nothing is saved.

To leave without saving, pick **Original Value** and then choose **Done**. It tells you that the value hasn't changed, and **Done** leaves.

## Adding a Variable

Choose `<ADD VARIABLE>`. Which one you choose decides which file the new variable goes into:

- To set something **in the app**, use the one below `.env.app.<appname>`. The app gets every variable in that file.
- To use it **in your [override file](../overrides/introduction.md)**, use the one below `.env`. A variable there does nothing until something refers to it.

For `.env.app.<appname>` and for the global variables, you type the name and press `Enter`. For an app's part of `.env`, you put the name together on this screen:

[![Adding a variable for Dozzle, with seven numbered parts](../assets/legacy_guide_add_variable.svg)](../assets/legacy_guide_add_variable.svg)

1. **The name so far.**
2. **Any name.** In `.env`, an app's variables start with its name and two underscores, such as `DOZZLE__`.
3. **Names for your override file.** `ENVIRONMENT`, `PORT` and `VOLUME` are for the sections with those names, and `IP` is for the address that a port is open on.
4. **CLEAR INPUT** starts the name over.
5. **Select** is for **CLEAR INPUT**, and for the variables below it if there are any: the ones that DockSTARTer knows for any app, such as `__TAG`, and that this one doesn't have yet.
6. **Edit** lets you type the rest of the name in the row you're on.
7. **Done** asks whether to create the variable.

**Back** is highlighted at first here too, so press `←` to get to **Create**. After that, you set its value as [above](#changing-a-value).

## Without the Menus

You can use any text editor too, for example:

```bash
nano ~/.config/compose/.env
```

Or change single variables from the command line:

| Command | What it does |
| --- | --- |
| `ds --env-get TZ` | Shows a variable's value |
| `ds --env-set TZ=Europe/Paris` | Sets a variable |
| `ds --env-get dozzle:DOZZLE_LEVEL` | Shows a variable from `.env.app.dozzle`. The app's name goes in front for the other commands too |
| `ds --env-appvars-lines dozzle` | Shows all of an app's variables in `.env` |
| `ds -e` | Adds variables that are new in the app templates to your files, and sorts the files |
