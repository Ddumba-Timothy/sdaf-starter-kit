#!/usr/bin/env bash
set -euo pipefail

BASE_URL="https://raw.githubusercontent.com/Ddumba-Timothy/sdaf-starter-kit/main"

FILES=(
  "AGENTS.md"
  ".agents/SKILL.md"
  ".agents/memory.md"
  ".agents/agents/hostile-reviewer.md"
  ".agents/prompts/bootstrap.md"
  "docs/specs/SPEC_TEMPLATE.md"
  ".github/pull_request_template.md"
  ".github/workflows/sdaf-ci.yml"
  ".pre-commit-config.yaml"
)

echo "Installing E&M Hub SDAF v1.1 harness..."
for file in "${FILES[@]}"; do
  if [ -f "$file" ]; then
    echo "  [SKIP] $file (already exists)"
  else
    mkdir -p "$(dirname "$file")"
    curl -fsSL "$BASE_URL/$file" -o "$file"
    echo "  [OK]   $file"
  fi
done

echo "SDAF v1.1 harness installation complete. Next: run .agents/prompts/bootstrap.md in your coding agent."
