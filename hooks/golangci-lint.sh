#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v golangci-lint &>/dev/null; then
  >&2 echo "golangci-lint not installed."
  exit 1
fi

original_path="$PATH"

ERROR=0

echo "==> Running 'golangci-lint'..."
for file in "$@"; do
  golangci-lint run --new-from-rev HEAD "$file" || ERROR=$?
done

export PATH="$original_path"

exit "$ERROR"
