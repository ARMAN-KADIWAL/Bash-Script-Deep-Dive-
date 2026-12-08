# Lab 26 — Collaboration & Sharing Bash Scripts

## Project layout
- `bin/bashtool` — command-line entry point.
- `lib/common.sh` — shared functions.
- `tests/smoke.sh` — smoke tests.
- `completions/bashtool` — Bash completion.
- `install.sh` / `uninstall.sh` — user-local installation.
- `release.sh` and `Makefile` — package and validation helpers.

## Run
```bash
make test
./bin/bashtool --help
./install.sh
```

The installer writes only to `~/.local/bin` and `~/.local/share/bashtool`; it does not require root. The example package build writes to `dist/`.