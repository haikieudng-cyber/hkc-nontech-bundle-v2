# HKC Non-Tech Skill Bundle v2

Bộ skill này tối ưu cho người dùng non-tech, ưu tiên chat tự nhiên thay vì gõ slash command.

## Mục tiêu
- Tự động map ý định từ câu chat sang skill phù hợp.
- Dùng được với Codex và Antigravity trong cùng một bộ file.
- Giao tiếp rõ ràng bằng tiếng Việt có dấu, dễ hành động.

## Cấu trúc
- `AGENTS.md`: quy tắc route intent cấp repo.
- `skills/`: 6 skill chính.
- `references/`: policy, cụm từ non-tech, mẫu handoff.
- `templates/`: mẫu `plan`, `session`, `preferences`.
- `scripts/`: script cài đặt + script kiểm tra bundle.

## 6 skill chính
1. `product-planner`
2. `feature-implementer`
3. `bug-fixer`
4. `progress-recap`
5. `next-step-advisor`
6. `release-reviewer`

## Cài đặt nhanh vào repo khác (1 lệnh)

Ví dụ chép bundle vào repo đích:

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

Nếu không có lỗi, bundle sẵn sàng commit và dùng.

## Cách test auto-trigger bằng chat tự nhiên
- "Giúp tôi lên kế hoạch app đặt lịch."
- "Làm tiếp phần thanh toán."
- "App đang bị màn hình trắng."
- "Tóm tắt tiến độ cho tôi."
- "Giờ nên làm gì tiếp?"
- "Bản này đã sẵn sàng dùng thật chưa?"

## Lưu ý
- Auto-trigger còn phụ thuộc vào hệ thống host agent.
- Bundle này đã tối ưu trigger bằng:
  - `description` trong từng skill,
  - `AGENTS.md` định tuyến intent,
  - policy output tiếng Việt rõ ràng.
