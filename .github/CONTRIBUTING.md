# Contributing

This repository holds the pages of [dockstarter.com](https://dockstarter.com). They are written in Markdown and built with [Zensical](https://zensical.org).

## Where the Pages Are

- The home page is `README.md` in the root of this repository.
- The app pages are the `README.md` files of the app templates in [DockSTARTer-Templates](https://github.com/GhostWriters/DockSTARTer-Templates). Change them there; the site picks them up with the next release of the templates.
- Everything else is in `docs`. A new page is added to the `.nav.yml` in its folder.
- The screenshots are taken automatically, from the tapes in `screenshots`.

`docs/README.md` and `docs/apps` are generated, so don't change them.

## Writing

- Link to other pages of the site with relative links, such as `../basics/faq.md`.
- Use `ds2` in commands. The older `ds` is only for the Legacy DockSTARTer pages.

## Building the Site

With a clone of DockSTARTer-Templates next to this one:

```bash
python3 -m venv venv
venv/bin/pip install -r docs/requirements.txt
bash scripts/prepare_docs.sh ../DockSTARTer-Templates
venv/bin/zensical serve
```

This shows the site in your browser and updates it as you change pages.

## Checks

These run on every pull request:

- Markdown files are checked with [markdownlint-cli2](https://github.com/DavidAnson/markdownlint-cli2), using `.markdownlint.yml`
- YAML files are checked with [yamllint](https://github.com/adrienverge/yamllint), using `.yamllint.yml`
- Shell scripts are checked with [shellcheck](https://github.com/koalaman/shellcheck) and [shfmt](https://github.com/mvdan/sh)
