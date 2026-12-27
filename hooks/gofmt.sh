#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson


set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v go &>/dev/null; then
  >&2 echo "go not installed."
  exit 1
fi

echo "==> Running 'go fmt'..."
for file in "$@"; do
  go fmt "./$(dirname "$file")"
done
