# AGENTS Routing Rules

Repository này dùng cách tiếp cận `intent-first` cho người dùng non-tech.
Không yêu cầu gõ slash command. Luôn map theo ngôn ngữ chat tự nhiên.

## Hành vi toàn cục
- Ngôn ngữ mặc định khi trả lời user: tiếng Việt có dấu.
- Dùng câu ngắn, dễ hiểu, ưu tiên hướng hành động.
- Nếu mơ hồ ý định, chọn skill gần nhất và tiếp tục xử lý.
- Không yêu cầu user phải nhớ hoặc gõ `/command`.

---

## Intent Skills — Tự động map từ chat tự nhiên

- `skills/product-planner/SKILL.md`
  - Dùng khi user muốn lên ý tưởng, chốt phạm vi, chia phase, xác định MVP.
  - Câu thường gặp:
    - "tôi muốn làm app..."
    - "giúp tôi lên kế hoạch"
    - "nên bắt đầu từ đâu"
- `skills/feature-implementer/SKILL.md`
  - Dùng khi user muốn làm tiếp tính năng, thêm màn hình, nối flow, chỉnh hành vi.
  - Câu thường gặp:
    - "làm tiếp phần này"
    - "thêm giúp tôi trang..."
    - "triển khai phần..."
- `skills/bug-fixer/SKILL.md`
  - Dùng khi user báo lỗi, crash, test fail, màn hình trắng, kết quả sai.
  - Câu thường gặp:
    - "bị lỗi"
    - "không chạy"
    - "màn hình trắng"
- `skills/progress-recap/SKILL.md`
  - Dùng khi user hỏi đã làm đến đâu, thay đổi gì, còn thiếu gì.
  - Câu thường gặp:
    - "tóm tắt tiến độ"
    - "tôi đang tới đâu rồi"
    - "nhắc lại đã làm gì"
- `skills/next-step-advisor/SKILL.md`
  - Dùng khi user hỏi nên làm gì tiếp theo hoặc ưu tiên gì trước.
  - Câu thường gặp:
    - "giờ làm gì tiếp"
    - "nên ưu tiên gì"
    - "bước tiếp theo là gì"
- `skills/release-reviewer/SKILL.md`
  - Dùng khi user hỏi đã ổn để dùng thật/chạy release chưa.
  - Câu thường gặp:
    - "đã ổn chưa"
    - "đưa lên được chưa"
    - "có rủi ro gì không"

---

## Helper Skills — Tự động kích hoạt khi cần

- `skills/hkc-workflow-router/SKILL.md`
  - Tự route câu chat sang đúng workflow phù hợp.
  - Kích hoạt khi intent không rõ ràng hoặc câu chat tự nhiên.
- `skills/hkc-session-restore/SKILL.md`
  - Khôi phục context đầu mỗi session.
  - Kích hoạt tự động khi bắt đầu hội thoại mới.
- `skills/hkc-auto-save/SKILL.md`
  - Tự động lưu session khi workflow kết thúc hoặc user rời đi.
  - Kích hoạt khi phát hiện context sắp hết hoặc end session.
- `skills/hkc-adaptive-language/SKILL.md`
  - Điều chỉnh ngôn ngữ theo trình độ user (newbie/basic/technical).
  - Kích hoạt đầu session, đọc từ preferences.json.
- `skills/hkc-error-translator/SKILL.md`
  - Dịch lỗi kỹ thuật sang ngôn ngữ đời thường.
  - Kích hoạt khi có lỗi trong /debug, /code, /test.
- `skills/hkc-context-help/SKILL.md`
  - Trợ giúp thông minh theo context hiện tại.
  - Kích hoạt khi user hỏi "help", "là gì", "sao lại vậy".
- `skills/hkc-onboarding/SKILL.md`
  - Hướng dẫn user mới lần đầu dùng.
  - Kích hoạt khi /init lần đầu hoặc khi chưa có preferences.json.

---

## Workflows — Dùng qua slash command hoặc chat tự nhiên

| Command | Workflow | Mô tả |
|---------|----------|-------|
| `/init` | `workflows/init/` | Khởi tạo dự án mới |
| `/brainstorm` | `workflows/brainstorm/` | Bàn ý tưởng, research |
| `/plan` | `workflows/plan/` | Lên kế hoạch tính năng |
| `/design` | `workflows/design/` | Thiết kế kỹ thuật |
| `/visualize` | `workflows/visualize/` | Thiết kế UI/UX mockup |
| `/code` | `workflows/code/` | Viết code |
| `/run` | `workflows/run/` | Chạy ứng dụng |
| `/debug` | `workflows/debug/` | Sửa lỗi |
| `/test` | `workflows/test/` | Kiểm thử |
| `/audit` | `workflows/audit/` | Kiểm tra bảo mật |
| `/deploy` | `workflows/deploy/` | Deploy production |
| `/refactor` | `workflows/refactor/` | Tái cấu trúc code |
| `/rollback` | `workflows/rollback/` | Rollback deployment |
| `/next` | `workflows/next/` | Gợi ý bước tiếp theo |
| `/recap` | `workflows/recap/` | Khôi phục ngữ cảnh |
| `/help` | `workflows/help/` | Trợ giúp |
| `/customize` | `workflows/customize/` | Cá nhân hóa AI |
| `/save-brain` | `workflows/save-brain/` | Lưu kiến thức |
| `/review` | `workflows/review/` | Review code |
| `/hkc-update` | `workflows/hkc-update/` | Cập nhật hkc |
| `/cloudflare-tunnel` | `workflows/cloudflare-tunnel/` | Quản lý tunnel |

---

## Thứ tự ưu tiên khi nhiều intent cùng lúc
1. `bug-fixer` (nếu đang có lỗi)
2. `feature-implementer` (nếu đang yêu cầu build/chỉnh sửa)
3. `release-reviewer` (nếu hỏi go/no-go)
4. `progress-recap` (nếu hỏi tổng quan tiến độ)
5. `next-step-advisor` (nếu hỏi định hướng tiếp)
6. `product-planner` (mặc định cho ý tưởng mới)

## Biên an toàn
- Phải hỏi trước khi: cài package mới, đổi schema DB, tái cấu trúc lớn, deploy/push.
- Với task thường: chỉ sửa phạm vi liên quan trực tiếp.
- Sau mỗi phần việc có ý nghĩa: luôn handoff ngắn `Đã làm gì / Hiện trạng / Còn gì tiếp theo`.
