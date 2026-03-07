---
name: hkc-update
description: 📦 Cập nhật HKC từ GitHub
---

# HKC Auto-Update

Tự động cập nhật bộ skill HKC từ repo GitHub.

## Thông tin repo

```
REPO_URL: https://github.com/haikieudng-cyber/hkc-nontech-bundle-v2.git
INSTALL_DIR: ~/.gemini/antigravity/skills/
TEMP_DIR: ~/.gemini/antigravity/.hkc-update-temp/
VERSION_FILE: ~/.gemini/hkc_version
```

## Quy trình cập nhật

### Bước 1: Kiểm tra phiên bản hiện tại

```
1. Đọc file ~/.gemini/hkc_version (nếu có)
   → Hiển thị: "📦 Phiên bản hiện tại: [version]"
   → Nếu không có file: "📦 Chưa ghi nhận phiên bản"

2. Hiển thị:
   "🔍 Đang kiểm tra cập nhật từ GitHub..."
```

### Bước 2: Tải phiên bản mới nhất

```bash
# Tạo thư mục tạm
mkdir -p ~/.gemini/antigravity/.hkc-update-temp

# Clone hoặc pull repo
if [ -d ~/.gemini/antigravity/.hkc-update-temp/hkc-nontech-bundle-v2 ]; then
    cd ~/.gemini/antigravity/.hkc-update-temp/hkc-nontech-bundle-v2
    git pull origin main
else
    cd ~/.gemini/antigravity/.hkc-update-temp
    git clone https://github.com/haikieudng-cyber/hkc-nontech-bundle-v2.git
fi
```

**Windows PowerShell:**
```powershell
$temp = "$env:USERPROFILE\.gemini\antigravity\.hkc-update-temp"
$repo = "$temp\hkc-nontech-bundle-v2"

New-Item $temp -ItemType Directory -Force | Out-Null

if (Test-Path "$repo\.git") {
    Set-Location $repo
    git pull origin main
} else {
    git clone "https://github.com/haikieudng-cyber/hkc-nontech-bundle-v2.git" $repo
}
```

### Bước 3: So sánh phiên bản

```
1. Đọc pack-manifest.json từ repo vừa tải
   → Lấy version mới: [new_version]

2. So sánh với version hiện tại:
   → Nếu GIỐNG: "✅ Bạn đang dùng phiên bản mới nhất ([version])"
   → Nếu KHÁC: Hiển thị changelog và hỏi xác nhận

3. Hiển thị:
   "📦 Phiên bản mới: [new_version]
    📝 Thay đổi: [đọc từ git log --oneline -5]

    Bạn muốn cập nhật?
    1️⃣ Cập nhật ngay
    2️⃣ Xem chi tiết thay đổi
    3️⃣ Bỏ qua"
```

### Bước 4: Cài đặt cập nhật (khi user đồng ý)

```powershell
$src = "$repo"
$dst = "$env:USERPROFILE\.gemini\antigravity"

# Backup trước khi update
$backup = "$dst\.hkc-backup-$(Get-Date -Format 'yyyyMMdd-HHmm')"
Copy-Item "$dst\skills" $backup -Recurse -Force
Write-Host "💾 Đã backup vào $backup"

# Copy skills (13 skills)
Copy-Item "$src\skills\*" "$dst\skills\" -Recurse -Force

# Copy workflows (21 workflows) → vào skills/
Copy-Item "$src\workflows\*" "$dst\skills\" -Recurse -Force

# Copy schemas
if (Test-Path "$src\schemas") {
    New-Item "$dst\schemas" -ItemType Directory -Force | Out-Null
    Copy-Item "$src\schemas\*" "$dst\schemas\" -Recurse -Force
}

# Copy templates
if (Test-Path "$src\templates") {
    New-Item "$dst\templates" -ItemType Directory -Force | Out-Null
    Copy-Item "$src\templates\*" "$dst\templates\" -Recurse -Force
}

# Copy AGENTS.md
Copy-Item "$src\AGENTS.md" "$dst\skills\AGENTS.md" -Force

# Cập nhật version file
$manifest = Get-Content "$src\pack-manifest.json" | ConvertFrom-Json
$manifest.version | Set-Content "$env:USERPROFILE\.gemini\hkc_version"
```

### Bước 5: Xác nhận hoàn tất

```
✅ **CẬP NHẬT THÀNH CÔNG!**

📦 Phiên bản: [old] → [new]
📁 Skills: [count] entries
📁 Schemas: [count] files
📁 Templates: [count] files

💾 Backup tại: [backup_path]
   (Xóa sau 7 ngày nếu không cần)

⚠️ Nếu có vấn đề, chạy /rollback để khôi phục.
```

## Xử lý lỗi

```
if git clone/pull fails:
    "❌ Không kết nối được GitHub. Kiểm tra internet."

if copy fails:
    "❌ Không copy được files. Kiểm tra quyền truy cập."
    → Tự động restore từ backup

if manifest.json missing:
    "⚠️ Repo không hợp lệ. Liên hệ tác giả."
```

## Dọn dẹp

```
# Xóa thư mục tạm sau khi cập nhật xong
Remove-Item $temp -Recurse -Force

# Xóa backup cũ hơn 7 ngày
Get-ChildItem "$dst\.hkc-backup-*" | 
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-7) } |
    Remove-Item -Recurse -Force
```
