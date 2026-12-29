#!/usr/bin/env bash
# Merge a card's branch into the app's main branch from a throwaway worktree of its own.
# Usage: merge-card.sh <card-id> [--suite '<command>']
#
# Why: two closers merging in the one shared app checkout publish each other's merge and
# test a tree they did not make. This script never touches that checkout, its index, its
# branch or any other directory of the caller.
#
# What it does
#   1. fetches origin, then makes a detached worktree of origin's main at
#      $WT_ROOT/merge/<card-id>. cleanup.sh lists it under that name.
#   2. exits 0 at once, "already merged", if card/<id> is in main.
#   3. merges card/<id> with --no-ff, runs the install, then the suite, in the worktree.
#   4. pushes the exact commit the suite passed on, never anything else. Each suite run starts
#      from a clean checkout of the merge commit (reset --hard, clean -fdx, node_modules kept),
#      and afterwards the tree must be clean and HEAD unmoved, or it exits 5: a suite that
#      rewrites files (lint --fix, prettier --write, jest -u) or commits is not what is pushed.
#      A refused push is followed, if origin moved, by fetch, reset, re-merge and a new suite run: a push
#      follows a suite that passed on the commit pushed. At most 3 pushes are tried.
#   5. removes the worktree on success. On any failure after step 1 it is kept, and its path
#      printed. To resume: fix card/<id>, remove the kept worktree
#      (git -C <app> worktree remove --force <path>) and run the script again. The script
#      never reuses a worktree directory it did not just make.
#
# The suite is the app's own: `npm test` unless --suite names another command. It runs in
# the worktree after the install, FACTORY_MERGE_INSTALL (default `npm ci`; a fresh worktree
# has no node_modules). Main is FACTORY_APP_MAIN, else origin's HEAD, else main, else master.
#
# Exit codes
#   0  merged and pushed, or already merged
#   1  nothing done: bad usage, no such card branch, fetch failed, or a worktree directory
#      is in the way (refused; it is left alone)
#   4  merge conflict (first merge or re-merge); nothing pushed; worktree kept
#   5  install or suite failed; nothing pushed; worktree kept
#   6  push refused 3 times (a hook, or protection on main); worktree kept
# Every git command that changes anything runs as `git -C "$M"` in that worktree. Only
# fetch, worktree add and worktree prune run against the app repo, whose working tree,
# index and checked-out branch they leave alone.

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

ID=""; SUITE="npm test"; TRIES=3
while [ $# -gt 0 ]; do
  case "$1" in
    --suite) [ $# -ge 2 ] && [ -n "$2" ] || die "--suite needs a command"; SUITE="$2"; shift 2 ;;
    -*) die "unknown option '$1'. usage: merge-card.sh <card-id> [--suite '<command>']" ;;
    *) [ -z "$ID" ] || die "one card id only. usage: merge-card.sh <card-id> [--suite '<command>']"; ID="$1"; shift ;;
  esac
done
[ -n "$ID" ] || die "usage: merge-card.sh <card-id> [--suite '<command>']"
INSTALL="${FACTORY_MERGE_INSTALL-npm ci}"; [ -n "$INSTALL" ] || INSTALL="npm ci"
BRANCH="card/$ID"
M="$WT_ROOT/merge/$ID"

[ -d "$APP_ROOT/.git" ] || die "app repo not found at $APP_ROOT"
app_git show-ref --verify --quiet "refs/heads/$BRANCH" || die "no branch $BRANCH in $APP_ROOT; nothing to merge"
app_git remote get-url origin >/dev/null 2>&1 || die "$APP_ROOT has no origin; nothing to push to"
app_git fetch -q origin || die "cannot fetch origin in $APP_ROOT"

if [ -n "${FACTORY_APP_MAIN:-}" ]; then MAIN="$FACTORY_APP_MAIN"
else
  MAIN="$(app_git symbolic-ref -q refs/remotes/origin/HEAD 2>/dev/null || true)"; MAIN="${MAIN#refs/remotes/origin/}"
  if [ -z "$MAIN" ]; then
    for n in main master; do
      if app_git rev-parse -q --verify "refs/remotes/origin/$n^{commit}" >/dev/null; then MAIN="$n"; break; fi
    done
  fi
