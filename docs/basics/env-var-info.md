# .env Variable Info

These are the global variables, at the top of `~/.config/compose/.env`. The ones that most apps have come [after them](#app-variables). [Editing Variables](editing-variables.md) shows how to change them.

## COMPOSE_HTTP_TIMEOUT

- Default value: `60`

Description:
See [Compose HTTP Timeout](https://docs.docker.com/compose/reference/envvars/#compose_http_timeout)
This can be increased if you are seeing timeout issues when running compose. It is uncommon to need to adjust this option, but has been seen most commonly on very low powered CPU systems (older raspberry pi) or systems with failing storage (hard drives).

## DOCKER_COMPOSE_FOLDER

- System Detected value: `~/.config/compose`

Description:
The folder that holds `.env` and `docker-compose.yml`. DockSTARTer2 sets this itself. Use `ds2 --config-compose-folder <folder>` to change it.

## DOCKER_CONFIG_FOLDER

- System Detected value: `~/.config`

Description:
The folder that the config and compose folders are in by default. DockSTARTer2 sets this itself. Use `ds2 --config-folder <folder>` to change it.

## DOCKER_GID

- System Detected value: The ID of the `docker` group on your system
- Default value: `999`

Description:
Default ID given to the `docker` group when it is created by [Docker](https://get.docker.com)

## DOCKER_HOSTNAME

- System Detected value: The hostname of your system

Description:
All containers have their own `<APPNAME>__HOSTNAME` they use, but the user can use this variable for their own containers if they choose.

## DOCKER_MULTIPLE_STORAGE

- Default value: `OFF`

Description:
Set to `ON` to use more than one storage folder. See `DOCKER_VOLUME_STORAGE2` below.

## DOCKER_STORAGE_ON

- Default value: `YES`

Description:
Whether `DOCKER_VOLUME_STORAGE` is mounted in containers. An app's `<APPNAME>__STORAGE_ON` variable overrides it for that app; blank uses this value.

## DOCKER_STORAGE2_ON, DOCKER_STORAGE3_ON, DOCKER_STORAGE4_ON

- Default value: `NO`

Description:
The same for the other storage folders, which also need `DOCKER_MULTIPLE_STORAGE` set to `ON`. Each app has matching variables, such as `<APPNAME>__STORAGE2_ON`.

## DOCKER_VOLUME_CONFIG

- System Detected value: `~/.config/appdata`
- Default value: `~/.config/appdata`

Description:
This is the directory where all your containers' configuration is saved to.

## DOCKER_VOLUME_DOCKER_SOCKET

- System Detected value: The socket your Docker listens on
- Default value: `/var/run/docker.sock`

Description:
Mounted in the containers that work with Docker itself, such as Watchtower, Dozzle and Portainer.

## DOCKER_VOLUME_STORAGE

- System Detected value: `~/storage`
- Default value: `~/storage`

Description:
This directory will be mounted under `/storage` inside every container that has storage turned on (see `DOCKER_STORAGE_ON`). There is no specific use for this directory, it can be used however you like. If it doesn't exist, it's created when an app that uses it starts.

## DOCKER_VOLUME_STORAGE2, DOCKER_VOLUME_STORAGE3, DOCKER_VOLUME_STORAGE4

- Default value: `~/storage2`, `~/storage3` and `~/storage4`

Description:
More storage directories, mounted under `/storage2`, `/storage3` and `/storage4`. They are only used with `DOCKER_MULTIPLE_STORAGE` set to `ON`, in the apps that have them turned on (see `DOCKER_STORAGE2_ON`).

## GLOBAL_LAN_NETWORK

- System Detected value: Detects your local IP range.
- Default value: `192.168.x.x/24`

Description:
If this value is blank or contains `x` DockSTARTer will automatically replace it with the System Detected value. Only accepts values in these ranges 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16.

## GLOBAL_NS1

- Default value: `1.1.1.1`

Description:
This IP address will be used as a default name server for some installed applications.

## GLOBAL_NS2

- Default value: `8.8.8.8`

Description:
This IP address will be used as a default name server for some installed applications.

## HOME

- System Detected value: Your home folder

Description:
Used in the values of other variables. DockSTARTer2 sets this itself.

## PGID

- System Detected value: Detects the ID of your group
- Default value: `1000` because this is the most common default on supported OS

Description:
The group your containers run as, and that owns their files. This value can be obtained by using `id -g $USER`.

## PUID

- System Detected value: Detects the ID of your user
- Default value: `1000` because this is the most common default on supported OS

Description:
The user your containers run as, and that owns their files. This value can be obtained by using `id -u $USER`.

## TZ

- System Detected value: Your system's timezone, from `/etc/timezone` or `/etc/localtime`
- Default value: `Etc/UTC`, if it can't be found

Description:
System timezone, see [list of TZ Database Time Zones](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones).

## UMASK

- Default value: `022`

Description:
The permissions that containers that support it take away from the files they create. `022` lets others read files but not change them; `002` lets the group change them too.

## App Variables

Each app has its own variables in `.env` too. They start with the app's name and two underscores. These are the ones that you'll see most:

| Variable | What it does |
| --- | --- |
| `<APPNAME>__ENABLED` | `true` runs the app. `false` turns it off, and keeps its settings |
| `<APPNAME>__TAG` | The version of the app's image. `latest` is the usual one |
| `<APPNAME>__IMAGE_SOURCE` | Which image to use, for apps that have [more than one](../images/image-sources.md) |
| `<APPNAME>__PORT_8989` | Your computer's port for the app. Only change the value; the number in the name is the app's usual port. See [Port Conflicts](port-conflicts.md) |
| `<APPNAME>__IP_8989` | The IP address of your computer that the port in `<APPNAME>__PORT_8989` is open on. Blank is all of them, and `127.0.0.1` keeps other computers out. Names such as `localhost` don't work. Only some apps come with one |
| `<APPNAME>__CONTAINER_NAME` | The name of the app's container |
| `<APPNAME>__HOSTNAME` | The name that the app sees as the name of its computer |
| `<APPNAME>__RESTART` | When Docker starts the app again by itself. `unless-stopped`, the usual one, means always, unless you stopped it. The others are `always`, `on-failure` and `no` |
| `<APPNAME>__NETWORK_MODE` | Usually blank. `service:gluetun` sends the app's traffic through [a VPN](../advanced/vpn-info.md), `host` uses your computer's network directly, and `none` turns the network off |
| `<APPNAME>__STORAGE_ON` | Whether the app gets your storage folder. Blank does what [`DOCKER_STORAGE_ON`](#docker_storage_on) says. The same goes for `__STORAGE2_ON` and so on |
| `<APPNAME>__VOLUME_...` | Another folder that the app uses. It's created if it doesn't exist |

An app can have others, which are explained on its page. The settings of the app itself are in its `.env.app.<appname>` file, with comments on what they do.

## DEPRECATED VARS

### DOCKERLOGGING_MAXFILE

- Default value: `10`

Description:
The maximum number of log files that can be present. If rolling the logs creates excess files, the oldest file is removed.

### DOCKERLOGGING_MAXSIZE

- Default value: `200k`

Description:
The maximum size of the log before it is rotated. Size is specified in kilobytes.

### DOWNLOADSDIR

DEPRECATION NOTICE: This variable is now deprecated in favor of `DOCKER_VOLUME_STORAGE` which is mounted as a volume in all containers as `/storage`. This variable will be completely removed from all DockSTARTer app templates and no longer mounted as a volume at the end of 2020. The variable will not be removed from your `.env` file, however it will be sorted into the application specific variables at the bottom. If you require the volume you can continue using it via an [override](https://dockstarter.com/overrides/introduction).

- Default value: `/mnt/downloads`

Description:
This directory will be mounted under `/downloads` inside any container that is used for downloading. Do **not** use this directory as permanent storage for your media. See below for `MEDIADIR` directories.

**NOTE: `DOWNLOADSDIR` also gets mounted to `/data` inside some containers because that is what [binhex](https://hub.docker.com/u/binhex/) containers use. They will not work as intended otherwise.**

### MEDIADIR_AUDIOBOOKS

DEPRECATION NOTICE: This variable is now deprecated in favor of `DOCKER_VOLUME_STORAGE` which is mounted as a volume in all containers as `/storage`. This variable will be completely removed from all DockSTARTer app templates and no longer mounted as a volume at the end of 2020. The variable will not be removed from your `.env` file, however it will be sorted into the application specific variables at the bottom. If you require the volume you can continue using it via an [override](https://dockstarter.com/overrides/introduction).

- System Detected value: `~/Audiobooks`
- Default value: `/mnt/medialibrary/audiobooks`

Description:
This directory will be mounted under `/audiobooks` inside any container that is used to access your audiobooks library. This directory is meant to store media permanently.

### MEDIADIR_BOOKS

DEPRECATION NOTICE: This variable is now deprecated in favor of `DOCKER_VOLUME_STORAGE` which is mounted as a volume in all containers as `/storage`. This variable will be completely removed from all DockSTARTer app templates and no longer mounted as a volume at the end of 2020. The variable will not be removed from your `.env` file, however it will be sorted into the application specific variables at the bottom. If you require the volume you can continue using it via an [override](https://dockstarter.com/overrides/introduction).

- System Detected value: `~/Books`
- Default value: `/mnt/medialibrary/books`

Description:
This directory will be mounted under `/books` inside any container that is used to access your books library. This directory is meant to store media permanently.

### MEDIADIR_COMICS

DEPRECATION NOTICE: This variable is now deprecated in favor of `DOCKER_VOLUME_STORAGE` which is mounted as a volume in all containers as `/storage`. This variable will be completely removed from all DockSTARTer app templates and no longer mounted as a volume at the end of 2020. The variable will not be removed from your `.env` file, however it will be sorted into the application specific variables at the bottom. If you require the volume you can continue using it via an [override](https://dockstarter.com/overrides/introduction).

- System Detected value: `~/Comics`
- Default value: `/mnt/medialibrary/comics`

Description:
This directory will be mounted under `/comics` inside any container that is used to access your comics library. This directory is meant to store media permanently.

### MEDIADIR_MOVIES

DEPRECATION NOTICE: This variable is now deprecated in favor of `DOCKER_VOLUME_STORAGE` which is mounted as a volume in all containers as `/storage`. This variable will be completely removed from all DockSTARTer app templates and no longer mounted as a volume at the end of 2020. The variable will not be removed from your `.env` file, however it will be sorted into the application specific variables at the bottom. If you require the volume you can continue using it via an [override](https://dockstarter.com/overrides/introduction).

- System Detected value: `~/Movies`
- Default value: `/mnt/medialibrary/movies`

Description:
This directory will be mounted under `/movies` inside any container that is used to access your movie library. This directory is meant to store media permanently.

### MEDIADIR_MUSIC

DEPRECATION NOTICE: This variable is now deprecated in favor of `DOCKER_VOLUME_STORAGE` which is mounted as a volume in all containers as `/storage`. This variable will be completely removed from all DockSTARTer app templates and no longer mounted as a volume at the end of 2020. The variable will not be removed from your `.env` file, however it will be sorted into the application specific variables at the bottom. If you require the volume you can continue using it via an [override](https://dockstarter.com/overrides/introduction).

- System Detected value: `~/Music`
- Default value: `/mnt/medialibrary/music`

Description:
This directory will be mounted under `/music` inside any container that is used to access your music library. This directory is meant to store media permanently.

### MEDIADIR_TV

DEPRECATION NOTICE: This variable is now deprecated in favor of `DOCKER_VOLUME_STORAGE` which is mounted as a volume in all containers as `/storage`. This variable will be completely removed from all DockSTARTer app templates and no longer mounted as a volume at the end of 2020. The variable will not be removed from your `.env` file, however it will be sorted into the application specific variables at the bottom. If you require the volume you can continue using it via an [override](https://dockstarter.com/overrides/introduction).

- System Detected value: `~/TV`
- Default value: `/mnt/medialibrary/tv`

Description:
This directory will be mounted under `/tv` inside any container that is used to access your TV library. This directory is meant to store media permanently.

### VPN_CLIENT

- Default value: `openvpn`

Description:
Only accepts `openvpn` or `wireguard`.

### VPN_ENABLE

- Default value: `yes`

Description:
Only accepts `yes` or `no`. It specifies whether the VPN is enabled or not to be used by VPN enabled containers.

### VPN_OPTIONS

- Default value: Empty

Description:

### VPN_OVPNDIR

- Default value: `~/.config/appdata/.openvpn`

Description:
This directory will be used to store `ovpn` configurations that will be used by containers that are VPN enabled.

### VPN_PASS

- Default value: Empty

Description:
This is the password you use to log in to your VPN provider.

### VPN_PROV

- Default value: `custom`

Description:

### VPN_USER

- Default value: Empty

Description:
This is the username you use to log in to your VPN provider.

### VPN_WGDIR

- Default value: `~/.config/appdata/.wireguard`

Description:
This directory will be used to store the `wg0.conf` file that will be used by containers that are VPN enabled.
