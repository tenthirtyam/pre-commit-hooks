#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v terragrunt &>/dev/null; then
  >&2 echo "terragrunt not installed."
  exit 1
fi

echo "==> Running 'terragrunt hclfmt'..."
for file in "$@"; do
  pushd "$(dirname "$file")" >/dev/null
  terragrunt hclfmt --file "$(basename "$file")"
  popd >/dev/null
done
