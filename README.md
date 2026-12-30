<p align="center"><img src="docs/presentation/images/banner-en.png" alt="Voicebox for DGX Spark: The Voicebox voice studio as a self-contained arm64 image for NVIDIA DGX Spark"></p>

# Voicebox for DGX Spark

**English** · [Tiếng Việt](README.vi.md)

A thin Docker wrapper around [jamiepine/voicebox](https://github.com/jamiepine/voicebox), used by the Spark AI Hub. It builds the official web frontend and Python backend from a pinned commit and serves both on port **17493**. The image is built for linux/arm64 hosts such as DGX Spark.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/voicebox-spark-ai-hub-en.pptx), [PDF](docs/presentation/voicebox-spark-ai-hub-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="What the image provides: Voicebox web app; Persistent data; Health check; Non-root runtime"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Pin → Frontend → Backend → Runtime"></p>

## Quick start

**Docker:**

```bash
docker run -d --name voicebox \
  -p 17493:17493 \
  -v voicebox-data:/data \
  -v voicebox-models:/models \
  ghcr.io/hitechcloudvn/voicebox-spark-ai-hub:latest
```

**Docker Compose:**

```bash
docker compose up -d
```

Then open <http://localhost:17493>.

## Volumes and ports

| Path / Port | Purpose |
| --- | --- |
| `/data` | Persistent runtime data (databases, settings) |
| `/models` | Persistent model storage (`VOICEBOX_MODELS_DIR`) |
| `17493` | Web app + API port |

## Image tags

| Tag | Meaning |
| --- | --- |
| `latest` | Latest build from the `main` branch |
| `vX.Y.Z` | Build of a released version (matches [releases](https://github.com/hitechcloudvn/voicebox-spark-ai-hub/releases)) |
| `sha-<short>` | Build of a specific commit |

> The image is currently built for **linux/arm64** (NVIDIA DGX Spark / ARM hosts).

## Releases and CI/CD

Nothing is built locally for releases. Every `v*` tag pushed to GitHub triggers
[GitHub Actions](.github/workflows/publish.yml), which builds the image, pushes it to GHCR and
publishes a **GitHub Release** with notes taken from [CHANGELOG.md](CHANGELOG.md).
The same tag pushed to GitLab triggers [.gitlab-ci.yml](.gitlab-ci.yml), which publishes a
**GitLab Release**. See [docs/en/development.md](docs/en/development.md) for the full flow.

## Documentation

| Document | Description |
| --- | --- |
| [docs/en/README.md](docs/en/README.md) | Documentation index (English) |
| [docs/en/deployment.md](docs/en/deployment.md) | Deployment guide (English) |
| [docs/en/development.md](docs/en/development.md) | Development & release guide (English) |
| [CHANGELOG.md](CHANGELOG.md) | Release history |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Contribution guidelines |

## Acknowledgements

- [Voicebox](https://voicebox.sh/) by [Jamie Pine](https://github.com/jamiepine) and contributors.
- Packaged and maintained by **HiTechCloud Việt Nam** for the Spark AI Hub ecosystem.

## Licence

- This wrapper: source available for non-commercial use under the Pho Tue Non-Commercial Use License v1.0, see [LICENSE](LICENSE).
- Voicebox keeps its own licence, see the [upstream repository](https://github.com/jamiepine/voicebox).

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
