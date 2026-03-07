# 💾 HKC Non-Tech Bundle v2 — Brain Save
> Session: 2026-03-07 | Version: 2.2.0

## 📍 Trạng thái hiện tại
- **Version:** 2.2.0
- **Repo:** `github.com/haikieudng-cyber/hkc-nontech-bundle-v2`
- **Global install:** `~/.gemini/antigravity/skills/` (34 entries)
- **AWF gốc:** ĐÃ XÓA — HKC thay thế hoàn toàn

## 📦 Cấu trúc bundle

```
hkc-nontech-bundle-v2/
├── AGENTS.md             # NL routing + skill-first rule
├── pack-manifest.json    # v2.2.0
├── skills/               # 13 skills
│   ├── 6 intent skills   # bug-fixer, feature-implementer, product-planner,
│   │                       next-step-advisor, progress-recap, release-reviewer
│   └── 7 helper skills   # hkc-auto-save, hkc-session-restore, hkc-adaptive-language,
│                           hkc-error-translator, hkc-context-help, hkc-onboarding,
│                           hkc-workflow-router
├── workflows/            # 21 workflows (emoji icons + Vietnamese titles)
├── schemas/              # 5 JSON schemas
└── templates/            # 8 templates
```

## 🔑 Quyết định quan trọng

| Quyết định | Lý do |
|------------|-------|
| AWF → HKC rebrand | User muốn bộ skill riêng, xóa AWF khỏi máy |
| Tất cả dùng SKILL.md format | Thống nhất format cho cả workflows lẫn skills |
| Install vào `skills/` (không dùng `global_workflows/`) | SKILL.md subdirectory format — 34 entries cùng nơi |
| AGENTS.md có skill-first rule | Agent PHẢI tìm skill trước khi hành động, không freestyle |
| NL triggers cho tất cả 21 workflows | Non-tech user chat tự nhiên = tự route đúng skill |
| `/hkc-update` auto-update từ GitHub | Clone/pull repo → so version → backup → install |

## 📊 Git History

| Commit | Mô tả |
|--------|-------|
| `e0fa9cf` | Initial bundle (6 intent skills) |
| `2ff1985` | Full upgrade (21 workflows, 7 skills, schemas, templates) |
| `017efb5` | NL routing trong AGENTS.md |
| `05837b8` | Auto-update workflow |
| `3f69762` | Release v2.2.0 |

## ⚙️ Version Tracking

```
Repo:   pack-manifest.json → "version": "2.2.0"
Local:  ~/.gemini/hkc_version → "2.2.0"
```

Mỗi lần push bản mới → tăng version trong `pack-manifest.json`.
Máy khác gõ `/hkc-update` → so sánh → tự cập nhật.

## ⏭️ Bước tiếp theo có thể làm

1. Test trên máy khác: cài từ repo, gõ `/help` xem có icon + routing đúng không
2. Thêm nội dung chi tiết cho workflow SKILL.md (hiện 20 dòng stub, đủ trigger nhưng chưa có full instructions)
3. Viết README cài đặt dễ hiểu cho user mới
4. Thêm changelog tự động vào `/hkc-update`
