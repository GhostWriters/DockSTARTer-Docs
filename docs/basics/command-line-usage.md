# Command Line Usage

Almost everything in [the menus](menus.md) can be done with commands too. This page explains the ones you need most. The [Command Reference](command-reference.md) lists them all.

## Command Line Switches

### Run The Compose Generator

```bash
ds2 -c
```

This creates a file `~/.config/compose/docker-compose.yml` based on the variables you configured in your `~/.config/compose/.env` file, then runs your selected containers.
We encourage you to have a look at the generated `docker-compose.yml` file, however if you wish to make changes please consider using overrides. Please review the [Technical Info](../advanced/technical-info.md) and [Overrides / Introduction](../overrides/introduction.md) pages.

> Note: On older installs of DockSTARTer, `~/.config/compose` might be either `~/.dockstarter/compose` or `~/.docker/compose`.

If you make any changes to your `.env` file (such as changing a port or enabling a new app) you need to rerun the generator which will rebuild only the affected containers.

### Control Your Apps

After `-c`, you can say what to do, and then which apps to do it with. Without an app, it's for all of them:

```bash
ds2 -c stop
ds2 -c restart sonarr radarr
```

| Command | What it does |
| --- | --- |
| `ds2 -c update` | Gets newer images and starts the apps, the same as `ds2 -c` |
| `ds2 -c up` | Starts the apps, and recreates the containers whose settings changed |
| `ds2 -c pull` | Only gets newer images |
| `ds2 -c stop` | Stops the containers. `start` starts them again, and `restart` does both |
| `ds2 -c down` | Stops the containers and removes them. Your settings and your apps' files stay |
| `ds2 -c pause` | Freezes the containers, and `unpause` lets them go on |
| `ds2 -c kill` | Stops containers at once, for one that doesn't react to `stop` |
| `ds2 -c rm` | Removes containers that are stopped |
| `ds2 -c generate` | Only writes `docker-compose.yml` |
| `ds2 -c run <job>` | Runs a job from the `jobs` section of your [override file](../overrides/introduction.md), and shows its output |

To pick every app except some, put a `-` in front of those:

```bash
ds2 -c restart - plex sonarr
```

Some apps need another one, such as those that use [Gluetun](../apps/gluetun.md) for their network. Starting an app starts what it needs as well. When you stop one, `-D` includes the apps that depend on it, and goes in front of the command:

```bash
ds2 -D -c stop gluetun
```

`--no-deps`, in the same place, keeps to the apps you name.

### See How Your Apps Are Doing

```bash
ds2 -c status
```

This shows which apps are running. For one that isn't, it shows the end of its log, or what else has its port. It also tells you which apps have a newer image. It doesn't change or download anything.

This shows the whole log of an app:

```bash
ds2 --logs sonarr
```

With `-F` in front, as in `ds2 -F --logs sonarr`, it goes on showing new lines until you press `Ctrl+C`.

### Update DockSTARTer2

```bash
ds2 -u
```

This gets you the latest DockSTARTer2 and app templates. When the templates change, your `.env` and `.env.app.<appname>` files are updated to match.

DockSTARTer2 looks for updates when you run it, and tells you if there is one. It doesn't install it until you say so.

| Command | What it does |
| --- | --- |
| `ds2 -V` | Shows your versions, and whether there are newer ones |
| `ds2 --update-app` | Only updates DockSTARTer2 |
| `ds2 --update-templates` | Only updates the app templates |
| `ds2 -u v2.20261227.1` | Installs a certain version of DockSTARTer2, for example to go back to it |
| `ds2 --update-templates someuser@somebranch` | Uses the app templates from somebody's fork on GitHub, to try an app that isn't in ours yet. `ds2 --update-templates @main` goes back to ours |

You can also update your `.env` and `.env.app.<appname>` files by themselves. DockSTARTer2 makes a [backup](../advanced/backups.md) of them first.

```bash
ds2 -e
```

Then you may want to edit your `.env` and `.env.app.<appname>` files and run the generator again to bring up new apps or changes to existing apps.

