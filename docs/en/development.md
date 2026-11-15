# Development & Release Guide (English)

How the project is built, tested and released.
Tiếng Việt: [docs/vi/development.md](../vi/development.md)

## Repository layout

```text
voicebox-spark-ai-hub/
├── .github/workflows/publish.yml   # CI/CD: build image, push to GHCR, publish GitHub Releases
├── .gitlab-ci.yml                  # CI/CD: publish GitLab Releases on tags
├── Dockerfile                      # Multi-stage build of the Voicebox wrapper image
├── docker-compose.yml              # One-command local startup
├── README.md                       # Project overview (bilingual)
├── CHANGELOG.md                    # Release history (bilingual)
├── CONTRIBUTING.md                 # Contribution guidelines (bilingual)
└── docs/
    ├── en/                         # English documentation
    └── vi/                         # Vietnamese documentation
```

## How the image is built

The `Dockerfile` is a multi-stage build:

1. **`frontend`** (based on `oven/bun:1`) — clones [jamiepine/voicebox](https://github.com/jamiepine/voicebox)
   at the pinned `VOICEBOX_REF`, patches the server URL resolution so it follows
   `window.location.origin`, removes Tauri/landing workspaces, and builds the web app with Vite.
2. **`backend-builder`** (based on `python:3.11-slim`) — installs PyTorch (CUDA 13.0 wheels) and
   the backend requirements, plus `chatterbox-tts`, `hume-tada` and `Qwen3-TTS`.
3. **Runtime** (based on `python:3.11-slim`) — copies the built frontend and the backend
   environment, runs as the non-root `voicebox` user, exposes port `17493`, and defines a health
   check on `/health`.

### Pinned upstream version

The upstream Voicebox source is pinned with:

```dockerfile
ARG VOICEBOX_REF=75abbb02c3bec49f1aebebc9776ef601f38a43bc
```

To bump the upstream version, change `VOICEBOX_REF` in **both** build stages of the `Dockerfile`,
rebuild in CI and verify the frontend patch still applies cleanly.

## Local development

Release artifacts are **never** built locally — CI/CD does that. For a quick local iteration you
can still build the image on an arm64 machine:

```bash
docker build -t voicebox-spark-ai-hub:dev .
docker compose up -d
```

Note: the build downloads large Python wheels (PyTorch) and needs a good network link.

## CI/CD pipeline

### GitHub Actions — `.github/workflows/publish.yml`

| Trigger | What happens |
| --- | --- |
| Push to `main` | Build `linux/arm64` image, push to `ghcr.io/hitechcloudvn/voicebox-spark-ai-hub` with tags `latest` and `sha-<short>` |
| Push of a `v*` tag | Same build, additionally tagged `vX.Y.Z`, `vX.Y`, `vX` — then a **GitHub Release** is created with notes extracted from `CHANGELOG.md` |
| Manual (`workflow_dispatch`) | Build and push on demand |

### GitLab CI — `.gitlab-ci.yml`

| Trigger | What happens |
| --- | --- |
| Push of a `v*` tag | A **GitLab Release** is created with notes extracted from `CHANGELOG.md` (no image build — the image is built by GitHub Actions) |

## Cutting a release

1. Update `CHANGELOG.md`: add a new `## [X.Y.Z] - YYYY-MM-DD` section with **both** an
   `### English` and a `### Tiếng Việt` part.
2. Commit on `main` and push to GitHub (and GitLab).
3. Create and push an annotated tag:

   ```bash
   git tag -a vX.Y.Z -m "vX.Y.Z — <short bilingual summary>"
   git push origin vX.Y.Z
   git push gitlab vX.Y.Z
   ```

4. CI/CD builds the image and publishes the releases automatically. Verify:
   - GitHub: <https://github.com/hitechcloudvn/voicebox-spark-ai-hub/releases>
   - GitLab: <https://gitlab.com/hitechcloudvn/voicebox-spark-ai-hub/-/releases>
   - Image: <https://github.com/hitechcloudvn/voicebox-spark-ai-hub/pkgs/container/voicebox-spark-ai-hub>

## Naming conventions

| Item | Value |
| --- | --- |
| Organization | `hitechcloudvn` (HiTechCloud Việt Nam) |
| Repository | `voicebox-spark-ai-hub` |
| Container image | `ghcr.io/hitechcloudvn/voicebox-spark-ai-hub` |
| Product name | Voicebox Spark AI Hub Wrapper |
| Version tags | `vMAJOR.MINOR.PATCH` (SemVer) |

## Commit message convention

Conventional Commits, subject in English + Vietnamese translation, with co-author trailers —
see [CONTRIBUTING](../../CONTRIBUTING.md).
