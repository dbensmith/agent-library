#!/usr/bin/env bash
# scripts/prune-branches.sh
#
# Safely prune local branches that are already merged into the default branch,
# or whose GitHub pull request is confirmed merged (squash/rebase case), and
# that are not checked out by any active git worktree.
#
# Safe by construction:
# 1. Never deletes the default branch (or main/master).
# 2. Never deletes a branch checked out in ANY active worktree (Paseo worktree
#    or the source checkout).
# 3. Only deletes branches whose commits are reachable from the default branch,
#    or whose GitHub PR is MERGED, whose tip still matches the merged PR head,
#    and whose remote branch has already been deleted.
# 4. Uses safe delete (`git branch -d`) for merged branches; `-D` is reserved
#    for the narrow, verified squash-merge case above.
# 5. Keeps recent never-pushed branches as-is, so a branch created minutes ago
#    is not pruned just because it still points at the default branch.
#
# Runs standalone, as `paseo script prune-branches`, or automatically from the
# worktree setup/teardown hooks in paseo.json.
#
# Usage:
#   scripts/prune-branches.sh [--dry-run] [repo-path]

set -euo pipefail

export GIT_TERMINAL_PROMPT=0

DRY_RUN=false
TARGET_DIR=""

usage() {
  cat <<'EOF'
Usage: scripts/prune-branches.sh [--dry-run] [repo-path]

  --dry-run, -n  Show what would be pruned without changing anything.
  repo-path      Repository to clean (default: $PASEO_SOURCE_CHECKOUT_PATH,
                 then the current git work tree).
EOF
}

for arg in "$@"; do
  case "$arg" in
    --dry-run | -n) DRY_RUN=true ;;
    -h | --help)
      usage
      exit 0
      ;;
    -*)
      echo "prune-branches: unknown option: $arg" >&2
      usage >&2
      exit 2
      ;;
    *)
      if [[ -n "$TARGET_DIR" ]]; then
        echo "prune-branches: expected at most one repo path" >&2
        exit 2
      fi
      TARGET_DIR="$arg"
      ;;
  esac
done

if [[ -z "$TARGET_DIR" ]]; then
  if [[ -n "${PASEO_SOURCE_CHECKOUT_PATH:-}" && -d "${PASEO_SOURCE_CHECKOUT_PATH}/.git" ]]; then
    TARGET_DIR="$PASEO_SOURCE_CHECKOUT_PATH"
  else
    # Prefer the main checkout over a linked worktree: branch deletion is
    # repo-wide, and `git branch -d` is evaluated against the target's HEAD.
    TOPLEVEL="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
    MAIN_WORKTREE="$(git -C "$TOPLEVEL" worktree list --porcelain 2>/dev/null |
      sed -n 's/^worktree //p' | head -n 1)"
    TARGET_DIR="${MAIN_WORKTREE:-$TOPLEVEL}"
  fi
fi

if ! git -C "$TARGET_DIR" rev-parse --git-dir >/dev/null 2>&1; then
  echo "prune-branches: not a git repository: $TARGET_DIR" >&2
  exit 1
fi

GRACE_SECONDS="${PRUNE_BRANCH_GRACE_SECONDS:-86400}"

git_in_target() {
  git -C "$TARGET_DIR" "$@"
}

fetch_origin() {
  if command -v timeout >/dev/null 2>&1; then
    timeout 20 git -C "$TARGET_DIR" fetch "$@"
  else
    git -C "$TARGET_DIR" fetch "$@"
  fi
}

branch_touched_at() {
  local branch=$1 when
  when="$(git_in_target reflog show --format=%ct -1 "refs/heads/$branch" 2>/dev/null || true)"
  [[ "$when" =~ ^[0-9]+$ ]] || when="$(git_in_target log -1 --format=%ct "refs/heads/$branch" 2>/dev/null || true)"
  [[ "$when" =~ ^[0-9]+$ ]] || when="$(date +%s)"
  printf '%s' "$when"
}

branch_has_upstream() {
  local upstream
  upstream="$(git_in_target for-each-ref --format='%(upstream)' "refs/heads/$1")"
  [[ -n "$upstream" ]]
}

# True when no configured remote still has a branch with this name.
remote_branch_is_gone() {
  local branch=$1
  ! git_in_target for-each-ref --format='%(refname)' refs/remotes |
    sed 's|^refs/remotes/[^/]*/||' |
    grep -Fxq -- "$branch"
}

# True when the newest merged PR for this branch still points at the branch tip.
pr_is_merged_at_tip() {
  local branch=$1 tip info state oid
  command -v gh >/dev/null 2>&1 || return 1

  tip="$(git_in_target rev-parse "refs/heads/$branch" 2>/dev/null)" || return 1
  info="$(cd "$TARGET_DIR" && gh pr list --head "$branch" --state merged --limit 1 \
    --json state,headRefOid --jq '.[0] // empty | "\(.state) \(.headRefOid)"' 2>/dev/null)" || return 1
  [[ -n "$info" ]] || return 1

  read -r state oid <<<"$info"
  [[ "$state" == "MERGED" && "$oid" == "$tip" ]]
}

