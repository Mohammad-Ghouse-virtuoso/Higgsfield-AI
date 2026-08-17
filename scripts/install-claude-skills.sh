#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_DIR="${HOME}/.claude/skills"

mkdir -p "${TARGET_DIR}"

link_skill() {
  local source_path="$1"
  local link_name="$2"
  ln -sfn "${source_path}" "${TARGET_DIR}/${link_name}"
  echo "linked: ${TARGET_DIR}/${link_name} -> ${source_path}"
}

link_skill "${REPO_ROOT}/skills/vendor/beshuaxian/skills" "higgsfield-seedance2-jineng"
link_skill "${REPO_ROOT}/skills/vendor/higgsfield-ai/higgsfield-generate" "higgsfield-generate"
link_skill "${REPO_ROOT}/skills/vendor/higgsfield-ai/higgsfield-product-photoshoot" "higgsfield-product-photoshoot"
link_skill "${REPO_ROOT}/skills/vendor/higgsfield-ai/higgsfield-marketplace-cards" "higgsfield-marketplace-cards"
link_skill "${REPO_ROOT}/skills/vendor/higgsfield-ai/higgsfield-soul-id" "higgsfield-soul-id"
link_skill "${REPO_ROOT}/skills/vendor/osidemedia" "higgsfield-ai-prompt-skill"

echo "done: Claude skill symlinks are ready."
