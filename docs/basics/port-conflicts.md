# Port Conflicts

Only one program at a time can use a port of your computer. If something else has the port that an app needs, the app can't start, and Docker gives an error such as one of these:

```text
Bind for 0.0.0.0:8080 failed: port is already allocated
failed to bind host port 0.0.0.0:53/tcp: address already in use
```

## What Has the Port

```bash
ds2 -c status
```

This shows the apps that couldn't start, and what holds their port. If it's another app or container, its name is there. If it's a program on your computer, this finds it, with your port in place of `53`:

```bash
sudo ss -ltunp | grep ':53 '
```

## Giving the App Another Port

SABnzbd and qBittorrent both use port `8080`, for example, so one of them needs another one. Open **Configuration** and then **Configure Applications**, choose the app, and change the variable that has the port in its name:

```bash
SABNZBD__PORT_8080='8081'
```

Then run `ds2 -c`. From now on, you open the app with the new port, such as `http://192.168.1.10:8081`.

Only change the value, not the number in the variable's name. Most apps keep that port inside their container, and other apps still connect to it there: `http://sabnzbd:8080`.

A few apps, such as qBittorrent, FlareSolverr and Navidrome, use the new port inside their container too. Other apps then connect to that one: `http://qbittorrent:8081`.

## Freeing the Port

Some apps only work with their own port, such as the DNS server of [Pi-hole](../apps/pihole.md) and [AdGuard Home](../apps/adguard.md), which has to be on port `53`. Then the other program has to go. These are common ones:

| Port | What often has it |
| --- | --- |
| `53` | `systemd-resolved`, on Ubuntu and others. [Pi-hole's page](../apps/pihole.md) says how to have it give up the port |
| `80` and `443` | A web server on your computer, such as Apache or Nginx |
| `5353` | `avahi-daemon`, which finds other devices on your network |
