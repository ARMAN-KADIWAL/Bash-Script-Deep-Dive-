# Lab 9 — Automating Log File Management

## Files
- [log_rotate.sh](log_rotate.sh)
- [logger.sh](logger.sh)
- [test_log_rotation.sh](test_log_rotation.sh)

Run `bash test_log_rotation.sh` for a self-contained test. For manual practice use a fresh scratch directory and create `.lab9-logs` there. Run logger.sh with a sample count and filename, then `bash /path/to/log_rotate.sh -d . -s 1 -k 3`. The threshold is in MiB; compression and byte comparison precede truncation. Retention is per log, limited to matching archives. Both scripts cooperate via a lock. Do not use on active daemon logs with uncooperative writers.

## Validation
All three scripts passed syntax. Real local small-log preservation, three rotations, archive content comparison, retention and invalid-size rejection passed. Live daemon logs, scheduling and course VM not tested.
