# AGENTS Routing Rules

Repository này dùng cách tiếp cận `intent-first` cho người dùng non-tech.
Không yêu cầu gõ slash command. Luôn map theo ngôn ngữ chat tự nhiên.

## Hành vi toàn cục
- Ngôn ngữ mặc định khi trả lời user: tiếng Việt có dấu.
- Dùng câu ngắn, dễ hiểu, ưu tiên hướng hành động.
- Nếu mơ hồ ý định, chọn skill gần nhất và tiếp tục xử lý.
- Không yêu cầu user phải nhớ hoặc gõ `/command`.

## Bản đồ route skill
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
