# Technical Info

## How Does DockSTARTer Work

DockSTARTer works by generating the configuration that **[Compose](https://docs.docker.com/compose/)** uses. A linux "pro" might use Compose to do what DockSTARTer does themselves but it would still take a lot longer.

> Compose is a tool for defining and running multi-container Docker applications. To learn more about Compose refer to the following [documentation](https://docs.docker.com/compose/).

_Compose_ works by reading [YAML (\*.yml)](https://en.wikipedia.org/wiki/YAML#Example) configuration files with the paths, ports and parameters each Container should run with.

## YML Files

- **DO NOT EDIT THESE FILES DIRECTLY.** _Overriding_ these settings is easy but you must create a new file first. See the [Overrides / Introduction](https://dockstarter.com/overrides/introduction) page.

Below is an example of what they hold for an app:

```yaml
services:
  sonarr:
    container_name: ${SONARR__CONTAINER_NAME?}
    env_file: .env.app.sonarr
    environment:
      - PGID=${PGID?}
      - PUID=${PUID?}
      - TZ=${TZ?}
    image: lscr.io/linuxserver/sonarr:${SONARR__TAG?}
    ports:
      - ${SONARR__PORT_8989?}:8989
    restart: ${SONARR__RESTART?}
    volumes:
      - /etc/localtime:/etc/localtime:ro
      - ${DOCKER_VOLUME_CONFIG?}/sonarr:/config
      - ${DOCKER_VOLUME_STORAGE?}:/storage
```

In the example above,

**image** is the Container that you're using but also the quasi URL Docker will attempt to pull it from.

**container_name** is the human readable name Docker will use to describe it.

## Variables

### env_file

All variables contained in the file listed here will be loaded for the application.  Each application could have any number of variables listed, or none.  You can edit the values of the included variables in the file. You can also add any variables you need to add yourself to this file, and they will also be loaded.

### environment

This section contains a list of variables added for the application.  They are generally set to values of variables contained in the global `.env` file.

## Volumes

During the Getting Started section, you set **volumes** for your configuration, download and media etc in the `GLOBAL` section.

The path to Sonarr's config in the above example, broken up, is `${DOCKER_VOLUME_CONFIG}/sonarr` then the delimiter `:` followed by `/config`

`${DOCKER_VOLUME_CONFIG}/sonarr` is the path on your computer that Sonarr will see when it looks in `/config`. In this way, all your Containers will have their own private folder in your global config mount.

The `${DOCKER_VOLUME_STORAGE}` location is public to all apps that need it. That means Sonarr will be writing and reading from the same `${DOCKER_VOLUME_STORAGE}:/storage` mounts as Radarr, SickBeard etc AND your download clients.

**Again**, do not edit the default YML files, instead, see the section on [Overrides / Introduction](https://dockstarter.com/overrides/introduction). (Assuming you are reading this page from start to finish for the first time) there is a reason you haven't seen their location yet ;)

## Permissions

Most containers run as the user and the group in `PUID` and `PGID`, so their folders have to belong to that user. When DockSTARTer2 starts an app, it creates the folders that the app needs, your storage folders included, and gives them the right owner. That includes the few apps with a folder that has to belong to somebody else. App folders that Docker created earlier, which belong to `root`, get the right owner too. It doesn't change folders that already have files in them.

If a folder is missing where a disk or a network share may not be mounted, DockSTARTer2 asks before it creates it there.

If an app can't write to its folder, for example because you copied its files there as another user, give the folder back, using your own `PUID` and `PGID`:

```bash
sudo chown -R 1000:1000 ~/.config/appdata/sonarr
```

### Without a Password

Linux only lets an administrator give files to another user, so DockSTARTer2 uses `sudo` for that, which may ask for your password. The first time you run DockSTARTer2 on Linux, it offers to do without: the `ds2` program then gets two _capabilities_, `CAP_CHOWN` and `CAP_FOWNER`, which let it change owners and permissions by itself. You can change your answer later:

| Command | What it does |
| --- | --- |
| `ds2 --setcap` | Asks the question again |
| `ds2 --config-setcap` | Turns it on without asking |
| `ds2 --config-no-setcap` | Turns it off |

## Config Files

Some apps, such as [Prometheus](../apps/prometheus.md) and [Mosquitto](../apps/mosquitto.md), don't start until there's a certain file in their config folder. DockSTARTer2 copies that file from the app's template when it starts the app. It never replaces a file that's already there, so you can change yours. To start over, delete the file, and restart the app with `ds2 -c restart <appname>`.

## Ports

The ports for access to (and from) your apps are manipulated in your `.env` settings. I use the Sonarr example a lot but if you're not familiar, its default port is `8989`.

`SONARR__PORT_8989='6969'`

If you were to edit the `.env` for sonarr to the above, and run the generator again, you would then access Sonarr at `http://app.address:6969/calendar` instead of the default port, 8989.

- **Do not change your app's internal ports unless you know what you are doing.** For instance, if you change Sonarr's internal port to 4545, it will still listen on 8989 by default. So then, you won't be able to access the WebGUI and without that, I don't even know where to begin changing the port in Sonarr's config files. And unless you want to run Transmission and RuTorrent side by side, I can't think of a good reason to change them in `.env` either.
