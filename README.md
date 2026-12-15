# imagedmc — Java 25 image

Custom Java 25 (Temurin JRE) image for game panels, built and published to GHCR by GitHub Actions on every push to `main`.

**Image:** `ghcr.io/ateemprogramer/imagedmc:latest`

## Files

- `Dockerfile` — base image + panel tools (curl, git, sqlite3, tini, …), non-root `container` user
- `entrypoint.sh` — runs the panel's `STARTUP` command
- `.github/workflows/docker-publish.yml` — builds and pushes the image
