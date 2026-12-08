# A.5 — Dynamic User Input for Docker Operations

## Objective
Accept a Docker image reference, validate it, pull the image and optionally create a container.

## Files
- `docker_pull.sh`: prompts for an image and pulls it.
- `docker_manager.sh`: prompts for an image, validates it, pulls it and optionally runs a detached container.

## Run
```bash
bash docker_pull.sh
bash docker_manager.sh
```

`test_dynamic_input.sh` checks valid and empty input paths using a mock Docker CLI.

The manager derives a safe container name from the image and adds a timestamp. It refuses empty or malformed input, and it does not replace an existing container. The run choice is optional. Docker Hub/network access is required to pull an image.