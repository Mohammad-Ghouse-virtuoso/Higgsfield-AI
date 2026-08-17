#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "${TMP_DIR}"' EXIT

echo "syncing skill vendors into ${REPO_ROOT}/skills/vendor ..."

git clone --depth 1 https://github.com/beshuaxian/higgsfield-seedance2-jineng.git "${TMP_DIR}/beshuaxian"
git clone --depth 1 https://github.com/higgsfield-ai/skills.git "${TMP_DIR}/higgsfield-ai"
git clone --depth 1 https://github.com/OSideMedia/higgsfield-ai-prompt-skill.git "${TMP_DIR}/osidemedia"

mkdir -p "${REPO_ROOT}/skills/vendor/beshuaxian" \
  "${REPO_ROOT}/skills/vendor/higgsfield-ai" \
  "${REPO_ROOT}/skills/vendor/osidemedia"

rsync -a --delete --exclude '.git' "${TMP_DIR}/beshuaxian/" "${REPO_ROOT}/skills/vendor/beshuaxian/"
rsync -a --delete --exclude '.git' "${TMP_DIR}/higgsfield-ai/" "${REPO_ROOT}/skills/vendor/higgsfield-ai/"
rsync -a --delete --exclude '.git' "${TMP_DIR}/osidemedia/" "${REPO_ROOT}/skills/vendor/osidemedia/"

echo "done: vendor skills updated."
