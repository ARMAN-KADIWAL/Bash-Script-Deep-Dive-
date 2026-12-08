#!/usr/bin/env bash
echo "Attempting an intentionally unavailable local-only image..."
# --pull=never prevents an unintended registry pull during this failure demo.
docker run --pull=never --rm bash-docker-lab-image-that-does-not-exist:demo
echo "This line is skipped only when the calling shell enables errexit; this script itself demonstrates default Bash behavior."