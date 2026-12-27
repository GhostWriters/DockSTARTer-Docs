# Backups

## What DockSTARTer2 Backs Up

Before DockSTARTer2 updates your variable files, it copies them to a new folder in `~/.config/appdata/.compose.backups`. The name of that folder has the date and the time, such as `compose.20261227.09.41.17`. It has:

- `.env` and your `.env.app.<appname>` files
- your [override file](../overrides/introduction.md), if you have one

When it makes a new backup, it removes the ones that are more than 3 days old. To make one now:

```bash
ds2 -f -e
```

## Going Back to a Backup

Pick the folder with the right time, and copy what's in it back:

```bash
ls ~/.config/appdata/.compose.backups
cp -a ~/.config/appdata/.compose.backups/compose.20261227.09.41.17/. ~/.config/compose/
ds2 -c
```

If you only want to look something up, open the files with a text editor.

## Backing Up Everything

DockSTARTer2 doesn't back up your apps' own settings and data. These three folders together have everything you need to set up your apps again, on the same computer or on another one:

| Folder | What it has |
| --- | --- |
| `~/.config/compose` | Your variables, your override file and your app templates |
| `~/.config/appdata` | Your apps' settings, databases and other files |
| `~/.config/dockstarter2` | DockSTARTer2's own settings, and your themes and tints |

This puts them in one file on another disk. The apps are stopped while it runs, so that their databases don't change halfway:

```bash
ds2 -c stop
sudo tar --numeric-owner -czf /mnt/backup/ds2.tar.gz \
    -C ~/.config compose appdata dockstarter2
ds2 -c start
```

`sudo` is there because some apps' files belong to other users, and `--numeric-owner` keeps those users right on another computer too. Keep the file somewhere safe, because it has the passwords from your variables in it.

> Note: Your media and downloads aren't in these folders. They are in the ones that `DOCKER_VOLUME_STORAGE` and the other storage variables point to.

To have it done on a schedule, use an app such as [Duplicati](../apps/duplicati.md), which can also send the backup to another computer or to a cloud service.

## Restoring Everything

[Install DockSTARTer2](../README.md#getting-started) if it isn't there any more. Then unpack the file, and start your apps:

```bash
mkdir -p ~/.config
sudo tar -xzpf /mnt/backup/ds2.tar.gz -C ~/.config
ds2 -c
```

### On Another Computer

Do these things after you unpack the file, and before you start your apps:

1. Compare your user's ID with the one you had. `id` shows it. If it was `1000`, for example, and is `1001` now, give your files to the new one:

    ```bash
    cd ~/.config
    sudo chown -R --from=1000:1000 1001:1001 compose appdata dockstarter2
    ```

2. Empty the variables that describe the old computer. DockSTARTer2 fills in the right values for the new one:

    ```bash
    ds2 --env-set PUID=
    ds2 --env-set PGID=
    ds2 --env-set DOCKER_GID=
    ds2 --env-set GLOBAL_LAN_NETWORK=
    ```

3. Make sure that the folders in your storage variables exist there. `ds2 --edit-global` shows them.
