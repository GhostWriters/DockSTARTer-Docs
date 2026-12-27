# Choosing Apps in Legacy DockSTARTer

!!! warning "Legacy DockSTARTer"
    This page is about the original DockSTARTer, which you run with `ds`. For DockSTARTer2, see [Choosing Apps](../basics/choosing-apps.md).

Open **Configuration** and then **Select Applications**, or run `ds -S`. The list has every app that DockSTARTer comes with, and your own [user templates](../advanced/user-templates.md).

[![Select Applications, with six numbered parts](../assets/legacy_guide_app_select.svg)](../assets/legacy_guide_app_select.svg)

1. **A ticked app.** Press `Space` to tick an app or to untick it.
2. **Where you are.** Move with the arrow keys, or press a letter to go to the next app that starts with it.
3. **There is more below.** The number on the right shows how far down the list you are.
4. **Done** adds the apps you ticked to your `.env` files, and removes the ones you unticked.
5. **Cancel** goes back without changing anything.
6. **Exit** leaves DockSTARTer without changing anything.

Done only changes your files. To start the apps, choose **Start All Applications** in the **Configuration** menu, or run:

```bash
ds -c
```

> Note: Unticking an app removes its variables when you press **Done**, without asking first. Its config folder stays, and DockSTARTer makes a [backup](../advanced/backups.md) of your variables first.

## Turning an App Off

To stop using an app but keep its settings, leave it ticked and set its `__ENABLED` variable to `false`. You can do that in [the variables of the app](editing-variables.md), or run:

```bash
ds --status-disable radarr
ds -c
```

`ds --status-enable radarr` turns it back on.

## Adding Instances of an App

An instance is another copy of an app, with its own container, settings and config folder. You can add as many as you like. For example, Radarr can have one for 4K movies and one for anime.

To add one:

1. In the **Configuration** menu, open **Configure Applications** and choose `<ADD APPLICATION>` at the end of the list.
2. Type the name of the app, a space and a name for the instance, such as `radarr 4k`, and press `Enter`. The name can have letters and digits.
3. Choose **Built In**.

The instance is called `Radarr__4K`, and its variables start with `RADARR__4K__`. Two instances can't use the same port, so [change its port](editing-variables.md) before you start it.

## On the Command Line

| Command | What it does |
| --- | --- |
| `ds -a radarr` | Adds an app. For an instance, use `ds -a radarr__4k` |
| `ds -r radarr` | Removes an app's variables, after asking |
| `ds -l` | Lists every app |
| `ds --list-added` | Lists the apps you added |
| `ds --list-enabled` | Lists the apps that are turned on |
