#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v npx &>/dev/null; then
  >&2 echo "npx (Node.js) not installed."
  exit 1
fi

if [[ $# -eq 0 ]]; then
  exit 0
fi

echo "==> Running 'markdownlint-cli2'..."
npx markdownlint-cli2 --fix "$@"
