# Changelog — Nhật ký thay đổi

All notable changes to **voicebox-spark-ai-hub** are documented in this file.
Tất cả thay đổi đáng chú ý của **voicebox-spark-ai-hub** được ghi lại tại đây.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/).
Định dạng dựa trên [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
dự án tuân thủ [Semantic Versioning](https://semver.org/).

---

## [0.1.0] - 2026-11-15

### English

#### Added
- Docker image packaging the official Voicebox web app (upstream pinned to commit
  `75abbb02c3bec49f1aebebc9776ef601f38a43bc`) for Spark AI Hub.
- Frontend patch so the server URL follows `window.location.origin` instead of a hardcoded
  `localhost:17493`.
- Persistent volumes for runtime data (`/data`) and models (`/models`), running as a non-root
  `voicebox` user, with an integrated health check on port `17493`.
- `docker-compose.yml` for one-command startup.
- CI/CD without local builds: GitHub Actions builds and pushes
  `ghcr.io/hitechcloudvn/voicebox-spark-ai-hub` (linux/arm64) and publishes GitHub Releases on
  `v*` tags; GitLab CI publishes matching GitLab Releases.
- Bilingual (English / Vietnamese) documentation: README, CONTRIBUTING, deployment and
  development guides under `docs/en` and `docs/vi`.

### Tiếng Việt

#### Thêm mới
- Ảnh Docker đóng gói web app Voicebox chính thức (ghim upstream ở commit
  `75abbb02c3bec49f1aebebc9776ef601f38a43bc`) cho Spark AI Hub.
- Vá frontend để URL máy chủ theo `window.location.origin` thay vì hardcode
  `localhost:17493`.
- Volume bền vững cho dữ liệu vận hành (`/data`) và model (`/models`), chạy dưới tài khoản
  không root `voicebox`, kèm health check tích hợp tại cổng `17493`.
- `docker-compose.yml` để khởi động bằng một lệnh.
- CI/CD không build local: GitHub Actions build và đẩy
  `ghcr.io/hitechcloudvn/voicebox-spark-ai-hub` (linux/arm64), tự tạo GitHub Release khi có tag
  `v*`; GitLab CI tạo GitLab Release tương ứng.
- Tài liệu song ngữ (Anh / Việt): README, CONTRIBUTING, hướng dẫn triển khai và phát triển
  trong `docs/en` và `docs/vi`.

[0.1.0]: https://github.com/hitechcloudvn/voicebox-spark-ai-hub/releases/tag/v0.1.0
