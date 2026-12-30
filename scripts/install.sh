#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TARGET_DIR="${HOME}/.gemini/config/plugins/pstack-agy"

echo "Installing pstack-agy into ${TARGET_DIR} ..."
rm -rf "${TARGET_DIR}"
mkdir -p "${TARGET_DIR}"

cp "${REPO_ROOT}/plugin.json" "${TARGET_DIR}/"
cp "${REPO_ROOT}/LICENSE" "${TARGET_DIR}/"
cp "${REPO_ROOT}/NOTICE.md" "${TARGET_DIR}/"
cp "${REPO_ROOT}/README.md" "${TARGET_DIR}/"
cp "${REPO_ROOT}/README.zh-CN.md" "${TARGET_DIR}/"
cp -R "${REPO_ROOT}/assets" "${TARGET_DIR}/"
cp -R "${REPO_ROOT}/rules" "${TARGET_DIR}/"
cp -R "${REPO_ROOT}/skills" "${TARGET_DIR}/"

echo "Done! pstack-agy is installed at ${TARGET_DIR}."
echo "Antigravity discovers it automatically on the next turn."
echo "To disable or uninstall cleanly, open Plugins / Customizations in Antigravity or run scripts/uninstall.sh."
