# Image Sources

Some apps can run more than one image, for example
[linuxserver's](https://www.linuxserver.io/) or [hotio's](https://hotio.dev/).
Each of these apps has an `<APPNAME>__IMAGE_SOURCE` variable in `.env` that
picks which one runs.

Apps with a choice of image: [Bazarr](../apps/bazarr.md),
[DoplarrRS](../apps/doplarrrs.md), [Jackett](../apps/jackett.md),
[Jellyfin](../apps/jellyfin.md),
[Lidarr](../apps/lidarr.md), [NZBGet](../apps/nzbget.md),
[NZBHydra2](../apps/nzbhydra2.md), [Plex](../apps/plex.md),
[Prowlarr](../apps/prowlarr.md), [qBittorrent](../apps/qbittorrent.md),
[Radarr](../apps/radarr.md), [Requestrr](../apps/requestrr.md),
[SABnzbd](../apps/sabnzbd.md), [Seerr](../apps/seerr.md),
[SickChill](../apps/sickchill.md), [Sonarr](../apps/sonarr.md),
[Tautulli](../apps/tautulli.md) and [Unpackerr](../apps/unpackerr.md).
Each app's page lists its images and anything specific to them.

## Choosing an Image

Set the variable in `~/.config/compose/.env`, or pick it from the app's
variables in the menu:

```bash
SABNZBD__IMAGE_SOURCE='hotio'
```

| Value | Image |
| --- | --- |
| blank or `default` | the template's default image |
| `lsio` | linuxserver's image, which supports [docker mods](linuxserver.md) |
| `hotio` | hotio's image, which has a [built-in WireGuard VPN](hotio.md) |
| `official` | the app developer's own image: [DoplarrRS](../apps/doplarrrs.md), [Jellyfin](../apps/jellyfin.md), [NZBGet](../apps/nzbget.md), [Plex](../apps/plex.md), [qBittorrent](../apps/qbittorrent.md), [Requestrr](../apps/requestrr.md) (in place of `lsio`), [Seerr](../apps/seerr.md), [SickChill](../apps/sickchill.md), [Tautulli](../apps/tautulli.md) and [Unpackerr](../apps/unpackerr.md) |

The value isn't case sensitive. Blank follows the template, so if the default
image ever changes, the app moves with it; set `lsio` to stay on linuxserver's
image whatever the default is. For an instance, the variable has the instance
name in it, e.g. `SABNZBD__4K__IMAGE_SOURCE`.

Then run the compose generator to recreate the app with the new image:

```bash
ds2 -c
```

A name the app has no image for stops the generator with an error naming the
variable, so nothing changes until it's fixed. An image that isn't available on
your system's architecture stops it the same way.

## Seeing What Each Image Runs

Each app's heading in `.env` and `.env.app.<appname>` lists its images on your
system, with `*` on the one in use:

```bash
###
### SABnzbd
###
### NZB Newsgrabber / Downloader
###
### Image:
###    * Default: lscr.io/linuxserver/sabnzbd:${SABNZBD__TAG}
###      hotio:   ghcr.io/hotio/sabnzbd:${SABNZBD__TAG}
###      lsio:    lscr.io/linuxserver/sabnzbd:${SABNZBD__TAG}
###
```

An app with a single image shows it on one line, and an app made of several
containers shows a line for each.

## Switching an App That's Already Set Up

Each image may keep the app's settings in a different place inside its config
folder (in `DOCKER_VOLUME_CONFIG`, `~/.config/appdata` by default), so settings
may not carry over when you switch. **Back up the app's config folder before
switching**, and check the app's settings afterwards.

When an app's image changes and its config folder already holds files, the
compose generator warns you:

```text
[WARN  ] 'SABnzbd' now runs the 'hotio' image instead of its default image.
[WARN  ] Each image may keep its settings in a different place in '/home/user/.config/appdata/sabnzbd', so they may not carry over.
[WARN  ] Back up that folder before using the app, and see the app's README for anything else to change.
```

The warning changes nothing; your files stay as they are.

Some settings in `.env.app.<appname>` only apply to one image. They're grouped
under a comment naming the image, and the other image ignores them.

## What Each Image Offers

- [hotio's images](hotio.md) can send the app's traffic through a built-in
  WireGuard VPN.
- [linuxserver's images](linuxserver.md) can add features with docker mods.

## For Template Authors

An image source is a set of files named `<file>-<source>.yml` next to the
template's own, e.g. `sabnzbd-hotio.yml` and `sabnzbd.x86_64-hotio.yml`. Source
names are lowercase letters and digits.

- A source's copy of a file replaces the template's file for that image.
- An empty copy means that image doesn't use the file at all.
- Any file without a copy is shared with the default image.
- Arch files never fall back: an image with no `<appname>.<arch>-<source>.yml`
  (or an empty one) isn't available on that architecture.
- Every image needs a main file, so an empty `<appname>-<source>.yml` is an
  error.

Add the `<APPNAME><__INSTANCE>__IMAGE_SOURCE` variable to the app's `.env` so
users can find it, and list the images in the app's README. The badge table at
the top of the README has a row for each image, labeled with its source name;
the default image's row comes first, as the table's header, marked
`(default)`:

```markdown
| **lsio** (default) | [![Docker Pulls](…)](…) [![GitHub Stars](…)](…) |
| ---: | --- |
| **hotio** | [![GitHub Container Registry](…)](…) [![GitHub Stars](…)](…) |
```
