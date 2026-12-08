# Lab 19 — Debugging Bash Scripts Effectively

## Files
- `debug_demo.sh` — optional tracing to a separate trace log.
- `fixed_demo.sh` — corrected input handling and numeric comparison.
- `minimal_repro.sh` — small reproducible example for quoting and condition checks.

## Run
```bash
bash debug_demo.sh
bash debug_demo.sh --debug
bash fixed_demo.sh
bash minimal_repro.sh
```

`debug_demo.sh --debug` writes execution traces to `trace.log`; it does not expose shell traces in normal output.