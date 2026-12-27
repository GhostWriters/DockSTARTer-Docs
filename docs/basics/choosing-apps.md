# Choosing Apps

Open **Configuration** and then **Select Applications**, or run `ds2 -S`. The list has every app that DockSTARTer2 comes with, and your own [user templates](../advanced/user-templates.md).

[![Select Applications, with seven numbered parts](../assets/guide_app_select.svg)](../assets/guide_app_select.svg)

1. **Add.** Tick this to add the app and its variables to your `.env` files. Untick it to remove the app and its variables.
2. **Enable.** Ticked, the app runs. Unticked, it stays added and keeps its settings, but it doesn't run.
3. **Instances.** Click the arrow to add more copies of the same app. See [Adding Instances of an App](#adding-instances-of-an-app).
4. **The app's name.** Click it to open the app's page on this site.
5. **Reset, help and close.**
6. **Apply** saves your changes. Nothing changes before that.
7. **Reset** undoes the changes you haven't applied.

Ticking **Add** ticks **Enable** too. A mark on the left shows what will change: `+` for an app that will be added, `-` for one that will be removed, `E` for one that will be turned on and `D` for one that will be turned off.

An `r` marks an app that isn't added, but still has variables in your files.

Applying only changes your files. To start the apps, choose **Start All Applications** in the **Configuration** menu, or run:

```bash
ds2 -c
```

## Adding Instances of an App

An instance is another copy of an app, with its own container, settings and config folder. You can add as many as you like. For example, Radarr can have one for 4K movies and one for anime.

[![The instances of Radarr, with five numbered parts](../assets/guide_instances.svg)](../assets/guide_instances.svg)

1. **The arrow** shows and hides the app's instances.
2. **The mark** shows that this one will be added and turned on.
3. **An instance**, which you add and turn on like an app.
4. **Add instance**: press `Space` or click it, type a name and press `Enter`.
5. **Apply** saves your changes.

A name can have letters and digits. The instance above is called `4K`, so the app is `radarr__4k` in commands, and its variables start with `RADARR__4K__`:

```bash
RADARR__4K__ENABLED='true'
RADARR__4K__PORT_7878='7879'
```

Two instances can't use the same port, so give each its own, as above. Their config folders are separate already: `~/.config/appdata/radarr__4k` for this one.

Press `F2` on an instance to rename it. That only works until you apply, because its variables and its config folder have its name.

## On the Command Line

| Command | What it does |
| --- | --- |
| `ds2 -a radarr` | Adds an app. For an instance, use `ds2 -a radarr__4k` |
| `ds2 -r radarr` | Removes an app and its variables |
| `ds2 --status-disable radarr` | Turns an app off, and keeps its settings |
| `ds2 --status-enable radarr` | Turns it back on |
| `ds2 -l` | Lists every app |
| `ds2 --list-enabled` | Lists the apps that are turned on |
| `ds2 --man radarr` | Shows the app's page in the terminal |
