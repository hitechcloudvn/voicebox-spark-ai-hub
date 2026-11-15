# Deployment Guide (English)

How to run the **Voicebox Spark AI Hub Wrapper** image.
Tiếng Việt: [docs/vi/deployment.md](../vi/deployment.md)

## Prerequisites

- Docker 24+ (or Docker Engine with Compose v2).
- A host with **linux/arm64** (for example NVIDIA DGX Spark or any ARM64 server).
  The image is currently published for `linux/arm64` only.
- Optional: an NVIDIA GPU with drivers if you want hardware-accelerated inference.

## Quick start

### Docker

```bash
docker run -d --name voicebox \
  -p 17493:17493 \
  -v voicebox-data:/data \
  -v voicebox-models:/models \
  ghcr.io/hitechcloudvn/voicebox-spark-ai-hub:latest
```

Open <http://localhost:17493> in your browser.

### Docker Compose

A ready-to-use [`docker-compose.yml`](../../docker-compose.yml) is provided at the repository
root:

```bash
docker compose up -d
docker compose logs -f   # optional: follow logs
```

## Volumes

| Container path | Purpose | Suggested mount |
| --- | --- | --- |
| `/data` | Runtime data: databases, settings, generated output | named volume `voicebox-data` or a host directory |
| `/models` | Model weights and caches (`VOICEBOX_MODELS_DIR`) | named volume `voicebox-models` or a fast host SSD |

Both directories are owned by the non-root `voicebox` user used inside the container.

## Networking

| Port | Protocol | Purpose |
| --- | --- | --- |
| `17493` | HTTP | Voicebox web app + backend API + `/health` endpoint |

The frontend automatically discovers the backend URL from the browser origin, so the same image
works behind a reverse proxy or a custom port mapping without extra configuration.

## Health check

The image ships a Docker `HEALTHCHECK` that probes `http://localhost:17493/health` every 30
seconds (60 s start-up grace). Check status with:

```bash
docker inspect --format '{{json .State.Health.Status}}' voicebox
```

## Upgrading

```bash
docker pull ghcr.io/hitechcloudvn/voicebox-spark-ai-hub:latest
docker compose up -d    # or: docker stop voicebox && docker rm voicebox && docker run ...
```

Your data in `/data` and `/models` is preserved across upgrades.

## Using versioned tags

For reproducible deployments pin a release tag instead of `latest`:

```bash
docker pull ghcr.io/hitechcloudvn/voicebox-spark-ai-hub:v0.1.0
```

Tags follow [Semantic Versioning](https://semver.org/) and match the Git tags and GitHub/GitLab
Releases of this repository.

## Spark AI Hub integration

Run the container next to Spark AI Hub and expose port `17493` to the Hub's network. Because the
frontend uses `window.location.origin`, you can safely publish the service through Spark AI Hub's
reverse proxy — no extra environment variables are required.

## Troubleshooting

| Symptom | Likely cause / fix |
| --- | --- |
| Container restarts, `exec format error` | Host is not arm64 — use an ARM64 machine or build for your platform. |
| Web UI loads but models are missing | `/models` volume not mounted — attach a persistent volume to `/models`. |
| Health check unhealthy right after start | Model loading can take a while; the 60 s grace period usually covers it. Inspect `docker logs voicebox`. |
| Permission errors on bind mounts | Ensure the mounted host directory is writable by uid/gid of the `voicebox` user. |
