# Roadmap

Development order:

```text
Portable Linux Gaming
├── 1. Reliability
│   ├── Verify upstream checksums before extraction
│   ├── Add rollback when an update fails
│   └── Add offline-friendly error messages
├── 2. Compatibility
│   ├── Detect Vulkan and graphics drivers
│   ├── Install rootless DXVK and VKD3D-Proton
│   ├── Support more Debian/Ubuntu versions
│   └── Research Fedora and Arch rootless packages
├── 3. Game management
│   ├── Create one Wine prefix per game
│   ├── Add prefix backup and restore
│   └── Add desktop shortcut generator
├── 4. Quality
│   ├── Add ShellCheck workflow
│   ├── Add installer smoke tests
│   └── Test clean virtual machines
└── 5. Releases
    ├── Add semantic version tags
    ├── Publish checksums
    └── Write upgrade and removal guide
```

## Next tasks

- [ ] Verify Wine archive against upstream SHA256.
- [ ] Detect missing Vulkan, GTK, Python, and archive tools before download.
- [ ] Add `--check`, `--update`, and `--uninstall` options.
- [ ] Add DXVK and VKD3D-Proton installers without sudo.
- [ ] Preserve previous working version during updates.
- [ ] Test Ubuntu 22.04, Ubuntu 24.04, Debian 12, and Debian 13.
- [ ] Add CI syntax and ShellCheck validation.
- [ ] Document online-game and anti-cheat compatibility limits.

## Done

- [x] Rootless Wine staging WOW64 installer.
- [x] Rootless Lutris installer.
- [x] Portable Wine runner linked into Lutris.
- [x] Desktop entry and user-local commands.
- [x] Automatic latest-release discovery.

