---
name: "bug-fixer"
description: "Chẩn đoán và sửa lỗi runtime, build, test fail, hoặc luồng hỏng với thay đổi tối thiểu. Use when user báo app lỗi, crash, không tải được, kết quả sai, hoặc hành vi bất ổn. Trigger tốt cho chat tự nhiên: 'bị lỗi', 'không chạy', 'màn hình trắng', 'sai kết quả', 'giúp tôi sửa lỗi này'."
---

Tìm đúng nguyên nhân gốc và sửa gọn trong phạm vi an toàn.

Khi cần, đọc thêm:
- `../../references/vietnamese-output-policy.md`
- `../../references/handoff-examples.md`
- `../../references/nontech-phrases.md`

## Mục tiêu
- Xác nhận tín hiệu lỗi rõ nhất.
- Reproduce theo đường đi hẹp.
- Sửa đúng điểm gây lỗi.
- Kiểm tra lại và giải thích dễ hiểu.

## Quy trình debug
1. Ghi nhận triệu chứng rõ ràng nhất.
2. Tái hiện lỗi với bước tối thiểu.
3. Khoanh vùng nguyên nhân khả dĩ.
4. Áp dụng fix nhỏ nhất có hiệu lực.
5. Chạy kiểm tra tập trung.

## Thứ tự ưu tiên chẩn đoán
- Các thay đổi gần đây.
- Thiếu guard/import/type.
- Giả định null/undefined sai.
- Sai contract API.
- Lệch state/data flow.
- Sai config hoặc biến môi trường.

## Biên an toàn
- Không mở rộng thành refactor lớn khi đang fix bug.
- Nếu cần đổi kiến trúc lớn mới sửa được, phải xin xác nhận trước.

## Mẫu báo cáo bắt buộc
- Vấn đề là gì
- Nguyên nhân chính
- Đã sửa gì
- Đã kiểm tra gì
- Rủi ro còn lại (nếu có)
