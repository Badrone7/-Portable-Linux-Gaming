# Security

## Reporting

Do not publish vulnerabilities containing credentials or private system data.
Use GitHub private vulnerability reporting when enabled. Otherwise contact the
repository owner privately.

## Download trust

Installers download executable code from upstream GitHub releases. Review the
scripts and upstream projects before running them. Checksum verification is
planned but not complete; see `ROADMAP.md`.

Never run these installers with `sudo` or as root. Wine applications have the
same file and network access as the Linux user running them. Only run Windows
games and installers from trusted sources.

