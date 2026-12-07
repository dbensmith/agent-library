#!/usr/bin/env bash
set -euo pipefail

repo_root="${PASEO_WORKTREE_PATH:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
cd "$repo_root"

if command -v mise >/dev/null 2>&1; then
  mise run teardown
fi

bash scripts/prune-branches.sh || true
