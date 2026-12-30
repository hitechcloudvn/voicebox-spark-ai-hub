<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="Voicebox cho DGX Spark: Phòng thu giọng nói Voicebox trong một ảnh arm64 trọn gói cho NVIDIA DGX Spark"></p>

# Voicebox cho DGX Spark

[English](README.md) · **Tiếng Việt**

Lớp đóng gói Docker gọn cho [jamiepine/voicebox](https://github.com/jamiepine/voicebox), được Spark AI Hub sử dụng. Ảnh build frontend web và backend Python chính thức từ một commit đã ghim, phục vụ cả hai ở cổng **17493**. Ảnh dành cho máy linux/arm64 như DGX Spark.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/voicebox-spark-ai-hub-vi.pptx), [PDF](docs/presentation/voicebox-spark-ai-hub-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Ảnh cung cấp gì: Web app Voicebox; Dữ liệu được giữ lại; Health check; Không chạy bằng root"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Ghim phiên bản → Frontend → Backend → Runtime"></p>

## Khởi động nhanh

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

## Volume và cổng

| Đường dẫn / Cổng | Mục đích |
| --- | --- |
| `/data` | Dữ liệu vận hành bền vững (cơ sở dữ liệu, cấu hình) |
| `/models` | Kho lưu model bền vững (`VOICEBOX_MODELS_DIR`) |
| `17493` | Cổng web app + API |

## Các tag ảnh

| Tag | Ý nghĩa |
| --- | --- |
| `latest` | Bản build mới nhất từ nhánh `main` |
| `vX.Y.Z` | Bản build của một phiên bản đã phát hành (khớp với [releases](https://github.com/hitechcloudvn/voicebox-spark-ai-hub/releases)) |
| `sha-<short>` | Bản build của một commit cụ thể |

> Ảnh hiện được build cho **linux/arm64** (máy NVIDIA DGX Spark / máy chủ ARM).

## Releases và CI/CD

Không build ở máy local cho các bản phát hành. Mỗi tag `v*` đẩy lên GitHub sẽ kích hoạt
[GitHub Actions](.github/workflows/publish.yml): build ảnh, đẩy lên GHCR và tạo
**GitHub Release** với ghi chú lấy từ [CHANGELOG.md](CHANGELOG.md).
Cùng tag đó đẩy lên GitLab sẽ kích hoạt [.gitlab-ci.yml](.gitlab-ci.yml) để tạo **GitLab Release**.
Xem [docs/vi/development.md](docs/vi/development.md) để biết toàn bộ quy trình.

## Tài liệu

| Tài liệu | Mô tả |
| --- | --- |
| [docs/vi/README.md](docs/vi/README.md) | Mục lục tài liệu (tiếng Việt) |
| [docs/vi/deployment.md](docs/vi/deployment.md) | Hướng dẫn triển khai (tiếng Việt) |
| [docs/vi/development.md](docs/vi/development.md) | Hướng dẫn phát triển & phát hành (tiếng Việt) |
| [CHANGELOG.md](CHANGELOG.md) | Lịch sử phiên bản |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Hướng dẫn đóng góp |

## Ghi công

- [Voicebox](https://voicebox.sh/) của [Jamie Pine](https://github.com/jamiepine) và cộng tác viên.
- Được đóng gói và duy trì bởi **HiTechCloud Việt Nam** trong hệ sinh thái Spark AI Hub.

## Giấy phép

- Lớp đóng gói này: mã nguồn công khai cho mục đích phi thương mại theo Pho Tue Non-Commercial Use License v1.0, xem [LICENSE](LICENSE).
- Voicebox giữ giấy phép riêng, xem tại [kho gốc](https://github.com/jamiepine/voicebox).

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
