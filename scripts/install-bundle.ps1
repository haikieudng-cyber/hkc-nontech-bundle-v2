$ErrorActionPreference = "Stop"

param(
  [Parameter(Mandatory = $true)]
  [string]$TargetRepo,

  [ValidateSet("safe", "overwrite")]
  [string]$Mode = "safe"
)

$bundleRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$targetPath = Resolve-Path $TargetRepo -ErrorAction Stop

$itemsToCopy = @(
  "AGENTS.md",
  "skills",
  "references",
  "templates"
)

function Copy-DirectorySafe {
  param(
    [string]$SourceDir,
    [string]$DestinationDir,
    [bool]$Overwrite
  )

  Get-ChildItem -Path $SourceDir -Recurse -File | ForEach-Object {
    $relativePath = $_.FullName.Substring($SourceDir.Length).TrimStart('\')
    $destFile = Join-Path $DestinationDir $relativePath
    $destDir = Split-Path $destFile -Parent

    if (-not (Test-Path $destDir)) {
      New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    }

    if ((Test-Path $destFile) -and (-not $Overwrite)) {
      Write-Host "SKIP (đã tồn tại): $destFile" -ForegroundColor Yellow
      return
    }

    Copy-Item -Path $_.FullName -Destination $destFile -Force
    Write-Host "COPIED: $destFile" -ForegroundColor Green
  }
}

$overwriteEnabled = $Mode -eq "overwrite"

foreach ($item in $itemsToCopy) {
  $sourcePath = Join-Path $bundleRoot $item
  $destPath = Join-Path $targetPath $item

  if (-not (Test-Path $sourcePath)) {
    Write-Host "WARN: Không tìm thấy nguồn $sourcePath" -ForegroundColor Yellow
    continue
  }

  if ((Get-Item $sourcePath).PSIsContainer) {
    if (-not (Test-Path $destPath)) {
      New-Item -ItemType Directory -Path $destPath -Force | Out-Null
    }

    Copy-DirectorySafe -SourceDir $sourcePath -DestinationDir $destPath -Overwrite $overwriteEnabled
  }
  else {
    if ((Test-Path $destPath) -and (-not $overwriteEnabled)) {
      Write-Host "SKIP (đã tồn tại): $destPath" -ForegroundColor Yellow
      continue
    }

    Copy-Item -Path $sourcePath -Destination $destPath -Force
    Write-Host "COPIED: $destPath" -ForegroundColor Green
  }
}

Write-Host ""
Write-Host "Cài đặt bundle hoàn tất." -ForegroundColor Cyan
Write-Host "Repo đích: $targetPath"
Write-Host "Chế độ: $Mode"
