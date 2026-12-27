#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

set -u -o pipefail

export PATH="$PATH:/usr/local/bin"

if ! command -v govulncheck &>/dev/null; then
  >&2 echo "govulncheck not installed (try: go install golang.org/x/vuln/cmd/govulncheck@latest)"
  exit 1
fi

find_go_mod_root() {
  local start="$1"
  local d
  d=$(cd "$start" && pwd) || return 1
  while [[ "$d" != "/" ]]; do
    if [[ -f "$d/go.mod" ]]; then
      echo "$d"
      return 0
    fi
    d=$(dirname "$d")
  done
  return 1
}

ERROR=0
roots=""
for file in "$@"; do
  dir=$(dirname "$file")
  if r=$(find_go_mod_root "$dir"); then
    roots="${roots}${r}"$'\n'
  fi
done

echo "==> Running 'govulncheck'..."
while IFS= read -r modroot; do
  [[ -z "$modroot" ]] && continue
  echo "==> Running 'govulncheck' in '${modroot}'..."
  (cd "$modroot" && govulncheck ./...) || ERROR=$?
done < <(printf '%s' "$roots" | grep -v '^$' | sort -u)

exit "$ERROR"
