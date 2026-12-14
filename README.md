# Energy Access Explorer Website

This repository contains a very traditional template/view way of building our
website.

Presentation assets shared with the tool, admin and account pages — the EAE
logos, Lato, `style.css`, `nav.css`, `thumbnails.css`, `nav.js`, the locale
picker and the web-toolbelt modules — are not here: they live in the monorepo's
`common/` and are served at `/common/assets/…`. Template links use that path.
What remains under `assets/` is this site's own: page CSS, the account and
subscribe scripts, and its images.

## Requirements

We use [mustache](https://mustache.github.io/) templates, Go and BSDmake.

You can use whichever implementation of mustache you wish. A small utility in Go
is given. If you Go installed simply go to the next section.

## Building & Hacking

Once you have the requirements installed, edit the variables in the `.env` file
and run: (`bmake` in Linux)

	$ make build start

**Important:** Do not add images/binary files to this repository. (no non-code, ok?)

## License

This project is licensed under MIT. Additionally, you must read the
[attribution page](https://www.energyaccessexplorer.org/attribution)
before using any part of this project.
