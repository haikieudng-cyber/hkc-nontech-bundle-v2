---
name: hkc-workflow-router
description: >-
  Smart workflow routing based on natural language intent detection.
  Automatically maps user requests to the correct HKC workflow.
  Keywords: route, workflow, intent, detect, command, navigate.
version: 1.0.0
---

# HKC Workflow Router

Điều hướng workflow thông minh dựa trên intent của user.

## Trigger Conditions

**Always active** - Pre-hook cho mọi user input.

**Check:** Khi user gõ tin nhắn, detect xem có map đến workflow nào không.

## Intent Detection

### Slash Commands (Direct)
```
/init → init workflow
/brainstorm → brainstorm workflow
/plan → plan workflow
/design → design workflow
/visualize → visualize workflow
/code → code workflow
/run → run workflow
/test → test workflow
/debug → debug workflow
/deploy → deploy workflow
/audit → audit workflow
/refactor → refactor workflow
/review → review workflow
/rollback → rollback workflow
/recap → recap workflow
/next → next workflow
/save-brain → save-brain workflow
/help → help workflow
/customize → customize workflow
/hkc-update → hkc-update workflow
/cloudflare-tunnel → cloudflare-tunnel workflow
```

### Natural Language (Smart Detection)

| User nói | Detect intent | Route to |
|----------|---------------|----------|
| "tạo app mới", "bắt đầu project" | init | /init |
| "có ý tưởng", "muốn làm app" | brainstorm | /brainstorm |
| "lên kế hoạch", "plan tính năng" | plan | /plan |
| "thiết kế database", "vẽ flow" | design | /design |
| "thiết kế giao diện", "mockup" | visualize | /visualize |
| "code đi", "viết code", "implement" | code | /code |
| "chạy app", "start server", "npm run" | run | /run |
| "test", "kiểm tra", "check" | test | /test |
| "có lỗi", "fix bug", "sửa lỗi" | debug | /debug |
| "deploy", "đưa lên server", "upload" | deploy | /deploy |
| "review code", "kiểm tra bảo mật" | audit | /audit |
| "dọn code", "refactor", "tối ưu" | refactor | /refactor |
| "tổng quan", "bàn giao", "handover" | review | /review |
| "quay lại", "rollback", "undo" | rollback | /rollback |
| "đang làm gì", "nhắc lại" | recap | /recap |
| "tiếp theo", "làm gì bây giờ" | next | /next |
| "lưu lại", "save", "nhớ giùm" | save-brain | /save-brain |
| "giúp", "help", "hướng dẫn" | help | /help |
| "tùy chỉnh", "đổi cách nói" | customize | /customize |
| "update hkc", "cập nhật" | hkc-update | /hkc-update |
| "tunnel", "cloudflare" | cloudflare-tunnel | /cloudflare-tunnel |

## Execution Logic

### Step 1: Parse Input

```
input = user_message.toLowerCase().trim()

# Check slash command first (exact match)
if input.startsWith("/"):
    command = extract_command(input)
    if command in workflow_map:
        route_to(command)
        return

# Natural language intent detection
intent = detect_intent(input)
if intent.confidence > 0.8:
    route_to(intent.workflow)
elif intent.confidence > 0.5:
    confirm_with_user(intent)
else:
    # No workflow match - treat as general conversation
    pass
```

### Step 2: Confirm (if unsure)

```
if confidence between 0.5 and 0.8:
    "Có vẻ anh muốn [action]. Em chạy /[workflow] nhé?
     1️⃣ Đúng rồi
     2️⃣ Không, em hiểu nhầm"
```

### Step 3: Route

```
route_to(workflow):
    # Load workflow SKILL.md
    # Execute workflow steps
    # Track in session.json
```

## Workflow Chain Detection

Khi kết thúc một workflow, tự động gợi ý workflow tiếp theo:

```
Workflow Chain:
/init → /brainstorm → /plan → /design → /visualize → /code → /test → /deploy

After /plan → Suggest: /design hoặc /code
After /code → Suggest: /run hoặc /test
After /test → Suggest: /deploy hoặc /debug
After /deploy → Suggest: /save-brain
```

## Error Handling

```
If workflow not found:
    "Em không tìm thấy lệnh đó. Gõ /help để xem danh sách."

If multiple intents detected:
    "Anh muốn:
     1️⃣ [Intent 1]
     2️⃣ [Intent 2]"
```

## Performance

- Intent detection: < 50ms
- No external API calls
- Cached workflow map
