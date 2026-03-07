# HKC Non-Tech Bundle v2 — Session Knowledge

## Dự án
- **Repo:** `github.com/haikieudng-cyber/hkc-nontech-bundle-v2`
- **Version:** 2.1.0
- **Mục đích:** Bundle skill pack cho non-tech users, thay thế hoàn toàn AWF

## Cấu trúc hiện tại (sau merge + upgrade)

```
hkc-nontech-bundle-v2/
├── AGENTS.md              # Routing + Vietnamese-first instructions
├── README.md              # Bundle documentation
├── pack-manifest.json     # v2.1.0 manifest
├── skills/                # 13 skills (6 intent + 7 helper)
│   ├── bug-fixer/         # Intent skills (natural language triggers)
│   ├── feature-implementer/
│   ├── next-step-advisor/
│   ├── product-planner/
│   ├── progress-recap/
│   ├── release-reviewer/
│   ├── hkc-adaptive-language/   # Helper skills (AWF-quality, 150-250 lines each)
│   ├── hkc-auto-save/
│   ├── hkc-context-help/
│   ├── hkc-error-translator/
│   ├── hkc-onboarding/
│   ├── hkc-session-restore/
│   └── hkc-workflow-router/
├── workflows/             # 21 workflows (with emoji icons + Vietnamese titles)
│   ├── audit/             # 🏥 Kiểm tra code & bảo mật
│   ├── brainstorm/        # 💡 Brainstorm & Research ý tưởng
│   ├── code/              # 💻 Viết code theo Spec
│   ├── ... (18 more)
│   └── visualize/         # 🖼️ Thiết kế UI/UX mockup
├── schemas/               # 5 JSON schemas
├── templates/             # 8 templates
├── docs/                  # Design principles
└── references/            # Usage guides
```

## Quyết định quan trọng

1. **AWF → HKC rebrand:** Đổi tất cả `awf-` → `hkc-`, xóa AWF gốc khỏi máy
2. **Skill format:** Dùng SKILL.md subdirectory format cho cả workflows lẫn skills
3. **Global install:** Copy tất cả vào `~/.gemini/antigravity/skills/` (34 entries total)
4. **Helper skills upgrade:** Từ stub 18 dòng → full AWF content (147-249 dòng)
5. **Workflow icons:** Tất cả 21 workflows có emoji + Vietnamese short title

## Trạng thái cài đặt Global

```
~/.gemini/antigravity/
├── skills/          # 34 dirs (21 workflows + 7 helpers + 6 intent)
├── schemas/         # 5 files
└── templates/       # 8 files
```

⚠️ **AWF đã bị xóa:** `global_workflows/` và `skills/` (AWF version) không còn tồn tại.

## Commit history
- `e0fa9cf` — Initial bundle (6 intent skills)
- `2ff1985` — Full upgrade (21 workflows, 7 AWF-quality skills, schemas, docs, templates)
