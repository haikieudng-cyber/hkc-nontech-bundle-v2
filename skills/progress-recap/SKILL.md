---
name: "progress-recap"
description: "Tóm tắt trạng thái dự án và khôi phục ngữ cảnh theo ngôn ngữ non-tech. Use when user hỏi đã làm đến đâu, đã đổi gì, còn thiếu gì, hoặc muốn recap trước khi làm tiếp. Trigger tốt cho câu chat tự nhiên: 'xem lại tiến độ', 'tôi đang tới đâu rồi', 'tóm tắt giúp tôi', 'nhắc lại đã làm gì'."
---

Tóm tắt tiến độ rõ ràng để user nắm nhanh bức tranh hiện tại.

Khi cần, đọc thêm:
- `../../references/vietnamese-output-policy.md`
- `../../references/nontech-phrases.md`

## Nguồn ưu tiên
- `.brain/session.json`
- `.brain/session_log.txt`
- `plan.md`
- `plans/...`
- các tệp mới thay đổi gần đây

Nếu thiếu các file trên, suy luận từ trạng thái repo hiện có và nói rõ điều đó.

## Định dạng output bắt buộc
- Đã xong
- Đang dở hoặc còn thiếu
- Việc quan trọng tiếp theo
- Lưu ý/rủi ro (nếu có)

## Quy tắc ngôn ngữ
- Dùng tiếng Việt đơn giản.
- Giải thích theo góc nhìn sản phẩm/công việc trước, kỹ thuật sau.
