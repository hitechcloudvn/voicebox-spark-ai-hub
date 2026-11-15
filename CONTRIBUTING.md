# Contributing — Hướng dẫn đóng góp

Thank you for contributing to **voicebox-spark-ai-hub**!
Cảm ơn bạn đã đóng góp cho **voicebox-spark-ai-hub**!

> **English** | **[Tiếng Việt](#tiếng-việt)**

---

## 🇬🇧 English

### Getting started

1. Fork and clone the repository (GitHub: `https://github.com/hitechcloudvn/voicebox-spark-ai-hub`).
2. Create a feature branch: `git checkout -b feature/my-change`.
3. Make your changes (see the rules below).
4. Open a pull request against `main` — or a merge request on GitLab
   (`https://gitlab.com/hitechcloudvn/voicebox-spark-ai-hub`).

### Rules

- **Bilingual documentation.** Every user-facing document must exist in both English and
  Vietnamese: the root `README.md` and `CHANGELOG.md` carry both languages; deep guides live in
  `docs/en/` and `docs/vi/` as mirrored files. Keep the two languages semantically in sync.
- **Naming.** Use the organization naming consistently: org `hitechcloudvn`, image
  `ghcr.io/hitechcloudvn/voicebox-spark-ai-hub`, product *Voicebox Spark AI Hub Wrapper*.
- **Commit messages.** Use Conventional Commits (`feat:`, `fix:`, `docs:`, `ci:`, `build:`,
  `chore:`), write the subject in English with a Vietnamese translation (e.g.
  `docs: update deployment guide / cập nhật hướng dẫn triển khai`), and keep trailers:

  ```text
  Co-authored-by: pgt-vn <nguyenthanhan92f1@gmail.com>
  Co-authored-by: agent-hitechcloud <agent@hitechcloud.vn>
  ```

- **Do not build release artifacts locally.** Images and releases are produced by CI/CD only
  (GitHub Actions builds and pushes to GHCR; releases are created from `v*` tags).

### Releases (maintainers)

1. Update `CHANGELOG.md` (both language sections) for the new version.
2. Create an annotated tag and push it:

   ```bash
   git tag -a vX.Y.Z -m "vX.Y.Z"
   git push origin vX.Y.Z
   git push gitlab vX.Y.Z
   ```

3. CI/CD takes care of the rest: the Docker image is built and pushed to GHCR, and a GitHub
   Release plus a GitLab Release are published automatically.

---

## 🇻🇳 Tiếng Việt

### Bắt đầu

1. Fork và clone kho mã (GitHub: `https://github.com/hitechcloudvn/voicebox-spark-ai-hub`).
2. Tạo nhánh tính năng: `git checkout -b feature/my-change`.
3. Thực hiện thay đổi (xem quy tắc bên dưới).
4. Mở pull request về nhánh `main` — hoặc merge request trên GitLab
   (`https://gitlab.com/hitechcloudvn/voicebox-spark-ai-hub`).

### Quy tắc

- **Tài liệu song ngữ.** Mọi tài liệu hướng tới người dùng phải có cả tiếng Anh và tiếng Việt:
  `README.md` và `CHANGELOG.md` ở gốc chứa cả hai ngôn ngữ; tài liệu chuyên sâu nằm trong
  `docs/en/` và `docs/vi/` theo cặp file tương ứng. Giữ hai ngôn ngữ đồng nhất về mặt ngữ nghĩa.
- **Đặt tên.** Dùng thống nhất tên tổ chức: org `hitechcloudvn`, ảnh
  `ghcr.io/hitechcloudvn/voicebox-spark-ai-hub`, sản phẩm *Voicebox Spark AI Hub Wrapper*.
- **Thông điệp commit.** Dùng Conventional Commits (`feat:`, `fix:`, `docs:`, `ci:`, `build:`,
  `chore:`), viết tiêu đề bằng tiếng Anh kèm bản dịch tiếng Việt (ví dụ:
  `docs: update deployment guide / cập nhật hướng dẫn triển khai`), và giữ các trailer:

  ```text
  Co-authored-by: pgt-vn <nguyenthanhan92f1@gmail.com>
  Co-authored-by: agent-hitechcloud <agent@hitechcloud.vn>
  ```

- **Không build artifact phát hành ở máy local.** Ảnh và release chỉ được tạo bởi CI/CD
  (GitHub Actions build và đẩy lên GHCR; release được tạo từ tag `v*`).

### Phát hành (maintainer)

1. Cập nhật `CHANGELOG.md` (cả hai mục ngôn ngữ) cho phiên bản mới.
2. Tạo tag có annotated và đẩy lên:

   ```bash
   git tag -a vX.Y.Z -m "vX.Y.Z"
   git push origin vX.Y.Z
   git push gitlab vX.Y.Z
   ```

3. CI/CD lo phần còn lại: ảnh Docker được build và đẩy lên GHCR, GitHub Release và GitLab Release
   được phát hành tự động.
