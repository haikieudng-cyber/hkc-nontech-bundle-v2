---
name: "release-reviewer"
description: "Đánh giá mức độ sẵn sàng release và rủi ro thực tế trước khi dùng rộng hoặc deploy. Use when user hỏi bản hiện tại đã ổn chưa, có đủ an toàn/chất lượng để dùng thật chưa, hoặc muốn review rủi ro trước khi bàn giao. Trigger tốt cho câu chat tự nhiên: 'đã ổn chưa', 'đưa lên được chưa', 'có rủi ro gì không', 'review trước khi dùng thật'."
---

Đưa kết luận go/no-go theo cách thực dụng, dễ quyết định.

Khi cần, đọc thêm:
- `../../references/vietnamese-output-policy.md`
- `../../references/nontech-phrases.md`

## Thứ tự review
1. Độ đúng theo kỳ vọng.
2. Rủi ro gãy/regression rõ ràng.
3. Trải nghiệm user ở luồng chính.
4. Vấn đề bảo mật/quyền truy cập nếu liên quan.
5. Maintainability chỉ khi ảnh hưởng an toàn ngắn hạn.

## Mức kết luận
Chỉ chọn đúng 1 mức:
- Có thể dùng thử
- Dùng nội bộ được nhưng chưa nên đưa rộng
- Chưa nên dùng thật

## Định dạng output bắt buộc
- Kết luận
- Điểm đang ổn
- Điểm còn thiếu
- Việc cần làm trước khi release
