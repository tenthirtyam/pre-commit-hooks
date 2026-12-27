#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v mypy &>/dev/null; then
  >&2 echo "mypy not installed."
  exit 1
fi

echo "==> Running 'mypy'..."
mypy "$@"
