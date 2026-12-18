#!/usr/bin/env bash
# Report, then optionally remove, the residue a finished card leaves behind.
# Reports by default. Changes nothing without --apply.
# Usage: cleanup.sh [--card <id>] [--apply]

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

APPLY=0; ONLY_CARD=""
while [ $# -gt 0 ]; do
  case "$1" in
    --apply) APPLY=1; shift ;;
    --card) ONLY_CARD="${2:-}"; shift 2 ;;
    *) die "unknown argument: $1" ;;
  esac
done
MODE="report"; [ "$APPLY" -eq 1 ] && MODE="apply"
STALE_HOURS="${FACTORY_STALE_HOURS:-24}"
findings=0; n=0

# Report on the real board, not a stale local copy. This is read-only and never
# rebases: cleanup.sh is exactly what you run when the tree is messy, so it must
# not refuse to run on a dirty working tree.
kr_sync_report

say "cleanup ($MODE) — project: $PROJECT"
say "  knowledge-repo: $KR_ROOT"
say "  app repo:       $APP_ROOT"
say ""

# 1. stale claims ------------------------------------------------------------
say "## stale claims (> ${STALE_HOURS}h in in-progress/)"
n=0
cutoff=$(( $(date +%s) - STALE_HOURS*3600 ))
for f in "$BOARD"/in-progress/*.md; do
  [ -e "$f" ] || continue
  id="$(basename "$f" .md)"
  [ -n "$ONLY_CARD" ] && [ "$id" != "$ONLY_CARD" ] && continue
  at="$(fm_get "$f" claimed_at)"
  claimed_epoch="$(epoch_of "$at" || true)"
  if [ -z "$claimed_epoch" ]; then
    say "  UNDATED $id is in in-progress/ with no parseable claimed_at ('$at')"
    say "        -> it was hand-moved; always use claim.sh"
    n=$((n+1)); findings=$((findings+1)); continue
  fi
  if [ "$claimed_epoch" -lt "$cutoff" ]; then
    say "  STALE $id (claimed_by $(fm_get "$f" claimed_by), at $at)"
    say "        -> release.sh $id todo --force-stale -m 'reason'   (never automatic)"
    n=$((n+1)); findings=$((findings+1))
  fi
done
[ "$n" -eq 0 ] && say "  none"

# 2. orphaned worktrees (first: a merged branch cannot be deleted while checked out) ------------------------------------------------------
say ""
say "## worktrees"
n=0
if [ -d "$WT_ROOT" ]; then
  for d in "$WT_ROOT"/*; do
    [ -d "$d" ] || continue
    id="$(basename "$d")"
    [ -n "$ONLY_CARD" ] && [ "$id" != "$ONLY_CARD" ] && continue
    col="$(card_column "$id" || echo none)"
    dirty=""; [ -n "$(git -C "$d" status --porcelain 2>/dev/null)" ] && dirty=" (DIRTY)"
    case "$col" in
      done|none)
        say "  orphan: $d — card is in ${col}/${dirty}"
        if [ "$APPLY" -eq 1 ] && [ -z "$dirty" ]; then
          "$LIB_DIR/worktree.sh" remove "$id" || warn "  could not remove $d"
        elif [ -n "$dirty" ]; then
          warn "  refusing to remove a dirty worktree: $d"
        else
          say "        -> worktree.sh remove $id"
        fi
        n=$((n+1)); findings=$((findings+1)) ;;
      *) say "  live: $d (card in $col/)"; n=$((n+1)) ;;
    esac
  done
  [ "$n" -eq 0 ] && say "  none"
else
  say "  none"
fi
app_git worktree prune 2>/dev/null || true

# 3. merged branches ---------------------------------------------------------
say ""
say "## merged card branches in the app repo"
n=0
if [ -d "$APP_ROOT/.git" ] && app_git rev-parse --verify --quiet HEAD >/dev/null; then
  base="$(app_git symbolic-ref --quiet --short HEAD || echo master)"
  for b in $(app_git branch --merged "$base" --format='%(refname:short)' | grep '^card/' || true); do
    id="${b#card/}"
    [ -n "$ONLY_CARD" ] && [ "$id" != "$ONLY_CARD" ] && continue
    if app_git worktree list --porcelain | grep -q "branch refs/heads/$b"; then
      say "  $b is merged but still checked out in a worktree -> remove the worktree first"
      n=$((n+1)); findings=$((findings+1)); continue
    fi
    if [ "$APPLY" -eq 1 ]; then
      app_git branch -d "$b" >/dev/null && ok "  deleted $b"
    else
      say "  would delete merged branch $b"
    fi
    n=$((n+1)); findings=$((findings+1))
  done
  [ "$n" -eq 0 ] && say "  none"
else
  say "  (app repo has no commits yet)"
fi

# 4. cards pointing at a branch that is gone ---------------------------------
say ""
say "## cards whose branch no longer exists"
n=0
for col in in-progress review; do
  for f in "$BOARD/$col"/*.md; do
    [ -e "$f" ] || continue
    id="$(basename "$f" .md)"; br="$(fm_get "$f" branch)"
    [ -z "$br" ] && continue
    [ -n "$ONLY_CARD" ] && [ "$id" != "$ONLY_CARD" ] && continue
    if ! app_git show-ref --verify --quiet "refs/heads/$br" 2>/dev/null; then
      say "  $id ($col/) points at missing branch '$br'"
      n=$((n+1)); findings=$((findings+1))
    fi
  done
done
[ "$n" -eq 0 ] && say "  none"

# 5. untracked scratch -------------------------------------------------------
say ""
say "## untracked files (review by eye; nothing is auto-deleted)"
kr_git status --porcelain --untracked-files=normal | sed 's/^/  KR  /' || true
[ -d "$APP_ROOT/.git" ] && { app_git status --porcelain --untracked-files=normal | sed 's/^/  APP /' || true; }

# 6. index drift -------------------------------------------------------------
say ""
say "## INDEX.md drift"
drift=0
while IFS= read -r idx; do
  d="$(dirname "$idx")"
  for f in "$d"/*.md; do
    [ -e "$f" ] || continue
    b="$(basename "$f")"
    [ "$b" = "INDEX.md" ] && continue
    grep -q "$b" "$idx" || { say "  $idx does not list $b"; drift=$((drift+1)); }
  done
done < <(find "$KR_ROOT/factory" "$KR_ROOT/projects" -name INDEX.md 2>/dev/null)
[ "$drift" -eq 0 ] && say "  none"
findings=$((findings+drift))

say ""
say "findings: $findings   mode: $MODE"
[ "$APPLY" -eq 0 ] && [ "$findings" -gt 0 ] && say "re-run with --apply to perform the safe removals"
exit 0
