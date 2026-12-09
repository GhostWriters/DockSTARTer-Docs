# hotio's Images

[hotio's images](https://hotio.dev/) have a built-in WireGuard VPN that can send
all of an app's traffic through your VPN provider. Some apps, such as Seerr,
run hotio's image by default; others run it when their `<APPNAME>__IMAGE_SOURCE`
is `hotio` (see [Image Sources](image-sources.md)). Each app's page shows the
images it can run.

## Using the VPN

1. Get a WireGuard config file from your VPN provider.
2. Save it as `wireguard/wg0.conf` in the app's config folder,
    `${DOCKER_VOLUME_CONFIG}/<appname>` (`~/.config/appdata/<appname>` by
    default). For an instance, the folder has the instance name in it, e.g.
    `sabnzbd__4k`.
3. In `.env.app.<appname>`, set:

    ```bash
    VPN_ENABLED='true'
    ```

    `VPN_LAN_NETWORK` lists the LAN subnets that can still reach the app's web
    UI. It defaults to `GLOBAL_LAN_NETWORK` in `.env`, which DockSTARTer fills in
    with your LAN, so check that's right, e.g. `192.168.1.0/24`. Set
    `VPN_LAN_NETWORK` itself only if this app needs a different list, and never
    put a Docker network in it.

4. Run `ds2 -c` to recreate the app.

The settings for hotio's image are in `.env.app.<appname>`. The ones you're
most likely to change:

| Setting | What it does |
| --- | --- |
| `VPN_CONF` | The config's name in `wireguard`, without `.conf` (default `wg0`) |
| `VPN_PROVIDER` | `generic` for your own config, or `proton` or `pia` |
| `VPN_AUTO_PORT_FORWARD` | `'true'` gets a forwarded port from `proton` or `pia` |
| `VPN_EXPOSE_PORTS_ON_LAN` | Extra ports to open to the LAN, e.g. `8118/tcp` for Privoxy |
| `VPN_NAMESERVERS` | DNS servers while the VPN is up; `wg` uses the ones in your config |
| `VPN_HEALTHCHECK_ENABLED` | `'true'` stops the container when the VPN stops working |

With `VPN_PROVIDER='pia'`, the image creates the WireGuard config itself from
the `VPN_PIA_*` settings, so there's no file to add. hotio's
[WireGuard docs](https://hotio.dev/containers/base/#wireguard) cover every
setting, and each app's page on hotio.dev lists them too.

!!! warning
    Leave `VPN_LAN_LEAK_ENABLED` off. It lets traffic to your LAN bypass the
    VPN.

## WireGuard Only

hotio's VPN doesn't support OpenVPN. For OpenVPN, or to share one VPN between
several apps, use [Gluetun](../apps/gluetun.md) and the apps'
`<APPNAME>__NETWORK_MODE` setting instead.
