#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v terrafmt &>/dev/null; then
  >&2 echo "terrafmt not installed (try: go install github.com/katbyte/terrafmt@latest)"
  exit 1
fi

if [[ $# -eq 0 ]]; then
  exit 0
fi

ERROR=0

echo "==> Running 'terrafmt diff --check'..."
for file in "$@"; do
  if [[ "$file" == *.go ]]; then
    terrafmt diff "$file" --fmtcompat --check --quiet || ERROR=$?
  else
    terrafmt diff "$file" --check --quiet || ERROR=$?
  fi
done

exit "$ERROR"
