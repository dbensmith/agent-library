#!/usr/bin/env bash
set -euo pipefail

repo_root="${PASEO_WORKTREE_PATH:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
cd "$repo_root"

bash scripts/prune-branches.sh || true

if ! command -v mise >/dev/null 2>&1; then
  echo "mise is required to set up this worktree. Install it from https://mise.jdx.dev/getting-started.html." >&2
  exit 1
fi

mise run setup
