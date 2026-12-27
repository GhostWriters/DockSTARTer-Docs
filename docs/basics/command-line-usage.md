# Command Line Usage

Assuming you already followed the installation steps in the readme, there are also a number of command line switches you can use with DockSTARTer2.

## Command Line Switches

### Run The Compose Generator

```bash
ds2 -c
```

This creates a file `~/.config/compose/docker-compose.yml` based on the variables you configured in your `~/.config/compose/.env` file, then runs your selected containers.
We encourage you to have a look at the generated `docker-compose.yml` file, however if you wish to make changes please consider using overrides. Please review the [Technical Info](../advanced/technical-info.md) and [Overrides / Introduction](../overrides/introduction.md) pages.

> Note: On older installs of DockSTARTer, `~/.config/compose` might be either `~/.dockstarter/compose` or `~/.docker/compose`.

If you make any changes to your `.env` file (such as changing a port or enabling a new app) you need to rerun the generator which will rebuild only the affected containers.

### Update DockSTARTer2

```bash
ds2 -u
```

This gets you the latest DockSTARTer2 and app templates. When the templates change, your `.env` and `.env.app.<appname>` files are updated to match.

You may separately back up and update your `.env` and `.env.app.<appname>` files with the following command. Backups go in the `.compose.backups` folder in your `DOCKER_VOLUME_CONFIG` folder (`~/.config/appdata` by default).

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

The `p` stands for prune. This removes **all** containers that aren't running, along with the networks, volumes, images and build cache that no container uses, to recover disk space. It isn't limited to what DockSTARTer2 created, so check for stopped containers and named volumes you want to keep first. You will be asked before anything is removed.

### Create or Copy App Templates

```bash
ds2 --app-template-new <appname>
ds2 --app-template-extract <appname>
```

These start a new app template of your own, or copy a built-in one so you can change it. See [User Templates](../advanced/user-templates.md).

### Other Commands

| Command | What it does |
| --- | --- |
| `ds2 -c status` | Shows the state of your apps without changing anything |
| `ds2 -c stop <appname>` | Stops an app (also `up`, `down`, `restart`, `pull` and others; without a name, all apps) |
| `ds2 --logs <container>` | Shows a container's log (`ds2 -F --logs <container>` keeps following it) |
| `ds2 --env-get <VAR>` | Shows a variable's value |
| `ds2 --env-set <VAR>=<value>` | Sets a variable |
| `ds2 --list-added` | Lists the apps you added |
| `ds2 --man <appname>` | Shows an app's documentation |
| `ds2 --theme-list` | Lists the themes (`ds2 --theme <name>` applies one) |
| `ds2 --server start` | Starts the server that opens the menus over SSH or in a browser |

For a variable in an app's own `.env.app.<appname>` file, put the app's name in front: `ds2 --env-get sonarr:DOCKER_MODS`.

### Help

```bash
ds2 --help
```

This lists every command, and `ds2 --help <command>` explains one, for example `ds2 --help --logs`.
