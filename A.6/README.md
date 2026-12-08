# A.6 — Modular Docker Operations with Bash Functions

## Objective
Separate image pull, container run, stop and status operations into reusable functions.

## Files
- `docker_functions.sh`: library of Docker helper functions; safe to source.
- `main_workflow.sh`: example workflow that uses the library.
- `test_workflow.sh`: validates the workflow with a mock Docker CLI.

## Run
```bash
bash main_workflow.sh                 # Interactive confirmation before cleanup
bash main_workflow.sh --yes           # Confirm workflow and cleanup automatically
source ./docker_functions.sh
docker_status
```

The workflow uses the `web-server` name and port 8080. It cleans up only that named container after the workflow. The library validates required arguments and quotes Docker CLI arguments.