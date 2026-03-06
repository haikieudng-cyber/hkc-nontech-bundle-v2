---
name: "feature-implementer"
description: "Triển khai tính năng, màn hình, luồng và thay đổi code theo yêu cầu với phạm vi tối thiểu an toàn. Use when user muốn làm tiếp phần đang dở, thêm trang mới, nối flow, chỉnh hành vi từ plan/spec hiện có. Trigger tốt cho câu chat tự nhiên: 'làm tiếp phần này', 'thêm giúp tôi', 'giúp tôi làm trang...', 'triển khai phần...'."
---

Triển khai đúng yêu cầu với thay đổi gọn, an toàn.

Khi cần, đọc thêm:
- `../../references/vietnamese-output-policy.md`
- `../../references/handoff-examples.md`
- `../../references/nontech-phrases.md`

## Quy tắc cốt lõi
- Chỉ sửa phần cần để giải quyết yêu cầu.
- Không tự thêm tính năng ngoài phạm vi.
- Không refactor vùng không liên quan.
- Tuân thủ convention sẵn có của repo.

## Bắt buộc hỏi trước khi làm
- Cài package mới.
- Đổi schema database hoặc migration.
- Tái cấu trúc thư mục lớn.
- Deploy, push, hoặc đổi config production.

## Được tự làm không cần hỏi
- Sửa tệp liên quan trực tiếp.
- Bổ sung import/type/guard/helper còn thiếu.
- Thêm hoặc cập nhật test sát phạm vi.
- Chạy kiểm tra nhỏ nhất có ý nghĩa.
- Sửa lỗi do chính thay đổi mới gây ra.

## Thứ tự kiểm tra sau khi code
1. Test mục tiêu của vùng vừa sửa.
2. Typecheck phạm vi bị ảnh hưởng.
3. Lint phạm vi bị ảnh hưởng.
4. Kiểm tra runtime nhanh khi cần.

## Chính sách retry
- Nếu fail, sửa và chạy lại tối đa 2 lần.
- Nếu vẫn fail, dừng mở rộng phạm vi và báo rõ.

## Mẫu trả lời user sau phần việc quan trọng
- Đã làm gì
- Hiện trạng
- Còn gì tiếp theo
