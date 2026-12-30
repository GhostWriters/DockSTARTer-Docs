# User Templates

DockSTARTer2 builds your `docker-compose.yml` from app templates in the [DockSTARTer-Templates](https://github.com/GhostWriters/DockSTARTer-Templates) repository. A user template is an app template of your own, kept with your configuration, that DockSTARTer2 uses just like a built-in one.

You can use a user template to:

- Add an app that DockSTARTer2 doesn't include
- Change a built-in app by working on your own copy of its template
- Draft a new template before contributing it

## Where They Go

User templates live in your compose folder, next to your `.env` file:

```text
~/.config/compose/user/apps/<appname>/
```

Backing up your compose folder backs up your user templates too.

> Note: Earlier versions of DockSTARTer2 kept user templates in `~/.config/dockstarter2/user/apps`. DockSTARTer2 moves them to the compose folder automatically.

A folder counts as a template when it holds a `.yml` file named after the folder, such as `myapp/myapp.yml`. The folder name has to be a valid app name: letters and digits, starting with a letter.

While a user template exists, it is used in place of the built-in template with the same name. Remove or hide the folder to go back to the built-in one.

### Organizing Templates

- **Group** templates in subfolders whose names end in `.d`, such as `media.d/myapp/`. Groups can be nested.
- **Hide** a template or a whole group, without deleting it, by starting its name with a dot: `.myapp` or `.media.d`.
- **The same app in more than one place:** a template directly in a folder wins over one inside a `.d` subfolder, and `.d` subfolders are searched in alphabetical order, so `01-testing.d` is checked before `02-media.d`.

## Commands

### Start a New Template

```bash
ds2 --app-template-new myapp
```

This creates `myapp` from the [`.TEMPLATE`](#the-template-reference) starter files. In the file contents, `<APPNAME>` becomes `MYAPP`, `<appname>` becomes `myapp`, and `<AppName>` becomes the name exactly as you typed it. Files named `appname.*` are renamed to match.

### Copy a Built-in Template

```bash
ds2 --app-template-extract sonarr
```

This copies the built-in Sonarr template into your user templates, where your copy takes over from the built-in one. If the copy already exists, the command stops; add `-f` to replace it, which discards any changes you made to it:

```bash
ds2 -f --app-template-extract sonarr
```

Copy the base app, not an instance: `sonarr__4k` uses the `sonarr` template, including your copy of it.

### Choosing a Subfolder

Both commands take an optional `user:<subfolder>` to place the template in a group. Each part of the path gets `.d` added for you:

```bash
ds2 --app-template-new myapp user:media
ds2 --app-template-extract sonarr user:media/testing
```

These create `media.d/myapp/` and `media.d/testing.d/sonarr/`.

## The .TEMPLATE Reference

`~/.config/compose/user/apps/.TEMPLATE` holds the starter files that `--app-template-new` copies from, so you can look through them. Its name starts with a dot, so it is never used as an app.

It is kept up to date automatically from the templates repository, and any changes you make to its files are overwritten. It can't be extracted for the same reason; use `--app-template-new` to start from it instead.

## User Templates or the Override File

A user template can also be used in place of the [override file](../overrides/introduction.md). The two suit different jobs:

| | Override file | User template |
| --- | --- | --- |
| Best for | Small changes to a built-in app, such as its image or an extra volume | A new app, or larger changes to a built-in one |
| A new app shows in App Select and the menus | No | Yes |
| A new app gets its own variables, and can be enabled, disabled, added and removed | No | Yes |
| Template updates still reach the app | Yes: your changes are merged on top | No: your copy replaces the built-in template until you remove it or replace it with `-f` |

## Config Files

If your app needs a file in its config folder before it can start, put the file in a folder named `config` in the template, and in there in one with the app's name. `myapp/config/myapp/etc/settings.yml` is copied to `~/.config/appdata/myapp/etc/settings.yml` when the app starts, unless that file exists. For an instance such as `MyApp__4K`, it goes to `~/.config/appdata/myapp__4k/etc/settings.yml`.

If another container of the app has a config folder of its own, such as `myapp-database`, put its files in `config/myapp-database`. For an app with more than one image, `config-<source>` has the files for one of the other images.

## After Making Changes

Enable a new app the usual way, for example with `ds2 -a myapp`, then run `ds2 -c` to apply your changes. User templates are shown underlined in the menus and in command output, so you can tell them apart from built-in apps.

## Contributing a Template

Once your template works, consider adding it to [DockSTARTer-Templates](https://github.com/GhostWriters/DockSTARTer-Templates) so others can use it. The [contributing guide](https://github.com/GhostWriters/DockSTARTer-Templates/blob/main/.github/CONTRIBUTING.md) explains the files a template needs, and [Technical Info](technical-info.md) describes how DockSTARTer2 combines them.
