# Lab 03 — Conditional Statements

## Purpose

Conditionals, input validation, parity, exit codes and safe temporary files.

## Files

- [`conditionals.sh`](conditionals.sh)

## Run

Copy these files into a fresh dedicated Linux working directory before running; use Bash and standard Linux utilities.

```bash
printf '24\n' | bash conditionals.sh
```

## Corrections and limitations

Zero is even (corrected from the supplied handout). Decimal leading zeros are normalized before arithmetic; input is limited to 18 digits to avoid overflow. Temporary files use mktemp and an EXIT cleanup trap; EOF and invalid input return nonzero. Terminal clearing is skipped for noninteractive output.

## Validation

1/1 scripts passed Bash syntax checks and 12/12 execution cases passed in an isolated Linux environment with Bash 5.2.37.  Original course cloud execution is unverified. Generated machine-specific output is not committed.
