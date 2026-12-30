#!/usr/bin/env bash
# Merge a card's branch into the app's main branch from a throwaway worktree of its own.
# Usage: merge-card.sh <card-id> [--suite '<command>'] [--ci <run-url> | --tested <commit>] [--result <file>]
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
#      from a clean checkout of the merge commit (reset --hard, clean -ffdx, node_modules kept),
#      and afterwards the tree must be clean (also of ignored-by-config untracked files and of
#      files hidden with skip-worktree or assume-unchanged) and HEAD unmoved, or it exits 5: a
#      suite that rewrites files (lint --fix, prettier --write, jest -u) or commits is not what
#      is pushed. A refused push is told apart by what origin did:
#        - origin moved: another closer won the race. That is normal. Fetch, reset, re-merge and
#          a new suite run, after a short random wait; up to FACTORY_MERGE_RACES lost races
#          (default 8), then exit 7.
#        - origin did not move: origin declined the push (a hook, branch protection). Its answer
#          is printed. The push is tried 3 times in all, then exit 6.
#      A fetch that fails (concurrent fetches in the shared app repo collide on a ref lock) is
#      tried 5 times, with a short random wait between; FACTORY_MERGE_JITTER (default 3) is the
#      most seconds of random wait added to the 0.1 s base.
#   5. removes the worktree on success. After any failure past the worktree's making it is kept,
#      its path printed, with advice that says whether the card is at fault. The script never
#      reuses a worktree directory it did not just make.
#
# The suite is the app's own: `npm test` unless --suite names another command. It runs in
# the worktree after the install, FACTORY_MERGE_INSTALL (default `npm ci`; a fresh worktree
# has no node_modules). Main is FACTORY_APP_MAIN, else origin's HEAD, else the one of main and
# master that origin has; if it has both and its HEAD does not say, it stops (exit 1).
# The implementer and the reviewer run only the card's own tests (pre-review.sh --tests); the full
# suite runs in CI on the branch head before review, and here again on the merge result, so a test
# the merge breaks is caught before anything is pushed (p0f-67). A narrower --suite stands in for the
# full one only with that CI run: --ci <run-url>, or --tested <commit> from a caller that checked it
# (release.sh --merge --ci). Without either it is refused at once, nothing fetched, merged or pushed;
# only a card that the app's origin/<main> already holds, as last fetched, gets past, to "already
# merged" with nothing run, and if the fetch shows it is not merged after all, it stops before the
# merge. This is the same rule on both ways to merge (definition-of-done.md, Merging in your own worktree).
# --ci <run-url>: the GitHub Actions run of the full suite on card/<id>'s head. After the fetch, and
# before anything is merged, it reads the run's page (curl, no login) and refuses unless it shows
# Success for that exact commit and the head contains origin's main. With --suite, the head is then
# held as --tested holds it. Not with --tested. The check is release.sh's, made here too: release.sh
# and lib.sh were outside the modules of the card that added it, so release.sh keeps its own copy
# until it passes --ci through instead (card p0f-67-faster-card-cycle.m7-one-ci-check).
# --result <file>: on exit 0 the file gets "<merge commit> <main> merged" for the commit pushed, or,
# when the card was already merged and no suite ran, "<commit> <main> already": the oldest merge
# commit on main that has card/<id> in it (its tip, if it came in with no merge commit).
# release.sh --merge reads it.
# --tested <commit>: the commit whose full suite passed in CI (release.sh --merge --ci). Every merge
# made, the first and each one after a lost race, must have exactly that commit's tree, so what is
# pushed is what CI passed; otherwise exit 5 before the suite, nothing pushed. It has that tree
# only when the commit contains origin's main.
#
# Exit codes
#   0  merged and pushed, or already merged
#   1  nothing done and nothing left behind: bad usage, no such card branch, no usable main,
#      a --suite with no CI run, a --ci run that is not a Success of the head or a head without
#      main, the first fetch failed, the worktree could not be made, or a directory is in the way
#      (refused; it is left alone)
#   4  the merge failed, nothing pushed, worktree kept: a conflict, or git could not make the
#      merge commit (signing, a hook); the message says which, with git's own words
#   5  install or suite failed, or left the tree changed, or (--tested, or --ci with --suite) the
#      merge is not the tree CI tested; nothing pushed; worktree kept
#   6  origin declined the push 3 times while it had not moved (a hook, or protection on
#      main); its message is printed; worktree kept
#   7  stopped without pushing for a reason that is not the card's: origin moved on every
#      try, a fetch kept failing, or git failed unexpectedly after the worktree was made;
#      worktree kept; nothing is wrong with the card, run it again
# Every git command that changes anything runs as `git -C "$M"` in that worktree. Only
# fetch, worktree add, worktree prune and worktree remove run against the app repo, whose
# working tree, index and checked-out branch they leave alone.

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

