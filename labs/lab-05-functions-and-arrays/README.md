# Lab 05 — Functions and Arrays in Bash

## Purpose

Functions, indexed and associative arrays, return methods and unit-like tests.

## Files

- [`func_arrays.sh`](func_arrays.sh)
- [`optional_enhancements.sh`](optional_enhancements.sh)

## Run

Copy these files into a fresh dedicated Linux working directory before running; use Bash and standard Linux utilities.

```bash
bash func_arrays.sh
bash optional_enhancements.sh
```

## Corrections and limitations

Requires Bash 4.3+ for namerefs. Integer arguments are normalized as decimal; invalid values are skipped with warnings on stderr. The built-in test runner now reaches the summary even if an assertion fails. Two extra regression tests exercise leading-zero input and invalid arguments. Optional error-trap and timer examples are in a separate script, using awk instead of bc. Arithmetic sums remain subject to Bash's fixed-width integer limits.

## Validation

2/2 scripts passed Bash syntax checks and 2/2 execution cases passed in an isolated Linux environment with Bash 5.2.37. All 11 internal assertions passed.  Original course cloud execution is unverified. Generated machine-specific output is not committed.
