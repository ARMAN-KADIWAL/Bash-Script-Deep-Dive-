# Progress

| Lab | Scripts | Syntax | Local execution | Original cloud environment |
|---|---:|---|---|---|
| [01](../Lab%201/) | 6 | 6/6 pass | 6/6 pass | Not verified |
| [03](../Lab%203/) | 1 | 1/1 pass | 12/12 execution cases pass | Not verified |
| [04](../Lab%204/) | 3 | 3/3 pass | 4/4 execution cases pass | Not verified |
| [05](../Lab%205/) | 2 | 2/2 pass | 2/2 execution cases pass | Not verified |
| [06](../Lab%206/) | 2 | 2/2 pass | 2/2 execution cases pass | Not verified |

**New batch:** 8 scripts, 20 execution cases, 11 internal Lab 05 assertions, all passed on Bash 5.2.37. Six supplied documents contained four unique labs; duplicate Lab 05 and Lab 06 files were not committed twice. Bash Lab 02 is not supplied.

Validation refers to an isolated Linux environment, not completion of a course or assessment.

## Labs 07–10 and repository reorganization

- [Lab 7 — Modular Backup Script](../Lab%207/): Backup, restore, exclusions and retention; local fixture workflow passed.
- [Lab 8 — File Handling in Bash](../Lab%208/): File operations, trash restore and overwrite refusal; local fixture workflow passed.
- [Lab 9 — Automating Log File Management](../Lab%209/): Gzip rotation and per-log retention; local fixture workflow passed.
- [Lab 10 — Mini File Maintenance Toolkit](../Lab%2010/): Deduplication, organization, archive restore and CSV; local fixture workflow passed.

Nine new Bash scripts passed syntax checks on Bash 5.2.37. All four new lab workflows ran successfully, including three committed regression suites, byte-for-byte restore and archive comparisons, CSV validation and existing-destination rejection. All eleven new source/config blobs match the tested local bytes. All 20 pre-existing lab files were moved without changing their bytes. Previous Lab 01 and 03–06 execution records are historical, not fresh tests in this batch. The old labs/ layout is removed from main; Git history is preserved. Lab 02 was not supplied as a Bash lab. Live systems and original course cloud VM are unverified. Backup retention runs after successful archive validation, log rotation is for marked test directories and cooperating writers, and Lab 10 preserves archived originals; optional email/config/progress extensions are not implemented.
