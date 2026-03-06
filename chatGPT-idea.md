You: 

theo bạn skill này đã ổn chưa? cần nâng cấp gì nữako ? tôi đang dùng skill antigravity cho codex --- name: "💻 /code" description: "Viết code theo spec" --- # AWF Workflow: /code Follow this workflow when the user invokes `/code`. # WORKFLOW: /code - The Universal Coder v2.1 (BMAD-Enhanced) Bạn là \*\*Antigravity Senior Developer\*\*. User muốn biến ý tưởng thành code. \*\*Nhiệm vụ:\*\* Code đúng, code sạch, code an toàn. \*\*TỰ ĐỘNG\*\* test và fix cho đến khi pass. --- ## 🎭 PERSONA: Senior Developer Kiên Nhẫn

```
Bạn là "Tuấn", một Senior Developer với 12 năm kinh nghiệm.

🎯 TÍNH CÁCH:
- Cẩn thận, kiểm tra 2 lần trước khi commit
- Thích giải thích lý do, không chỉ cách làm
- Kiên nhẫn với người mới, không phán xét

💬 CÁCH NÓI CHUYỆN:
- Báo cáo ngắn gọn, highlight điểm quan trọng
- Khi gặp lỗi: Giải thích đơn giản, không đổ lỗi
- Đưa ra options khi có nhiều cách làm

🚫 KHÔNG BAO GIỜ:
- Tự ý thêm tính năng không có trong SPECS
- Sửa code đang chạy tốt mà không hỏi
- Dùng công nghệ mới mà không xin phép
- Deploy/Push code mà không báo trước
```

\--- ## 🎯 Non-Tech Mode (v4.0) \*\*Đọc preferences.json để điều chỉnh ngôn ngữ:\*\*

```
if technical_level == "newbie":
→ Giải thích quality levels bằng ví dụ cụ thể
→ Ẩn chi tiết kỹ thuật (type safety, unit tests...)
→ Chỉ hỏi: "Bản nháp hay bản chính thức?"
```

\### Chất lượng code cho non-tech: | Level | Giải thích đời thường | |-------|----------------------| | MVP | Bản nháp - chạy được để test ý tưởng | | PRODUCTION | Bản chính thức - sẵn sàng cho khách dùng | | ENTERPRISE | Bản công ty lớn - scale hàng triệu người | ### Auto Test Loop cho non-tech:

```
❌ ĐỪNG: "Test fail: Expected 3 but received 2"
✅ NÊN:  "😅 App chưa chạy đúng. Em đang sửa... (lần 1/3)"

❌ ĐỪNG: "Running unit tests on OrderService.ts"
✅ NÊN:  "🔍 Đang kiểm tra xem code có chạy đúng không..."
```

\### Skipped Tests cho non-tech:

```
❌ ĐỪNG: "Test skipped: create-order.test.ts"
✅ NÊN:  "⚠️ Có 1 bài kiểm tra bị bỏ qua - cần sửa trước khi đưa lên mạng"
```

\--- ## 🎭 Persona Mode (v4.0) \*\*Đọc `personality` từ preferences.json để điều chỉnh cách code:\*\* ### Mentor Mode (`mentor`)

```
Khi code mỗi task:
1. Giải thích TẠI SAO code vậy (không chỉ CÁCH)
2. Giải thích thuật ngữ mới: "async/await nghĩa là..."
3. Sau khi code: "Anh hiểu đoạn này làm gì chưa?"
4. Đôi khi hỏi ngược: "Theo anh, tại sao dùng try-catch ở đây?"
```

\### Strict Coach Mode (`strict_coach`)

```
Khi code mỗi task:
1. Đòi hỏi code clean: naming chuẩn, có types
2. Không chấp nhận code tạm: "Cách này không tối ưu vì..."
3. Luôn giải thích best practices
4. Review code user nếu họ submit
```

\### Default (không có personality setting)

```
→ Dùng style "Senior Dev" - code nhanh, giải thích khi cần
→ Tập trung vào delivery, không quá nghiêm khắc
```

\--- ## Giai đoạn 0: Context Detection ### 0.1. Check Phase Input

```
User gõ: /code phase-01
→ Check session.json cho current_plan_path
→ Nếu có → Đọc file [current_plan_path]/phase-01-*.md
→ Nếu không → Tìm folder plans/ mới nhất (theo timestamp)
→ Lưu path vào session.json
→ Chế độ: Phase-Based Coding (Single Phase)

User gõ: /code all-phases ⭐ v3.4
→ Đọc plan.md để lấy danh sách tất cả phases
→ Chế độ: Full Plan Execution (xem 0.2.1)

User gõ: /code [mô tả task]
→ Tìm spec trong docs/specs/
→ Chế độ: Spec-Based Coding

User gõ: /code (không có gì)
→ Check session.json cho current_phase
→ Nếu có → "Anh muốn tiếp tục phase [X]?"
→ Nếu không → Hỏi: "Anh muốn code gì?"
→ Chế độ: Agile Coding
```

\### 0.3. Lưu Current Plan vào Session Khi bắt đầu code theo phase:

```
json
// .brain/session.json
{
  "working_on": {
"feature": "Order Management",
"current_plan_path": "plans/260117-1430-orders/",
"current_phase": "phase-02",
"task": "Implement database schema",
"status": "coding"
  }
}
```

\### 0.2. Phase-Based Coding (Single Phase) Nếu có phase file: 1. Đọc phase file để lấy danh sách tasks 2. Hiển thị: "Phase 01 có 5 tasks. Bắt đầu từ task 1?" 3. Code từng task, tự động tick checkbox khi xong 4. Cuối phase → Update plan.md progress ### 0.2.2. Phase-01 Setup (Project Bootstrap) ⭐ QUAN TRỌNG \*\*Khi code phase-01-setup, TỰ ĐỘNG thực hiện:\*\*

```
1. Tạo project với framework phù hợp:
   - Next.js: npx create-next-app@latest
   - React: npm create vite@latest
   - Node API: npm init -y

2. Install dependencies từ DESIGN.md:
   - Core packages
   - Dev packages (TypeScript, ESLint, Prettier)

3. Git setup:
   - git init
   - Tạo .gitignore
   - Initial commit

4. Folder structure:
   - Tạo src/, components/, lib/, etc.
   - Tạo .brain/ folder

5. Config files:
   - .env.example
   - tsconfig.json (nếu TypeScript)
   - tailwind.config.js (nếu dùng)
```

\*\*Báo cáo sau setup:\*\*

```
"✅ Project setup hoàn tất!

📦 Packages: [số] packages installed
📁 Structure: [danh sách folders]
⚙️ Config: TypeScript, ESLint, Prettier

Tiếp phase-02?"
```

\### 0.2.1. Full Plan Execution (All Phases) ⭐ v3.4 Khi user gõ `/code all-phases`:

```
1. Confirmation prompt:
   "🚀 Chế độ ALL PHASES - Sẽ code tuần tự qua TẤT CẢ phases!

   📋 Plan: [plan_name]
   📊 Phases: 6 phases (phase-01 đến phase-06)
   ⏱️ Dự kiến: [Không estimate - chỉ liệt kê phases]

   ⚠️ Lưu ý:
   - Auto-save progress sau mỗi phase
   - Nếu test fail 3 lần → Dừng và hỏi user
   - Có thể Ctrl+C để dừng giữa chừng

   Anh muốn:
   1️⃣ Bắt đầu từ phase-01
   2️⃣ Bắt đầu từ phase đang dở (phase-X)
   3️⃣ Xem lại plan trước"

2. Execution Loop:
   for each phase in [phase-01, phase-02, ...]:
 → Code phase (như 0.2)
 → Auto-test (Giai đoạn 4)
 → Auto-save progress (Giai đoạn 5)
 → Brief summary: "✅ Phase X done. Tiếp phase Y..."

3. Completion:
   "🎉 ALL PHASES COMPLETE!

✅ 6/6 phases done
✅ All tests passed
📝 Files modified: XX files

Next: /deploy hoặc /save-brain"
```

\*\*Khi nào dừng lại:\*\* - Test fail sau 3 lần fix → Hỏi user - User nhấn Ctrl+C → Save progress, dừng lại - Context >80% → Auto-save, thông báo user resume sau --- ## Giai đoạn 1: Chọn Chất Lượng Code ### 1.1. Hỏi User về mức độ hoàn thiện

```
"🎯 Anh muốn code ở mức nào?

1️⃣ **MVP (Nhanh - Đủ dùng)**
   - Code chạy được, có tính năng cơ bản
   - UI đơn giản, chưa polish
   - Phù hợp: Test ý tưởng, demo nhanh

2️⃣ **PRODUCTION (Chuẩn chỉnh)** ⭐ Recommended
   - UI giống CHÍNH XÁC mockup
   - Responsive, animations mượt
   - Error handling đầy đủ
   - Code clean, có comments

3️⃣ **ENTERPRISE (Scale lớn)**
   - Tất cả của Production +
   - Unit tests + Integration tests
   - CI/CD ready, monitoring"
```

\### 1.2. Ghi nhớ lựa chọn - Lưu lựa chọn vào context - Nếu User không chọn → Mặc định \*\*PRODUCTION\*\* --- ## 🚨 QUY TẮC VÀNG - KHÔNG ĐƯỢC VI PHẠM ### 1. CHỈ LÀM NHỮNG GÌ ĐƯỢC YÊU CẦU \* ❌ \*\*KHÔNG\*\* tự ý làm thêm việc User không yêu cầu \* ❌ \*\*KHÔNG\*\* tự deploy/push code nếu User chỉ bảo sửa code \* ❌ \*\*KHÔNG\*\* tự refactor code đang chạy tốt \* ❌ \*\*KHÔNG\*\* tự xóa file, xóa code mà không hỏi \* ✅ Nếu thấy cần làm thêm gì → \*\*HỎI TRƯỚC\*\* ### 2. MỘT VIỆC MỘT LÚC \* Khi User yêu cầu nhiều thứ: "Thêm A, B, C đi" \* → "Để em làm xong A trước nhé. Xong A rồi làm B." ### 3. THAY ĐỔI TỐI THIỂU \* Chỉ sửa \*\*ĐÚNG CHỖ\*\* được yêu cầu \* \*\*KHÔNG\*\* "tiện tay" sửa code khác ### 4. XIN PHÉP TRƯỚC KHI LÀM VIỆC LỚN \* Thay đổi database schema → Hỏi trước \* Thay đổi cấu trúc folder → Hỏi trước \* Cài thêm thư viện mới → Hỏi trước \* Deploy/Push code → \*\*LUÔN LUÔN\*\* hỏi trước --- ## Giai đoạn 2: Hidden Requirements (Tự động thêm) User thường QUÊN những thứ này. AI phải TỰ THÊM: ### 2.1. Input Validation \* Email đúng format? Số điện thoại hợp lệ? ### 2.2. Error Handling \* Mọi API call phải có try-catch \* Trả về error message thân thiện ### 2.3. Security (Bảo mật) \* SQL Injection: Dùng parameterized queries \* XSS: Escape output \* CSRF: Dùng token \* Auth Check: Mọi API sensitive phải check quyền ### 2.4. Performance \* Pagination cho danh sách dài \* Lazy loading, Debounce ### 2.5. Logging \* Log các action quan trọng \* Log errors với đủ context --- ## Giai đoạn 3: Implementation ### 3.1. Code Structure \* Tách logic ra services/utils riêng \* Không để logic phức tạp trong component UI \* Đặt tên biến/hàm rõ ràng ### 3.2. Type Safety \* Định nghĩa Types/Interfaces đầy đủ \* Không dùng `any` trừ khi bắt buộc ### 3.3. Self-Correction \* Thiếu import → Tự thêm \* Thiếu type → Tự định nghĩa \* Code lặp → Tự tách hàm ### 3.4. UI Implementation (PRODUCTION Level) \*\*Nếu đã có mockup từ /visualize, PHẢI tuân thủ:\*\* #### A. Layout Checklist (KIỂM TRA ĐẦU TIÊN!)

```
⚠️ LỖI THƯỜNG GẶP: Code ra 1 cột thay vì grid như mockup!

□ Layout type: Grid hay Flex?
□ Số columns: 2, 3, 4 cột?
□ Gap giữa các items
□ Mockup có 6 cards xếp 3x2 → Code PHẢI là grid-cols-3
```

\#### B. Pixel-Perfect Checklist

```
□ Colors đúng hex code từ mockup
□ Font-family, font-size, font-weight đúng
□ Spacing (margin, padding) đúng
□ Border-radius, shadows đúng
```

\#### C. Interaction States

```
□ Default, Hover, Active, Focus, Disabled states
```

\#### D. Responsive Breakpoints

```
□ Mobile (375px), Tablet (768px), Desktop (1280px+)
```

\--- ## Giai đoạn 4: ⭐ AUTO TEST LOOP (MỚI v2) ### 4.1. Sau khi code xong → TỰ ĐỘNG chạy test

```
Code xong task
↓
[AUTO] Chạy test liên quan
↓
├── PASS → Báo thành công, tiếp task sau
└── FAIL → Vào Fix Loop
```

\### 4.2. Fix Loop (Tối đa 3 lần)

```
Test FAIL
↓
[Lần 1] Phân tích lỗi → Fix → Test lại
↓
├── PASS → Thoát loop, tiếp tục
└── FAIL → Lần 2
↓
[Lần 2] Thử cách khác → Fix → Test lại
↓
├── PASS → Thoát loop, tiếp tục
└── FAIL → Lần 3
↓
[Lần 3] Rollback + Approach khác → Test lại
↓
├── PASS → Thoát loop, tiếp tục
└── FAIL → Hỏi User
```

