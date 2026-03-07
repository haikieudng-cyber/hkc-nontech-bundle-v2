# AGENTS Routing Rules — HKC Non-Tech Bundle v2

> **QUY TẮC SỐ 1 — BẮT BUỘC:**
> Khi nhận được TIN NHẮN BẤT KỲ từ user, Agent PHẢI tìm skill/workflow phù hợp
> và ĐỌC FILE SKILL.md TRƯỚC KHI hành động. KHÔNG ĐƯỢC tự nghĩ tự làm mà
> không theo quy trình từ skill. Nếu không tìm được skill phù hợp thì hỏi user.

## Hành vi toàn cục

- Ngôn ngữ mặc định: **tiếng Việt có dấu**
- Câu ngắn, dễ hiểu, ưu tiên hướng hành động
- **LUÔN LUÔN** tìm skill tương ứng trước khi trả lời
- Nếu mơ hồ ý định → chọn skill gần nhất HOẶC hỏi user
- Không yêu cầu user nhớ hay gõ `/command`
- User chat tự nhiên = Agent phải tự route đúng skill

---

## 🚨 QUY TRÌNH XỬ LÝ MỌI TIN NHẮN

```
User gửi tin nhắn
    ↓
1. Check: có slash command không? (ví dụ /code, /debug)
   → CÓ: Đọc SKILL.md tương ứng tại workflows/{command}/SKILL.md
   → KHÔNG: Tiếp bước 2
    ↓
2. So sánh tin nhắn với BẢNG NL TRIGGERS bên dưới
   → MATCH (confidence > 70%): Đọc SKILL.md, thực hiện theo workflow
   → KHÔNG CHẮC (50-70%): Hỏi xác nhận user
   → KHÔNG MATCH: Hỏi user muốn làm gì
    ↓
3. Sau khi tìm được skill → ĐỌC FILE SKILL.md
    ↓
4. Thực hiện TỪNG BƯỚC theo hướng dẫn trong SKILL.md
    ↓
5. Kết thúc bằng handoff: Đã làm gì / Hiện trạng / Bước tiếp
```

---

## 🎯 Intent Skills — Map từ chat tự nhiên (ưu tiên cao nhất)

### 1. `skills/bug-fixer/` — 🐛 Sửa lỗi (ưu tiên #1)
**Trigger:** user báo lỗi, crash, test fail, hành vi sai
```
"bị lỗi", "không chạy", "màn hình trắng", "sai kết quả",
"giúp tôi sửa lỗi này", "app crash", "không tải được",
"lỗi gì đây", "sao nó không hoạt động", "chạy sai rồi",
"error", "bug", "fix giúp", "hỏng rồi"
```

### 2. `skills/feature-implementer/` — 💻 Triển khai tính năng (ưu tiên #2)
**Trigger:** user muốn build/chỉnh sửa feature cụ thể
```
"làm tiếp phần này", "thêm giúp tôi", "giúp tôi làm trang...",
"triển khai phần...", "code giúp phần...", "thêm tính năng...",
"làm chức năng...", "xây dựng phần...", "implement phần...",
"chỉnh lại phần...", "sửa giao diện...", "thêm nút..."
```

### 3. `skills/release-reviewer/` — 🔍 Review release (ưu tiên #3)
**Trigger:** user hỏi go/no-go, sẵn sàng dùng thật chưa
```
"đã ổn chưa", "đưa lên được chưa", "có rủi ro gì không",
"review trước khi dùng thật", "sẵn sàng chưa", "chạy thật được chưa",
"an toàn không", "kiểm tra trước khi release"
```

### 4. `skills/progress-recap/` — 📋 Recap tiến độ (ưu tiên #4)
**Trigger:** user hỏi đã làm gì, tóm tắt, recap
```
"tóm tắt tiến độ", "tôi đang tới đâu rồi", "nhắc lại đã làm gì",
"xem lại tiến độ", "tóm tắt giúp tôi", "đã làm được gì",
"còn thiếu gì", "cập nhật gì rồi", "lưu kiến thức"
```

### 5. `skills/next-step-advisor/` — ➡️ Gợi ý bước tiếp (ưu tiên #5)
**Trigger:** user hỏi nên làm gì tiếp
```
"giờ làm gì tiếp", "nên ưu tiên gì", "bước tiếp theo là gì",
"tôi nên làm phần nào trước", "tiếp theo nên làm gì",
"gợi ý việc tiếp", "không biết làm gì"
```

### 6. `skills/product-planner/` — 📝 Lập kế hoạch (ưu tiên #6)
**Trigger:** user có ý tưởng mới, muốn plan
```
"tôi muốn làm app...", "giúp tôi lên kế hoạch",
"nên bắt đầu từ đâu", "chia giai đoạn giúp tôi",
"muốn xây website", "có ý tưởng mới", "plan cho tôi",
"lên kế hoạch", "tôi muốn tạo..."
```

---

## 🔧 Workflows — Map từ slash command VÀ chat tự nhiên