ID=""; SUITE="npm test"; SUITE_SET=0; RESULT=""; TESTED=""; CI=""; DECLINES=3; FETCH_TRIES=5; SETTLED=0
USAGE="merge-card.sh <card-id> [--suite '<command>'] [--ci <run-url> | --tested <commit>] [--result <file>]"
RACES="$(env_int FACTORY_MERGE_RACES 8 1)"; JITTER="$(env_int FACTORY_MERGE_JITTER 3 0)"
while [ $# -gt 0 ]; do
  case "$1" in
    --suite) [ $# -ge 2 ] && [ -n "$2" ] || die "--suite needs a command"; SUITE="$2"; SUITE_SET=1; shift 2 ;;
    --result) [ $# -ge 2 ] && [ -n "$2" ] || die "--result needs a file"; RESULT="$2"; shift 2 ;;
    --tested) [ $# -ge 2 ] && [ -n "$2" ] || die "--tested needs a commit"; TESTED="$2"; shift 2 ;;
    --ci) [ $# -ge 2 ] && [ -n "$2" ] || die "--ci needs the URL of the branch head's CI run"; CI="$2"; shift 2 ;;
    -*) die "unknown option '$1'. usage: $USAGE" ;;
    *) [ -z "$ID" ] || die "one card id only. usage: $USAGE"; ID="$1"; shift ;;
  esac
done
[ -n "$ID" ] || die "usage: $USAGE"
[ -z "$CI" ] || [ -z "$TESTED" ] || die "--ci and --tested exclude each other: --ci is the run to check, --tested a commit a caller checked"
case "$CI" in ""|https://github.com/*/*/actions/runs/[0-9]*) ;;
  *) die "--ci takes a GitHub Actions run URL, https://github.com/<owner>/<repo>/actions/runs/<id>, not '$CI'" ;; esac
# NARROW: a --suite that no CI run backs, allowed only for a card already in main (below).
NARROW=0; [ "$SUITE_SET" -eq 0 ] || [ -n "$CI" ] || [ -n "$TESTED" ] || NARROW=1
INSTALL="${FACTORY_MERGE_INSTALL-npm ci}"; [ -n "$INSTALL" ] || INSTALL="npm ci"
BRANCH="card/$ID"
M="$WT_ROOT/merge/$ID"
if [ -n "$TESTED" ]; then
  TESTED_TREE="$(app_git rev-parse -q --verify "$TESTED^{tree}" 2>/dev/null)" || die "--tested: no commit '$TESTED' in $APP_ROOT"
fi

# jitter_sleep: before a retry, 0.1 s and a random part up to $JITTER s, so that closers that
# collided do not collide again in step.
jitter_sleep() {
  local ms=$(( 100 + RANDOM * JITTER * 1000 / 32768 ))
  sleep "$((ms / 1000)).$(printf '%03d' $((ms % 1000)))"
}
# fetch_origin: closers fetching into the one app repo at once collide on a ref lock; try again.
FETCH_ERR=""
fetch_origin() {
  local i=1
  while :; do
    FETCH_ERR="$(app_git fetch -q origin 2>&1)" && return 0
    [ "$i" -lt "$FETCH_TRIES" ] || return 1
    i=$((i+1)); jitter_sleep
  done
}

