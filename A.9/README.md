# A.9 — Master Bash Error Handling for Docker Operations

## Objective
Compare an unhandled Docker error with guarded and user-friendly error handling.

## Files
- `docker_error_demo.sh`: intentionally attempts a missing image with `--pull=never`, so it fails without initiating a network pull.
- `docker_resilient.sh`: enables strict mode, checks prerequisites and reports the failed Docker operation.
- `docker_working_example.sh`: runs a valid image using `--rm`.
- `test_error_handling.sh`: checks CLI failure paths using a mock Docker executable.

## Run
```bash
bash docker_error_demo.sh       # Expected to fail; no network pull
bash docker_resilient.sh        # Expected handled failure
bash docker_working_example.sh  # Pulls/runs hello-world if needed
bash test_error_handling.sh
```

The deliberately failing scripts return non-zero as part of the lesson. `hello-world` needs an available image or network access. Tests use a temporary mock Docker executable and do not change the real Docker daemon.