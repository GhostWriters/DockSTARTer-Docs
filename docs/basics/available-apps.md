# Available Apps

DockSTARTer2 comes with more than 180 apps. Each has a page in the **Apps** section of this site, and **Select Applications** in the menus lists them with a description. See [Choosing Apps](choosing-apps.md).

This lists them on the command line, and shows a single app's page:

```bash
ds2 -l
ds2 --man sonarr
```

## On a Raspberry Pi or Another ARM Computer

Every app works on `x86_64` computers, and most work on 64-bit ARM (`aarch64`) too. An app does if its folder in [our templates](https://github.com/GhostWriters/DockSTARTer-Templates/tree/main/.apps) has a file whose name ends in `.aarch64.yml`.

## Deprecated Apps

Some apps are marked as deprecated, usually because nobody develops them any more. They keep working if you have them, but choose something else for a new setup. `ds2 --list-deprecated` lists them.

## An App That Isn't There

You can add any app that runs in Docker yourself, with a [user template](../advanced/user-templates.md) or in your [override file](../overrides/introduction.md).
