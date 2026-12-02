# Lab 7 — Modular Backup Script

Independent source-based implementation. Run `bash test_backup.sh` for an isolated backup, restore, retention and configuration override test. For manual use prepare disposable sample directories; preview with `bash backup.sh -s sample_data/documents -d backups -e '*.tmp' -k 3 -n`, then omit `-n` to execute. Only source trusted Bash configuration files. Use a dedicated private destination; matching older archives are removed only after a new readable archive is created. Logs live in the destination. Extract archive paths into a scratch directory and compare restored contents. `bash analyze_logs.sh backups` summarizes events. Concurrent source modifications, offsite storage, encryption and production disaster recovery are not tested.

## Files
- [backup.sh](backup.sh)
- [backup.conf](backup.conf)
- [custom.conf](custom.conf)
- [analyze_logs.sh](analyze_logs.sh)
- [test_backup.sh](test_backup.sh)

Bash syntax and real fixture execution passed locally; original course VM not verified.
