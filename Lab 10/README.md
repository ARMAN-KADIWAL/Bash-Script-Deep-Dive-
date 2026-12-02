# Lab 10 — Mini File Maintenance Toolkit

## Files
- [file_maint.sh](file_maint.sh)
- [test_file_maint.sh](test_file_maint.sh)

Run `bash test_file_maint.sh` for the complete fixture test (Python 3 validates CSV). For manual practice use a disposable source: `bash file_maint.sh -s source -o new-output -t 30 -e 'txt pdf' -n`. Remove -n only after reviewing. Output must be new and outside sources. Duplicate detection uses SHA-256 plus byte comparison, retains the newest copy and moves older duplicates to a recovery tree. Extension-based organization preserves paths. Old remaining files are archived without permanently deleting originals. CSV quotes are escaped. Dry run does not change files or write reports. Optional email/config/progress extensions are omitted. Do not use on production data or concurrent writers; rollback after partial failure is not tested.

## Validation
Both Bash syntax checks and the real fixture suite passed: dry run, deduplication, organization, restore, CSV and invalid destination refusal. Original course VM not verified.
