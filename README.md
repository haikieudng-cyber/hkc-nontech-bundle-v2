# HKC Non-Tech Bundle v2.1

Bộ skill intent-first + workflow đầy đủ cho Codex và Antigravity.
User không cần gõ slash command — chat tự nhiên bằng tiếng Việt, AI tự nhận diện ý định.

## Thành phần

| Thành phần | Số lượng | Thư mục |
|------------|----------|---------|
| Intent Skills | 6 | `skills/` |
| Helper Skills | 7 | `skills/hkc-*` |
| Workflows | 21 | `workflows/` |
| Schemas | 2 | `schemas/` |
| Templates | 5 | `templates/` |
| References | 3 | `references/` |
| Docs | 1 | `docs/` |

## 6 Intent Skills (auto-trigger từ chat)
1. `product-planner` — Lên kế hoạch sản phẩm
2. `feature-implementer` — Triển khai tính năng
3. `bug-fixer` — Sửa lỗi
4. `progress-recap` — Tóm tắt tiến độ
5. `next-step-advisor` — Gợi ý bước tiếp
6. `release-reviewer` — Đánh giá release

## 7 Helper Skills (tự kích hoạt)
1. `hkc-workflow-router` — Route chat sang workflow
2. `hkc-session-restore` — Khôi phục context
3. `hkc-auto-save` — Tự động lưu session
4. `hkc-adaptive-language` — Điều chỉnh ngôn ngữ theo level
5. `hkc-error-translator` — Dịch lỗi kỹ thuật
6. `hkc-context-help` — Trợ giúp theo context
7. `hkc-onboarding` — Hướng dẫn user mới

## 21 Workflows
`/init` → `/brainstorm` → `/plan` → `/design` → `/visualize` → `/code` → `/run` → `/debug` → `/test` → `/audit` → `/deploy` → `/refactor` → `/rollback` → `/next` → `/recap` → `/help` → `/customize` → `/save-brain` → `/review` → `/hkc-update` → `/cloudflare-tunnel`

## Cài đặt nhanh vào repo khác

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install-bundle.ps1 -TargetRepo "C:\du-an\my-repo" -Mode safe
```

Tùy chọn:
- `-Mode safe`: không ghi đè file đã tồn tại (mặc định).
- `-Mode overwrite`: ghi đè file trùng tên trong repo đích.

## Kiểm tra bundle

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\validate-bundle.ps1
```

## Cách test auto-trigger bằng chat tự nhiên
- "Giúp tôi lên kế hoạch app đặt lịch."
- "Làm tiếp phần thanh toán."
- "App đang bị màn hình trắng."
- "Tóm tắt tiến độ cho tôi."
- "Giờ nên làm gì tiếp?"
- "Bản này đã sẵn sàng dùng thật chưa?"

## Nguyên tắc ngôn ngữ
- **User-facing**: tiếng Việt có dấu, dễ hiểu
- **Technical core**: tiếng Anh cho Codex hiểu ổn định

## Repo
https://github.com/haikieudng-cyber/hkc-nontech-bundle-v2
