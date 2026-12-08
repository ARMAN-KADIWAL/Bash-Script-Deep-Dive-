# Lab 15 — Automating System Maintenance Tasks

## Files
- `maintenance.sh` — modular maintenance audit with argument parsing, logging, package-cache action and safe temporary-file cleanup.
- `test_maintenance.sh` — smoke tests for help, dry-run and input validation.

## Run
```bash
bash maintenance.sh --help
bash maintenance.sh --dry-run
bash test_maintenance.sh
```

The default mode is dry-run. Actual package index updates and cleanup require `--apply`; cleanup is restricted to the selected directory and `.tmp` files older than the requested age. Review the target before applying.