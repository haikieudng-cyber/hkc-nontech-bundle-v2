$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$skillsDir = Join-Path $root "skills"
$requiredSkills = @(
  "product-planner",
  "feature-implementer",
  "bug-fixer",
  "progress-recap",
  "next-step-advisor",
  "release-reviewer"
)

$errors = @()

if (-not (Test-Path (Join-Path $root "AGENTS.md"))) {
  $errors += "Missing AGENTS.md at repository root."
}

foreach ($skill in $requiredSkills) {
  $skillPath = Join-Path $skillsDir $skill
  $skillFile = Join-Path $skillPath "SKILL.md"
  $agentYaml = Join-Path $skillPath "agents/openai.yaml"

  if (-not (Test-Path $skillPath)) {
    $errors += "Missing skill directory: $skill"
    continue
  }

  if (-not (Test-Path $skillFile)) {
    $errors += "Missing SKILL.md for skill: $skill"
  }

  if (-not (Test-Path $agentYaml)) {
    $errors += "Missing agents/openai.yaml for skill: $skill"
  }
}

$requiredRefs = @(
  "references/vietnamese-output-policy.md",
  "references/nontech-phrases.md",
  "references/handoff-examples.md"
)

foreach ($ref in $requiredRefs) {
  if (-not (Test-Path (Join-Path $root $ref))) {
    $errors += "Missing reference file: $ref"
  }
}

if ($errors.Count -gt 0) {
  Write-Host "Bundle validation failed:" -ForegroundColor Red
  $errors | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }
  exit 1
}

Write-Host "Bundle validation passed." -ForegroundColor Green
Write-Host "Skills detected: $($requiredSkills.Count)"
