# A.4 — Bash Loop Structures for Docker Image Management

## Objective
Use loops and arrays to list Docker images and interactively select images for removal.

## Files
- `list_images.sh`: formats image repository, tag, ID and size.
- `remove_images.sh`: presents a numbered list and accepts a selected number, `all`, or `q`.

## Run
```bash
bash list_images.sh
bash remove_images.sh
```

`test_images.sh` checks listing and interactive removal using a mock Docker CLI.

Removal is always interactive. The script re-checks the selected image ID before calling `docker rmi`; it does not run `docker image prune` and will not force-remove images. Images used by containers may be rejected by Docker.