[ -d "$APP_ROOT/.git" ] || die "app repo not found at $APP_ROOT"
app_git show-ref --verify --quiet "refs/heads/$BRANCH" || die "no branch $BRANCH in $APP_ROOT; nothing to merge"
app_git remote get-url origin >/dev/null 2>&1 || die "$APP_ROOT has no origin; nothing to push to"
# resolve_main: sets MAIN from origin's refs as last fetched, or returns 1 with MAIN_ERR set.
MAIN=""; MAIN_ERR=""
resolve_main() {
  local have n
  MAIN=""
  if [ -n "${FACTORY_APP_MAIN:-}" ]; then MAIN="$FACTORY_APP_MAIN"
  else
    MAIN="$(app_git symbolic-ref -q refs/remotes/origin/HEAD 2>/dev/null || true)"; MAIN="${MAIN#refs/remotes/origin/}"
    if [ -z "$MAIN" ]; then
      have=""
      for n in main master; do
        if app_git rev-parse -q --verify "refs/remotes/origin/$n^{commit}" >/dev/null; then have="$have $n"; fi
      done
      case "$have" in
        " main"|" master") MAIN="${have# }" ;;
        " main master") MAIN_ERR="origin of $APP_ROOT has both main and master, and its HEAD does not say which is main. Set FACTORY_APP_MAIN to its name."; return 1 ;;
      esac
    fi
  fi
  [ -n "$MAIN" ] || { MAIN_ERR="cannot tell which branch of $APP_ROOT is main. Set FACTORY_APP_MAIN to its name."; return 1; }
}
# A --suite with no CI run behind it narrows nothing that matters only when the card is in main
# already: nothing is merged or run then. Anything else is refused before the fetch.
NARROW_MSG="--suite runs less than the full suite on the merge result, so it needs the branch head's CI run:
  --ci <run-url>, the GitHub Actions run whose full suite passed on $BRANCH's head, or --tested <commit>
  from a caller that checked one (release.sh --merge --ci). Without either, leave out --suite: the full
  suite runs on the merge result (definition-of-done.md, Merging in your own worktree)."
in_main() { app_git merge-base --is-ancestor "$1" "refs/remotes/origin/$MAIN" 2>/dev/null; }
if [ "$NARROW" -eq 1 ]; then
  { resolve_main && in_main "$BRANCH"; } || die "$NARROW_MSG
  Nothing fetched, merged or pushed."
fi

fetch_origin || die "cannot fetch origin in $APP_ROOT (tried $FETCH_TRIES times): $FETCH_ERR"
resolve_main || die "$MAIN_ERR"
[ "$NARROW" -eq 0 ] || in_main "$BRANCH" || die "$NARROW_MSG
  origin's $MAIN, fetched now, does not hold $BRANCH after all. Nothing merged or pushed."

