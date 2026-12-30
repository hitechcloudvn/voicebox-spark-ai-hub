<p align="center"><img src="images/banner-en.png" alt="Voicebox for DGX Spark"></p>

# Voicebox for DGX Spark: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

The Voicebox voice studio as a self-contained arm64 image for NVIDIA DGX Spark.

Download: [PowerPoint](voicebox-spark-ai-hub-en.pptx) · [PDF](voicebox-spark-ai-hub-en.pdf)

## Why wrap Voicebox

| Before | With this project |
| --- | --- |
| The web frontend expects a server at localhost:17493 | The build patches it to use the address in your browser |
| Data is lost when the container is replaced | /data and /models are volumes, separate from the app |
| Two builds of a moving branch are never the same | VOICEBOX_REF pins the upstream commit |

## What the image provides

<img src="images/features-en.png" alt="Voicebox web app; Persistent data; Health check; Non-root runtime">

## How the image is built and run

<img src="images/flow-en.png" alt="Pin → Frontend → Backend → Runtime">

## What is in the repository

| Part | What it does |
| --- | --- |
| Dockerfile | Three stages: frontend, backend, runtime |
| docker-compose.yml | One service with both volumes |
| docs/en, docs/vi | Deployment and development guides |
| .github/workflows/publish.yml | Image build, GHCR push, GitHub Release on tags |

## Get it running

1. Start the container or run docker compose up -d
2. Open http://localhost:17493
3. Keep both volumes when you update the image

```bash
docker run -d --name voicebox \
  -p 17493:17493 \
  -v voicebox-data:/data \
  -v voicebox-models:/models \
  ghcr.io/hitechcloudvn/voicebox-spark-ai-hub:latest

# or: docker compose up -d
```

## Limits

- **arm64 only.** No amd64 image is published at the moment
- **Early version.** v0.1.0 is the first release of this wrapper
- **Features come from upstream.** Voice quality, languages and models are those of the pinned Voicebox commit

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](voicebox-spark-ai-hub-en.pdf)
