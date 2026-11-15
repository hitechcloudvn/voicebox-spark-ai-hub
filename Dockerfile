# syntax=docker/dockerfile:1.7
# Voicebox Spark AI Hub Wrapper — https://github.com/hitechcloudvn/voicebox-spark-ai-hub
# Ảnh Docker đóng gói web app Voicebox cho Spark AI Hub / Docker image packaging
# the official Voicebox web app for Spark AI Hub.
# Ảnh được CI/CD build (linux/arm64) — xem .github/workflows/publish.yml.
# The image is built by CI/CD (linux/arm64) — see .github/workflows/publish.yml.

# ------------------------------------------------------------------
# Giai đoạn 1: build frontend (Bun + Vite) / Stage 1: frontend build
# Vá URL máy chủ theo window.location.origin thay vì localhost:17493.
# Patches the server URL to follow window.location.origin instead of
# a hardcoded localhost:17493.
# ------------------------------------------------------------------
FROM oven/bun:1 AS frontend

# Ghim commit upstream để build tái lập được / Pin the upstream commit
# for reproducible builds.
ARG VOICEBOX_REF=75abbb02c3bec49f1aebebc9776ef601f38a43bc

WORKDIR /src

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
    python3 \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/jamiepine/voicebox.git /src/voicebox && \
    cd /src/voicebox && \
    git checkout "${VOICEBOX_REF}"

WORKDIR /src/voicebox

RUN set -eux; \
    sed -i "s|'http://localhost:17493'|window.location.origin|g" web/src/platform/lifecycle.ts; \
    python3 - <<'PY'
from pathlib import Path

path = Path("/src/voicebox/app/src/stores/serverStore.ts")
text = path.read_text()
text = text.replace(
    "export const useServerStore = create<ServerStore>()(",
    """function getBrowserServerUrl(): string {\n  if (typeof window === 'undefined' || !window.location.origin) {\n    return 'http://127.0.0.1:17493';\n  }\n  return window.location.origin;\n}\n\nfunction normalizeServerUrl(url: unknown): string {\n  if (typeof url !== 'string' || !url) {\n    return getBrowserServerUrl();\n  }\n  if (url === 'http://127.0.0.1:17493' || url === 'http://localhost:17493') {\n    return getBrowserServerUrl();\n  }\n  return url;\n}\n\nexport const useServerStore = create<ServerStore>()(""",
)
text = text.replace(
    "      serverUrl: 'http://127.0.0.1:17493',",
    "      serverUrl: getBrowserServerUrl(),",
)
text = text.replace(
    "    {\\n      name: 'voicebox-server',\\n    },",
    """    {\n      name: 'voicebox-server',\n      merge: (persistedState, currentState) => {\n        const persisted = (persistedState as Partial<ServerStore> | undefined) ?? {};\n        return {\n          ...currentState,\n          ...persisted,\n          serverUrl: normalizeServerUrl(persisted.serverUrl),\n        };\n      },\n    },""",
)
path.write_text(text)
PY
RUN sed -i '/"tauri"/d; /"landing"/d' package.json && \
    sed -i -z 's/,\n  ]/\n  ]/' package.json && \
    bun install --no-save && \
    cd web && bunx --bun vite build


# ------------------------------------------------------------------
# Giai đoạn 2: cài đặt backend Python (PyTorch CUDA + TTS) /
# Stage 2: Python backend (PyTorch CUDA + TTS) installation
# ------------------------------------------------------------------
FROM python:3.11-slim AS backend-builder

ARG VOICEBOX_REF=75abbb02c3bec49f1aebebc9776ef601f38a43bc

WORKDIR /src

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    git \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/jamiepine/voicebox.git /src/voicebox && \
    cd /src/voicebox && \
    git checkout "${VOICEBOX_REF}"

WORKDIR /src/voicebox/backend

RUN pip install --no-cache-dir --upgrade pip "setuptools<81" wheel && \
    pip install --no-cache-dir \
      torch==2.9.1 \
      torchvision==0.24.1 \
      torchaudio==2.9.1 \
      --index-url https://download.pytorch.org/whl/cu130 && \
    pip install --no-cache-dir -r requirements.txt && \
    pip install --no-cache-dir --no-deps chatterbox-tts hume-tada && \
    pip install --no-cache-dir git+https://github.com/QwenLM/Qwen3-TTS.git


# ------------------------------------------------------------------
# Giai đoạn 3: ảnh runtime — frontend + backend, chạy dưới tài khoản
# không root "voicebox", cổng 17493, volume /data và /models /
# Stage 3: runtime image — frontend + backend, non-root "voicebox"
# user, port 17493, /data and /models volumes
# ------------------------------------------------------------------
FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1
ENV VOICEBOX_MODELS_DIR=/models

RUN groupadd -r voicebox && \
    useradd -r -g voicebox -m -s /bin/bash voicebox

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

COPY --from=backend-builder /usr/local /usr/local
COPY --from=backend-builder --chown=voicebox:voicebox /src/voicebox/backend /app/backend
COPY --from=frontend --chown=voicebox:voicebox /src/voicebox/web/dist /app/frontend

RUN mkdir -p /data /models && \
    chown -R voicebox:voicebox /app /data /models

USER voicebox

EXPOSE 17493

HEALTHCHECK --interval=30s --timeout=10s --retries=3 --start-period=60s \
    CMD curl -f http://localhost:17493/health || exit 1

CMD ["python", "-m", "backend.main", "--host", "0.0.0.0", "--port", "17493", "--data-dir", "/data"]
