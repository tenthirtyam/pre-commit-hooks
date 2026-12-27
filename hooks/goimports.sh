#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v goimports &>/dev/null; then
  >&2 echo "goimports not installed."
  exit 1
fi

echo "==> Running 'goimports'..."
for file in "$@"; do
  goimports -l -w "$(dirname "$file")"
done
