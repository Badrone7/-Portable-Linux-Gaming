# Portable Linux Gaming

Rootless installers for Wine and Lutris. Everything installs under the current
user's home directory; no `sudo`, system package changes, or root access.

## Supported systems

- x86_64 Linux with glibc
- Wine: distributions providing `bash`, `curl`, `tar`, and `sha256sum`
- Lutris: Debian/Ubuntu-style systems providing `dpkg-deb`, Python 3,
  PyGObject/GTK 3, PyYAML, and GPU drivers

"Portable" means rootless, user-local installation. Wine and Lutris still use
host kernel, display, audio, GTK, and GPU/Vulkan drivers. Universal support for
every Linux distribution, CPU, Windows game, DRM system, or anti-cheat system
is not possible.

## Install

Install both:

```bash
./install-all.sh
```

Or install separately:

```bash
./scripts/install-portable-wine
./scripts/install-portable-lutris
```

Installed commands:

```bash
wine-game "/path/to/game.exe"
lutris-portable
```

Run `wine-game` without arguments to open Wine configuration. Lutris detects
the installed portable Wine build as runner `portable-wine`.

## Locations

- Wine: `~/.local/share/portable-wine`
- Wine prefix: `~/.local/share/wineprefixes/games`
- Lutris: `~/.local/share/portable-lutris`
- Commands: `~/.local/bin`

`XDG_DATA_HOME` and `WINEPREFIX` are respected where applicable.

## Updates

Run installers again. They discover current upstream releases and switch the
`current` symlink after successful extraction.

## Project tree

```text
portable-linux-gaming/
├── .github/
│   └── ISSUE_TEMPLATE/
│       ├── bug_report.md
│       └── feature_request.md
├── scripts/
│   ├── install-portable-lutris
│   └── install-portable-wine
├── .gitignore
├── CONTRIBUTING.md
├── LICENSE
├── README.md
├── ROADMAP.md
├── SECURITY.md
└── install-all.sh
```

See [ROADMAP.md](ROADMAP.md) for planned work.

## Upstream projects

- [Wine builds by Kron4ek](https://github.com/Kron4ek/Wine-Builds)
- [Lutris](https://github.com/lutris/lutris)

This project downloads upstream binaries at install time. It does not bundle or
redistribute Wine, Lutris, Windows games, or proprietary dependencies.

