# Lab 24 — Writing Secure & Maintainable Bash Scripts

## Files
- `secure_template.sh` — secure defaults, input validation, timestamped logging, least-privilege checks and atomic file output.
- `test_secure_template.sh` — syntax, dry-run and argument validation tests.

## Run
```bash
bash secure_template.sh --help
bash secure_template.sh -n
bash test_secure_template.sh
```

Secrets are not accepted in the configuration file and are never printed by this template.