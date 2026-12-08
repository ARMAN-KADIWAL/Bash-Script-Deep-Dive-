# Lab 25 — Performance Optimization in Bash

## Files
- `perf_bench.sh` — generates isolated test data and compares `tr` with Bash parameter expansion, then compares filtering approaches.

## Run
```bash
bash perf_bench.sh
```

All benchmark data is created in a temporary directory and removed automatically. Set `LINES=100000` to change workload size.