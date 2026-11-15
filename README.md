# Voicebox Spark AI Hub Wrapper

[![CI/CD — Publish Image](https://github.com/hitechcloudvn/voicebox-spark-ai-hub/actions/workflows/publish.yml/badge.svg)](https://github.com/hitechcloudvn/voicebox-spark-ai-hub/actions/workflows/publish.yml)
[![GitHub](https://img.shields.io/badge/GitHub-hitechcloudvn%2Fvoicebox--spark--ai--hub-181717?logo=github)](https://github.com/hitechcloudvn/voicebox-spark-ai-hub)
[![GitLab](https://img.shields.io/badge/GitLab-hitechcloudvn%2Fvoicebox--spark--ai--hub-orange?logo=gitlab)](https://gitlab.com/hitechcloudvn/voicebox-spark-ai-hub)
[![GHCR](https://img.shields.io/badge/ghcr.io-hitechcloudvn%2Fvoicebox--spark--ai--hub-blue?logo=docker)](https://github.com/hitechcloudvn/voicebox-spark-ai-hub/pkgs/container/voicebox-spark-ai-hub)
[![Release](https://img.shields.io/github/v/release/hitechcloudvn/voicebox-spark-ai-hub)](https://github.com/hitechcloudvn/voicebox-spark-ai-hub/releases)

> **English** | **[Tiếng Việt](#tiếng-việt)** · Docs: [docs/en](docs/en/README.md) · [docs/vi](docs/vi/README.md)

Docker image that packages the official [Voicebox](https://voicebox.sh/) web app so it can run
locally inside **Spark AI Hub** with persistent data and model directories.

- **Repositories / Kho mã nguồn:** [GitHub](https://github.com/hitechcloudvn/voicebox-spark-ai-hub) · [GitLab](https://gitlab.com/hitechcloudvn/voicebox-spark-ai-hub)
- **Image / Ảnh:** `ghcr.io/hitechcloudvn/voicebox-spark-ai-hub`
- **Organization / Tổ chức:** HiTechCloud Việt Nam (`hitechcloudvn`)

---

## 🇬🇧 English

### Overview

Voicebox Spark AI Hub Wrapper (repository `voicebox-spark-ai-hub`) is a thin Docker wrapper around
the upstream [jamiepine/voicebox](https://github.com/jamiepine/voicebox) project. The image:

- builds the official Voicebox **web frontend** (Bun + Vite) and **Python backend**;
- patches the frontend so the server URL follows `window.location.origin`
  (no hardcoded `localhost:17493`);
- stores runtime data in `/data` and models in `/models` so they survive container restarts;
- exposes the web app on port **17493** with a built-in health check.

The upstream source is pinned to a fixed commit via the `VOICEBOX_REF` build argument
for reproducible builds.

### Quick start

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

### Volumes and ports

| Path / Port | Purpose |
| --- | --- |
| `/data` | Persistent runtime data (databases, settings) |
| `/models` | Persistent model storage (`VOICEBOX_MODELS_DIR`) |
| `17493` | Web app + API port |

### Image tags

| Tag | Meaning |
| --- | --- |
| `latest` | Latest build from the `main` branch |
| `vX.Y.Z` | Build of a released version (matches [releases](https://github.com/hitechcloudvn/voicebox-spark-ai-hub/releases)) |
| `sha-<short>` | Build of a specific commit |

> The image is currently built for **linux/arm64** (NVIDIA DGX Spark / ARM hosts).

### Releases and CI/CD

Nothing is built locally for releases. Every `v*` tag pushed to GitHub triggers
[GitHub Actions](.github/workflows/publish.yml), which builds the image, pushes it to GHCR and
publishes a **GitHub Release** with notes taken from [CHANGELOG.md](CHANGELOG.md).
The same tag pushed to GitLab triggers [.gitlab-ci.yml](.gitlab-ci.yml), which publishes a
**GitLab Release**. See [docs/en/development.md](docs/en/development.md) for the full flow.

### Documentation

| Document | Description |
| --- | --- |
| [docs/en/README.md](docs/en/README.md) | Documentation index (English) |
| [docs/en/deployment.md](docs/en/deployment.md) | Deployment guide (English) |
| [docs/en/development.md](docs/en/development.md) | Development & release guide (English) |
| [CHANGELOG.md](CHANGELOG.md) | Release history |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Contribution guidelines |

### Acknowledgements

- [Voicebox](https://voicebox.sh/) by [Jamie Pine](https://github.com/jamiepine) and contributors.
- Packaged and maintained by **HiTechCloud Việt Nam** for the Spark AI Hub ecosystem.

---

## 🇻🇳 Tiếng Việt

### Tổng quan

Voicebox Spark AI Hub Wrapper (kho `voicebox-spark-ai-hub`) là lớp đóng gói Docker gọn nhẹ cho dự án
[jamiepine/voicebox](https://github.com/jamiepine/voicebox) gốc. Ảnh này:

- build **frontend web** (Bun + Vite) và **backend Python** chính thức của Voicebox;
- vá frontend để URL máy chủ theo `window.location.origin`
  (không hardcode `localhost:17493`);
- lưu dữ liệu vận hành tại `/data` và model tại `/models` để không mất khi khởi động lại container;
- phục vụ web app tại cổng **17493**, kèm health check tích hợp.

Mã nguồn gốc được ghim ở một commit cố định qua build argument `VOICEBOX_REF`
để đảm bảo build tái lập được.

### Khởi động nhanh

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

Sau đó mở <http://localhost:17493>.

### Volume và cổng

| Đường dẫn / Cổng | Mục đích |
| --- | --- |
| `/data` | Dữ liệu vận hành bền vững (cơ sở dữ liệu, cấu hình) |
| `/models` | Kho lưu model bền vững (`VOICEBOX_MODELS_DIR`) |
| `17493` | Cổng web app + API |

### Các tag ảnh

| Tag | Ý nghĩa |
| --- | --- |
| `latest` | Bản build mới nhất từ nhánh `main` |
| `vX.Y.Z` | Bản build của một phiên bản đã phát hành (khớp với [releases](https://github.com/hitechcloudvn/voicebox-spark-ai-hub/releases)) |
| `sha-<short>` | Bản build của một commit cụ thể |

> Ảnh hiện được build cho **linux/arm64** (máy NVIDIA DGX Spark / máy chủ ARM).

### Releases và CI/CD

Không build ở máy local cho các bản phát hành. Mỗi tag `v*` đẩy lên GitHub sẽ kích hoạt
[GitHub Actions](.github/workflows/publish.yml): build ảnh, đẩy lên GHCR và tạo
**GitHub Release** với ghi chú lấy từ [CHANGELOG.md](CHANGELOG.md).
Cùng tag đó đẩy lên GitLab sẽ kích hoạt [.gitlab-ci.yml](.gitlab-ci.yml) để tạo **GitLab Release**.
Xem [docs/vi/development.md](docs/vi/development.md) để biết toàn bộ quy trình.

### Tài liệu

| Tài liệu | Mô tả |
| --- | --- |
| [docs/vi/README.md](docs/vi/README.md) | Mục lục tài liệu (tiếng Việt) |
| [docs/vi/deployment.md](docs/vi/deployment.md) | Hướng dẫn triển khai (tiếng Việt) |
| [docs/vi/development.md](docs/vi/development.md) | Hướng dẫn phát triển & phát hành (tiếng Việt) |
| [CHANGELOG.md](CHANGELOG.md) | Lịch sử phiên bản |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Hướng dẫn đóng góp |

### Ghi công

- [Voicebox](https://voicebox.sh/) của [Jamie Pine](https://github.com/jamiepine) và cộng tác viên.
- Được đóng gói và duy trì bởi **HiTechCloud Việt Nam** trong hệ sinh thái Spark AI Hub.
