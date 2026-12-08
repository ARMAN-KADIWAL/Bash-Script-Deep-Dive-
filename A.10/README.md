# A.10 — Continuous Deployment with Bash, Docker and a Local Registry

## Objective
Build and push a local web application image, deploy a selected version, health-check it and roll back to the previous container if deployment fails.

## Project files
- `setup_registry.sh`: starts a local registry at `localhost:5000` with persistent data in `~/cd-lab/registry-data`.
- `webapp/Dockerfile` and `webapp/index.html`: minimal Nginx application.
- `build_and_push.sh VERSION`: build and push `localhost:5000/webapp:VERSION`.
- `deploy.sh VERSION`: deploy on host port 8080, preserving the current container as a rollback candidate until health checks pass.
- `rollback.sh`: restore the previous deployment.
- `test_scripts.sh`: syntax and argument-validation checks.
- `test_deploy_rollback.sh`: validates deploy, replacement and manual rollback paths with mock Docker/curl commands.

## Run the full workflow
```bash
bash setup_registry.sh
bash build_and_push.sh v1.0
bash deploy.sh v1.0
curl -f http://localhost:8080
# Update webapp/index.html, then:
bash build_and_push.sh v2.0
bash deploy.sh v2.0
bash rollback.sh
```

The Docker registry is local to the machine and is not configured with TLS or authentication. Do not expose it to an untrusted network. The rollback slot is one container deep. A successful deployment removes the previous backup container. Deployment/rollback changes only the named `webapp-prod` and `webapp-prod-backup` containers.