# A.3 — Conditional Docker Container Status Management

## Objective
Use Bash `if/else` conditions and Docker inspection to handle three states: running, stopped and missing.

## Script
`test_container_manager.sh` exercises all three branches with a mock Docker CLI.

`container_manager.sh` uses the exact container name `test-nginx`. A running container is left alone; a stopped container is started; a missing container is created on port 8080.

## Run and verify
```bash
bash container_manager.sh
docker stop test-nginx
bash container_manager.sh
docker ps -a --filter name=^/test-nginx$
curl -f http://localhost:8080
```

The script checks exact container existence using `docker container inspect`; it does not rely on partial `grep` matches. A conflicting host port or an existing container created with a different configuration must be resolved by the operator.