fi
[ -n "$MAIN" ] || die "cannot tell which branch of $APP_ROOT is main. Set FACTORY_APP_MAIN to its name."

# A registered worktree whose directory is gone is forgotten. A directory that is there is
# never reused: it may hold an old merge or edits that the suite would then test unseen.
app_git worktree prune
if [ -e "$M" ]; then
  die "$M already exists, so it is not reused. Look at it, then remove it:
  git -C $(shquote "$APP_ROOT") worktree remove --force $(shquote "$M")
  and run this again."
fi
mkdir -p "$(dirname "$M")"
app_git worktree add -q --detach "$M" "origin/$MAIN" || die "cannot make the merge worktree $M"
wt() { git -C "$M" "$@"; }

keep() { # keep <exit code> <what happened>
  local code="$1"; shift
  warn "$*"
  warn "the merge worktree is kept at $M"
  warn "to resume: fix $BRANCH, then: git -C $(shquote "$APP_ROOT") worktree remove --force $(shquote "$M") and run this again"
  exit "$code"
}
# merge: the worktree is on origin's main as of the last fetch. Merge the card into it.
merge() {
  if wt merge-base --is-ancestor "$BRANCH" HEAD; then return 3; fi
  wt merge --no-ff -q "$BRANCH" -m "$ID: merge" >/dev/null 2>&1 || return 4
}
# test_head <merge commit>: from a clean checkout of that commit, install, then the suite, in the
# worktree. The suite must leave the tree as it found it: nothing changed, nothing added, HEAD
# where it was. Otherwise what passed is not what would be pushed. Ignored files go too, except
# node_modules, which the install keeps.
test_head() {
  wt reset -q --hard "$1" && wt clean -q -fdx -e node_modules || return 5
  ( cd "$M" && bash -c "$INSTALL" ) || return 5
  ( cd "$M" && bash -c "$SUITE" ) || return 5
  if [ "$(wt rev-parse HEAD)" != "$1" ]; then
    warn "the install or suite moved HEAD ($1 -> $(wt rev-parse HEAD)); only the merge commit may be pushed"
    return 5
  fi
  if [ -n "$(wt status --porcelain)" ]; then
    warn "the install or suite changed the tree it tested; what passed is not what would be pushed:"
    wt status --porcelain >&2
    return 5
  fi
}
done_merged() {
  app_git worktree remove --force "$M" || warn "could not remove $M"
  rmdir "$(dirname "$M")" 2>/dev/null || true
  ok "$1"
  exit 0
}

rc=0; merge || rc=$?
[ "$rc" -ne 3 ] || done_merged "$BRANCH is already merged into $MAIN; nothing to push"
[ "$rc" -eq 0 ] || keep 4 "merge conflict merging $BRANCH into origin/$MAIN; nothing pushed"

n=0
while :; do
  mc="$(wt rev-parse HEAD)"                           # the merge commit, tested then pushed
  rc=0; test_head "$mc" || rc=$?
  [ "$rc" -eq 0 ] || keep 5 "install or suite failed on the merge of $BRANCH; nothing pushed"
  n=$((n+1))
  if wt push -q origin "$mc:refs/heads/$MAIN" 2>/dev/null; then
    done_merged "merged $BRANCH into $MAIN ($mc) and pushed"
  fi
  [ "$n" -lt "$TRIES" ] || keep 6 "push refused $TRIES times; nothing pushed"
  warn "push refused (try $n of $TRIES)"
  app_git fetch -q origin || keep 1 "cannot fetch origin"
  if [ "$(app_git rev-parse "origin/$MAIN")" != "$(wt rev-parse HEAD^1)" ]; then   # origin moved
    wt reset -q --hard "origin/$MAIN"
    rc=0; merge || rc=$?
    [ "$rc" -ne 3 ] || done_merged "$BRANCH is already merged into $MAIN; nothing to push"
    [ "$rc" -eq 0 ] || keep 4 "merge conflict re-merging $BRANCH after origin moved; nothing pushed"
  fi
done
