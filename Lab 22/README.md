# Lab 22 — Parallel Execution & Background Jobs

## Files
- `parallel_runner.sh` — bounded background jobs and `xargs -P` simulation modes.
- `worker_pool.sh` — small FIFO-based worker demonstration.
- `targets.txt` — non-routable example labels; requests are simulated, not sent to the network.

## Run
```bash
bash parallel_runner.sh
bash parallel_runner.sh --method xargs --jobs 4
bash worker_pool.sh
```