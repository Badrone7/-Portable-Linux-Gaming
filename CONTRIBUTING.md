# Contributing

## Setup

Clone the repository. No system installation is needed for syntax checks.

```bash
git clone REPOSITORY_URL
cd portable-linux-gaming
bash -n install-all.sh scripts/*
```

Run ShellCheck when available:

```bash
shellcheck install-all.sh scripts/*
```

## Changes

1. Create a branch from `main`.
2. Keep rootless operation: never require `sudo` inside an installer.
3. Keep downloads restricted to official or documented upstream projects.
4. Test syntax and the changed installer.
5. Update `README.md` or `ROADMAP.md` when behavior changes.
6. Open a pull request describing supported distributions and test results.

Do not commit downloaded runtimes, Wine prefixes, games, credentials, logs, or
proprietary files.

