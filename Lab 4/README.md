# Lab 04 — Implementing Loops in Bash

## Purpose

For, while and until loops; break, continue, file processing and monitoring.

## Files

- [`loops.sh`](loops.sh)
- [`sample_data.txt`](sample_data.txt)
- [`file_processor.sh`](file_processor.sh)
- [`system_monitor.sh`](system_monitor.sh)

## Run

Copy these files into a fresh dedicated Linux working directory before running; use Bash and standard Linux utilities.

```bash
printf 'hello\nexit\n' | bash loops.sh
bash file_processor.sh
bash system_monitor.sh
```

## Corrections and limitations

Interactive input terminates on EOF as well as `exit`. The included sample_data.txt is required for loops.sh; file_processor.sh creates five sample files, so run it in a dedicated working directory. System monitor performs three timed cycles. File reads handle a final unterminated line.

## Validation

3/3 scripts passed Bash syntax checks and 4/4 execution cases passed in an isolated Linux environment with Bash 5.2.37.  Original course cloud execution is unverified. Generated machine-specific output is not committed.
