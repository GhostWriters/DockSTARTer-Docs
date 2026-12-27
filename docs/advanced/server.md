# SSH and Web Server

DockSTARTer2 has a server of its own, so you can use its menus from another computer, or from a phone or a tablet: in a browser, or in a terminal over SSH. Nothing has to be installed on the other device.

You don't need this if you already log in to your server over SSH. Running `ds2` there works as it always does.

## Setting It Up

**Set a password first.** Until you do, everyone on your network can open the menus.

Open **Options** and then **Server**, pick it from the [Options icon's right-click menu](../basics/menus.md#the-screen), or run `ds2 -M server`.

[![The server settings, with four numbered parts](../assets/guide_server.svg)](../assets/guide_server.svg)

1. **SSH Port** and **Web Port** are where the server listens. Set one to `0` if you don't want it.
2. **Auth Mode**, **Password** and **Authorized Keys File** set how people log in. See [Who Can Connect](#who-can-connect).
3. **Live Status** shows whether the server is running, and who is connected. Press `Space` on a session to disconnect it.
4. **Apply** saves the settings. If the server is running, it uses them after you restart it.

Then start the server:

```bash
ds2 --server start
```

To have it start by itself each time your computer does, install it as a service instead. This asks for your `sudo` password:

```bash
ds2 --server enable
```

### Who Can Connect

| Auth Mode | Who can connect |
| --- | --- |
| None | Everyone who can reach the ports |
| Password | Those who know the password, which you set with **Password** |
| Public Key | Those with an SSH key in the **Authorized Keys File**, which has the same format as `~/.ssh/authorized_keys`. A browser can't use keys, so the web port has to be `0` |

## Connecting

**In a browser**, go to `https://<your server>:40080`, for example `https://192.168.1.10:40080`. Your browser warns you about the certificate the first time, because the server made it itself. If it asks for a user name, enter anything: only the password counts.

**Over SSH**, use port `40022`. Any user name works here too:

```bash
ssh -p 40022 ds2@192.168.1.10
```

> Note: Don't open these ports to the internet. Whoever gets in can change your apps and your settings. To reach your server from outside, use a VPN such as [WireGuard](../apps/wireguard.md).

Sessions have their own [appearance settings](../basics/appearance.md), so the menus can look different in a browser than in your terminal. Only one session at a time can change your settings: see [One Session at a Time](../basics/menus.md#one-session-at-a-time).

## Commands

| Command | What it does |
| --- | --- |
| `ds2 --server` | Shows whether the server is running, and its ports |
| `ds2 --server start` | Starts it. `start-ssh` and `start-web` start only one of the two |
| `ds2 --server start 2222 8443` | Starts it on other ports, this time only: SSH first, then web |
| `ds2 --server stop` | Stops it |
| `ds2 --server restart` | Restarts it, for example after changing its settings |
| `ds2 --server enable` | Installs it as a service that starts with your computer, and starts it |
| `ds2 --server disable` | Stops the service, and no longer starts it with your computer |
| `ds2 --server uninstall` | Removes the service |
| `ds2 --disconnect all` | Closes every session. Use `web`, `ssh`, a port or an IP address to only close some |

The service works on Linux systems with `systemd` and on macOS. On other systems, have your own startup script run `ds2 --server start`.

## Using It Behind a Reverse Proxy

These settings are in the `[server.web]` part of [the settings file](settings-and-files.md#the-settings-file). Restart the server after changing them.

- `tls`: `self-signed`, which is the default, has the server make its own certificate. `cert` uses yours, from `tls_cert` and `tls_key`. `none` uses plain HTTP, for a proxy that adds HTTPS itself.
- `frame_ancestors`: the sites that may show DockSTARTer2 inside a page of theirs, such as a dashboard.
- `allowed_hosts`: the host names that the server answers to, if it uses plain HTTP and has no password. The default is any name.

The last two also have commands:

```bash
ds2 --config-web-ancestors https://organizr.example.com
ds2 --config-web-hosts ds2.example.com
```

The menus are sent over a WebSocket, so your proxy has to pass those on. [SWAG](../apps/swag.md) and [Nginx Proxy Manager](../overrides/nginxproxymanager.md) can both do that.
