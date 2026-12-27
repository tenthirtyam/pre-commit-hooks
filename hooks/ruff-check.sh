#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v ruff &>/dev/null; then
  >&2 echo "ruff not installed."
  exit 1
fi

echo "==> Running 'ruff check'..."
ruff check --fix "$@"
