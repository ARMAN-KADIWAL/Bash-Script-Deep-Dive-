# Lab 17 — Case Study: Ops Mini Suite

## Files
- `admin_tool.sh` — menu and CLI entry point.
- `maintenance.sh` — read-only system health summary and log.
- `proc_guard.sh` — manages the bounded demo worker.
- `worker.sh` — heartbeat worker.
- `systemd-example.service` — reference unit only; not installed.

## Run
```bash
bash admin_tool.sh --help
bash admin_tool.sh health
bash admin_tool.sh
```

Process start/stop is explicit. Maintenance actions are read-only. The example systemd unit is documentation and is not installed on the host.