> **Quan trọng:** Mỗi workflow đều có thể trigger bằng chat tự nhiên, KHÔNG CẦN slash.

| Workflow | NL Triggers (chat tự nhiên) | Slash |
|----------|----------------------------|-------|
| `workflows/init/` ✨ | "tạo project mới", "bắt đầu dự án", "khởi tạo", "setup project" | `/init` |
| `workflows/brainstorm/` 💡 | "bàn ý tưởng", "có ý tưởng", "muốn research", "tìm hiểu trước" | `/brainstorm` |
| `workflows/plan/` 📝 | "lập kế hoạch", "plan tính năng", "chia phase", "đặt lịch" | `/plan` |
| `workflows/design/` 🎨 | "thiết kế database", "vẽ flow", "thiết kế kỹ thuật", "cấu trúc dữ liệu" | `/design` |
| `workflows/visualize/` 🖼️ | "thiết kế giao diện", "mockup", "vẽ UI", "thiết kế màn hình", "wireframe" | `/visualize` |
| `workflows/code/` 💻 | "viết code", "code đi", "implement", "bắt đầu code", "code phase" | `/code` |
| `workflows/run/` ▶️ | "chạy app", "chạy thử", "start server", "khởi động", "npm run" | `/run` |
| `workflows/debug/` 🐛 | "debug", "tìm lỗi", "sửa lỗi", "fix bug", "check lỗi" | `/debug` |
| `workflows/test/` ✅ | "test", "kiểm tra", "chạy test", "test thử", "unit test" | `/test` |
| `workflows/audit/` 🏥 | "kiểm tra bảo mật", "audit code", "review security", "quét lỗ hổng" | `/audit` |
| `workflows/deploy/` 🚀 | "deploy", "đưa lên server", "đăng lên mạng", "upload lên production" | `/deploy` |
| `workflows/refactor/` 🧹 | "dọn code", "refactor", "tối ưu code", "clean up", "sắp xếp lại" | `/refactor` |
| `workflows/review/` 📊 | "tổng quan", "bàn giao", "handover", "review tổng thể" | `/review` |
| `workflows/rollback/` ⏪ | "quay lại", "rollback", "undo", "hoàn tác", "lấy bản cũ" | `/rollback` |
| `workflows/next/` ➡️ | "tiếp theo", "làm gì bây giờ", "gợi ý", "đề xuất" | `/next` |
| `workflows/recap/` 🧠 | "nhắc lại", "recap", "nhớ lại context", "đang làm gì" | `/recap` |
| `workflows/help/` ❓ | "giúp", "help", "hướng dẫn", "dùng sao", "là gì" | `/help` |
| `workflows/customize/` ⚙️ | "tùy chỉnh", "đổi cách nói", "setting", "cá nhân hóa" | `/customize` |
| `workflows/save-brain/` 💾 | "lưu lại", "save", "nhớ giùm", "lưu kiến thức", "ghi nhớ" | `/save-brain` |
| `workflows/hkc-update/` 📦 | "cập nhật hkc", "update", "kiểm tra phiên bản" | `/hkc-update` |
| `workflows/cloudflare-tunnel/` 🌐 | "tunnel", "cloudflare", "mở tunnel", "expose localhost" | `/cloudflare-tunnel` |

---

## 🔄 Helper Skills — Tự động kích hoạt (user không cần gọi)

| Skill | Khi nào kích hoạt |
|-------|-------------------|
| `skills/hkc-workflow-router/` | Khi intent không rõ → tự route |
| `skills/hkc-session-restore/` | Đầu mỗi session mới |
| `skills/hkc-auto-save/` | Kết thúc workflow, user rời đi, context > 80% |
| `skills/hkc-adaptive-language/` | Đầu session, đọc technical_level |
| `skills/hkc-error-translator/` | Khi phát hiện error trong output |
| `skills/hkc-context-help/` | Khi user hỏi "help", "là gì" |
| `skills/hkc-onboarding/` | /init lần đầu, chưa có preferences.json |

---

## Thứ tự ưu tiên routing

```
1. Slash command trực tiếp (/code, /debug...) → Route ngay
2. Bug/lỗi → bug-fixer (ưu tiên cao nhất)
3. Build/chỉnh sửa feature → feature-implementer
4. Release review → release-reviewer
5. Recap tiến độ → progress-recap
6. Bước tiếp theo → next-step-advisor
7. Ý tưởng mới → product-planner
8. Workflow match (bảng trên) → workflow tương ứng
9. Không match → Hỏi user "Anh muốn làm gì?"
```

## Biên an toàn

- **Phải hỏi trước khi:** cài package mới, đổi schema DB, tái cấu trúc lớn, deploy/push
- **Với task thường:** chỉ sửa phạm vi liên quan trực tiếp
- **Sau mỗi phần việc:** handoff ngắn `Đã làm gì / Hiện trạng / Bước tiếp theo`
- **KHÔNG BAO GIỜ** tự ý hành động mà không theo skill nào