fast_forward_default_branch() {
  local worktree
  worktree="$(git_in_target worktree list --porcelain |
    awk -v ref="refs/heads/$DEFAULT_BRANCH" '
      $1 == "worktree" { path = substr($0, 10) }
      $1 == "branch" && $2 == ref { print path; exit }
    ')"
  if [[ -n "$worktree" ]]; then
    if [[ -z "$(git -C "$worktree" status --porcelain 2>/dev/null)" ]]; then
      git -C "$worktree" merge --ff-only --quiet "origin/$DEFAULT_BRANCH" >/dev/null 2>&1 || true
    fi
  else
    git_in_target fetch --quiet origin "$DEFAULT_BRANCH:$DEFAULT_BRANCH" >/dev/null 2>&1 || true
  fi
}

if ! $DRY_RUN; then
  git_in_target worktree prune >/dev/null 2>&1 || true
  if ! fetch_origin --prune --quiet origin >/dev/null 2>&1; then
    echo "prune-branches: fetch failed; using existing refs" >&2
  fi
fi

DEFAULT_BRANCH="main"
if remote_head="$(git_in_target symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null)"; then
  DEFAULT_BRANCH="${remote_head#origin/}"
fi

DEFAULT_REF="refs/remotes/origin/$DEFAULT_BRANCH"
if ! git_in_target show-ref --verify --quiet "$DEFAULT_REF"; then
  DEFAULT_REF="refs/heads/$DEFAULT_BRANCH"
fi

if ! $DRY_RUN; then
  fast_forward_default_branch
fi

ACTIVE_BRANCHES="$(git_in_target worktree list --porcelain | sed -n 's/^branch refs\/heads\///p')"

is_active_branch() {
  grep -Fxq -- "$1" <<<"$ACTIVE_BRANCHES"
}

is_merged_into_default() {
  git_in_target merge-base --is-ancestor "refs/heads/$1" "$DEFAULT_REF" 2>/dev/null
}

if ! git_in_target show-ref --verify --quiet "$DEFAULT_REF"; then
  echo "prune-branches: cannot find default branch ref; skipping" >&2
  exit 0
fi

PRUNED_COUNT=0

while IFS= read -r branch; do
  [[ -n "$branch" ]] || continue

  case "$branch" in
    "$DEFAULT_BRANCH" | main | master) continue ;;
  esac

  is_active_branch "$branch" && continue

  DELETE_MODE=""

  if is_merged_into_default "$branch"; then
    if ! branch_has_upstream "$branch"; then
      touched="$(branch_touched_at "$branch")"
      if (( $(date +%s) - touched < GRACE_SECONDS )); then
        continue
      fi
    fi
    DELETE_MODE="merged"
  elif remote_branch_is_gone "$branch" && pr_is_merged_at_tip "$branch"; then
    DELETE_MODE="squash-merged"
  else
    continue
  fi

  sha="$(git_in_target rev-parse --short "refs/heads/$branch" 2>/dev/null || true)"
  label="${sha:+ ($sha)}"

  if $DRY_RUN; then
    echo "[dry-run] Would prune $DELETE_MODE branch: $branch$label"
    continue
  fi

  if [[ "$DELETE_MODE" == "merged" ]]; then
    if git_in_target branch -d -- "$branch" >/dev/null 2>&1; then
      echo "Pruned merged branch: $branch$label"
      PRUNED_COUNT=$((PRUNED_COUNT + 1))
    fi
  else
    if git_in_target branch -D -- "$branch" >/dev/null 2>&1; then
      echo "Pruned squash-merged branch: $branch$label"
      PRUNED_COUNT=$((PRUNED_COUNT + 1))
    fi
  fi
done < <(git_in_target for-each-ref --format='%(refname:short)' refs/heads)

if ! $DRY_RUN; then
  # Drop refs/remotes/<remote>/... for remotes that no longer exist locally.
  while IFS= read -r ref; do
    remote="${ref#refs/remotes/}"
    remote="${remote%%/*}"
    [[ "$remote" == "HEAD" ]] && continue
    git_in_target remote get-url "$remote" >/dev/null 2>&1 && continue
    if git_in_target update-ref -d "$ref" >/dev/null 2>&1; then
      echo "Pruned stale remote-tracking ref: $ref"
    fi
  done < <(git_in_target for-each-ref --format='%(refname)' refs/remotes)
fi

if $DRY_RUN; then
  echo "Dry run complete; no branches were changed."
elif (( PRUNED_COUNT > 0 )); then
  echo "Cleaned up $PRUNED_COUNT merged branch(es) in $TARGET_DIR."
fi
