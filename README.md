# Energy Access Explorer Website

This repository contains a very traditional template/view way of building our
website.

Some of the stylesheets in this repository are used by the
[tool](https://github.com/energyaccessexplorer/tool).

## Requirements

We use [mustache](https://mustache.github.io/) templates, Go and BSDmake.

You can use whichever implementation of mustache you wish. A small utility in Go
is given. If you Go installed simply go to the next section.

## Building & Hacking

Once you have the requirements installed, edit the variables in the `.env` file
and run: (`bmake` in Linux)

	$ make build start

**Important:** Do not add images/binary files to this repository. (no non-code, ok?)

Shared presentation assets (logos, shared stylesheets and scripts) are served
from the monorepo's common assets. Set `COMMON_ASSETS` in `.env` to their URL
prefix (for example `https://<env-origin>/common/assets`) to load them from
there; leave it empty to fall back to the bundled copies under `assets/`.

## License

This project is licensed under MIT. Additionally, you must read the
[attribution page](https://www.energyaccessexplorer.org/attribution)
before using any part of this project.
