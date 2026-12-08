# A.2 — Bash Scripts for Docker Container Management

## Objective
Pull the official Nginx image, run a named container and clean up only that container.

## Files
- `pull_nginx.sh`: pulls `nginx:latest` and reports the result.
- `run_nginx_container.sh`: creates `my-nginx-server` on host port 8080; starts it if it already exists and is stopped.
- `cleanup_nginx.sh`: stops/removes only `my-nginx-server`.
- `test_docker_scripts.sh`: exercises pull, run and cleanup branches with a mock Docker CLI.

## Run
```bash
bash pull_nginx.sh
bash run_nginx_container.sh
curl -f http://localhost:8080
bash cleanup_nginx.sh
```

Docker must be installed and your user must be authorized to use the Docker daemon. The cleanup script never removes images or unrelated containers.