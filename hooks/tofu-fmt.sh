#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -e
set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v tofu &>/dev/null; then
  >&2 echo "tofu not installed."
  exit 1
fi

original_path="$PATH"

ERROR=0

echo "==> Running 'tofu fmt'..."
for file in "$@"; do
  tofu fmt -diff -check "$file" || ERROR=$?
done

export PATH="$original_path"

exit "$ERROR"
