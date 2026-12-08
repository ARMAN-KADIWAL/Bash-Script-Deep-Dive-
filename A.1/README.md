# A.1 — Configure Linux Environment for Bash Scripting and Docker

## Objective
Prepare a Linux development machine with SSH, Docker and common Bash development tools.

## Files
- `setup_environment.sh`: prints the installation plan; changes the host only when run with `--apply`.
- `create_lab_key.sh`: creates a dedicated SSH key without overwriting existing keys or duplicating `authorized_keys` entries.
- `verify_setup.sh`: checks tools, services and the workspace.
- `test_environment.sh`: checks safe key creation and preview-only setup.

## Run
```bash
bash setup_environment.sh                 # Show plan only
sudo bash setup_environment.sh --apply    # Install packages and enable SSH/Docker
bash create_lab_key.sh                    # Create ~/.ssh/lab_key if absent
bash verify_setup.sh
```

The setup script uses Ubuntu's `docker.io` package so it can be run without adding a third-party APT repository. Add the official Docker repository separately only when your environment requires Docker CE. The key helper asks for a passphrase through `ssh-keygen`; it does not disable SSH host-key checking. Applying setup requires an Ubuntu/Debian host with `apt` and `systemd`.