## Setup Your Environment

If you do not yet have a `~/.config/compose/.env` and/or `~/.config/compose/.env.app.<appname>` files:

```bash
ds2 -e
```

Edit the file using something like `nano ~/.config/compose/.env` (CTRL+X will prompt to save and exit the nano editor)

### Application Specific Variables

#### Adding Apps

You can add an app, with the variables required to run it, by running:

```bash
ds2 -a <APPNAME>
```

```bash
## Example:
ds2 -a sonarr
```

Then your `.env` file will have a variable named `<APPNAME>__ENABLED`, set to `true`. Run the Compose Generator to start the app. To stop using the app but keep its settings, set the variable to `false` (or run `ds2 --status-disable <APPNAME>`) and run the Compose Generator again.

You may also need to fill in or adjust any other variables prefixed with the `<APPNAME>__` that you're enabling.

This is the best place to change the app's external default ports.

There will also be an application specific variable file created at `~/.config/compose/.env.app.<appname>`. This may or may not be populated with variables. The variables included, if any, will entirely depend on the application installed. If you need to edit the values of the variables, or include any new variables for the app, it is entirely safe to do so.

#### Removing Apps

You can remove the variables for an app by running:

```bash
ds2 -r <APPNAME>
```

```bash
## Example:
ds2 -r sonarr
```

You can also remove all variables for all apps that are disabled by running:

```bash
ds2 -r
```

You will be asked before anything is removed: once for each app you name, or once for all disabled apps. Only the variables that come with an app are removed, not ones you added yourself.

### Cleanup Unused Docker Resources

```bash
ds2 -p
```

The `p` stands for prune. This removes **all** containers that aren't running, along with the networks, images and build cache that no container uses, to recover disk space. It isn't limited to what DockSTARTer2 created, so check for stopped containers you want to keep first. Volumes go too, except those with a name. You will be asked before anything is removed.

### Create or Copy App Templates

```bash
ds2 --app-template-new <appname>
ds2 --app-template-extract <appname>
```

These start a new app template of your own, or copy a built-in one so you can change it. See [User Templates](../advanced/user-templates.md).

### Other Commands

| Command | What it does |
| --- | --- |
| `ds2 --env-get <VAR>` | Shows a variable's value |
| `ds2 --env-set <VAR>=<value>` | Sets a variable. See [Editing Variables](editing-variables.md#changing-variables-from-the-command-line) |
| `ds2 --list-added` | Lists the apps you added |
| `ds2 --man <appname>` | Shows an app's documentation |
| `ds2 --stop <container>` | Stops any container, not only your apps. `--start` and `--restart` do the same, and `--stop-all`, `--start-all` and `--restart-all` are for every container there is |
| `ds2 --theme <name>` | Applies a theme. See [Themes and Appearance](appearance.md) |
| `ds2 --server start` | Starts the server that opens the menus over SSH or in a browser. See [SSH and Web Server](../advanced/server.md) |
| `ds2 --config-show` | Shows DockSTARTer2's own settings. See [Settings and Files](../advanced/settings-and-files.md) |
| `ds2 --sysinfo` | Shows your versions and folders |

For a variable in an app's own `.env.app.<appname>` file, put the app's name in front: `ds2 --env-get sonarr:DOCKER_MODS`.

### Flags

These go in front of a command, and change how it runs:

| Flag | What it does |
| --- | --- |
| `-y` | Answers yes to every question, for example in a script |
| `-f` | Does all the steps of an update, even those that aren't needed |
| `-v`, `-vv` | Shows more of what is happening |
| `-x` | Shows messages that help to find a problem in DockSTARTer2 itself |

### More Than One Command

You can give several commands in one line. They run one after another, and stop at the first one that fails. Each has its own flags, so this updates DockSTARTer2 and then your apps, without asking anything:

```bash
ds2 -y -u -y -c
```

### Help

```bash
ds2 --help
```

This lists every command, and `ds2 --help <command>` explains one, for example `ds2 --help --logs`.
