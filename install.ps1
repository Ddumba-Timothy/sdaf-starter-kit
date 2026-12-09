$ErrorActionPreference = "Stop"

$BaseUrl = "https://raw.githubusercontent.com/Ddumba-Timothy/sdaf-starter-kit/main"

$Files = @(
    "AGENTS.md",
    ".agents/SKILL.md",
    ".agents/memory.md",
    ".agents/agents/hostile-reviewer.md",
    ".agents/prompts/bootstrap.md",
    "docs/specs/SPEC_TEMPLATE.md",
    ".github/pull_request_template.md",
    ".github/workflows/sdaf-ci.yml",
    ".pre-commit-config.yaml"
)

Write-Host "Installing E&M Hub SDAF v1.1 harness..."
foreach ($File in $Files) {
    if (Test-Path $File) {
        Write-Host "  [SKIP] $File (already exists)"
    } else {
        $Dir = Split-Path -Parent $File
        if ($Dir -and -not (Test-Path $Dir)) {
            New-Item -ItemType Directory -Path $Dir -Force | Out-Null
        }
        Invoke-WebRequest -Uri "$BaseUrl/$File" -OutFile $File -UseBasicParsing
        Write-Host "  [OK]   $File"
    }
}

Write-Host "SDAF v1.1 harness installation complete. Next: run .agents/prompts/bootstrap.md in your coding agent."
