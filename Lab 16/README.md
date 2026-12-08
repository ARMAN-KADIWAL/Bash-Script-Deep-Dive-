# Lab 16 — Managing Processes with Bash

## Files
- `worker.sh` — finite heartbeat worker with graceful TERM handling.
- `pid_helper.sh` — starts, stops and checks the worker using a PID file.
- `system_monitor.sh` — read-only process snapshot.
- `monitor_restart.sh` — bounded monitor that restarts a stopped worker and records JSON events.

## Run
```bash
bash pid_helper.sh start
bash pid_helper.sh status
bash pid_helper.sh stop
bash system_monitor.sh
bash monitor_restart.sh 2 5
```

Runtime PID/log files are stored in `.runtime/` and ignored by Git. The worker exits after a bounded number of heartbeats.