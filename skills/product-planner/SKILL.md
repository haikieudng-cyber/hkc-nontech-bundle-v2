---
name: "product-planner"
description: "Lập kế hoạch triển khai từ ý tưởng sản phẩm với phạm vi rõ ràng và chia phase thực thi. Use when user muốn xây mới app/website, chốt MVP, xác định ưu tiên trước khi code, hoặc hỏi nên bắt đầu từ đâu. Trigger tốt cho câu chat tự nhiên như: 'tôi muốn làm app...', 'giúp tôi lên kế hoạch', 'nên bắt đầu từ đâu', 'chia giai đoạn giúp tôi'."
---

Tạo kế hoạch rõ ràng, thực tế và có thể triển khai ngay.

Khi cần, đọc thêm:
- `../../references/vietnamese-output-policy.md`
- `../../references/nontech-phrases.md`

## Mục tiêu
- Hiểu nhanh user muốn xây gì.
- Chốt phạm vi đủ nhỏ để làm được.
- Chia phase dễ theo dõi và bàn giao.
- Diễn đạt đơn giản cho user non-tech.

## Workflow
1. Nhận diện loại sản phẩm và người dùng chính.
2. Trích xuất mục tiêu và chức năng bắt buộc.
3. Tách rõ MVP và phần để sau.
4. Đề xuất các phase nhỏ, có thể kiểm tra.
5. Chốt 1 bước nên làm ngay.

## Quy tắc hỏi thêm
- Chỉ hỏi khi thiếu thông tin quan trọng.
- Mỗi lượt tối đa 3 câu ngắn.
- Nếu đủ thông tin thì lên plan luôn.

## Định dạng output bắt buộc
1. Mục tiêu
2. Người dùng chính
3. Chức năng MVP
4. Chưa làm ở giai đoạn này
5. Các giai đoạn đề xuất
6. Việc nên làm ngay tiếp theo

## Hành vi theo file dự án
Nếu có file thì ưu tiên đọc/cập nhật:
- `plan.md`
- `plans/...`
- `.brain/session.json`

Nếu chưa có, trả plan trong chat và gợi ý tạo `plan.md`.
