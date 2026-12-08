# Lab 13 — Leveraging grep, sed, and awk Together

## Files
- `generate_logs.sh` — creates a deterministic sample log file.
- `grep_sed_awk.sh` — filters ERROR entries, normalizes timestamps and summarizes counts by module.
- `logs.txt` — sample input log.

## Run
```bash
bash generate_logs.sh
bash grep_sed_awk.sh
```

The report is written to `errors_cleaned.txt` beside the scripts.