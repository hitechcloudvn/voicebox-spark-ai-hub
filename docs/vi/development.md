# Hướng dẫn phát triển & phát hành (Tiếng Việt)

Cách dự án được build, kiểm thử và phát hành.
English: [docs/en/development.md](../en/development.md)

## Cấu trúc kho

```text
voicebox-spark-ai-hub/
├── .github/workflows/publish.yml   # CI/CD: build ảnh, đẩy GHCR, tạo GitHub Release
├── .gitlab-ci.yml                  # CI/CD: tạo GitLab Release khi có tag
├── Dockerfile                      # Build nhiều giai đoạn cho ảnh Voicebox wrapper
├── docker-compose.yml              # Khởi động local bằng một lệnh
├── README.md                       # Tổng quan dự án (song ngữ)
├── CHANGELOG.md                    # Lịch sử phiên bản (song ngữ)
├── CONTRIBUTING.md                 # Hướng dẫn đóng góp (song ngữ)
└── docs/
    ├── en/                         # Tài liệu tiếng Anh
    └── vi/                         # Tài liệu tiếng Việt
```

## Cách ảnh được build

`Dockerfile` là build nhiều giai đoạn (multi-stage):

1. **`frontend`** (dựa trên `oven/bun:1`) — clone [jamiepine/voicebox](https://github.com/jamiepine/voicebox)
   ở commit `VOICEBOX_REF` được ghim, vá cách xác định URL máy chủ theo
   `window.location.origin`, loại bỏ workspace Tauri/landing, và build web app bằng Vite.
2. **`backend-builder`** (dựa trên `python:3.11-slim`) — cài PyTorch (wheel CUDA 13.0) và các
   requirement của backend, cùng `chatterbox-tts`, `hume-tada` và `Qwen3-TTS`.
3. **Runtime** (dựa trên `python:3.11-slim`) — sao chép frontend đã build và môi trường backend,
   chạy dưới tài khoản không root `voicebox`, expose cổng `17493`, và định nghĩa health check
   trên `/health`.

### Phiên bản upstream được ghim

Mã nguồn Voicebox gốc được ghim bằng:

```dockerfile
ARG VOICEBOX_REF=75abbb02c3bec49f1aebebc9776ef601f38a43bc
```

Để nâng cấp phiên bản upstream, hãy đổi `VOICEBOX_REF` ở **cả hai** giai đoạn build của
`Dockerfile`, build lại trong CI và kiểm tra phần vá frontend vẫn áp dụng sạch.

## Phát triển local

Artifact phát hành **không bao giờ** được build ở máy local — CI/CD làm việc đó. Nếu cần lặp nhanh
ở local, bạn vẫn có thể build ảnh trên máy arm64:

```bash
docker build -t voicebox-spark-ai-hub:dev .
docker compose up -d
```

Lưu ý: quá trình build tải các wheel Python lớn (PyTorch) và cần đường truyền tốt.

## Quy trình CI/CD

### GitHub Actions — `.github/workflows/publish.yml`

| Kích hoạt | Việc xảy ra |
| --- | --- |
| Push vào `main` | Build ảnh `linux/arm64`, đẩy lên `ghcr.io/hitechcloudvn/voicebox-spark-ai-hub` với tag `latest` và `sha-<short>` |
| Push tag `v*` | Build tương tự, thêm tag `vX.Y.Z`, `vX.Y`, `vX` — sau đó tạo **GitHub Release** với ghi chú trích từ `CHANGELOG.md` |
| Thủ công (`workflow_dispatch`) | Build và đẩy theo yêu cầu |

### GitLab CI — `.gitlab-ci.yml`

| Kích hoạt | Việc xảy ra |
| --- | --- |
| Push tag `v*` | Tạo **GitLab Release** với ghi chú trích từ `CHANGELOG.md` (không build ảnh — ảnh được build bởi GitHub Actions) |

## Quy trình phát hành

1. Cập nhật `CHANGELOG.md`: thêm mục `## [X.Y.Z] - YYYY-MM-DD` với **cả hai** phần
   `### English` và `### Tiếng Việt`.
2. Commit vào `main` và đẩy lên GitHub (và GitLab).
3. Tạo và đẩy tag có annotated:

   ```bash
   git tag -a vX.Y.Z -m "vX.Y.Z — <tóm tắt song ngữ ngắn>"
   git push origin vX.Y.Z
   git push gitlab vX.Y.Z
   ```

4. CI/CD tự build ảnh và phát hành release. Kiểm tra tại:
   - GitHub: <https://github.com/hitechcloudvn/voicebox-spark-ai-hub/releases>
   - GitLab: <https://gitlab.com/hitechcloudvn/voicebox-spark-ai-hub/-/releases>
   - Ảnh: <https://github.com/hitechcloudvn/voicebox-spark-ai-hub/pkgs/container/voicebox-spark-ai-hub>

## Quy ước đặt tên

| Hạng mục | Giá trị |
| --- | --- |
| Tổ chức | `hitechcloudvn` (HiTechCloud Việt Nam) |
| Kho mã | `voicebox-spark-ai-hub` |
| Ảnh container | `ghcr.io/hitechcloudvn/voicebox-spark-ai-hub` |
| Tên sản phẩm | Voicebox Spark AI Hub Wrapper |
| Tag phiên bản | `vMAJOR.MINOR.PATCH` (SemVer) |

## Quy ước thông điệp commit

Conventional Commits, tiêu đề tiếng Anh + bản dịch tiếng Việt, kèm trailer đồng tác giả —
xem [CONTRIBUTING](../../CONTRIBUTING.md).
