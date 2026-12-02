# Lab 06 — Input & Output Redirection Mastery

## Purpose

Streams, pipes, tee, heredocs, here-strings and file descriptors.

## Files

- [`io_redirection.sh`](io_redirection.sh)
- [`test_redirection.sh`](test_redirection.sh)

## Run

Copy these files into a fresh dedicated Linux working directory before running; use Bash and standard Linux utilities.

```bash
bash io_redirection.sh
bash test_redirection.sh
```

## Corrections and limitations

Corrected stderr redirections and combined output append behavior. Sum of squares uses awk instead of bc. Synthetic account data replaces /etc/passwd examples. The processing summary is reset before each demonstration. Run in a fresh dedicated directory: the examples write and overwrite named output files. stderr contains intentional demo warnings and errors.

## Validation

2/2 scripts passed Bash syntax checks and 2/2 execution cases passed in an isolated Linux environment with Bash 5.2.37. Verified separate output files, sum of squares (385), tee output, error processing and stream swapping. Original course cloud execution is unverified. Generated machine-specific output is not committed.