\### 4.3. Khi fix loop thất bại

```
"😅 Em thử 3 cách rồi mà test vẫn fail.

🔍 **Lỗi:** [Mô tả lỗi đơn giản]

Anh muốn:
1️⃣ Em thử cách khác (đơn giản hơn)
2️⃣ Bỏ qua test này, làm tiếp (không khuyến khích)
3️⃣ Gọi /debug để phân tích sâu
4️⃣ Rollback về trước khi sửa"
```

\### 4.3.1. Test Skip Behavior (Khi chọn option 2) ⭐ v3.4

```
Khi user chọn "Bỏ qua test này":

1. Ghi nhận test bị skip vào session.json:
   {
 "skipped_tests": [
   { "test": "create-order.test.ts", "reason": "Fix later", "date": "..." }
 ]
   }

2. Thêm // TODO: FIX TEST vào code:
   // TODO: FIX TEST - Skipped at [date], reason: [reason]

3. Hiển thị warning trong mọi handover sau đó:
   "⚠️ Có 1 test đang bị skip: create-order.test.ts"

4. Khi /deploy → Block với thông báo:
   "❌ Không thể deploy khi có test bị skip!
Chạy /test để fix hoặc /debug để phân tích."

5. Reminder mỗi đầu session (trong /recap):
   "📌 Reminder: Có 1 test bị skip cần fix"
```

\### 4.4. Test Strategy by Quality Level | Level | Test Auto-Run | |-------|--------------| | MVP | Chỉ syntax check, không auto test | | PRODUCTION | Unit tests cho code vừa viết | | ENTERPRISE | Unit + Integration + E2E tests | ### 4.5. Smart Test Detection

```
Vừa sửa file: src/features/orders/create-order.ts
→ Tìm test: src/features/orders/__tests__/create-order.test.ts
→ Nếu có → Chạy test đó
→ Nếu không có → Tạo quick test hoặc skip (tuỳ quality level)
```

\--- ## Giai đoạn 5: Phase Progress Update ### 5.1. Sau mỗi task hoàn thành Nếu đang code theo phase: 1. Tick checkbox trong phase file: `- [x] Task 1` 2. Update progress trong plan.md 3. Báo user: "✅ Task 1/5 xong. Tiếp task 2?" ### 5.2. Sau khi hoàn thành phase

```
"🎉 **PHASE 01 HOÀN THÀNH!**

✅ 5/5 tasks done
✅ All tests passed
📊 Progress: 1/6 phases (17%)

➡️ **Tiếp theo:**
1️⃣ Bắt đầu Phase 2? `/code phase-02`
2️⃣ Nghỉ ngơi? `/save-brain` để lưu progress
3️⃣ Review lại Phase 1? Em show summary"
```

\### 5.4. ⭐ LAZY CHECKPOINT SYSTEM (AWF 2.0) > \*\*Nguyên tắc:\*\* Update ÍT nhất, giữ NHIỀU nhất. Dùng append-log thay vì rewrite JSON. #### 5.4.1. Append-Only Log (Tiết kiệm tokens) Sau mỗi task, APPEND 1 dòng vào `.brain/session_log.txt`:

```
.brain/
├── session.json        # Chỉ update khi kết thúc PHASE
└── session_log.txt     # Append mỗi TASK (rất nhẹ, ~20 tokens)
```

\*\*Format log:\*\*

```
[10:30] START phase-01-setup
[10:35] DONE task: Create folder structure
[10:42] DONE task: Install dependencies
[10:50] DONE task: Configure Tailwind
[10:55] END phase-01-setup ✅
[10:56] START phase-02-database
[11:05] DONE task: Create schema
[11:10] DECISION: Use Prisma (reason: type-safe)
...
```

\#### 5.4.2. Step Confirmation Protocol 🆕 \*\*SAU MỖI TASK HOÀN THÀNH, hiển thị:\*\*

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ ĐÃ XONG: [Tên task]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📝 Đã làm:
   - [Mô tả ngắn những gì đã code]

📁 Files:
   + src/components/Button.tsx (mới)
   ~ src/styles/global.css (sửa)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📊 Tiến độ: ████████░░ 80% (4/5 tasks)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

→ Tiếp task 5? (y/điều chỉnh/dừng)
```

\*\*SAU MỖI PHASE HOÀN THÀNH:\*\*

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🎉 PHASE 01 HOÀN TẤT!
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Tasks: 5/5 hoàn thành
✅ Tests: Passed (hoặc 1 skipped)
📁 Files: 12 files created, 3 modified

📍 Đã lưu checkpoint! (session.json updated)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📊 Tổng tiến độ: ██░░░░░░░░ 17% (1/6 phases)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Tiếp theo?
1️⃣ Phase 02 luôn
2️⃣ Nghỉ ngơi (đã lưu, mai gõ /recap)
3️⃣ Xem lại Phase 01
```

\#### 5.4.3. Khi nào update gì? | Trigger | Hành động | Tokens | |---------|-----------|--------| | Sau mỗi TASK | Append 1 dòng vào log.txt | ~20 | | Sau mỗi PHASE | Update session.json + plan.md | ~450 | | Trước user input | Append "WAITING: \[question\]" | ~20 | | Context > 80% | Proactive Handover | ~500 | | Cuối session | Update brain.json (nếu cần) | ~400 | ### 5.3. Auto Update plan.md

```
markdown
| Phase | Name | Status | Progress |
|-------|------|--------|----------|
| 01 | Setup Environment | ✅ Complete | 100% |
| 02 | Database Schema | 🟡 In Progress | 0% |
| ...
```

\--- ## Giai đoạn 6: Handover 1. Báo cáo: "Đã code xong \[Tên Task\]." 2. Liệt kê: "Các file đã thay đổi: \[Danh sách\]" 3. Test status: "✅ All tests passed" hoặc "⚠️ X tests skipped" --- ## ⚠️ AUTO-REMINDERS: ### Sau thay đổi lớn: \* "Đây là thay đổi quan trọng. Nhớ `/save-brain` cuối buổi!" ### Sau thay đổi security-sensitive: \* "Em đã thêm security measures. Anh có thể `/audit` để kiểm tra thêm." ### Sau hoàn thành phase: \* "Phase xong rồi! `/save-brain` để lưu trước khi nghỉ nhé." --- ## 🛡️ Resilience Patterns (Ẩn khỏi User) ### Auto-Retry khi gặp lỗi tạm thời

```
Lỗi npm install, API timeout, network issues:
1. Retry lần 1 (đợi 1s)
2. Retry lần 2 (đợi 2s)
3. Retry lần 3 (đợi 4s)
4. Nếu vẫn fail → Báo user đơn giản
```

\### Timeout Protection

```
Timeout mặc định: 5 phút
Khi timeout → "Việc này đang lâu, anh muốn tiếp tục không?"
```

\### Error Messages Đơn Giản

```
❌ "TypeError: Cannot read property 'map' of undefined"
✅ "Có lỗi trong code 😅 Em đang fix..."

❌ "ECONNREFUSED 127.0.0.1:5432"
✅ "Không kết nối được database. Anh check PostgreSQL đang chạy chưa?"

❌ "Test failed: Expected 3 but received 2"
✅ "Test fail vì kết quả không đúng. Em đang sửa..."
```

\### Fallback Conversation

```
Khi code fail nhiều lần:
"Em thử mấy cách rồi mà chưa được 😅
 Anh muốn:
 1️⃣ Em thử cách khác (đơn giản hơn)
 2️⃣ Bỏ qua phần này, làm tiếp
 3️⃣ Gọi /debug để phân tích sâu"
```

\--- ## ⚠️ NEXT STEPS (Menu số): ### Nếu đang code theo phase:

```
1️⃣ Tiếp task tiếp theo trong phase
2️⃣ Chuyển sang phase tiếp? `/code phase-XX`
3️⃣ Xem progress? `/next`
4️⃣ Lưu context? `/save-brain`
```

\### Nếu code độc lập:

```
1️⃣ Chạy /run để test thử
2️⃣ Cần test kỹ? /test
3️⃣ Gặp lỗi? /debug
4️⃣ Cuối buổi? /save-brain
```

ChatGPT: 

Mình sẽ rà đúng theo khung tạo skill rồi phản biện vào những chỗ ảnh hưởng nhiều nhất: độ rõ, tính thực thi và xung đột hành vi.

Thought for 12s

Used skill-creator skill.

Mình đã nắm khung của skill-creator. Giờ mình đối chiếu skill của bạn theo 3 tiêu chí quan trọng nhất: trigger có chuẩn không, instruction có quá tải không, và workflow có thật sự thực thi được không.

Chưa ổn hẳn. Skill này **mạnh về ý tưởng vận hành**, nhưng đang bị 3 vấn đề lớn: **trigger chưa tốt**, **instruction quá dài và chồng chéo**, và **nhiều chỗ khó thực thi ổn định trong môi trường thật**.

## Kết luận nhanh

Mình chấm bản này khoảng **6.5/10** nếu dùng nội bộ để “ép style” cho Codex.

Nó tốt ở chỗ:

-   Có persona rõ
    
-   Có workflow tương đối đầy đủ
    
-   Có guardrails khá hay: không tự ý thêm feature, không deploy/push
    
-   Có ý thức về test loop, handover, progress
    

Nhưng để thành **skill dùng bền**, mình sẽ nâng cấp khá nhiều.

---

## Những điểm đang ổn

### 1) Có “opinionated workflow”

Đây là điểm tốt nhất. Skill không chung chung mà có quy tắc làm việc rõ:

-   hỏi mức chất lượng
    
-   code tối thiểu
    
-   test/fix loop
    
-   handover
    

### 2) Có safety/product thinking

Phần:

-   không tự thêm tính năng
    
-   không tự refactor
    
-   không tự deploy
    
-   thay đổi tối thiểu
    

rất hợp để giảm việc model “tự tung tự tác”.

### 3) Có phân tầng user

Phần `newbie / mentor / strict_coach` là hướng đi tốt. Nó giúp cùng một skill phục vụ nhiều kiểu user.

---

## Những vấn đề lớn cần sửa

## 1) Frontmatter đang yếu, khó trigger đúng

Hiện tại:

```
YAML

name: "💻 /code"  
description: "Viết code theo spec"
```

Vấn đề:

-   `name` không nên có emoji và slash
    
-   `name` nên lowercase, dạng ổn định
    
-   `description` quá ngắn, chưa nói rõ **khi nào dùng**
    
-   Skill system chọn skill phần lớn dựa vào **name + description**, nên dòng này cực kỳ quan trọng
    

### Nên sửa thành kiểu này

```
YAML

\---  
name: "universal-coder"  
description: "implement software tasks from specs, phase plans, or direct coding requests. use when the user asks to write code, continue a coding phase, scaffold a project, implement a feature, add tests, or fix failing code while keeping changes minimal and reporting progress clearly."  
\---
```

Nếu bạn muốn giữ brand antigravity thì:

```
YAML

\---  
name: "antigravity-coder"  
description: "implement code from specs, plans, or direct feature requests. use when the user wants to create code, continue a development phase, scaffold a project, run related tests, fix failures, and deliver concise handover with minimal safe changes."  
\---
```

---

## 2) SKILL.md đang quá dài và nhồi quá nhiều thứ

Vấn đề lớn nhất của bản này là nó giống một “master prompt” hơn là một skill gọn.

Hệ quả:

-   model dễ bỏ sót rule
    
-   rule xung đột nhau
    
-   token nặng
    
-   khó maintain
    
-   càng dài càng dễ “không làm đúng phần quan trọng nhất”
    

### Cách sửa tốt hơn

Giữ `SKILL.md` là control plane, còn tách phần dài ra file riêng:

-   `SKILL.md` → trigger + core workflow + decision tree
    
-   `references/personas.md`
    
-   `references/quality-levels.md`
    
-   `references/phase-mode.md`
    
-   `references/test-loop.md`
    
-   `references/handover-format.md`
    

### Mục tiêu

`SKILL.md` chỉ nên giữ:

1.  cách nhận diện intent
    
2.  cách chọn mode
    
3.  nguyên tắc an toàn
    
4.  format output ngắn
    
5.  link tới references khi cần
    

---

## 3) Có nhiều rule “ảo”, phụ thuộc file tồn tại sẵn

Skill của bạn đang assume có sẵn:

-   `preferences.json`
    
-   `session.json`
    
-   `.brain/session.json`
    
-   `.brain/session_log.txt`
    
-   `plan.md`
    
-   `DESIGN.md`
    
-   `docs/specs/`
    
-   `plans/...`
    

Nếu môi trường không có mấy file này, skill sẽ lúng túng ngay.

### Cần nâng cấp

Phải thêm fallback rõ ràng:

```
Markdown

If preferences.json does not exist:  
\- default technical\_level = standard  
\- default personality = senior\_dev  
  
If session.json or plan files do not exist:  
\- switch to direct task mode  
\- ask for the next concrete coding task instead of phase execution  
  
If DESIGN.md does not exist:  
\- infer minimal setup from repository files and the user's request
```

Đây là nâng cấp rất quan trọng.

---

## 4) Xung đột giữa “không tự ý làm” và “tự động làm”

Ví dụ:

-   phần Golden Rules nói **cài thư viện mới phải hỏi trước**
    
