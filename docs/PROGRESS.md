# Progress

## Existing labs

| Lab | Verification |
|---|---|
| [01](../Lab%201/) | 6 scripts passed syntax and local execution in the earlier repository validation |
| [03](../Lab%203/) | 1 script; 12/12 execution cases passed in earlier validation |
| [04](../Lab%204/) | 3 scripts; 4/4 execution cases passed in earlier validation |
| [05](../Lab%205/) | 2 scripts; 2/2 execution cases passed in earlier validation |
| [06](../Lab%206/) | 2 scripts; 2/2 execution cases passed in earlier validation |
| [07](../Lab%207/) | Backup, restore, exclusions and retention fixture tests passed in earlier validation |
| [08](../Lab%208/) | File operations, trash restore and overwrite-refusal fixture tests passed in earlier validation |
| [09](../Lab%209/) | Gzip rotation and per-log retention fixture tests passed in earlier validation |
| [10](../Lab%2010/) | Deduplication, organization, restore and CSV fixture tests passed in earlier validation |

## Added labs 11–26

| Lab | Files added | Local verification |
|---|---|---|
| [11 — Text Processing](../Lab%2011/) | `text_process.sh`, `sample.txt` | Script executed; field extraction, sorting, duplicates and word-frequency pipeline checked |
| [12 — awk](../Lab%2012/) | `awk_demo.sh`, `data.csv` | Script executed; extraction, averages, filters and formatted report checked |
| [13 — grep/sed/awk](../Lab%2013/) | `generate_logs.sh`, `grep_sed_awk.sh` | Generated 10 sample log lines; ERROR pipeline produced module totals |
| [14 — String Manipulation](../Lab%2014/) | `string_manipulation.sh` | Length, substring and replacement output checked; all-match/first-match examples included |
| [15 — System Maintenance](../Lab%2015/) | `maintenance.sh`, `test_maintenance.sh` | Help, dry-run and invalid-input tests passed; no system package update or host-wide cleanup performed |
| [16 — Process Management](../Lab%2016/) | Worker, PID helper, monitor and restart scripts | Start/status/stop cycle and bounded restart monitor passed |
| [17 — Ops Mini Suite](../Lab%2017/) | Admin tool, maintenance, process guard, worker and service example | Health report and worker start/status/stop passed; service unit is reference-only |
| [18 — Error Handling](../Lab%2018/) | `err_handling.sh`, `test_components.sh` | Dependency check, retry success path and smoke tests passed |
| [19 — Debugging](../Lab%2019/) | Debug, fixed and minimal-reproduction scripts | Fixed examples and separate xtrace log path executed |
| [20 — Robust Scripts](../Lab%2020/) | Template and smoke tests | Help, dry-run, config validation and JSON report write passed |
| [21 — APIs with curl + jq](../Lab%2021/) | API client and CLI tests | CLI/input validation passed; no live API request was made |
| [22 — Parallel Jobs](../Lab%2022/) | Parallel runner, xargs mode, worker pool and target list | Background, xargs and FIFO worker-pool demos passed using simulated tasks |
| [23 — Cron Scheduling](../Lab%2023/) | Scheduler, heartbeat, health check and verifier | Install/status/uninstall tested with a mock crontab; unrelated existing entry was preserved |
| [24 — Secure Scripts](../Lab%2024/) | Secure template and smoke tests | Help, dry-run, config permissions, secret-key filtering and atomic report write passed |
| [25 — Performance Optimization](../Lab%2025/) | `perf_bench.sh` | Benchmark ran with a reduced 150-line validation workload; default workload is 100,000 lines |
| [26 — Collaboration & Sharing](../Lab%2026/) | CLI, library, tests, completion, installer, uninstaller, release script and Makefile | Syntax, smoke test, release archive and isolated user-local install/CLI/uninstall passed |

## Batch validation notes

- All 40 Bash source files passed `bash -n` in the local validation environment.
- The new Lab 11–26 smoke checks passed, including the mocked cron install/uninstall cycle and preservation of an unrelated crontab entry.
- Local tests used a Linux Bash environment. The original Al Nafi cloud terminal was not directly accessed or re-tested.
- Lab 21 network/API behavior was not exercised; it requires a real endpoint and, where needed, an `API_KEY` environment variable.
- Lab 23 was tested through a mock `crontab` command. No actual host crontab was modified.
- Lab 15 destructive/privileged actions were not run. Its cleanup is limited to an explicitly selected directory; package-cache update requires `--apply`.
- Lab 17's systemd unit is an example only and is not installed.
- Lab 22 targets are simulated labels; no network requests are made.
- Lab 26 install/uninstall was tested under a temporary HOME directory, not the user's actual profile.
- Lab 02 remains absent because its source material was not supplied.
## Advanced Docker + Bash labs (A.1–A.10)

| Lab | Main implementation | Local validation |
|---|---|---|
| [A.1 — Linux/Docker environment](../A.1/) | Setup preview/apply script, non-overwriting SSH key helper, environment verifier | Preview and key-helper checks passed with temporary HOME and mocked ssh-keygen |
| [A.2 — Docker container management](../A.2/) | Nginx image pull, named container run/start and scoped cleanup | Mocked Docker pull, create and cleanup paths passed |
| [A.3 — Conditional container states](../A.3/) | Missing/stopped/running container branches | All three branches passed with mock Docker |
| [A.4 — Image loops](../A.4/) | Image listing and interactive image selection/removal | Listing, numbered-selection and confirmation paths passed with mock Docker |
| [A.5 — Dynamic Docker input](../A.5/) | Image-reference validation, pull and optional container run | Valid input, optional skip and empty-input rejection passed |
| [A.6 — Docker functions](../A.6/) | Reusable Docker function library and main workflow | Workflow path passed with mock Docker |
| [A.7 — Docker backup and cron](../A.7/) | Container image/data archives, health check and marked cron install/uninstall | Backup artifacts created; cron install/uninstall preserved an unrelated entry using mocks |
| [A.8 — Local infrastructure/SSH](../A.8/) | Local deployment, SSH key preparation, remote command script and scoped cleanup | Deployment and SSH call paths passed with mocked Docker, curl, ssh and ssh-keygen |
| [A.9 — Docker error handling](../A.9/) | Intentional local-only failure, ERR trap and working example | Error trap path passed with mock Docker |
| [A.10 — Local registry CD](../A.10/) | Registry setup, build/push, deployment, health check and rollback | Syntax, version validation, replacement deployment and manual rollback paths passed with mocks |

### Advanced track validation notes

- All 39 Bash scripts in A.1–A.10 passed bash -n.
- All 13 lab test scripts passed in an isolated local test run.
- Docker, SSH, curl, crontab and sleep were mocked for the tests. No real Docker image was pulled, no registry was exposed, no actual SSH session was opened, and no real crontab was modified.
- A.1 setup was run in preview mode only. Package installation and service enablement were not applied to the host.
- The scripts have not been executed in the original Al Nafi cloud terminal. Run the lab workflows there to verify compatibility with that machine's Docker, SSH and systemd configuration.
- The local Docker registry example is intended for a trusted lab machine only; its README documents that it has no TLS or authentication configured.
