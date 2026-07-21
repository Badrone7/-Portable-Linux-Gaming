# Portable Linux Gaming

Install Wine and Lutris without `sudo`. This project creates a rootless,
user-local Windows gaming setup for x86_64 Linux systems.

No system package is replaced. No root access is requested. Wine, Lutris, and
all launchers stay inside the current user's home directory.

## Open source

Portable Linux Gaming is open-source software released under the
[MIT License](LICENSE). Its installer scripts are public, readable, modifiable,
and redistributable.

The core software downloaded by these installers is also open source:

- [Wine](https://www.winehq.org/) is an open-source Windows compatibility layer.
- [Lutris](https://lutris.net/) is an open-source game manager.
- [Kron4ek Wine-Builds](https://github.com/Kron4ek/Wine-Builds) provides public
  Wine build scripts and releases.

Each upstream project keeps its own license. Windows games, launchers, online
services, DRM, and anti-cheat software are not part of this repository and may
be proprietary.

## Features

- No `sudo` or root account required
- Latest Wine Staging WOW64 build discovered automatically
- 32-bit and 64-bit Windows application support without host multilib packages
- Rootless Lutris installation on supported Debian/Ubuntu systems
- Portable Wine registered automatically as a Lutris runner
- User-local commands and Lutris desktop entry
- Normal host network access for supported online games
- Repeatable installers suitable for another compatible Linux PC
- Updates by rerunning the same scripts

## Quick start

Clone the repository and install both components:

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd portable-linux-gaming
./install-all.sh
```

Install only one component:

```bash
./scripts/install-portable-wine
./scripts/install-portable-lutris
```

Run a Windows game or installer:

```bash
wine-game "/path/to/game.exe"
```

Open Wine configuration:

```bash
wine-game
```

Open Lutris:

```bash
lutris-portable
```

If commands are not found, add the user-local binary directory to the shell:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

## Requirements

### Wine

- x86_64 Linux with glibc
- Bash
- `curl`
- `tar` with XZ support
- `sha256sum`
- Working display, audio, and GPU drivers

### Lutris

- Debian/Ubuntu-style x86_64 Linux
- `dpkg-deb`
- Python 3 and `pip`
- PyGObject, GTK 3, PyYAML, and Requests from the host system
- Working display and GPU drivers

The Lutris installer downloads remaining portable Python modules into its own
user-local directory.

## Installation locations

| Component | Default location |
|---|---|
| Wine | `~/.local/share/portable-wine` |
| Wine game prefix | `~/.local/share/wineprefixes/games` |
| Lutris | `~/.local/share/portable-lutris` |
| Lutris data | `~/.local/share/lutris` |
| Commands | `~/.local/bin` |
| Desktop entry | `~/.local/share/applications/lutris-portable.desktop` |

`XDG_DATA_HOME` and `WINEPREFIX` are respected where applicable.

## Online games

Wine and Lutris use the host network directly. This project does not place them
inside a network sandbox. Online play still depends on the game servers, host
firewall, router, DRM, and anti-cheat compatibility.

Some kernel-level anti-cheat systems reject Wine even when networking works.
Check the game's current Linux/Wine support before buying or installing it.

## Updating

Run the installers again:

```bash
./install-all.sh
```

They discover current upstream releases and update the `current` symlinks after
successful extraction.

## Project structure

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

See [ROADMAP.md](ROADMAP.md) for planned work and
[CONTRIBUTING.md](CONTRIBUTING.md) for contribution instructions.

## Security

Installers download executable releases from public upstream GitHub projects.
Review scripts before running them and only install games from trusted sources.
Never run these scripts as root. See [SECURITY.md](SECURITY.md) for reporting and
trust details.

## Limitations

"Portable" means rootless and user-local. Applications still depend on the
host Linux kernel, graphics stack, display server, audio system, and selected
GTK/Python libraries. Universal support for every distribution, CPU, Windows
game, DRM platform, or anti-cheat system is not possible.

## License

Portable Linux Gaming is licensed under the [MIT License](LICENSE).
Downloaded upstream software remains covered by its respective license.
