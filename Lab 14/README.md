# Lab 14 — String Manipulation in Bash

## Files
- `string_manipulation.sh` — accepts an argument or interactive input, calculates string length, extracts a substring and replaces matching text.

## Run
```bash
bash string_manipulation.sh abcdefgh
bash string_manipulation.sh
```

Substring offset is zero-based. The script uses `read -r` and quoted variable expansions.