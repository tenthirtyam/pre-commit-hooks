#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v ansible-lint &>/dev/null; then
  >&2 echo "ansible-lint not installed."
  exit 1
fi

if [[ $# -eq 0 ]]; then
  exit 0
fi

echo "==> Running 'ansible-lint'..."
ansible-lint "$@"
