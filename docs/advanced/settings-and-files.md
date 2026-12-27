# Settings and Files

## Where Everything Is

| What | Where |
| --- | --- |
| Your variables: `.env` and the `.env.app.<appname>` files | `~/.config/compose` |
| `docker-compose.yml`, which DockSTARTer2 makes from them | `~/.config/compose` |
| Your [override file](../overrides/introduction.md), if you have one | `~/.config/compose` |
| Your own [app templates](user-templates.md) | `~/.config/compose/user/apps` |
| Your apps' settings and data, in a folder for each app | `~/.config/appdata` |
| [Backups](backups.md) of your variables | `~/.config/appdata/.compose.backups` |
| [DockSTARTer2's own settings](#the-settings-file) | `~/.config/dockstarter2/dockstarter2.toml` |
| [The log](#the-log) | `~/.config/dockstarter2/dockstarter2.log` |
| Your own [themes and tints](../basics/appearance.md) | `~/.config/dockstarter2/user` |
| The app templates that DockSTARTer2 downloads | `~/.local/state/dockstarter/templates` |
| The program itself | `~/.local/bin/ds2` |

These are the usual places. `ds2 --sysinfo` shows the ones on your computer.

Don't edit `docker-compose.yml` or the downloaded templates, because DockSTARTer2 replaces them. To change what they do, use an [override file](../overrides/introduction.md) or a [user template](user-templates.md).

## Moving the Folders

**Your apps' settings and data** are where the `DOCKER_VOLUME_CONFIG` variable says. See [Relocating `appdata`](../basics/faq.md#relocating-appdata).

**The compose folder** is a setting of DockSTARTer2. This moves it to `~/docker/compose`:

```bash
ds2 -c down
ds2 --config-compose-folder ~/docker/compose
mkdir -p ~/docker
mv ~/.config/compose ~/docker/compose
ds2 -c
```

The first command matters: Docker Compose knows your containers by the name of that folder, so remove them before it changes. The second one only tells DockSTARTer2 where to look, and doesn't move anything itself.

## The Settings File

The menus save DockSTARTer2's own settings in `~/.config/dockstarter2/dockstarter2.toml`, and so do commands such as `ds2 --theme`. You can also change the file in a text editor.

| Section | What it has |
| --- | --- |
| `[appearance.local]` `[appearance.ssh]` `[appearance.web]` | [How the menus look](../basics/appearance.md) in a terminal, over SSH and in a browser |
| `[paths]` | The compose folder, and the config folder that `appdata` is in by default. They can start with `~`, or with a variable such as `${HOME}` |
| `[server]` `[server.ssh]` `[server.web]` `[server.auth]` | [The server](server.md). Restart it after a change |
| `[system]` | Whether DockSTARTer2 may [fix permissions without `sudo`](technical-info.md#permissions) |

A setting that isn't in the file has its default. [This copy of the file](https://github.com/GhostWriters/DockSTARTer2/blob/main/internal/assets/defaults/dockstarter2.toml) has every setting, with its default and a comment that explains it. `ds2 --config-show` shows the main ones that you have.

If there's a mistake in the file, DockSTARTer2 tells you the line, and uses the default for that setting. The next time it saves your settings, it keeps your version as `dockstarter2.toml.broken`, so you can look up what you had.

> Note: Comments that you add to the file are lost when DockSTARTer2 saves it.

## The Log

`~/.config/dockstarter2/dockstarter2.log` has what DockSTARTer2 did, from the menus as well as from the command line. It keeps the last 1,000 lines. After a crash, or an error that DockSTARTer2 couldn't go on from, the details are in `dockstarter2.fatal.log` in the same folder.

Each app has a log too, which is where to look if an app doesn't work:

```bash
ds2 --logs sonarr
```