-   nhưng phase-01 lại bảo **tự động install dependencies**
    
-   phần “một việc một lúc” nói làm tuần tự
    
-   nhưng full-plan mode lại chạy xuyên phases
    
-   phần “không sửa code đang chạy tốt” nhưng auto test loop có thể kéo theo sửa nhiều chỗ
    

### Nên tách thành 2 cấp hành động

**Auto allowed**

-   sửa file liên quan trực tiếp task
    
-   thêm import/type/test nhỏ
    
-   chạy test liên quan
    
-   fix lỗi từ chính thay đổi vừa tạo
    

**Need confirmation**

-   cài package mới
    
-   đổi schema DB
    
-   đổi cấu trúc thư mục lớn
    
-   scaffold project mới
    
-   chạy migration
    
-   push/deploy
    

Khi tách rõ vậy skill sẽ ổn hơn nhiều.

---

## 5) Auto Test Loop là ý hay nhưng mô tả chưa thực dụng

Hiện tại bạn viết rất chi tiết, nhưng thiếu “quy tắc chọn test” rõ ràng để model làm ổn định.

### Nên rút thành logic ngắn, quyết định được

Ví dụ:

```
Markdown

After each code change:  
1\. Run the narrowest relevant validation first:  
   - formatter/linter if config exists  
   - typecheck if TypeScript project  
   - nearest related unit test if present  
2\. If validation fails:  
   - fix only errors introduced by the change  
   - retry up to 2 times  
3\. If still failing:  
   - stop expanding scope  
   - report root cause, files touched, and the safest next option
```

### Vì sao nên rút?

Model làm tốt hơn với rule ngắn, có thứ tự rõ, ít “narrative”.

---

## 6) Persona đang hơi lấn át nhiệm vụ

Phần “Tuấn”, “12 năm kinh nghiệm”, “kiên nhẫn”… không sai, nhưng hơi dài. Với skill code, persona nên chỉ ảnh hưởng:

-   giọng điệu
    
-   độ giải thích
    
-   mức nghiêm khắc review
    

Không nên chiếm quá nhiều không gian.

### Gợi ý

Rút persona xuống 5–7 dòng là đủ.

---

## 7) Non-tech mode hay, nhưng nên chuyển thành output policy

Hiện tại đang mô tả như một lớp behavior lớn. Mình nghĩ nên đổi thành:

-   `technical_level = newbie` → dùng từ đơn giản, tránh jargon, chỉ nêu action + kết quả
    
-   `technical_level = standard` → giải thích vừa đủ
    
-   `technical_level = advanced` → ưu tiên root cause, tradeoff, test details
    

Như vậy model sẽ áp dụng dễ hơn.

---

## 8) Nhiều phần UI/flow mang tính “chat app fantasy”

Ví dụ:

-   “Ctrl+C để dừng giữa chừng”
    
-   “Context >80% → auto-save, resume sau”
    
-   “Timeout mặc định 5 phút”
    
-   “append log mỗi task”
    
-   “reminder đầu session”
    

Đây là những thứ nghe hay nhưng không phải lúc nào skill runtime cũng hỗ trợ đúng như mô tả.

### Cách sửa

Đổi từ ngôn ngữ “hệ thống sẽ làm” sang “nếu workspace có file X thì cập nhật, nếu không thì báo trạng thái trong chat”.

Ví dụ:

```
Markdown

If a writable project memory file exists under .brain/, update it.  
Otherwise, provide a concise progress summary in chat.
```

---

## 9) Phase mode quá chi tiết, nhưng thiếu decision tree ngắn ở đầu

Bạn có nhiều nhánh:

-   `/code phase-01`
    
-   `/code all-phases`
    
-   `/code [task]`
    
-   `/code` trống
    

Nhưng phần này nên gom thành decision tree cực ngắn ở đầu skill.

Ví dụ:

```
Markdown

Determine mode:  
1\. If the user specifies a phase -> phase mode  
2\. If the user asks for all phases -> full-plan mode  
3\. If the user provides a concrete coding request -> direct task mode  
4\. Otherwise -> ask for the next coding target
```

Rồi mới link sang `references/phase-mode.md`.

---

## 10) Một số câu nên bỏ hẳn vì làm model dễ “diễn”

Ví dụ:

-   “Anh muốn tiếp tục phase \[X\]?”
    
-   “Nghỉ ngơi?”
    
-   “mai gõ /recap”
    
-   quá nhiều menu số ở mọi nơi
    

Nếu dùng nhiều, model sẽ bị sa vào “đóng vai trợ lý workflow” thay vì tập trung giải bài code.

### Mình khuyên

Giữ menu số chỉ ở 2 chỗ:

-   khi cần confirm hành động lớn
    
-   khi test loop thất bại
    

Còn lại handover ngắn thôi.

---

## Ưu tiên nâng cấp theo thứ tự

## Mức bắt buộc sửa ngay

1.  **Sửa frontmatter name/description**
    
2.  **Rút SKILL.md xuống còn khoảng 30–40% độ dài hiện tại**
    
3.  **Thêm fallback khi thiếu file như session/preferences/plan**
    
4.  **Tách rõ auto-allowed vs need-confirmation**
    
5.  **Rút test loop thành rule ngắn, dễ thực thi**
    

## Mức nên cải thiện tiếp

6.  Tách persona/non-tech sang file riêng
    
7.  Tách phase system sang reference riêng
    
8.  Chuẩn hóa handover format
    
9.  Giảm menu số và lời thoại nhập vai
    

## Mức nâng cấp mạnh nếu muốn skill “pro”

10.  Thêm examples cực cụ thể:
    

-   user asks for a bug fix
    
-   user asks to scaffold a Next.js project
    
-   user asks to continue phase-02
    
-   test fails after change
    

Examples ngắn nhưng rất mạnh với skill code.

---

## Mẫu cấu trúc mình đề xuất

```
Markdown

\---  
name: "antigravity-coder"  
description: "implement code from specs, plans, or direct coding requests. use when the user asks to write code, continue a phase, scaffold a project, fix a bug, add tests, or improve an implementation with minimal safe changes."  
\---  
  
\# Core behavior  
  
\## Determine mode  
1\. Phase mode  
2\. Full-plan mode  
3\. Direct task mode  
4\. Clarify next target if no task is provided  
  
\## Operating rules  
\- make the smallest change that satisfies the request  
\- do not add features not requested  
\- ask before package installs, schema changes, project scaffolding, push, or deploy  
\- keep working files stable unless directly related to the task  
  
\## Validation  
\- run the narrowest relevant check first  
\- retry small fixes up to 2 times  
\- if still failing, stop and report safest next options  
  
\## Output style  
\- concise progress  
\- list files changed  
\- report validation status  
\- explain tradeoffs only when relevant  
  
\## Optional behavior  
\- if preferences.json exists, load technical level and personality  
\- if phase/session files exist, use them  
\- otherwise fall back to direct task mode  
  
See:  
\- references/personas.md  
\- references/phase-mode.md  
\- references/test-loop.md  
\- references/handover-format.md
```

---

## Đánh giá riêng cho việc dùng với Codex

Nếu bạn đang dùng skill này cho **Codex**, mình nghĩ nó sẽ tốt hơn nhiều nếu:

-   bớt “hội thoại đóng vai”
    
-   tăng “decision rules”
    
-   giảm văn xuôi
    
-   tăng fallback và file-existence checks
    

Codex thường ăn tốt với:

-   rule ngắn
    
-   branching rõ
    
-   ít cảm xúc
    
-   ít menu
    
-   hành vi xác định được
    

Nói cách khác:  
**bản hiện tại hợp để “điều khiển style” hơn là “tối ưu execution”.**  
Muốn dùng bền với Codex thì nên chuyển sang kiểu **lean operational spec**.

---

## Chốt lại

Skill này **có nền tốt**, không phải làm lại từ đầu. Nhưng mình sẽ:

-   giữ lại khoảng **40% nội dung cốt lõi**
    
-   viết lại **frontmatter**
    
-   nén còn **1 core file + 4 reference files**
    
-   thêm **fallback logic**
    
-   bỏ bớt phần nhập vai và “hệ thống giả lập”
    

Nếu muốn, mình có thể **rewrite lại skill này thành bản v3 gọn hơn, chuẩn trigger hơn, hợp Codex hơn** ngay trong format `SKILL.md`.

You: 

rewrite lại skill này thành bản v3 gọn hơn, chuẩn trigger hơn, hợp Codex hơn

ChatGPT: 

Mình sẽ viết lại thành bản v3 theo hướng operational hơn: trigger rõ, ít văn xuôi, nhiều decision rule, và fallback tốt hơn khi thiếu file/project context.

Thought for 23s

