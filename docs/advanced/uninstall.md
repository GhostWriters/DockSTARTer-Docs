# Uninstalling

## DockSTARTer2

```bash
ds2 --uninstall
```

After asking, this removes:

- the `ds2` program
- its state and cache folders (`~/.local/state/dockstarter2` and `~/.cache/dockstarter2`)
- the downloaded app templates, unless the legacy DockSTARTer, which uses the same ones, is installed too
- the server's service, if you installed it

It keeps your settings (`~/.config/dockstarter2`), your compose folder (`~/.config/compose`) and your apps' config folders (`~/.config/appdata`), so you can install it again later and carry on. The folders it keeps are listed when it runs. Delete them yourself if you no longer need them.

## Your Apps

Uninstalling doesn't touch your containers; they keep running. All DockSTARTer2 does is merge a compose file for you, so you can go on without it, using Docker's own commands in the compose folder:

```bash
cd ~/.config/compose
docker compose up -d
```

If you want your apps gone as well, run this **before** uninstalling. It removes their containers, but not their config folders:

```bash
ds2 -c down
```

## Docker

Docker stays installed. To remove it, see [Docker's instructions](https://docs.docker.com/engine/install/) for your system.

## Legacy DockSTARTer

```bash
ds --uninstall
```

This works the same way, for the older version's files. It keeps your compose folder and your apps' config folders, which on older installs can be in `~/.dockstarter` or `~/.docker`.
