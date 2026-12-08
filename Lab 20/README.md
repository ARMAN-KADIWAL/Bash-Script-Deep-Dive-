# Lab 20 — Best Practices for Robust Bash Scripts

## Files
- `robust_template.sh` — CLI parsing, strict mode, safe config validation, logging, dry-run and atomic report writing.
- `test_robust_template.sh` — help, report and invalid-input smoke tests.

## Run
```bash
bash robust_template.sh --help
bash robust_template.sh -n
bash test_robust_template.sh
```

Config files are parsed as simple `KEY=VALUE` records; they are never sourced or executed.