# --ci: the run must be of the very commit to merge and show Success, and that commit must contain
# origin's main, so that the merge result is the tree CI passed (--tested then holds it so through
# any re-merge). A card already in main merges nothing and runs nothing: no check. The same check
# as release.sh --ci, which keeps its own copy for now (see the header).
if [ -n "$CI" ]; then
  CI_HEAD="$(app_git rev-parse -q --verify "$BRANCH^{commit}")" || die "--ci: no branch $BRANCH in $APP_ROOT"
  if ! in_main "$CI_HEAD"; then
    app_git merge-base --is-ancestor "refs/remotes/origin/$MAIN" "$CI_HEAD" || die "$BRANCH ($CI_HEAD) does not contain $MAIN: CI tested it without main's latest commits; nothing merged.
  Merge origin/$MAIN into $BRANCH, push, wait for that head's CI run to show Success, then run this again with its URL."
    page="$(curl -fsSL --max-time 60 "$CI" 2>/dev/null)" || die "--ci: cannot read $CI (curl failed); nothing merged. Check the URL, or try again."
    shas="$(printf '%s\n' "$page" | grep -oE '/commit/[0-9a-f]{40}' | sed 's|^/commit/||' | sort -u | tr '\n' ' ' || true)"
    [ "$shas" = "$CI_HEAD " ] || die "the CI run $CI is of commit ${shas:-(none on its page)}, not $BRANCH's head $CI_HEAD; nothing merged.
  Give the run of that head: https://github.com/<owner>/<repo>/actions?query=branch%3Acard%2F$ID"
    printf '%s\n' "$page" | tr '\n\t' '  ' | sed 's/<[^>]*>/ /g' | tr -s ' ' | grep 'Status Success' >/dev/null \
      || die "the CI run $CI does not show Status Success: it is still running, or did not pass; nothing merged.
  Wait for it to pass, or fix $BRANCH, push, and give the new run."
    if [ "$SUITE_SET" -eq 1 ]; then TESTED="$CI_HEAD"; TESTED_TREE="$(app_git rev-parse "$CI_HEAD^{tree}")"; fi
  fi
fi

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

remove_cmd() { printf 'git -C %s worktree remove --force %s' "$(shquote "$APP_ROOT")" "$(shquote "$M")"; }
# From here on a worktree exists. Every way out but success keeps it and says so; the exit
# trap covers a command that fails without a word under set -e.
on_exit() {
  local rc=$?
  if [ "$rc" -ne 0 ] && [ "$SETTLED" -eq 0 ]; then
    warn "stopped unexpectedly (exit $rc); nothing was pushed"
    warn "the merge worktree is kept at $M"
    warn "to resume: nothing is known to be wrong with $BRANCH; look at the message above, then: $(remove_cmd) and run this again"
    [ "$rc" -gt 128 ] || exit 7     # 129 and up: a signal; keep its status
  fi
}
trap on_exit EXIT

keep() { # keep <exit code> card|elsewhere <what happened>
  local code="$1" fault="$2"; shift 2
  SETTLED=1
  warn "$*"
  warn "the merge worktree is kept at $M"
  if [ "$fault" = card ]; then
    warn "to resume: fix $BRANCH, then: $(remove_cmd) and run this again"
  else
    warn "to resume: $BRANCH is not what failed. Once the cause above is settled: $(remove_cmd) and run this again"
  fi
  exit "$code"
}
# merge: the worktree is on origin's main as of the last fetch. Merge the card into it.
# Returns 0 merged, 3 the card is already in main, 4 a conflict, 8 a failure that is no
# conflict (git's words are in MERGE_OUT).
MERGE_OUT=""
merge() {
  if wt merge-base --is-ancestor "$BRANCH" HEAD; then return 3; fi
  MERGE_OUT="$(wt merge --no-ff -q "$BRANCH" -m "$ID: merge" 2>&1)" && return 0
  if [ -n "$(wt ls-files -u)" ]; then return 4; fi
  return 8
}
# after_merge <merge's return> <what it was doing>
after_merge() {
  case "$1" in
    0) return 0 ;;
    3) done_merged "$BRANCH is already merged into $MAIN; nothing to push" ;;
    4) keep 4 card "merge conflict $2; nothing pushed" ;;
    *) keep 4 elsewhere "git could not make the merge commit while $2; nothing pushed. Git said:
