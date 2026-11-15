# Hướng dẫn triển khai (Tiếng Việt)

Cách chạy ảnh **Voicebox Spark AI Hub Wrapper**.
English: [docs/en/deployment.md](../en/deployment.md)

## Yêu cầu

- Docker 24+ (hoặc Docker Engine kèm Compose v2).
- Máy chủ **linux/arm64** (ví dụ NVIDIA DGX Spark hoặc bất kỳ server ARM64 nào).
  Ảnh hiện được phát hành cho `linux/arm64`.
- Tùy chọn: GPU NVIDIA kèm driver nếu bạn muốn suy luận tăng tốc phần cứng.

## Khởi động nhanh

### Docker

```bash
docker run -d --name voicebox \
  -p 17493:17493 \
  -v voicebox-data:/data \
  -v voicebox-models:/models \
  ghcr.io/hitechcloudvn/voicebox-spark-ai-hub:latest
```

Mở <http://localhost:17493> trong trình duyệt.

### Docker Compose

File [`docker-compose.yml`](../../docker-compose.yml) đã được cung cấp sẵn tại gốc kho:

```bash
docker compose up -d
docker compose logs -f   # tùy chọn: theo dõi log
```

## Volume

| Đường dẫn trong container | Mục đích | Gợi ý gắn |
| --- | --- | --- |
| `/data` | Dữ liệu vận hành: cơ sở dữ liệu, cấu hình, kết quả sinh ra | named volume `voicebox-data` hoặc thư mục trên máy chủ |
| `/models` | Trọng số model và cache (`VOICEBOX_MODELS_DIR`) | named volume `voicebox-models` hoặc ổ SSD nhanh trên máy chủ |

Cả hai thư mục đều thuộc sở hữu của tài khoản không root `voicebox` bên trong container.

## Mạng

| Cổng | Giao thức | Mục đích |
| --- | --- | --- |
| `17493` | HTTP | Web app Voicebox + backend API + endpoint `/health` |

Frontend tự động tìm URL backend từ origin của trình duyệt, vì vậy cùng một ảnh hoạt động được
sau reverse proxy hoặc khi map cổng tùy chỉnh mà không cần cấu hình thêm.

## Health check

Ảnh đi kèm `HEALTHCHECK` của Docker, kiểm tra `http://localhost:17493/health` mỗi 30 giây
(thời gian ân hạn khởi động 60 giây). Kiểm tra trạng thái bằng:

```bash
docker inspect --format '{{json .State.Health.Status}}' voicebox
```

## Nâng cấp

```bash
docker pull ghcr.io/hitechcloudvn/voicebox-spark-ai-hub:latest
docker compose up -d    # hoặc: docker stop voicebox && docker rm voicebox && docker run ...
```

Dữ liệu trong `/data` và `/models` được giữ nguyên qua các lần nâng cấp.

## Dùng tag phiên bản

Để triển khai tái lập được, hãy ghim một tag phát hành thay vì `latest`:

```bash
docker pull ghcr.io/hitechcloudvn/voicebox-spark-ai-hub:v0.1.0
```

Các tag tuân thủ [Semantic Versioning](https://semver.org/) và khớp với Git tag cùng
GitHub/GitLab Release của kho này.

## Tích hợp Spark AI Hub

Chạy container cạnh Spark AI Hub và expose cổng `17493` vào mạng của Hub. Vì frontend dùng
`window.location.origin`, bạn có thể an toàn publish dịch vụ qua reverse proxy của Spark AI Hub —
không cần biến môi trường bổ sung.

## Xử lý sự cố

| Triệu chứng | Nguyên nhân / cách khắc phục |
| --- | --- |
| Container khởi động lại, `exec format error` | Máy chủ không phải arm64 — hãy dùng máy arm64 hoặc build cho nền tảng của bạn. |
| Web UI tải được nhưng thiếu model | Chưa gắn volume `/models` — hãy gắn volume bền vững vào `/models`. |
| Health check báo unhealthy ngay sau khi khởi động | Việc nạp model có thể mất thời gian; thời gian ân hạn 60 giây thường là đủ. Xem `docker logs voicebox`. |
| Lỗi quyền khi dùng bind mount | Đảm bảo thư mục trên máy chủ cho phép uid/gid của tài khoản `voicebox` ghi vào. |
