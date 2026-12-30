#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${HOME}/.gemini/config/plugins/pstack-agy"

if [ -d "${TARGET_DIR}" ]; then
  rm -rf "${TARGET_DIR}"
  echo "Removed ${TARGET_DIR} cleanly."
else
  echo "${TARGET_DIR} is not installed (nothing to remove)."
fi
