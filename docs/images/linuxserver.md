# linuxserver's Images

Many apps run [linuxserver's images](https://www.linuxserver.io/)
(`lscr.io/linuxserver/<app>`), either by default or with
`<APPNAME>__IMAGE_SOURCE` set to `lsio` (see [Image Sources](image-sources.md)).
Each app's page shows the image it runs.

## Docker Mods

Docker mods add features to a linuxserver image when the container starts, such
as extra packages, themes or scripts, without building your own image.
linuxserver's [docker mods docs](https://docs.linuxserver.io/general/container-customization/#docker-mods)
explain how they work, and [mods.linuxserver.io](https://mods.linuxserver.io/)
lists the available mods. Each mod's page says which images it works with;
`universal` mods work with all of them.

To add mods, set `DOCKER_MODS` in `.env.app.<appname>`, separating several with
`|`:

```bash
DOCKER_MODS='lscr.io/linuxserver/mods:universal-package-install|lscr.io/linuxserver/mods:universal-cron'
```

If the app's `.env.app.<appname>` doesn't have `DOCKER_MODS` yet, add the line
yourself: every setting in that file reaches the app's container. Many mods take
settings of their own, which go in the same file; the mod's page lists them.

Then run `ds2 -c` to recreate the app. The mods download when the container starts,
so it needs internet access then.

Blank `DOCKER_MODS` installs none. The setting does nothing with other images,
such as hotio's.