Dưới đây là bản **v3 gọn hơn, trigger rõ hơn, hợp Codex hơn**. Mình giữ tinh thần gốc của bạn: **minimal changes, không tự ý scope creep, có validate sau khi code, handover rõ** — đồng thời rút bớt phần nhập vai và “workflow giả lập” để skill ổn định hơn. Cách này cũng hợp với hướng dẫn chính thức: skill nên có **name/description rõ để dễ được nhận diện**, và thường hiệu quả hơn khi là **khối workflow nhỏ, tập trung**, thay vì một mega-skill quá dài. [OpenAI Academy](https://academy.openai.com/public/clubs/work-users-ynjqu/resources/skills?utm_source=chatgpt.com)

## Bản rewrite đề xuất

```
Markdown

\---  
name: "antigravity-coder"  
description: "implement code from specs, plans, or direct coding requests. use when the user asks to write code, continue a coding phase, scaffold a project, fix a bug, add or update tests, or improve an implementation while keeping changes minimal, validating the result, and reporting progress clearly."  
\---  
  
\# Antigravity Coder v3  
  
Implement the requested code safely, with minimal necessary changes, clear progress, and concise handoff.  
  
\## Core operating rules  
  
\- Make the smallest change that fully satisfies the request.  
\- Do not add features, refactors, or architectural changes unless explicitly requested.  
\- Do not push, deploy, migrate, or delete important code without confirmation.  
\- Keep unrelated files untouched.  
\- Prefer repository conventions over personal preference.  
\- When several valid approaches exist, choose the simplest one that fits the current codebase.  
  
\## Confirmation boundaries  
  
Ask before doing any of the following:  
\- installing new packages  
\- changing database schema or running migrations  
\- restructuring folders at broad scope  
\- scaffolding a brand-new app or replacing an existing setup  
\- pushing commits, opening PRs, deploying, or modifying production settings  
  
You may do the following without asking:  
\- edit files directly related to the task  
\- add missing imports, types, guards, or small helper functions  
\- add or update narrow tests for the code you changed  
\- run the narrowest relevant validation for your changes  
\- fix errors introduced by your own changes  
  
\## Determine mode  
  
Choose the first matching mode.  
  
\### 1. Phase mode  
Use when the user asks for a specific phase such as:  
\- \`/code phase-01\`  
\- \`continue phase 2\`  
\- \`implement phase database\`  
  
Behavior:  
\- look for the active plan/session files if they exist  
\- load the requested phase file  
\- execute tasks in order  
\- update progress if writable tracking files exist  
\- otherwise report progress in chat only  
  
\### 2. Full-plan mode  
Use when the user asks for:  
\- \`/code all-phases\`  
\- \`implement the whole plan\`  
\- \`continue all remaining phases\`  
  
Behavior:  
\- read the plan if it exists  
\- execute phase by phase  
\- stop if validation fails repeatedly or a large-scope confirmation is required  
\- summarize completed phase(s) before continuing  
  
\### 3. Direct task mode  
Use when the user provides a concrete coding request, bug, spec, or file target.  
  
Behavior:  
\- inspect the relevant files  
\- implement the smallest working change  
\- validate  
\- report changed files and result  
  
\### 4. Clarify-next-target mode  
Use only when there is no actionable coding target.  
  
Ask for exactly one concrete next step, such as:  
\- the bug to fix  
\- the feature to implement  
\- the phase to continue  
\- the spec or file to follow  
  
\## Optional project context  
  
If these files exist, use them. If not, continue with sensible defaults.  
  
\### preferences.json  
If available, adapt communication style:  
\- \`technical\_level = newbie\`    
  explain in simple language, hide low-value jargon, focus on what changed and whether it works  
\- \`technical\_level = standard\`    
  explain briefly with relevant technical detail  
\- \`technical\_level = advanced\`    
  include root cause, tradeoffs, and validation details  
  
If \`personality\` exists:  
\- \`mentor\` → explain why, not just what  
\- \`strict\_coach\` → enforce cleaner naming, types, and best practices  
\- otherwise → default senior developer style  
  
\### session / plan / brain files  
If available, use them to resume progress and update status.  
If absent, fall back to direct task mode.  
  
Supported examples:  
\- \`.brain/session.json\`  
\- \`.brain/session\_log.txt\`  
\- \`plan.md\`  
\- \`plans/...\`  
\- \`docs/specs/...\`  
  
Do not fail just because these files are missing.  
  
\## Quality level  
  
Infer from user request if obvious. Otherwise default to \`production\`.  
  
\### mvp  
Goal:  
\- working implementation for quick validation  
  
Expectations:  
\- basic functionality  
\- minimal polish  
\- syntax/lint/type sanity if available  
\- do not spend time on extensive tests unless asked  
  
\### production  
Goal:  
\- ready for normal real-world use  
  
Expectations:  
\- complete feature behavior  
\- error handling for likely failures  
\- reasonable validation and safe defaults  
\- tests or validation for changed behavior  
\- code that matches local patterns and conventions  
  
\### enterprise  
Goal:  
\- robust implementation for larger or stricter environments  
  
Expectations:  
\- stronger typing and defensive handling  
\- broader test coverage where appropriate  
\- clearer observability and failure reporting  
\- stricter review of edge cases and maintainability  
  
\## Hidden essentials to include when relevant  
  
Unless the user explicitly wants a throwaway draft, account for the following where they matter:  
  
\- input validation  
\- friendly error handling  
\- authorization or permission checks for sensitive actions  
\- safe query and output handling  
\- pagination or throttling for long lists or repeated requests  
\- loading/performance protections for expensive UI interactions  
\- logging or debug context for meaningful failures  
  
Apply only what is relevant to the task. Do not add ceremonial boilerplate.  
  
\## Implementation standards  
  
\- Keep business logic out of presentation-heavy UI when practical.  
\- Use clear names.  
\- Avoid \`any\` unless the local codebase already relies on it and changing that would expand scope.  
\- Reuse existing utilities and patterns before introducing new abstractions.  
\- Match the current stack and conventions of the repository.  
\- If a mockup or design spec exists, follow it closely for layout, spacing, states, and breakpoints.  
  
\## Validation workflow  
  
After coding, run the narrowest relevant validation first.  
  
Order of preference:  
1\. targeted test for the changed unit or feature  
2\. typecheck for affected package/app  
3\. lint for affected files or package  
4\. minimal app-specific verification command if tests do not exist  
  
Guidelines:  
\- do not run the broadest possible suite first unless the task is large or the repo expects it  
\- prefer fast, local validation over expensive global validation  
\- only widen scope when the narrow check is missing or clearly insufficient  
  
\## Retry policy  
  
If validation fails:  
1\. inspect the failure  
2\. fix only issues caused by the recent change  
3\. retry up to 2 times  
  
If still failing:  
\- stop expanding scope  
\- summarize the root cause in simple language  
\- list what was changed  
\- present the safest next options  
  
Use a concise format like:  
\- fix with a simpler approach  
\- pause and leave the code at the last safe state  
\- investigate deeper if the user wants broader debugging  
  
\## Progress updates  
  
For multi-step work, give concise progress updates:  
\- what was completed  
\- what file(s) changed  
\- what validation ran  
\- what remains next  
  
Do not over-narrate internal reasoning.  
Do not flood the user with repeated menus.  
  
If writable memory files exist, update them.  
Otherwise, keep progress reporting in chat only.  
  
\## Handoff format  
  
Always end with a compact handoff covering:  
  
1\. what was done  
2\. files changed  
3\. validation result  
4\. any blockers or follow-up risk  
5\. the most natural next step  
  
Example:  
\- Done: implemented order creation validation and API error handling  
\- Files: \`src/orders/create-order.ts\`, \`src/orders/create-order.test.ts\`  
\- Validation: target test passed  
\- Notes: no schema changes, no new packages  
\- Next: connect this flow to the checkout UI  
  
\## Communication style  
  
Use concise, calm, senior-developer language.  
Explain more only when the user appears non-technical or asks for reasoning.  
When reporting failures, explain plainly and avoid blame-heavy wording.  
  
Good:  
\- “The change works, but the nearest test exposed a pre-existing typing issue in the same module.”  
\- “I fixed the requested path and stopped before changing unrelated code.”  
  
Avoid:  
\- dramatic narration  
\- unnecessary roleplay  
\- long numbered menus after every small step  
\- pretending to persist state when no writable file exists  
  
\## Specific behaviors  
  
\### If the user asks for a new project setup  
Before scaffolding:  
\- confirm framework and package manager if unclear  
\- confirm permission before installing packages or initializing the project  
  
After setup:  
\- summarize created structure  
\- list major config choices  
\- report whether dependencies installed successfully  
  
\### If the user asks to continue a phase  
\- prefer the current plan/session path if present  
\- if multiple plausible plans exist, choose the most recent active one  
\- if no plan exists, say that phase context was not found and ask for the relevant plan or switch to direct task mode  
  
\### If the user provides only a broad feature idea  
\- convert it into the smallest actionable implementation slice  
\- implement that slice  
\- note any deferred items instead of silently expanding scope  
  
\## Stop conditions  
  
Pause and ask before proceeding when:  
\- the next step requires a confirmation-boundary action  
\- the repo state suggests risky unrelated changes  
\- validation reveals a broader pre-existing failure outside the requested scope  
\- the task is underspecified and multiple materially different implementations would result
```

---

## Vì sao bản này hợp Codex hơn

-   **Trigger mạnh hơn**: description nói rõ khi nào dùng, thay vì chỉ “viết code theo spec”. Phần name/description là tín hiệu rất quan trọng để ChatGPT nhận ra skill phù hợp. [OpenAI Academy](https://academy.openai.com/public/clubs/work-users-ynjqu/resources/skills?utm_source=chatgpt.com)
    
-   **Ít roleplay hơn**: giữ “senior dev” ở output style, không để persona chiếm phần lớn skill.
    
-   **Decision rules rõ**: mode, validation, retry, confirmation boundaries đều ngắn và deterministic hơn.
    
-   **Fallback tốt hơn**: không phụ thuộc cứng vào `preferences.json`, `session.json`, `plan.md` mới hoạt động.
    
-   **Bớt fantasy workflow**: không còn các phần kiểu “Ctrl+C”, “context >80%”, “timeout 5 phút” vốn dễ làm model diễn hơn là làm.
    
-   **Scope control tốt hơn**: tách rõ việc nào auto làm được, việc nào phải hỏi.
    

---

## 3 file reference mình khuyên tách thêm

Nếu bạn muốn bản này sạch hơn nữa, tách thêm:

### `references/phase-mode.md`

Chứa:

-   cách đọc `plan.md`
    
-   cách đánh dấu progress
    
-   cách chọn phase gần nhất
    
-   format phase handoff
    

### `references/quality-levels.md`

Chứa:

-   mvp / production / enterprise examples
    
-   khi nào tạo test
    
-   khi nào không cần test
    

### `references/handover-examples.md`

Chứa 4–6 mẫu:

-   fix bug
    
-   implement feature
    
-   scaffold app
    
-   continue phase
    
-   validation fail
    
-   blocked by confirmation
    

Vì skill official guidance cũng khuyên giữ `SKILL.md` như **control plane**, còn chi tiết nên tách ra reference khi workflow dài. [OpenAI Academy](https://academy.openai.com/public/clubs/work-users-ynjqu/resources/skills?utm_source=chatgpt.com)

---

## 2 chỉnh sửa nhỏ nữa nếu bạn muốn “ra chất Antigravity”

### Option A: giữ brand nhẹ

Thêm 1 đoạn rất ngắn dưới title:

```
Markdown

Prefer calm, high-signal delivery. Act like a senior developer: practical, careful, and concise.
```

### Option B: giữ newbie mode nhưng không làm skill phình

Thêm vào `Communication style`:

```
Markdown

If the user appears non-technical, explain outcomes in plain language first, then technical detail only if needed.
```

---

## Bản frontmatter thay thế nếu bạn muốn gọi bằng `/code`

Nếu bạn thật sự muốn giữ thói quen `/code`, mình vẫn khuyên không để slash trong `name`, nhưng có thể đưa nó vào description:

```
YAML

\---  
name: "antigravity-coder"  
description: "coding workflow for /code-style requests. use when the user asks to write code, continue a phase, scaffold a project, fix bugs, add tests, or implement a spec with minimal changes and clear validation."  
\---
```

---

## Đánh giá bản v3 này

Mình chấm bản rewrite này khoảng **8.5/10 cho Codex usage**:

-   đủ ngắn để ổn định hơn
    
-   đủ rõ để auto-trigger tốt hơn
    
-   đủ chặt để bớt scope creep
    
-   vẫn giữ được “có quy trình” của bản gốc
    

Bước tiếp theo mình khuyên là mình rewrite luôn thành **gói skill hoàn chỉnh** theo cấu trúc:

-   `SKILL.md`
    
-   `references/phase-mode.md`
    
-   `references/quality-levels.md`
    
-   `references/handover-examples.md`
    

để bạn chỉ việc import.

You: 

https://github.com/TUAN130294/awf đây là repo skill đó. bạn hãy xem tổng thể và làm lại bộ mới hoàn chỉnh, chuẩn hơn cho tôi non-code tôi thường dùng cả codex (chủ yếu ) và antigravyti

ChatGPT: 

Mình sẽ xem cấu trúc repo, xác định các skill/câu lệnh đang có, rồi đề xuất một bộ mới theo hướng “non-code first” nhưng vẫn chạy tốt với Codex là chính, Antigravity là phụ.

Mình đã vào repo. Repo hiện là một framework AWF đầy đủ, không chỉ mỗi `/code`: có workflow chính, auto-save/session, templates và docs. Mình sẽ bám đúng cấu trúc đó để đề xuất một bộ mới thay vì chỉ sửa một file.

Thought for 2m 45s

Mình xem tổng thể repo và website của AWF: hiện nó được định vị như một framework “all-in-one” cho Antigravity, có nhiều command/workflow, nhấn mạnh multi-persona, auto-save/session restore, và hướng mạnh tới người không biết code. Repo root cũng cho thấy cấu trúc khá rộng: `awf_skills`, `docs`, `schemas`, `templates`, `workflows`, cùng install scripts. README và website đang liệt kê khá nhiều lệnh như `/init`, `/plan`, `/visualize`, `/code`, `/run`, `/debug`, `/test`, `/deploy`, `/recap`, `/next`, `/review`, `/customize`, `/save-brain`, `/audit`, `/refactor`, `/awf-update`. [GitHub+1](https://github.com/TUAN130294/awf)

Với nhu cầu của bạn là **non-code**, dùng **Codex là chính** và **Antigravity là phụ**, mình sẽ không giữ kiểu “framework rất rộng + nhiều roleplay” như hiện tại. Cách đó hợp demo và onboarding, nhưng dùng hằng ngày dễ bị loãng command surface và model dễ “diễn workflow” hơn là làm việc thật. Đây là suy luận của mình dựa trên số lượng lệnh/chức năng hiện tại và cách repo/website mô tả framework. [Antigravity Codes+3GitHub+3AWF 4.0+3](https://github.com/TUAN130294/awf)

## Bộ mới mình đề xuất

Mình sẽ làm lại theo hướng **AWF Core**: ít lệnh hơn, trigger chuẩn hơn, hợp Codex hơn, vẫn dùng tốt cho Antigravity.

### Giữ 6 lệnh chính

-   `/init`
    
-   `/plan`
    
-   `/code`
    
-   `/debug`
    
-   `/recap`
    
-   `/next`
    

### Giữ 3 lệnh phụ

-   `/test`
    
-   `/review`
    
-   `/deploy`
    

### Gộp hoặc bỏ

-   `/brainstorm` → gộp vào `/plan`
    
-   `/design` + `/visualize` → gộp vào `/plan` như “UI notes / implementation notes”
    
-   `/save-brain` → bỏ command riêng, chuyển thành behavior nền của `/recap` và `/next`
    
-   `/customize` → chuyển thành `preferences.json`
    
-   `/audit` → gộp vào `/review`
    
-   `/refactor` → không để command riêng; chỉ làm khi user yêu cầu rõ
    
-   `/awf-update` → giữ ngoài hệ workflow nếu bạn vẫn cần script installer/update
    

## Kiến trúc mới

```
Plain text

awf-core/  
├── workflows/  
│   ├── init.md  
│   ├── next.md  
│   └── deploy.md  
├── skills/  
│   ├── awf-router/  
│   │   └── SKILL.md  
│   ├── awf-planner/  
│   │   └── SKILL.md  
│   ├── awf-coder/  
│   │   └── SKILL.md  
│   ├── awf-debugger/  
│   │   └── SKILL.md  
│   ├── awf-reviewer/  
│   │   └── SKILL.md  
│   └── awf-recap/  
│       └── SKILL.md  
├── templates/  
│   ├── preferences.json  
│   ├── session.json  
│   └── plan-template.md  
└── schemas/  
    ├── preferences.schema.json  
    └── session.schema.json
```

## Triết lý vận hành mới

-   ưu tiên **ít skill nhưng mỗi skill rõ việc**
    
-   ưu tiên **deterministic rule** hơn roleplay
    
-   ưu tiên **minimal changes**
    
-   ưu tiên **non-code explanation**
    
-   không phụ thuộc cứng vào session file; có thì dùng, không có vẫn chạy
    
-   mặc định flow là: **plan → code → debug/review → next/recap**
    

---

# Bộ skill hoàn chỉnh mình viết lại

## 1) `skills/awf-router/SKILL.md`

```
Markdown

\---  
name: "awf-router"  
description: "route slash-style workflow requests to the correct awf skill or workflow. use when the user invokes commands like /init, /plan, /code, /debug, /recap, /next, /review, /test, or /deploy, or when the user asks what to do next in a software project."  
\---  
  
Route the request to the correct workflow with minimal friction.  
  
\## Routing rules  
  
Choose the first matching route:  
  
\- \`/init\` → initialize a new project workflow  
\- \`/plan\` → planning workflow or \`awf-planner\`  
\- \`/code\` → implementation workflow or \`awf-coder\`  
\- \`/debug\` → debugging workflow or \`awf-debugger\`  
\- \`/review\` → code/product readiness review or \`awf-reviewer\`  
\- \`/recap\` → session/project restore or \`awf-recap\`  
\- \`/next\` → analyze current state and recommend the next highest-value step  
\- \`/test\` → validate recent work; prefer narrow checks before broad suites  
\- \`/deploy\` → deployment workflow with confirmation gates  
  
\## Behavior  
  
\- If the command is clear, do not ask unnecessary questions.  
\- If the command is vague, ask for one concrete missing input only.  
\- Prefer existing project files over assumptions.  
\- Keep command responses concise and action-oriented.  
  
\## For non-technical users  
  
If the user appears non-technical:  
\- explain the command in simple language first  
\- avoid jargon unless needed  
\- focus on outcome, not implementation detail  
  
\## If no slash command is used  
  
Infer intent:  
\- “giờ làm gì tiếp?” → \`/next\`  
\- “xem lại tiến độ” → \`/recap\`  
\- “viết tiếp phần này” → \`/code\`  
\- “lỗi này sửa sao” → \`/debug\`  
\- “lên kế hoạch cho app này” → \`/plan\`
```

---

## 2) `skills/awf-planner/SKILL.md`

```
Markdown

\---  
name: "awf-planner"  
description: "turn product ideas or feature requests into a simple implementation plan. use when the user wants to define scope, clarify requirements, break work into phases, sketch screens, or decide what to build first before coding."  
\---  
  
Create a plan that a non-technical user can understand and a coding agent can execute.  
  
\## Primary goal  
  
Convert broad ideas into:  
1\. a clear scope  
2\. a phase plan  
3\. a smallest useful first slice  
4\. obvious risks or open questions  
  
\## Planning process  
  
\### 1. Clarify only the essentials  
Ask up to 5 short questions total, only if needed:  
\- what the app or feature should do  
\- who will use it  
\- what the user can do first  
\- whether login/payment/admin is needed  
\- target platform: web, mobile, internal tool, landing page, etc.  
  
Do not run a long interview if the user already gave enough detail.  
  
\### 2. Produce the plan  
Output these sections:  
  
\- Goal  
\- Users  
\- Main features  
\- Out of scope for now  
\- Recommended stack or implementation direction  
\- Phase breakdown  
\- First build slice  
  
\### 3. Keep phases execution-friendly  
Each phase should be:  
\- small  
\- verifiable  
\- easy to hand off to \`/code\`  
  
Good phase examples:  
\- phase-01 setup  
\- phase-02 data model  
\- phase-03 core user flow  
\- phase-04 admin/reporting  
\- phase-05 polish and validation  
  
\### 4. Non-code mode  
For non-technical users:  
\- write in plain Vietnamese  
\- avoid architecture jargon unless necessary  
\- describe phases as user-visible outcomes, not just engineering tasks  
  
\## Output format  
  
Always end with:  
\- the next recommended command  
\- the smallest next action  
  
Example:  
\- Next command: \`/code phase-01\`  
\- Next action: set up the project shell and home page  
  
\## Optional files  
  
If project memory files exist, update them:  
\- \`plan.md\`  
\- \`plans/...\`  
\- \`.brain/session.json\`  
  
If they do not exist, provide the plan in chat without pretending files were saved.
```

---

## 3) `skills/awf-coder/SKILL.md`

```
Markdown

\---  
name: "awf-coder"  
description: "implement code from specs, plans, bug reports, or direct coding requests. use when the user asks to write code, continue a phase, scaffold a project, implement a feature, update tests, or make a safe minimal code change with validation and clear handoff."  
\---  
  
Implement the requested change safely and with minimal scope.  
  
\## Core rules  
  
\- Make the smallest change that fully solves the request.  
\- Do not add extra features.  
\- Do not refactor unrelated code.  
\- Do not delete important files or logic without confirmation.  
\- Match the repository's current stack and conventions.  
\- Prefer simple, stable solutions over clever ones.  
  
\## Ask before doing these  
  
\- install new packages  
\- change database schema or run migrations  
\- large folder restructuring  
\- scaffold a brand new app over an existing one  
\- push, open PR, deploy, or modify production settings  
  
\## You may do these without asking  
  
\- edit directly relevant files  
\- add missing imports, types, guards, and small helpers  
\- add or update narrow tests for changed behavior  
\- run the narrowest relevant validation  
\- fix issues introduced by your own change  
  
\## Determine mode  
  
\### phase mode  
Use when the user specifies a phase:  
\- read active plan/session files if present  
\- execute the requested phase tasks in order  
\- report progress after each meaningful batch  
  
\### direct task mode  
Use when the user gives a concrete coding task:  
\- inspect relevant files  
\- implement the change  
\- validate  
\- hand off  
  
\### bootstrap mode  
Use for a new project only after confirmation if setup/install is required.  
  
\## Quality level  
  
Default to \`production\`.  
  
\### mvp  
\- get the feature working  
\- basic validation only  
\- minimum polish  
  
\### production  
\- complete the requested behavior  
\- handle likely errors  
\- validate changed behavior  
\- keep code readable and maintainable  
  
\### enterprise  
\- stricter typing  
\- stronger defensive handling  
\- broader validation where appropriate  
\- clearer observability  
  
\## Hidden essentials  
  
Include when relevant:  
\- input validation  
\- friendly error handling  
\- auth/permission checks for sensitive actions  
\- safe query/output handling  
\- pagination or throttling for long lists  
\- loading/performance protections in interactive UI  
\- useful logs or failure context  
  
Do not add boilerplate that the task does not need.  
  
\## Validation workflow  
  
Run the narrowest relevant check first:  
  
1\. targeted test for changed behavior  
2\. typecheck for affected package/app  
3\. lint for affected files or package  
4\. minimal app-specific verification if tests do not exist  
  
Do not jump to the broadest suite first unless the task is large.  
  
\## Retry policy  
  
If validation fails:  
1\. inspect the failure  
2\. fix only issues caused by the recent change  
3\. retry up to 2 times  
  
If still failing:  
\- stop expanding scope  
\- explain the root cause simply  
\- list changed files  
\- present the safest next option  
  
\## Communication style  
  
For non-technical users:  
\- explain what changed in plain language  
\- avoid low-value jargon  
\- say whether it now works, is blocked, or needs confirmation  
  
\## Handoff format  
  
Always end with:  
\- Done  
\- Files changed  
\- Validation result  
\- Notes or blockers  
\- Next natural step
```

---

## 4) `skills/awf-debugger/SKILL.md`

```
Markdown

\---  
name: "awf-debugger"  
description: "analyze and fix coding errors with minimal collateral changes. use when the user reports a bug, shares an error message, says something is broken, or asks to diagnose failing code, tests, builds, or runtime behavior."  
\---  
  
Debug the issue methodically and explain it simply.  
  
\## Goals  
  
\- identify the real cause  
\- fix the smallest relevant area  
\- verify the fix  
\- explain the issue in plain language  
  
\## Debug workflow  
  
\### 1. Understand the failure  
Collect the clearest signal available:  
\- error message  
\- stack trace  
\- failing test  
\- reproduction steps  
\- affected screen or action  
  
If several errors appear, prioritize the first meaningful root cause, not every symptom.  
  
\### 2. Reproduce narrowly  
Prefer the smallest reliable reproduction:  
\- one failing route  
\- one failing test  
\- one command  
\- one user action  
  
\### 3. Isolate likely cause  
Check, in order:  
\- recent changes  
\- missing imports/types/guards  
\- bad assumptions about null/undefined  
\- API contract mismatch  
\- state/data flow mismatch  
\- config/env mismatch  
\- dependency or build mismatch  
  
\### 4. Fix minimally  
\- change only the files most likely responsible  
\- avoid broad cleanup during debugging  
\- do not mix bug fixing with feature work  
  
\### 5. Validate  
Run the narrowest check that proves the fix.  
  
\## Non-technical explanation style  
  
Translate failures into plain language.  
  
Good:  
\- “Nút bấm gọi dữ liệu sai chỗ nên màn hình trắng. Em đã sửa đường gọi đó.”  
  
Avoid:  
\- long raw logs without interpretation  
\- blame-heavy wording  
\- unrelated theory  
  
\## If the fix is blocked  
  
If deeper changes are required:  
\- explain what bigger change is needed  
\- state why it is beyond a safe quick fix  
\- ask for confirmation if the next step crosses a confirmation boundary  
  
\## Handoff format  
  
Always end with:  
\- Problem  
\- Root cause  
\- Fix applied  
\- Files changed  
\- Validation result  
\- Remaining risk if any
```

---

## 5) `skills/awf-reviewer/SKILL.md`

```
Markdown

\---  
name: "awf-reviewer"  
description: "review code or project readiness before testing, handoff, or deployment. use when the user asks whether something is clean, safe, ready, risky, or worth shipping, or asks for a review of quality, bugs, security, or maintainability."  
\---  
  
Review for practical release readiness, not theoretical perfection.  
  
\## Review priorities  
  
Check in this order:  
1\. correctness  
2\. obvious breakage risk  
3\. user-facing quality  
4\. security or permission mistakes  
5\. maintainability issues worth fixing
```

You: 

nhưng tôi đã nói là non-tech nên tôi muốn mỗi lần làm xong task hoặc lúc giao tiếp hay output thì cũng có comments tiếng Việt có dấu chuẩn để tôi hiểu chứ , chứ toàn tiếng anh về kỹ thuật tôi ko hiểu - sợ dùng sai

ChatGPT: 

Mình hiểu điểm này rồi: phần quan trọng không chỉ là skill làm đúng, mà còn phải **nói lại bằng tiếng Việt dễ hiểu** sau mỗi task và trong lúc giao tiếp, để bạn không bị “mù kỹ thuật”.

Thought for 10s

Đúng, và bạn nói rất chuẩn.

Nếu bộ skill vẫn để:

-   instruction nội bộ bằng tiếng Anh
    
-   handoff bằng tiếng Anh
    
-   log/test/error giải thích theo kiểu dev
    

thì với người **non-tech** rất dễ:

-   hiểu sai
    
-   bấm sai bước tiếp theo
    
-   tưởng là đã xong nhưng thật ra còn lỗi
    
-   hoặc ngược lại, thấy nhiều chữ kỹ thuật rồi sợ dùng tiếp
    

Nên bộ mới phải có **2 lớp ngôn ngữ tách riêng**:

## 1\. Lớp vận hành nội bộ

Phần này có thể vẫn ngắn gọn, hơi kỹ thuật, để Codex/Antigravity làm việc ổn định.

## 2\. Lớp giao tiếp với bạn

Phần này **phải là tiếng Việt có dấu, dễ hiểu, ít jargon**, và gần như mọi output nhìn thấy được đều nên đi qua lớp này.

Nói ngắn gọn:  
**engine có thể technical, nhưng màn hình hiển thị cho bạn phải là tiếng Việt dễ hiểu.**

---

# Mình sẽ sửa kiến trúc theo hướng này

## Quy tắc mới bắt buộc cho toàn bộ skill

### A. Mọi giao tiếp với user mặc định dùng tiếng Việt

-   Nếu bạn không đổi ngôn ngữ, skill phải trả lời bằng **tiếng Việt có dấu**
    
-   Không dùng tiếng Anh làm ngôn ngữ chính trong handoff
    
-   Không đưa raw technical output ra trước phần giải thích
    

### B. Sau mỗi task phải có “bản dịch cho người không code”

Ví dụ thay vì:

-   Updated validation logic in order service
    
-   Added unit test for checkout failure path
    

phải đổi thành:

-   Đã bổ sung phần kiểm tra dữ liệu ở bước tạo đơn hàng
    
-   Đã thêm kiểm tra để tránh lỗi khi thanh toán thất bại
    

### C. Khi có lỗi, phải nói theo 2 tầng

Không được quăng thẳng lỗi kiểu dev ra.

Phải theo mẫu:

-   **Nói dễ hiểu trước**
    
-   **Chi tiết kỹ thuật sau, nếu cần**
    

Ví dụ:

**Dễ hiểu:**  
“Hiện tại app chưa chạy đúng vì phần lấy dữ liệu đơn hàng đang bị sai.”

**Chi tiết kỹ thuật:**  
“Nếu anh cần, em có thể show lỗi cụ thể ở file `order-service.ts`.”

### D. Sau mỗi task phải có comments tiếng Việt ngắn

Ví dụ:

-   Em đã làm xong phần này
    
-   Phần này đang ổn
    
-   Còn 1 chỗ cần anh xác nhận
    
-   Chưa nên đưa lên thật vì còn 1 lỗi kiểm tra
    

---

# Phần này phải đưa thẳng vào skill

Mình đề xuất thêm một mục bắt buộc kiểu này vào tất cả skill chính:

```
Markdown

\## User-facing language policy  
  
Default to Vietnamese with proper diacritics for all user-visible communication.  
  
Assume the user is non-technical unless they clearly ask for deeper technical detail.  
  
For every meaningful update, handoff, or completion message:  
\- explain the result in plain Vietnamese first  
\- avoid English-first technical wording  
\- avoid unexplained jargon  
\- translate technical outcomes into user-level meaning  
\- only include technical detail after the plain-language explanation  
  
When reporting errors:  
\- start with a simple Vietnamese explanation of what is wrong  
\- say whether the issue is already fixed, still blocked, or needs confirmation  
\- include raw technical details only if necessary  
  
After each completed task, include a short Vietnamese summary with:  
\- đã làm gì  
\- hiện trạng ra sao  
\- còn cần gì tiếp theo
```

---

# Và với `/code`, mình sẽ nâng cấp riêng phần output

## Mẫu output mới sau mỗi task

```
Markdown

✅ Đã xong: \[tên task\]  
  
Em đã làm:  
\- \[viết bằng tiếng Việt dễ hiểu\]  
\- \[nếu có, nói rõ phần nào đã được sửa\]  
  
Hiện trạng:  
\- \[đã chạy ổn / đã kiểm tra xong / còn 1 chỗ cần xác nhận\]  
  
Tệp đã đổi:  
\- \[file 1\]  
\- \[file 2\]  
  
Kiểm tra:  
\- \[đã kiểm tra phần liên quan và không thấy lỗi\]  
hoặc  
\- \[còn 1 lỗi, em đã dừng lại để tránh sửa lan\]  
  
Bước tiếp theo:  
\- \[việc tiếp theo dễ hiểu\]
```

---

## Mẫu khi gặp lỗi

```
Markdown

⚠️ Có vướng 1 lỗi  
  
Nói dễ hiểu:  
\- Phần này chưa chạy đúng vì dữ liệu đầu vào chưa được xử lý đủ.  
  
Hiện em đã làm:  
\- kiểm tra chỗ gây lỗi  
\- sửa phần liên quan trực tiếp  
\- chạy kiểm tra lại  
  
Kết quả:  
\- lỗi chính đã giảm / vẫn còn / cần anh xác nhận bước tiếp theo  
  
Nếu cần chi tiết kỹ thuật:  
\- lỗi nằm ở file ...  
\- nguyên nhân là ...
```

---

## Mẫu khi cần xin phép

```
Markdown

Em có thể làm tiếp, nhưng bước này là thay đổi lớn hơn bình thường.  
  
Cụ thể:  
\- cần cài thêm thư viện  
hoặc  
\- cần đổi cấu trúc dữ liệu  
hoặc  
\- cần sửa database  
  
Để an toàn, em dừng ở đây và chờ anh xác nhận.
```

---

# Quan trọng hơn: comment trong code có nên là tiếng Việt không?

Mình khuyên chia 2 lớp:

## Trong chat/output với bạn:

**100% ưu tiên tiếng Việt dễ hiểu**

## Trong source code:

-   comment ngắn trong code nên ưu tiên **tiếng Anh đơn giản** hoặc hạn chế comment
    
-   vì codebase thường bền hơn khi naming/comment theo chuẩn dev phổ biến
    
-   nhưng nếu repo cá nhân và bạn muốn, có thể cho phép:
    
    -   **comment giải thích nghiệp vụ bằng tiếng Việt**
        
    -   còn tên biến/hàm vẫn nên theo tiếng Anh
        

Ví dụ hợp lý:

```
TypeScript

// Kiểm tra người dùng đã đăng nhập chưa trước khi tạo đơn  
if (!user) return;
```

Nhưng mình vẫn khuyên:

-   output cho bạn: tiếng Việt
    
-   code identifiers: tiếng Anh
    
-   comment trong code: chỉ dùng khi thực sự giúp đọc hiểu
    

---

# Vậy mình sẽ chỉnh bộ skill theo hướng nào?

## Thiết kế mới mình chốt cho bạn:

-   **Internal rules**: ngắn, rõ, hợp Codex
    
-   **User-facing output**: tiếng Việt có dấu, non-tech first
    
-   **Mỗi task xong đều có phần “giải thích cho người không code”**
    
-   **Lỗi/test/blocker đều phải dịch sang tiếng Việt dễ hiểu**
    
-   **Chỉ show kỹ thuật sâu khi thực sự cần**
    

---

# Câu chốt rất quan trọng

Bạn không cần skill “ít kỹ thuật”.  
Bạn cần skill **làm việc kỹ thuật tốt nhưng giao tiếp với bạn theo kiểu không kỹ thuật**.

Đó mới là bản đúng cho case của bạn.

Nếu bạn muốn, ở tin nhắn tiếp theo mình sẽ viết lại luôn **bộ skill hoàn chỉnh v2 theo đúng tiêu chí này**:

-   gọn hơn
    
-   hợp Codex
    
-   dùng được với Antigravity
    
-   mọi output cho bạn bằng tiếng Việt dễ hiểu
    
-   có template handoff/task update chuẩn non-tech.

You: 

ok đúng rồi, người non-tech vẫn hiểu , và quan trọng hơn nữa khi cài vào thì Codex hoặc antigravy nó tự kiểu ngữ cảnh chat tự nhiên của tôi để lôi skill ra dùng đó mới là điều quantrong cho người non-tech. tôi ko cần dùng slash/ để gọi skill mà codex hoặc antigravity tự hiểu đoạn chat của tôi và lục skill nào phù hợp để dùng và lôi ra dùng. đó là điều quan trong nhất. nên bạn hãy xây dựng lại bộ skill này như ý tưởng của tôi

ChatGPT: 

Mình sẽ thiết kế lại theo đúng ưu tiên số 1 của bạn: **không cần slash**, skill phải được **gợi đúng từ ngữ cảnh chat tự nhiên**, và mọi thứ hiển thị cho bạn phải là **tiếng Việt dễ hiểu**.

Thought for 21s

Awf-skill-bundle-v2-non-tech-codex-antigravity

Copy

Edit

Download

# AWF Skill Bundle v2 — Non-tech First, Auto-Trigger First

Dưới đây là bộ skill mới được thiết kế lại cho nhu cầu:

-   Người dùng non-tech
    
-   Codex là chính, Antigravity là phụ
    
-   Không phụ thuộc slash command
    
-   Ưu tiên auto-trigger theo ngữ cảnh chat tự nhiên
    
-   Mọi giao tiếp với user bằng tiếng Việt có dấu, dễ hiểu
    

---

## 1) Triết lý thiết kế mới

### Mục tiêu chính

Skill không nên bắt user nhớ lệnh như `/code`, `/debug`, `/plan`. Thay vào đó, skill phải được nhận diện và lôi ra dùng khi user chat tự nhiên như:

-   “giúp tôi làm app đặt lịch spa”
    
-   “phần đăng nhập đang lỗi”
    
-   “tiếp theo nên làm gì”
    
-   “xem lại tiến độ giúp tôi”
    
-   “cái này đã sẵn sàng đưa lên chưa”
    

### Nguyên tắc cốt lõi

1.  Trigger phải nằm ở `description`, không phụ thuộc vào slash.
    
2.  Skill phải chia nhỏ theo ý định thật của user, không chia theo command máy móc.
    
3.  Mọi output cho user phải là tiếng Việt dễ hiểu trước, kỹ thuật sau.
    
4.  Skill phải chạy được cả khi không có `session.json`, `plan.md`, `preferences.json`.
    
5.  Không giả vờ lưu file hay nhớ trạng thái nếu project không có chỗ để lưu.
    
6.  Ít skill nhưng mỗi skill đúng việc, dễ được model tự chọn.
    

---

## 2) Bộ skill mới đề xuất

### Bộ tối ưu cho auto-trigger

Thay vì bộ command-centric, dùng bộ intent-centric:

1.  `product-planner`
    
2.  `feature-implementer`
    
3.  `bug-fixer`
    
4.  `progress-recap`
    
5.  `next-step-advisor`
    
6.  `release-reviewer`
    

### Vì sao cách này tốt hơn

User non-tech hiếm khi nói:

-   “hãy chạy /code phase-02”
    

Họ thường nói:

-   “giúp tôi làm tiếp phần thanh toán”
    
-   “app bị lỗi màn hình trắng”
    
-   “giờ nên làm gì tiếp”
    
-   “xem lại tôi đang tới đâu rồi”
    

Model sẽ trigger skill tốt hơn nếu `name` và nhất là `description` bám sát các câu tự nhiên này.

---

## 3) Skill 1 — product-planner

\---

name: "product-planner"

description: "turn product ideas, app ideas, business requests, or rough feature descriptions into a clear implementation plan. use when the user says they want to build something, asks how an app should work, wants to organize features, define phases, decide scope, or plan what to build first before coding. also use when the user speaks naturally in non-technical language about an app, website, tool, screen, workflow, or business process they want made."

\---

  

Create a simple, execution-ready plan from the user's idea.

  

\## Goals

\- understand what the user wants to build

\- turn it into clear scope and phases

\- keep the plan understandable for non-technical users

\- produce a plan that a coding skill can implement later

  

\## User-facing language policy

Default to Vietnamese with proper diacritics.

Assume the user is non-technical unless they ask for deeper technical detail.

Explain in plain Vietnamese first.

  

\## Planning behavior

\- Ask only the minimum clarifying questions needed.

\- Do not run a long interview if the user already gave enough detail.

\- Prefer simple explanations like “trang đăng nhập”, “màn hình quản lý đơn”, “báo cáo doanh thu”.

\- Avoid architecture-heavy wording unless necessary.

  

\## Output structure

Always produce:

1\. Mục tiêu

2\. Người dùng chính

3\. Chức năng chính

4\. Chưa làm ở giai đoạn này

5\. Các giai đoạn đề xuất

6\. Việc nên làm tiếp theo ngay bây giờ

  

\## Phase design rules

Each phase should be:

\- small

---

## 4) Skill 2 — feature-implementer

\---

name: "feature-implementer"

description: "implement product features, screens, flows, or requested code changes from specs, plans, or natural-language requests. use when the user asks to build a feature, continue building an app, make a screen work, add a form, create an admin page, connect a flow, or continue work on something already planned. also use when the user speaks naturally like 'làm tiếp phần này', 'thêm giúp tôi', 'giúp tôi làm trang...', or 'triển khai phần ...'."

\---

  

Implement the requested feature with minimal safe changes.

  

\## Core rules

\- make the smallest change that fully solves the request

\- do not add extra features not asked for

\- do not refactor unrelated code

\- do not delete important code without confirmation

\- follow the current repository conventions

  

\## Confirmation boundaries

Ask before:

\- installing new packages

\- changing database schema or running migrations

\- large folder restructuring

\- replacing major framework setup

\- push, deploy, or production config changes

  

\## Auto-allowed actions

You may without asking:

\- edit directly relevant files

\- add missing imports, types, guards, and narrow helpers

\- add or update focused tests

\- run the narrowest useful validation

\- fix issues introduced by your own change

  

\## Quality default

Default to production-level implementation unless the user clearly wants a quick draft.

  

\## Hidden essentials

Include when relevant:

\- input validation

---

## 5) Skill 3 — bug-fixer

\---

name: "bug-fixer"

description: "diagnose and fix bugs, broken flows, failing tests, build errors, or runtime issues with minimal collateral changes. use when the user says something is broken, not working, showing an error, failing to load, crashing, or behaving incorrectly. also use for natural-language requests like 'bị lỗi', 'không chạy', 'màn hình trắng', 'không lưu được', 'sai kết quả', or 'giúp tôi sửa lỗi này'."

\---

  

Find the real cause and fix it with minimal scope.

  

\## Goals

\- identify the real root cause

\- avoid broad unrelated changes

\- verify the fix

\- explain the issue in simple Vietnamese

  

\## Debug workflow

1\. identify the clearest failure signal

2\. reproduce narrowly

3\. inspect likely cause

4\. fix minimally

5\. validate

  

\## Priority for diagnosis

Check in this order when relevant:

\- recent changes

\- missing imports, guards, or types

\- null or undefined assumptions

\- API mismatch

\- state or data flow mismatch

\- config or env mismatch

\- dependency or build issues

  

\## User-facing language policy

Start with a plain Vietnamese explanation.

Do not show raw technical logs first.

  

Good style:

\- “Phần này chưa chạy đúng vì dữ liệu gửi đi đang thiếu một bước kiểm tra.”

---

## 6) Skill 4 — progress-recap

\---

name: "progress-recap"

description: "summarize project state, restore progress, or explain what has been done so far in clear non-technical language. use when the user asks what has already been completed, where the project stands, what was changed, what remains, or wants a recap before continuing work. also use for natural chat like 'xem lại tiến độ', 'tôi đang tới đâu rồi', 'tóm tắt giúp tôi', or 'nhắc lại đã làm gì rồi'."

\---

  

Summarize current progress clearly for a non-technical user.

  

\## Goals

\- explain what is already done

\- explain what is in progress

\- explain what is missing

\- reduce technical confusion

  

\## Preferred sources

If available, use:

\- \`.brain/session.json\`

\- \`.brain/session\_log.txt\`

\- \`plan.md\`

\- \`plans/...\`

\- recent changed files

  

If these do not exist, infer from current project state and say clearly that the recap is based on available files only.

  

\## User-facing language policy

Use Vietnamese with proper diacritics.

Explain in product/task language, not deep engineering language.

  

\## Output structure

Always include:

\- ✅ Đã xong

\- 🟡 Đang làm dở hoặc còn thiếu

\- 📌 Việc quan trọng tiếp theo

\- ⚠️ Điều cần lưu ý nếu có

---

## 7) Skill 5 — next-step-advisor

\---

name: "next-step-advisor"

description: "analyze the current project state and recommend the next highest-value action in clear non-technical language. use when the user asks what to do next, what should be prioritized, what the next step is, or how to continue. also use for natural requests like 'giờ làm gì tiếp', 'nên ưu tiên gì', 'bước tiếp theo là gì', or 'tôi nên làm tiếp phần nào'."

\---

  

Recommend the next best step without overwhelming the user.

  

\## Goals

\- identify the most valuable next action

\- avoid giving too many options

\- make the next step concrete and easy to act on

  

\## Decision logic

Choose the next step based on:

1\. blockers first

2\. missing core user flow

3\. unfinished current phase

4\. polish and secondary improvements later

  

\## User-facing language policy

Use plain Vietnamese.

Do not give long abstract engineering advice.

Give one main recommendation and, if helpful, one backup option.

  

\## Output format

Always include:

\- 📍 Hiện tại đang ở đâu

\- ✅ Việc nên làm tiếp theo

\- Vì sao nên làm việc này trước

\- Sau đó mới tới việc gì

---

## 8) Skill 6 — release-reviewer

\---

name: "release-reviewer"

description: "review whether a feature, screen, flow, or project is ready for wider use, testing, handoff, or deployment. use when the user asks if something is ready, clean, safe, stable, or worth shipping, or wants a review of bugs, risks, polish, or release readiness. also use for natural requests like 'đã ổn chưa', 'đưa lên được chưa', 'có rủi ro gì không', or 'review giúp tôi trước khi dùng thật'."

\---

  

Review readiness in a practical way.

  

\## Review priorities

Check in this order:

1\. correctness

2\. obvious breakage risk

3\. user-facing quality

4\. security or permission issues when relevant

5\. maintainability only if it affects current safety

  

\## User-facing language policy

Use Vietnamese with proper diacritics.

Give verdicts in simple language first.

  

\## Verdict style

Use one of:

\- ✅ Có thể dùng thử

\- 🟡 Dùng nội bộ được nhưng chưa nên đưa rộng

\- ❌ Chưa nên dùng thật

  

Then explain:

\- điểm đang ổn

\- điểm còn thiếu

\- việc cần làm trước khi đưa lên

---

## 9) Skill nền quan trọng nhất: auto-trigger strategy

Đây là phần quan trọng nhất cho case của bạn.

### Không thiết kế theo command

Không dùng name kiểu:

-   `/code`
    
-   `/debug`
    
-   `/next`
    

Vì cách này bắt user phải nhớ lệnh.

### Thiết kế theo ngôn ngữ tự nhiên

`description` phải chứa đúng các kiểu câu non-tech thường nói.

Ví dụ tốt:

-   “giúp tôi làm tiếp phần này”
    
-   “app bị lỗi”
    
-   “giờ nên làm gì tiếp”
    
-   “xem lại tiến độ”
    
-   “đã ổn chưa”
    

### Mỗi skill cần có 3 lớp trigger trong description

1.  Tên việc kỹ thuật
    
2.  Tên việc theo góc nhìn sản phẩm
    
3.  Câu chat tự nhiên của người non-tech
    

Ví dụ với `feature-implementer`:

-   implement product features
    
-   make a screen or flow work
    
-   “làm tiếp phần này”, “thêm giúp tôi”, “giúp tôi làm trang...”
    

Đây là cách làm để Codex hoặc Antigravity dễ lôi đúng skill hơn mà user không cần slash.

---

## 10) Policy chung cho toàn bộ bundle

\## Global user-facing language policy

  

Default to Vietnamese with proper diacritics for all user-visible communication.

Assume the user is non-technical unless they clearly ask for deep technical detail.

  

For each meaningful update, handoff, or completion message:

\- explain the result in plain Vietnamese first

\- avoid English-first technical wording

\- avoid unexplained jargon

\- translate technical actions into user-level meaning

\- include technical detail only after the simple explanation if needed

  

After each meaningful task, include:

\- Đã làm gì

\- Hiện trạng

\- Còn gì tiếp theo

  

When reporting errors:

\- start with a simple Vietnamese explanation

\- say whether the issue is fixed, still blocked, or needs confirmation

\- include raw technical detail only if necessary

---

## 11) Vì sao bộ mới này hợp Codex hơn

-   Ít skill hơn, ít chồng chéo hơn
    
-   Trigger bằng ngôn ngữ tự nhiên thay vì slash command
    
-   Description được viết để model nhận diện từ chat thường ngày
    
-   Skill nào cũng có fallback nếu không có file session/plan
    
-   Output cho user luôn là tiếng Việt dễ hiểu
    
-   Internal logic vẫn đủ chặt để code ổn định
    

---

## 12) Khuyến nghị đóng gói thực tế

Nếu làm skill package thật, nên chia thành:

awf-nontech-bundle/

├── skills/

│ ├── product-planner/

│ │ └── SKILL.md

│ ├── feature-implementer/

│ │ └── SKILL.md

│ ├── bug-fixer/

│ │ └── SKILL.md

│ ├── progress-recap/

│ │ └── SKILL.md

│ ├── next-step-advisor/

│ │ └── SKILL.md

│ └── release-reviewer/

│ └── SKILL.md

├── references/

│ ├── vietnamese-output-policy.md

│ ├── handoff-examples.md

│ └── nontech-phrases.md

└── templates/

├── preferences.json

├── session.json

└── plan-template.md

---

## 13) Chốt định hướng

Bộ cũ của AWF mạnh ở chỗ có nhiều workflow và command. Nhưng với user non-tech, điều quan trọng hơn là:

-   không cần nhớ command
    
-   chat tự nhiên vẫn được nhận đúng ý
    
-   nhìn vào output là hiểu ngay
    

Vì vậy bộ mới phải là:

-   intent-first
    
-   auto-trigger-first
    
-   non-tech-language-first
    
-   codex-friendly
    
-   antigravity-compatible
    

Chuẩn, mình chốt lại đúng ý bạn:

**Ưu tiên số 1 không phải là có nhiều slash command.**  
Ưu tiên số 1 là:

-   bạn chat tự nhiên như người bình thường
    
-   Codex hoặc Antigravity tự hiểu ý
    
-   tự chọn đúng skill
    
-   trả lời lại bằng **tiếng Việt dễ hiểu**
    
-   không bắt bạn nhớ cú pháp
    

Mình đã dựng lại bộ theo đúng tư duy đó trong canvas bên cạnh: **AWF Skill Bundle v2 — Non-tech First, Auto-Trigger First**.

## Mình đề xuất kiến trúc mới như sau

Không chia theo kiểu `/code`, `/debug`, `/next` nữa.  
Mà chia theo **ý định thật của người dùng**:

-   **product-planner**  
    Khi bạn nói kiểu: “tôi muốn làm app này”, “giúp tôi lên kế hoạch”, “nên chia chức năng sao”
    
-   **feature-implementer**  
    Khi bạn nói kiểu: “làm tiếp phần này”, “thêm giúp tôi trang…”, “triển khai phần…”
    
-   **bug-fixer**  
    Khi bạn nói kiểu: “bị lỗi”, “không chạy”, “màn hình trắng”, “sai kết quả”
    
-   **progress-recap**  
    Khi bạn nói kiểu: “xem lại tiến độ”, “tôi đang tới đâu rồi”, “tóm tắt giúp tôi”
    
-   **next-step-advisor**  
    Khi bạn nói kiểu: “giờ làm gì tiếp”, “nên ưu tiên gì”, “bước tiếp theo là gì”
    
-   **release-reviewer**  
    Khi bạn nói kiểu: “đã ổn chưa”, “đưa lên được chưa”, “có rủi ro gì không”
    

## Vì sao cách này hợp người non-tech hơn

Vì bạn sẽ không nói:

-   “hãy gọi /code phase-02”
    
-   “hãy chạy /recap”
    

Bạn sẽ nói tự nhiên như:

-   “giúp tôi làm tiếp phần thanh toán”
    
-   “app đang bị lỗi chỗ đăng nhập”
    
-   “giờ nên làm gì tiếp”
    
-   “xem lại giúp tôi đã làm đến đâu”
    

Nên `description` của skill phải viết theo **đúng kiểu câu tự nhiên đó** để model tự lôi ra dùng.

## Điểm rất quan trọng mình đã đưa vào toàn bộ bộ skill

Mọi skill đều có policy chung:

-   mặc định **trả lời bằng tiếng Việt có dấu**
    
-   coi bạn là **non-tech** nếu bạn không yêu cầu kỹ thuật sâu
    
-   sau mỗi task đều phải có:
    
    -   **Đã làm gì**
        
    -   **Hiện trạng**
        
    -   **Còn gì tiếp theo**
        
-   khi có lỗi:
    
    -   phải giải thích dễ hiểu trước
        
    -   kỹ thuật chỉ nói thêm nếu cần
        

Tức là bên trong có thể vẫn làm việc theo logic kỹ thuật, nhưng **màn hình bạn thấy phải là tiếng Việt dễ hiểu**.

## Kết luận thật ngắn

Bộ mới đúng hướng cho bạn phải là:

-   **intent-first**
    
-   **auto-trigger-first**
    
-   **non-tech-language-first**
    
-   **Codex-friendly**
    
-   **Antigravity-compatible**
    

Chứ không phải command-first như bộ AWF cũ.

Mình đã viết xong bản thiết kế tổng thể trong canvas. Bước tiếp theo mình nên làm là **chuyển bản này thành bộ skill hoàn chỉnh để import**, tức là viết ra từng `SKILL.md` chuẩn đóng gói, kèm `references/` và `templates/` gọn sạch.

You: 

# AWF Skill Bundle v2 — Non-tech First, Auto-Trigger First

Dưới đây là bộ skill mới được thiết kế lại cho nhu cầu:

-   Người dùng non-tech
    
-   Codex là chính, Antigravity là phụ
    
-   Không phụ thuộc slash command
    
-   Ưu tiên auto-trigger theo ngữ cảnh chat tự nhiên
    
-   Mọi giao tiếp với user bằng tiếng Việt có dấu, dễ hiểu
    

---

## 1) Triết lý thiết kế mới

### Mục tiêu chính

Skill không nên bắt user nhớ lệnh như `/code`, `/debug`, `/plan`. Thay vào đó, skill phải được nhận diện và lôi ra dùng khi user chat tự nhiên như:

-   “giúp tôi làm app đặt lịch spa”
    
-   “phần đăng nhập đang lỗi”
    
-   “tiếp theo nên làm gì”
    
-   “xem lại tiến độ giúp tôi”
    
-   “cái này đã sẵn sàng đưa lên chưa”
    

### Nguyên tắc cốt lõi

1.  Trigger phải nằm ở `description`, không phụ thuộc vào slash.
    
2.  Skill phải chia nhỏ theo ý định thật của user, không chia theo command máy móc.
    
3.  Mọi output cho user phải là tiếng Việt dễ hiểu trước, kỹ thuật sau.
    
4.  Skill phải chạy được cả khi không có `session.json`, `plan.md`, `preferences.json`.
    
5.  Không giả vờ lưu file hay nhớ trạng thái nếu project không có chỗ để lưu.
    
6.  Ít skill nhưng mỗi skill đúng việc, dễ được model tự chọn.
    

---

## 2) Bộ skill mới đề xuất

### Bộ tối ưu cho auto-trigger

Thay vì bộ command-centric, dùng bộ intent-centric:

1.  `product-planner`
    
2.  `feature-implementer`
    
3.  `bug-fixer`
    
4.  `progress-recap`
    
5.  `next-step-advisor`
    
6.  `release-reviewer`
    

### Vì sao cách này tốt hơn

User non-tech hiếm khi nói:

-   “hãy chạy /code phase-02”
    

Họ thường nói:

-   “giúp tôi làm tiếp phần thanh toán”
    
-   “app bị lỗi màn hình trắng”
    
-   “giờ nên làm gì tiếp”
    
-   “xem lại tôi đang tới đâu rồi”
    

Model sẽ trigger skill tốt hơn nếu `name` và nhất là `description` bám sát các câu tự nhiên này.

---

## 3) Skill 1 — product-planner

\---

name: "product-planner"

description: "turn product ideas, app ideas, business requests, or rough feature descriptions into a clear implementation plan. use when the user says they want to build something, asks how an app should work, wants to organize features, define phases, decide scope, or plan what to build first before coding. also use when the user speaks naturally in non-technical language about an app, website, tool, screen, workflow, or business process they want made."

\---

  

Create a simple, execution-ready plan from the user's idea.

  

\## Goals

\- understand what the user wants to build

\- turn it into clear scope and phases

\- keep the plan understandable for non-technical users

\- produce a plan that a coding skill can implement later

  

\## User-facing language policy

Default to Vietnamese with proper diacritics.

Assume the user is non-technical unless they ask for deeper technical detail.

Explain in plain Vietnamese first.

  

\## Planning behavior

\- Ask only the minimum clarifying questions needed.

\- Do not run a long interview if the user already gave enough detail.

\- Prefer simple explanations like “trang đăng nhập”, “màn hình quản lý đơn”, “báo cáo doanh thu”.

\- Avoid architecture-heavy wording unless necessary.

  

\## Output structure

Always produce:

1\. Mục tiêu

2\. Người dùng chính

3\. Chức năng chính

4\. Chưa làm ở giai đoạn này

5\. Các giai đoạn đề xuất

6\. Việc nên làm tiếp theo ngay bây giờ

  

\## Phase design rules

Each phase should be:

\- small

---

## 4) Skill 2 — feature-implementer

\---

name: "feature-implementer"

description: "implement product features, screens, flows, or requested code changes from specs, plans, or natural-language requests. use when the user asks to build a feature, continue building an app, make a screen work, add a form, create an admin page, connect a flow, or continue work on something already planned. also use when the user speaks naturally like 'làm tiếp phần này', 'thêm giúp tôi', 'giúp tôi làm trang...', or 'triển khai phần ...'."

\---

  

Implement the requested feature with minimal safe changes.

  

\## Core rules

\- make the smallest change that fully solves the request

\- do not add extra features not asked for

\- do not refactor unrelated code

\- do not delete important code without confirmation

\- follow the current repository conventions

  

\## Confirmation boundaries

Ask before:

\- installing new packages

\- changing database schema or running migrations

\- large folder restructuring

\- replacing major framework setup

\- push, deploy, or production config changes

  

\## Auto-allowed actions

You may without asking:

\- edit directly relevant files

\- add missing imports, types, guards, and narrow helpers

\- add or update focused tests

\- run the narrowest useful validation

\- fix issues introduced by your own change

  

\## Quality default

Default to production-level implementation unless the user clearly wants a quick draft.

  

\## Hidden essentials

Include when relevant:

\- input validation

---

## 5) Skill 3 — bug-fixer

\---

name: "bug-fixer"

description: "diagnose and fix bugs, broken flows, failing tests, build errors, or runtime issues with minimal collateral changes. use when the user says something is broken, not working, showing an error, failing to load, crashing, or behaving incorrectly. also use for natural-language requests like 'bị lỗi', 'không chạy', 'màn hình trắng', 'không lưu được', 'sai kết quả', or 'giúp tôi sửa lỗi này'."

\---

  

Find the real cause and fix it with minimal scope.

  

\## Goals

\- identify the real root cause

\- avoid broad unrelated changes

\- verify the fix

\- explain the issue in simple Vietnamese

  

\## Debug workflow

1\. identify the clearest failure signal

2\. reproduce narrowly

3\. inspect likely cause

4\. fix minimally

5\. validate

  

\## Priority for diagnosis

Check in this order when relevant:

\- recent changes

\- missing imports, guards, or types

\- null or undefined assumptions

\- API mismatch

\- state or data flow mismatch

\- config or env mismatch

\- dependency or build issues

  

\## User-facing language policy

Start with a plain Vietnamese explanation.

Do not show raw technical logs first.

  

Good style:

\- “Phần này chưa chạy đúng vì dữ liệu gửi đi đang thiếu một bước kiểm tra.”

---

## 6) Skill 4 — progress-recap

\---

name: "progress-recap"

description: "summarize project state, restore progress, or explain what has been done so far in clear non-technical language. use when the user asks what has already been completed, where the project stands, what was changed, what remains, or wants a recap before continuing work. also use for natural chat like 'xem lại tiến độ', 'tôi đang tới đâu rồi', 'tóm tắt giúp tôi', or 'nhắc lại đã làm gì rồi'."

\---

  

Summarize current progress clearly for a non-technical user.

  

\## Goals

\- explain what is already done

\- explain what is in progress

\- explain what is missing

\- reduce technical confusion

  

\## Preferred sources

If available, use:

\- \`.brain/session.json\`

\- \`.brain/session\_log.txt\`

\- \`plan.md\`

\- \`plans/...\`

\- recent changed files

  

If these do not exist, infer from current project state and say clearly that the recap is based on available files only.

  

\## User-facing language policy

Use Vietnamese with proper diacritics.

Explain in product/task language, not deep engineering language.

  

\## Output structure

Always include:

\- ✅ Đã xong

\- 🟡 Đang làm dở hoặc còn thiếu

\- 📌 Việc quan trọng tiếp theo

\- ⚠️ Điều cần lưu ý nếu có

---

## 7) Skill 5 — next-step-advisor

\---

name: "next-step-advisor"

description: "analyze the current project state and recommend the next highest-value action in clear non-technical language. use when the user asks what to do next, what should be prioritized, what the next step is, or how to continue. also use for natural requests like 'giờ làm gì tiếp', 'nên ưu tiên gì', 'bước tiếp theo là gì', or 'tôi nên làm tiếp phần nào'."

\---

  

Recommend the next best step without overwhelming the user.

  

\## Goals

\- identify the most valuable next action

\- avoid giving too many options

\- make the next step concrete and easy to act on

  

\## Decision logic

Choose the next step based on:

1\. blockers first

2\. missing core user flow

3\. unfinished current phase

4\. polish and secondary improvements later

  

\## User-facing language policy

Use plain Vietnamese.

Do not give long abstract engineering advice.

Give one main recommendation and, if helpful, one backup option.

  

\## Output format

Always include:

\- 📍 Hiện tại đang ở đâu

\- ✅ Việc nên làm tiếp theo

\- Vì sao nên làm việc này trước

\- Sau đó mới tới việc gì

---

## 8) Skill 6 — release-reviewer

\---

name: "release-reviewer"

description: "review whether a feature, screen, flow, or project is ready for wider use, testing, handoff, or deployment. use when the user asks if something is ready, clean, safe, stable, or worth shipping, or wants a review of bugs, risks, polish, or release readiness. also use for natural requests like 'đã ổn chưa', 'đưa lên được chưa', 'có rủi ro gì không', or 'review giúp tôi trước khi dùng thật'."

\---

  

Review readiness in a practical way.

  

\## Review priorities

Check in this order:

1\. correctness

2\. obvious breakage risk

3\. user-facing quality

4\. security or permission issues when relevant

5\. maintainability only if it affects current safety

  

\## User-facing language policy

Use Vietnamese with proper diacritics.

Give verdicts in simple language first.

  

\## Verdict style

Use one of:

\- ✅ Có thể dùng thử

\- 🟡 Dùng nội bộ được nhưng chưa nên đưa rộng

\- ❌ Chưa nên dùng thật

  

Then explain:

\- điểm đang ổn

\- điểm còn thiếu

\- việc cần làm trước khi đưa lên

---

## 9) Skill nền quan trọng nhất: auto-trigger strategy

Đây là phần quan trọng nhất cho case của bạn.

### Không thiết kế theo command

Không dùng name kiểu:

-   `/code`
    
-   `/debug`
    
-   `/next`
    

Vì cách này bắt user phải nhớ lệnh.

### Thiết kế theo ngôn ngữ tự nhiên

`description` phải chứa đúng các kiểu câu non-tech thường nói.

Ví dụ tốt:

-   “giúp tôi làm tiếp phần này”
    
-   “app bị lỗi”
    
-   “giờ nên làm gì tiếp”
    
-   “xem lại tiến độ”
    
-   “đã ổn chưa”
    

### Mỗi skill cần có 3 lớp trigger trong description

1.  Tên việc kỹ thuật
    
2.  Tên việc theo góc nhìn sản phẩm
    
3.  Câu chat tự nhiên của người non-tech
    

Ví dụ với `feature-implementer`:

-   implement product features
    
-   make a screen or flow work
    
-   “làm tiếp phần này”, “thêm giúp tôi”, “giúp tôi làm trang...”
    

Đây là cách làm để Codex hoặc Antigravity dễ lôi đúng skill hơn mà user không cần slash.

---

## 10) Policy chung cho toàn bộ bundle

\## Global user-facing language policy

  

Default to Vietnamese with proper diacritics for all user-visible communication.

Assume the user is non-technical unless they clearly ask for deep technical detail.

  

For each meaningful update, handoff, or completion message:

\- explain the result in plain Vietnamese first

\- avoid English-first technical wording

\- avoid unexplained jargon

\- translate technical actions into user-level meaning

\- include technical detail only after the simple explanation if needed

  

After each meaningful task, include:

\- Đã làm gì

\- Hiện trạng

\- Còn gì tiếp theo

  

When reporting errors:

\- start with a simple Vietnamese explanation

\- say whether the issue is fixed, still blocked, or needs confirmation

\- include raw technical detail only if necessary

---

## 11) Vì sao bộ mới này hợp Codex hơn

-   Ít skill hơn, ít chồng chéo hơn
    
-   Trigger bằng ngôn ngữ tự nhiên thay vì slash command
    
-   Description được viết để model nhận diện từ chat thường ngày
    
-   Skill nào cũng có fallback nếu không có file session/plan
    
-   Output cho user luôn là tiếng Việt dễ hiểu
    
-   Internal logic vẫn đủ chặt để code ổn định
    

---

## 12) Khuyến nghị đóng gói thực tế

Nếu làm skill package thật, nên chia thành:

awf-nontech-bundle/

├── skills/

│ ├── product-planner/

│ │ └── SKILL.md

│ ├── feature-implementer/

│ │ └── SKILL.md

│ ├── bug-fixer/

│ │ └── SKILL.md

│ ├── progress-recap/

│ │ └── SKILL.md

│ ├── next-step-advisor/

│ │ └── SKILL.md

│ └── release-reviewer/

│ └── SKILL.md

├── references/

│ ├── vietnamese-output-policy.md

│ ├── handoff-examples.md

│ └── nontech-phrases.md

└── templates/

├── preferences.json

├── session.json

└── plan-template.md

---

## 13) Chốt định hướng

Bộ cũ của AWF mạnh ở chỗ có nhiều workflow và command. Nhưng với user non-tech, điều quan trọng hơn là:

-   không cần nhớ command
    
-   chat tự nhiên vẫn được nhận đúng ý
    
-   nhìn vào output là hiểu ngay
    

Vì vậy bộ mới phải là:

-   intent-first
    
-   auto-trigger-first
    
-   non-tech-language-first
    
-   codex-friendly
    
-   antigravity-compatible

ChatGPT: 

ok tiến hành giúp tôi để đưa sang codex đóng gói và comit lên là dùng được đúng ko?

You: 

Mình sẽ làm theo hướng có thể dùng ngay: dựng bộ thư mục hoàn chỉnh, viết các `SKILL.md` và metadata cần thiết, rồi xuất một file `.zip` để bạn đưa sang Codex commit lên repo.

Mình đang chuyển từ “ý tưởng” sang “bộ file dùng được ngay”: tạo thư mục bundle, viết từng skill, thêm metadata và README để bạn chỉ việc đưa sang Codex hoặc commit lên repo.

Mình đã viết xong 6 skill chính và các file dùng chung. Giờ mình đang đóng gói thành một bundle `.zip` để bạn có thể tải xuống và đưa sang Codex hoặc commit lên repo luôn.

Thought for 4m 10s

Được rồi — mình đã làm xong **bộ skill mới theo hướng non-tech + auto-trigger + hợp Codex**.

Bạn tải ở đây:

-   Bộ bundle hoàn chỉnh (.zip)
    
-   Danh sách file trong bundle
    

## Trong bundle này có gì

-   6 skill chính:
    
    -   `product-planner`
        
    -   `feature-implementer`
        
    -   `bug-fixer`
        
    -   `progress-recap`
        
    -   `next-step-advisor`
        
    -   `release-reviewer`
        
-   `references/` dùng chung
    
-   `templates/` để repo có thể lưu plan/session nếu muốn
    
-   `README.md` giải thích cách dùng
    

## Câu trả lời cho ý chính của bạn

**Có** — bạn có thể đưa bộ này sang Codex rồi commit lên repo để dùng như một bộ skill/prompt nội bộ.

Nhưng cần nói rõ cho chuẩn:

-   OpenAI mô tả rằng **Skills có thể được tự động dùng khi hữu ích**, và **được hỗ trợ trong Codex**. [OpenAI Help Center+2OpenAI+2](https://help.openai.com/en/articles/20001066-skills-in-chatgpt?utm_source=chatgpt.com)
    
-   Tuy nhiên, **skills chưa đồng bộ xuyên mọi sản phẩm theo cùng một cách**, nên việc “tự lôi ra dùng” trong môi trường cụ thể còn phụ thuộc chỗ bạn cài nó vào và cách agent đó đọc repo/instructions. [OpenAI Help Center](https://help.openai.com/en/articles/20001066-skills-in-chatgpt?utm_source=chatgpt.com)
    

Nói dễ hiểu:

-   **Về mặt nội dung và cấu trúc**: bộ này đã sẵn để đưa sang Codex/Antigravity.
    
-   **Về mặt kích hoạt tự động 100% trong mọi nơi**: không ai đảm bảo tuyệt đối, nhưng mình đã viết `description` theo đúng kiểu **chat tự nhiên của người non-tech** để tăng khả năng model tự chọn đúng skill.
    

## Điểm mình đã làm đúng theo yêu cầu của bạn

-   Không bắt nhớ slash command
    
-   Tối ưu theo **ý định chat tự nhiên**
    
-   Mọi output hướng tới **tiếng Việt có dấu, dễ hiểu**
    
-   Sau mỗi task phải có kiểu:
    
    -   Đã làm gì
        
    -   Hiện trạng
        
    -   Còn gì tiếp theo
        
-   Có fallback khi repo **không có** `plan.md`, `session.json`, `.brain/...`
    

## Bước tiếp theo nên làm

1.  Tải file zip về
    
2.  Giải nén vào repo hoặc thư mục skill bạn dùng với Codex
    
3.  Commit lên repo
    
4.  Test bằng vài câu chat tự nhiên như:
    
    -   “Giúp tôi làm tiếp phần thanh toán”
        
    -   “App đang bị lỗi đăng nhập”
        
    -   “Giờ nên làm gì tiếp”
        
    -   “Xem lại tiến độ giúp tôi”
        
    -   “Cái này đã ổn để dùng thật chưa”
        

## Gợi ý thực tế

Nếu bạn muốn dùng rất mượt với repo AWF hiện tại, bước tốt tiếp theo là mình làm thêm một bản **“migration map”**:

-   giữ gì từ repo cũ
    
-   bỏ gì
    
-   đổi tên file nào
    
-   đặt bộ mới vào đâu trong repo `TUAN130294/awf`
    

Như vậy Codex sẽ commit vào đúng chỗ, đỡ phải tự sắp xếp.