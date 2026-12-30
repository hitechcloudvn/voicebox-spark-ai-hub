<p align="center"><img src="images/banner-vi.png" alt="Voicebox cho DGX Spark"></p>

# Showcase: Voicebox cho DGX Spark

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Phòng thu giọng nói Voicebox trong một ảnh arm64 trọn gói cho NVIDIA DGX Spark.

Tải về: [PowerPoint](voicebox-spark-ai-hub-vi.pptx) · [PDF](voicebox-spark-ai-hub-vi.pdf)

## Vì sao cần lớp đóng gói

| Trước đây | Với dự án này |
| --- | --- |
| Frontend web mặc định gọi máy chủ localhost:17493 | Bản build vá lại để dùng đúng địa chỉ trên trình duyệt |
| Thay container là mất dữ liệu | /data và /models là volume, tách khỏi ứng dụng |
| Build từ nhánh luôn thay đổi thì mỗi lần một khác | VOICEBOX_REF ghim commit của dự án gốc |

## Ảnh cung cấp gì

<img src="images/features-vi.png" alt="Web app Voicebox; Dữ liệu được giữ lại; Health check; Không chạy bằng root">

## Ảnh được build và chạy thế nào

<img src="images/flow-vi.png" alt="Ghim phiên bản → Frontend → Backend → Runtime">

## Kho gồm những gì

| Thành phần | Nhiệm vụ |
| --- | --- |
| Dockerfile | Ba tầng: frontend, backend, runtime |
| docker-compose.yml | Một dịch vụ với đủ hai volume |
| docs/en, docs/vi | Hướng dẫn triển khai và phát triển |
| .github/workflows/publish.yml | Build ảnh, đẩy GHCR, tạo GitHub Release theo tag |

## Chạy thử

1. Chạy container hoặc docker compose up -d
2. Mở http://localhost:17493
3. Giữ nguyên hai volume khi cập nhật ảnh

```bash
docker run -d --name voicebox \
  -p 17493:17493 \
  -v voicebox-data:/data \
  -v voicebox-models:/models \
  ghcr.io/hitechcloudvn/voicebox-spark-ai-hub:latest

# or: docker compose up -d
```

## Giới hạn

- **Chỉ có arm64.** Hiện chưa phát hành ảnh amd64
- **Phiên bản đầu.** v0.1.0 là bản phát hành đầu tiên của lớp đóng gói này
- **Tính năng theo dự án gốc.** Chất lượng giọng, ngôn ngữ và mô hình là của commit Voicebox đã ghim

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](voicebox-spark-ai-hub-vi.pdf)
