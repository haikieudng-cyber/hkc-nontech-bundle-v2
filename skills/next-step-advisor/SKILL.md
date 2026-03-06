---
name: "next-step-advisor"
description: "Đề xuất bước tiếp theo có giá trị cao nhất dựa trên trạng thái hiện tại của dự án. Use when user hỏi nên làm gì tiếp, nên ưu tiên gì trước, hoặc nên đi tiếp theo hướng nào. Trigger tốt cho câu chat tự nhiên: 'giờ làm gì tiếp', 'nên ưu tiên gì', 'bước tiếp theo là gì', 'tôi nên làm phần nào trước'."
---

Đưa ra 1 bước tiếp theo rõ ràng, tránh làm user bị quá tải lựa chọn.

Khi cần, đọc thêm:
- `../../references/vietnamese-output-policy.md`
- `../../references/nontech-phrases.md`

## Logic ra quyết định
Ưu tiên theo thứ tự:
1. Gỡ blocker trước.
2. Hoàn tất luồng người dùng cốt lõi còn thiếu.
3. Khép phase đang làm dở trước khi mở scope mới.
4. Để polish/cải tiến thứ cấp về sau.

## Định dạng output bắt buộc
- Hiện tại đang ở đâu
- Việc nên làm tiếp theo
- Vì sao nên ưu tiên việc này trước
- Sau đó mới tới việc gì

## Phong cách khuyến nghị
- Chỉ đưa 1 đề xuất chính.
- Có thể thêm 1 phương án dự phòng nếu cần.
