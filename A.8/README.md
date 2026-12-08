# A.8 — Orchestrating Local Infrastructure with Docker and Bash Scripts

## Objective
Simulate a local instance, configure a dedicated SSH key, deploy Nginx and demonstrate remote Docker commands over SSH to localhost.

## Files
- `infrastructure_deploy.sh`: creates a local marker, prepares the SSH key if needed and deploys `web-app` on port 8080.
- `remote_management.sh`: connects to `localhost` with the lab key and runs container status/log commands.
- `cleanup.sh`: removes only `web-app`, `remote-app` and the lab marker.
- `test_infrastructure_deploy.sh` and `test_remote_management.sh`: validate SSH and Docker flows with mocks.

## Run
```bash
bash infrastructure_deploy.sh
bash remote_management.sh --deploy   # Optional remote httpd deployment
curl -f http://localhost:8080
bash cleanup.sh
```

The SSH helper does not turn off host-key verification. Make sure local SSH key authentication works and that `localhost` is in `known_hosts`. For remote use, set `REMOTE_HOST` and `REMOTE_USER`. This lab simulates an instance on the same host; it does not provision cloud infrastructure.