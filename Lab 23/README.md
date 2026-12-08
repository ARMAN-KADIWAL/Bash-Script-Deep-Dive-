# Lab 23 — Scheduling with Cron

## Files
- `schedule_job.sh` — safely installs, lists and removes only this lab's marked cron entries.
- `heartbeat.sh` — appends a timestamped heartbeat.
- `cron_health.sh` — checks whether a heartbeat is recent.
- `verify_run.sh` — displays and verifies recent heartbeat records.

## Run
```bash
bash schedule_job.sh status
bash schedule_job.sh install
bash schedule_job.sh uninstall
```

Cron changes are only made when `install` is explicitly requested. Existing unrelated crontab entries are preserved.