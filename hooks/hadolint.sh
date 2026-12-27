#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v hadolint &>/dev/null; then
  >&2 echo "hadolint not installed."
  exit 1
fi

ERROR=0

echo "==> Running 'hadolint'..."
for file in "$@"; do
  hadolint "$file" || ERROR=$?
done

exit "$ERROR"