$MERGE_OUT" ;;
  esac
}
# test_head <merge commit>: from a clean checkout of that commit, install, then the suite, in the
# worktree. The suite must leave the tree as it found it: nothing changed, nothing added, nothing
# hidden from git status, HEAD where it was. Otherwise what passed is not what would be pushed.
# Ignored files go too, nested repositories included, except node_modules, which the install keeps.
test_head() {
  local hidden
  wt reset -q --hard "$1" && wt clean -q -ffdx -e node_modules || return 5
  ( cd "$M" && bash -c "$INSTALL" ) || return 5
  ( cd "$M" && bash -c "$SUITE" ) || return 5
  if [ "$(wt rev-parse HEAD)" != "$1" ]; then
    warn "the install or suite moved HEAD ($1 -> $(wt rev-parse HEAD)); only the merge commit may be pushed"
    return 5
  fi
  # --untracked-files=all: status.showUntrackedFiles=no must not switch this check off.
  if [ -n "$(wt status --porcelain --untracked-files=all)" ]; then
    warn "the install or suite changed the tree it tested; what passed is not what would be pushed:"
    wt status --porcelain --untracked-files=all >&2
    return 5
  fi
  # A file marked skip-worktree or assume-unchanged is hidden from status: the check cannot see it.
  hidden="$(wt ls-files -v | grep -v '^H ' || true)"
  if [ -n "$hidden" ]; then
    warn "the install or suite hid files from git status (skip-worktree or assume-unchanged), so the tree cannot be checked:"
    printf '%s\n' "$hidden" >&2
    return 5
  fi
}
done_merged() { # done_merged <message> [<merge commit>]
  local at="${2:-}" how=merged
  SETTLED=1
  if [ -n "$RESULT" ]; then
    [ -n "$at" ] || { how=already; at="$(wt rev-list --merges --ancestry-path --reverse "$BRANCH..HEAD" | sed -n 1p)"; }
    [ -n "$at" ] || at="$(wt rev-parse "$BRANCH")"
    printf '%s %s %s\n' "$at" "$MAIN" "$how" > "$RESULT" || warn "could not write $RESULT"
  fi
  app_git worktree remove --force "$M" || warn "could not remove $M"
  rmdir "$(dirname "$M")" 2>/dev/null || true
  ok "$1"
  exit 0
}

rc=0; merge || rc=$?
after_merge "$rc" "merging $BRANCH into origin/$MAIN"

declines=0; races=0
while :; do
  mc="$(wt rev-parse HEAD)"                           # the merge commit, tested then pushed
  if [ -n "$TESTED" ] && [ "$(wt rev-parse "HEAD^{tree}")" != "$TESTED_TREE" ]; then
    keep 5 card "the merge of $BRANCH into $MAIN is not the tree CI tested ($TESTED): $MAIN has commits it lacks; nothing pushed.
  Merge origin/$MAIN into $BRANCH, push, wait for that head's CI run to show Success, then close with that run"
  fi
  rc=0; test_head "$mc" || rc=$?
  [ "$rc" -eq 0 ] || keep 5 card "install or suite failed on the merge of $BRANCH; nothing pushed"
  if push_out="$(wt push -q origin "$mc:refs/heads/$MAIN" 2>&1)"; then
    done_merged "merged $BRANCH into $MAIN ($mc) and pushed" "$mc"
  fi
  fetch_origin || keep 7 elsewhere "the push was refused, and it cannot fetch origin to see why (tried $FETCH_TRIES times): $FETCH_ERR"
  if [ "$(app_git rev-parse "origin/$MAIN")" != "$(wt rev-parse HEAD^1)" ]; then   # origin moved: a lost race
    races=$((races+1))
    [ "$races" -le "$RACES" ] || keep 7 elsewhere "lost the race to push $RACES times: origin moved while each suite ran; nothing pushed"
    warn "lost the race (retry $races of $RACES): origin moved while the suite ran; merging again"
    jitter_sleep
    wt reset -q --hard "origin/$MAIN"
    rc=0; merge || rc=$?
    after_merge "$rc" "re-merging $BRANCH after origin moved"
  else                                                 # origin did not move: it declined
    declines=$((declines+1))
    warn "origin declined the push (try $declines of $DECLINES); it said:"
    printf '%s\n' "$push_out" | sed 's/^/    /' >&2
    [ "$declines" -lt "$DECLINES" ] || keep 6 elsewhere "origin declined the push $DECLINES times (a hook or protection on $MAIN; its answer is above); nothing pushed"
    jitter_sleep
  fi
done
