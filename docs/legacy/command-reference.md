# Legacy Command Reference

!!! warning "Legacy DockSTARTer"
    This page is about the original DockSTARTer, which you run with `ds`. For DockSTARTer2, see [Command Reference](../basics/command-reference.md).

This is what `ds --help` shows: every command there is. To see the help for only one command, name it after `--help`:

```bash
ds --help --compose
```

These are the ones you need most:

| Command | What it does |
| --- | --- |
| `ds` | Opens [the menus](menus.md) |
| `ds -c` | Creates your `docker-compose.yml`, gets newer images and starts your apps |
| `ds -c stop` | Stops your apps. `ds -c down` removes their containers too |
| `ds -u` | Updates DockSTARTer and the app templates |
| `ds -e` | Adds variables that are new in the app templates to your files |
| `ds -p` | Removes the Docker resources that nothing uses |

## All Commands

```text
--8<-- "docs/assets/ds_help.txt"
```
