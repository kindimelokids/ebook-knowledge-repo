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
#   3. merges card/<id> with --no-ff, runs the install, then the suite, in the worktree. The suite is a
#      fast local pre-check; the full suite runs in CI on the merge commit (the CI gate, below),
#      except the schema-copy and real-Typst tests, which CI skips.
#   4. pushes the exact commit the pre-check and CI passed, never anything else. Each suite run starts
#      from a clean checkout of the merge commit (reset --hard, clean -ffdx, node_modules kept),
#      and afterwards the tree must be clean (also of ignored-by-config untracked files and of
#      files hidden with skip-worktree or assume-unchanged) and HEAD unmoved, or it exits 5: a
#      suite that rewrites files (lint --fix, prettier --write, jest -u) or commits is not what
#      is pushed. A refused push is told apart by what origin did:
#        - origin moved: another closer won the race. That is normal. Fetch, reset, re-merge, a new
#          suite run and a new CI run of the new merge commit, after a short random wait; up to
#          FACTORY_MERGE_RACES lost races (default 8), then exit 7.
#        - origin did not move: origin declined the push (a hook, branch protection). Its answer
#          is printed. The push is tried 3 times in all, then exit 6.
#      A fetch that fails (concurrent fetches in the shared app repo collide on a ref lock) is
#      tried 5 times, with a short random wait between; FACTORY_MERGE_JITTER (default 3) is the
#      most seconds of random wait added to the 0.1 s base.
#   5. removes the worktree on success. After any failure past the worktree's making it is kept,
#      its path printed, with advice that says whether the card is at fault. The script never
#      reuses a worktree directory it did not just make.
#
# The suite runs in the worktree after the install, FACTORY_MERGE_INSTALL (default `npm ci`; a fresh
# worktree has no node_modules). It is `npx tsc --noEmit` unless --suite names another command: a fast
# pre-check, never the full `npm test`, which the Mac runs only when GitHub is down (p0f-68). The default
# pre-check also makes the check of test/book-schema-copy.test.ts, which CI skips (no knowledge repo on
# the runner): the merge's src/modules/book-model/book-schema.json must be byte for byte the sibling
# knowledge repo's projects/ebook-generator/architecture/book-schema.json, the sibling being the
# knowledge-repo directory beside the app, as that test finds it. It is done here, not by the test,
# because the test looks beside its own checkout, and a merge worktree has no knowledge repo beside it.
# With no sibling it is skipped, and says so. A --suite replaces the whole default pre-check.
# Main is FACTORY_APP_MAIN, else origin's HEAD, else the one of main and master that origin has; if it
# has both and its HEAD does not say, it stops (exit 1).
# The CI gate (p0f-68): after the pre-check, the merge commit goes to the throwaway branch
# ci-scratch/merge-<card-id> on origin, whose push starts the app's test workflow (.github/workflows/
# test.yml, which runs on ci-scratch/**: tsc, the full npm test, the build). It waits for that commit's
# run, reading the Actions API with curl and no login (the repository is public), and pushes main only
# if the run's conclusion is success; it prints the run URL, and --result carries it to release.sh,
# which writes it on the card. The branch is deleted afterwards, whatever the outcome, and before the
# push if an earlier run left it. Each merge commit gets its own run: a lost race makes a new one.
#   - One API call every CI_POLL (180) s, the first 180 s after the push: the unauthenticated limit is
#     60 calls an hour per IP, shared by every agent on the Mac (AC6). When X-RateLimit-Remaining is 0
#     (or the answer is a 403 or 429 rate limit), the next call waits until X-RateLimit-Reset instead.
#   - The wait is bounded: FACTORY_CI_TIMEOUT minutes (default 30) of waits in all, rate-limit waits
#     included; then exit 5. The origin's URL names the repository (github.com, ssh or https).
#   - An API that does not answer (no connection, or any code but 200 and a rate limit) 3 times in a
#     row, or a success that names no run URL: exit 7. It never pushes main untested.
#   - A Ctrl-C (INT) or kill (TERM) while it waits deletes the branch, says it stopped, and exits 130
#     or 143; so does any other unexpected exit after the worktree is made.
# The implementer and the reviewer run only the card's own tests (pre-review.sh --tests); the full
# suite runs in CI on the branch head before review, and here on the merge commit, so a test the
# merge breaks is caught before anything is pushed (definition-of-done.md, Merging in your own worktree).
# --ci <run-url>: the GitHub Actions run of the full suite on card/<id>'s head. After the fetch, and
# before anything is merged, it reads the run's page (curl, no login) and refuses unless it shows
# Success for that exact commit and the head contains origin's main. Not with --tested. This is the one
# check of the head's run: release.sh --merge --ci passes its run here as --ci and checks nothing
# itself (p0f-67-faster-card-cycle.m7-one-ci-check). The CI gate still tests the merge commit.
# --result <file>: on exit 0 the file gets "<merge commit> <main> merged <run-url>" for the commit
# pushed and its CI run, or, when the card was already merged and nothing ran, "<commit> <main>
# already": the oldest merge commit on main that has card/<id> in it (its tip, if it came in with no
# merge commit). release.sh --merge reads it.
# --tested <commit>: a commit whose full suite passed in CI, as its caller checked. Every merge
# made, the first and each one after a lost race, must have exactly that commit's tree; otherwise
# exit 5 before the suite, nothing pushed. It has that tree only when the commit contains origin's main.
#
# Exit codes
#   0  merged and pushed, or already merged
#   1  nothing done and nothing left behind: bad usage, a run of the same card already running (its pid is named), no such card branch, no usable main,
#      an origin not on GitHub, a --ci run that is not a Success of the head or a head without
#      main, the first fetch failed, the worktree could not be made (one that git made before it
#      failed, by a hook, is removed again), or a directory is in the way (refused; it is left alone)
#   4  the merge failed, nothing pushed, worktree kept: a conflict, or git could not make the
#      merge commit (signing, a hook); the message says which, with git's own words
#   5  install or suite failed, or left the tree changed, or (--tested) the merge is not the tree
#      CI tested, or the merge commit's CI run did not end in success within FACTORY_CI_TIMEOUT
#      (it names the run); nothing pushed; worktree kept
#   6  origin declined the push 3 times while it had not moved (a hook, or protection on
#      main); its message is printed; worktree kept
#   7  stopped without pushing for a reason that is not the card's: origin moved on every
#      try, a fetch kept failing, origin refused the CI branch, the Actions API did not answer,
#      the install or suite ended with the status of a Ctrl-C or a kill (130, 143), or git failed
#      unexpectedly after the worktree was made; worktree kept; nothing is wrong with the card,
#      run it again
# Every git command that changes anything runs as `git -C "$M"` in that worktree. Only
# fetch, worktree add, worktree prune and worktree remove run against the app repo, whose
# working tree, index and checked-out branch they leave alone. No push is ever forced.

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

ID=""; SUITE="npx tsc --noEmit"; SUITE_SET=0; RESULT=""; TESTED=""; CI=""; DECLINES=3; FETCH_TRIES=5; SETTLED=0
USAGE="merge-card.sh <card-id> [--suite '<command>'] [--ci <run-url> | --tested <commit>] [--result <file>]"
RACES="$(env_int FACTORY_MERGE_RACES 8 1)"; JITTER="$(env_int FACTORY_MERGE_JITTER 3 0)"
CI_TIMEOUT="$(env_int FACTORY_CI_TIMEOUT 30 1)"   # minutes of waiting for the merge commit's CI run
CI_POLL=180                  # seconds between two API calls: 20 an hour at most, of the 60 the Mac has
CI_WORKFLOW=test.yml         # the app's workflow of tsc, the full suite and the build (p0f-66)
CI_API_TRIES=3               # API calls in a row that get no answer before it refuses
SIBLING_KR="$(dirname "$APP_ROOT")/knowledge-repo"   # where test/book-schema-copy.test.ts finds the schema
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
INSTALL="${FACTORY_MERGE_INSTALL-npm ci}"; [ -n "$INSTALL" ] || INSTALL="npm ci"
BRANCH="card/$ID"
CI_BRANCH="ci-scratch/merge-$ID"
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
# The repository whose Actions run the CI gate reads: origin's URL as configured (not as insteadOf
# rewrites it), git@github.com:<o>/<r>, ssh://git@github.com/<o>/<r> or https://github.com/<o>/<r>.
ORIGIN_URL="$(app_git config --get remote.origin.url || true)"
CI_REPO="$(printf '%s\n' "$ORIGIN_URL" | sed -nE 's#^(git@github\.com:|ssh://git@github\.com/|https://github\.com/)([^/]+/[^/]+)$#\2#p' | sed 's#\.git$##')"
case "$CI_REPO" in ?*/?*) ;; *) die "origin of $APP_ROOT ($ORIGIN_URL) is not a GitHub repository, so no CI run can test the merge; nothing done.
  The CI gate reads the run of the merge commit on GitHub (definition-of-done.md, Merging in your own worktree)." ;; esac
CI_API="https://api.github.com/repos/$CI_REPO"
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
in_main() { app_git merge-base --is-ancestor "$1" "refs/remotes/origin/$MAIN" 2>/dev/null; }

fetch_origin || die "cannot fetch origin in $APP_ROOT (tried $FETCH_TRIES times): $FETCH_ERR"
resolve_main || die "$MAIN_ERR"

# --ci: the run must be of the very commit to merge and show Success, and that commit must contain
# origin's main. A card already in main merges nothing and runs nothing: no check. release.sh
# --merge --ci relies on it (see the header). The merge commit still gets its own CI run (ci_gate).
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
  fi
fi

# A registered worktree whose directory is gone is forgotten. A directory that is there is
# never reused: it may hold an old merge or edits that the suite would then test unseen.
app_git worktree prune
# The lock is a directory $M.lock holding a file "pid" with this run's PID while it runs: cleanup.sh
# leaves the worktree of a running merge alone (a chain-tip merge runs with its card already in done/),
# and a second run of the same card stops here. mkdir is atomic, and the pid file appears whole (written
# aside, then renamed). A lock whose PID is dead is stale and is taken over, one taker at a time (the
# directory $M.lock.take); a lock with no pid file yet is a run that has just made it: wait 2 s for it.
LOCK="$M.lock"; HAVE_LOCK=0
unlock() { # only a lock that holds this run's PID
  [ "$HAVE_LOCK" -eq 1 ] || return 0
  HAVE_LOCK=0
  [ "$(cat "$LOCK/pid" 2>/dev/null || true)" = "$$" ] || return 0
  rm -f "$LOCK/pid"; rmdir "$LOCK" 2>/dev/null || true
}
take_lock() {
  local tries=0 other n now
  while :; do
    if mkdir "$LOCK" 2>/dev/null; then
      echo "$$" > "$LOCK/pid.$$" && mv -f "$LOCK/pid.$$" "$LOCK/pid" || die "cannot write the lock $LOCK/pid"
      HAVE_LOCK=1; return 0
    fi
    other=""; n=0
    while [ -z "$other" ] && [ "$n" -lt 20 ]; do
      other="$(cat "$LOCK/pid" 2>/dev/null || true)"
      [ -n "$other" ] || { /bin/sleep 0.1; n=$((n+1)); }
    done
    if [ -n "$other" ] && kill -0 "$other" 2>/dev/null; then
      die "merge-card.sh $ID is already running (pid $other): its worktree is $M; nothing touched. Wait for it to end."
    fi
    tries=$((tries+1))
    [ "$tries" -le 5 ] || die "cannot take the lock $LOCK; nothing touched. Run this again."
    mkdir "$LOCK.take" 2>/dev/null || die "another merge-card.sh $ID is taking over a stale lock just now; nothing touched. Run this again."
    now="$(cat "$LOCK/pid" 2>/dev/null || true)"
    if [ "$now" = "$other" ]; then            # still the stale one: a run that took over meanwhile has its own pid
      rm -f "$LOCK/pid" "$LOCK"/pid.*; rmdir "$LOCK" 2>/dev/null || true
    fi
    rmdir "$LOCK.take" 2>/dev/null || true
  done
}
mkdir -p "$(dirname "$M")"
take_lock
# mkdir is the claim on $M: it fails if the directory is there, so this run never removes one it did not make.
if ! mkdir "$M" 2>/dev/null; then
  unlock
  die "$M already exists, so it is not reused. Look at it, then remove it:
  git -C $(shquote "$APP_ROOT") worktree remove --force $(shquote "$M")
  and run this again."
fi
if ! app_git worktree add -q --detach "$M" "origin/$MAIN"; then
  # git may have made the worktree before it failed (a post-checkout hook): this script made
  # the directory itself with mkdir just above, so it takes it away again and leaves nothing behind.
  app_git worktree remove --force "$M" 2>/dev/null || true
  rm -rf "$M"; app_git worktree prune; unlock; rmdir "$(dirname "$M")" 2>/dev/null || true
  die "cannot make the merge worktree $M"
fi
wt() { git -C "$M" "$@"; }

remove_cmd() { printf 'git -C %s worktree remove --force %s' "$(shquote "$APP_ROOT")" "$(shquote "$M")"; }
# From here on a worktree exists. Every way out but success keeps it and says so; the exit
# trap covers a command that fails without a word under set -e.
on_exit() {
  local rc=$?
  [ "$CI_PUSHED" -eq 0 ] || ci_drop          # the CI branch of a run cut short
  rm -rf "$CI_TMP"; unlock
  if [ "$rc" -ne 0 ] && [ "$SETTLED" -eq 0 ]; then
    warn "stopped unexpectedly (exit $rc); nothing was pushed"
    warn "the merge worktree is kept at $M"
    warn "to resume: nothing is known to be wrong with $BRANCH; look at the message above, then: $(remove_cmd) and run this again"
    [ "$rc" -gt 128 ] || exit 7     # 129 and up: a signal; keep its status
  fi
}
CI_TMP="$(mktemp -d)"; CI_PUSHED=0
trap on_exit EXIT
# A Ctrl-C or a kill: exit with the signal's status, so that on_exit deletes the CI branch and says so.
# The gate's wait runs `sleep` in the background and waits for it, so a signal is handled at once.
CI_SLEEP=""
on_signal() { trap - INT TERM; [ -z "$CI_SLEEP" ] || kill "$CI_SLEEP" 2>/dev/null || true; exit "$1"; }
trap 'on_signal 130' INT
trap 'on_signal 143' TERM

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
# step <command>: run it in the worktree. 0 passed; 9 it ended with the status of a Ctrl-C or a kill
# (130, 143: a runner that catches the signal exits so), STOPPED has the status; 5 any other failure.
STOPPED=""
step() {
  local r=0
  ( cd "$M" && bash -c "$1" ) || r=$?
  [ "$r" -ne 0 ] || return 0
  if [ "$r" -eq 130 ] || [ "$r" -eq 143 ]; then STOPPED="$r"; return 9; fi
  return 5
}
test_head() {
  local hidden st
  wt reset -q --hard "$1" && wt clean -q -ffdx -e node_modules || return 5
  step "$INSTALL" || return $?
  step "$SUITE" || return $?
  [ "$SUITE_SET" -eq 1 ] || schema_check || return 5
  if [ "$(wt rev-parse HEAD)" != "$1" ]; then
    warn "the install or suite moved HEAD ($1 -> $(wt rev-parse HEAD)); only the merge commit may be pushed"
    return 5
  fi
  # --untracked-files=all: status.showUntrackedFiles=no must not switch this check off.
  # A git that fails gives no output, and no output must not pass for a clean tree.
  st="$(wt status --porcelain --untracked-files=all)" || { warn "git failed while checking the tree the install or suite left (see above); the tree cannot be checked"; return 5; }
  if [ -n "$st" ]; then
    warn "the install or suite changed the tree it tested; what passed is not what would be pushed:"
    printf '%s\n' "$st" >&2
    return 5
  fi
  # A file marked skip-worktree or assume-unchanged is hidden from status: the check cannot see it.
  hidden="$(wt ls-files -v)" || { warn "git failed while checking for hidden files (see above); the tree cannot be checked"; return 5; }
  hidden="$(printf '%s\n' "$hidden" | grep -v '^H ' || true)"
  if [ -n "$hidden" ]; then
    warn "the install or suite hid files from git status (skip-worktree or assume-unchanged), so the tree cannot be checked:"
    printf '%s\n' "$hidden" >&2
    return 5
  fi
}
# --- the CI gate (see the header) ----------------------------------------------------------------
# ci_drop: delete the throwaway CI branch on origin if it is there. Never fails.
ci_drop() {
  CI_PUSHED=0
  [ -d "$M" ] || return 0
  wt ls-remote --exit-code --heads origin "refs/heads/$CI_BRANCH" >/dev/null 2>&1 || return 0
  wt push -q origin --delete "$CI_BRANCH" >/dev/null 2>&1 || warn "could not delete $CI_BRANCH on origin; delete it by hand: git -C $(shquote "$APP_ROOT") push origin --delete $CI_BRANCH"
}
# ci_refuse <exit code> card|elsewhere <what happened>: no push of main; the CI branch goes.
ci_refuse() { ci_drop; keep "$@"; }
# ci_api <path>: one GET of the Actions API, no login. Sets API_CODE (000: no answer), API_BODY and,
# from the headers, API_LEFT (X-RateLimit-Remaining) and API_RESET (X-RateLimit-Reset), or "".
ci_api() {
  rm -f "$CI_TMP/h" "$CI_TMP/b"
  API_CODE="$(curl -sS --max-time 60 -D "$CI_TMP/h" -o "$CI_TMP/b" -w '%{http_code}' "$CI_API/$1" 2>/dev/null)" || API_CODE=000
  case "$API_CODE" in [0-9][0-9][0-9]) ;; *) API_CODE=000 ;; esac
  API_BODY="$(cat "$CI_TMP/b" 2>/dev/null || true)"
  API_LEFT="$(tr 'A-Z' 'a-z' 2>/dev/null < "$CI_TMP/h" | sed -n 's/^x-ratelimit-remaining: *\([0-9]*\).*/\1/p' | tail -n 1 || true)"
  API_RESET="$(tr 'A-Z' 'a-z' 2>/dev/null < "$CI_TMP/h" | sed -n 's/^x-ratelimit-reset: *\([0-9]*\).*/\1/p' | tail -n 1 || true)"
}
# json_str <key>: the first "<key>": "<value>" of API_BODY, or "" (null, or not there). The runs list
# has one run (per_page=1), and its nested objects have no "status", "conclusion" or "head_sha".
json_str() { printf '%s' "$API_BODY" | grep -oE "\"$1\": *\"[^\"]*\"" | head -n 1 | sed -E 's/.*: *"([^"]*)"$/\1/' || true; }
# until_reset: seconds to wait for the rate limit's reset, at least CI_POLL.
until_reset() {
  local w=0
  [ -z "$API_RESET" ] || w=$(( API_RESET - $(date +%s) + 1 ))
  [ "$w" -ge "$CI_POLL" ] || w="$CI_POLL"
  printf '%s' "$w"
}
# ci_gate <merge commit>: push it to CI_BRANCH, wait for the test workflow's run of it; return only
# if that run ended in success. Sets CI_RUN to the run's URL.
CI_RUN=""
ci_gate() {
  local mc="$1" waited=0 pause="$CI_POLL" limit=$((CI_TIMEOUT * 60)) fails=0 limited="" status concl url out
  CI_RUN=""
  ci_drop                                   # an earlier run's branch: a push onto it would be refused
  out="$(wt push -q origin "$mc:refs/heads/$CI_BRANCH" 2>&1)" \
    || keep 7 elsewhere "origin refused the merge commit on $CI_BRANCH, so CI cannot test it; nothing pushed to $MAIN. Git said:
$out"
  CI_PUSHED=1
  say "pushed the merge commit $mc to $CI_BRANCH; waiting for its CI run, at most $CI_TIMEOUT min (FACTORY_CI_TIMEOUT), one look every $CI_POLL s"
  while :; do
    if [ $((waited + pause)) -gt "$limit" ]; then
      ci_refuse 5 elsewhere "no finished CI run of the merge commit $mc after $((waited / 60)) min, the limit FACTORY_CI_TIMEOUT=$CI_TIMEOUT allows${limited:+ (the rate limit of the API for this Mac resets only in $pause s)}: ${CI_RUN:-no run of that commit was found}; nothing pushed.
  Look at the run, then run this again; a slow run may need a higher FACTORY_CI_TIMEOUT"
    fi
    sleep "$pause" & CI_SLEEP=$!; wait "$CI_SLEEP"; CI_SLEEP=""
    waited=$((waited + pause)); pause="$CI_POLL"; limited=""
    ci_api "actions/workflows/$CI_WORKFLOW/runs?head_sha=$mc&per_page=1"
    if [ "$API_CODE" = 429 ] || { [ "$API_CODE" = 403 ] && [ "$API_LEFT" = 0 ]; }; then
      pause="$(until_reset)"; limited=1; fails=0
      warn "the GitHub API's rate limit for this Mac is used up (HTTP $API_CODE); waiting $pause s, until X-RateLimit-Reset"
      continue
    fi
    if [ "$API_CODE" != 200 ]; then
      fails=$((fails + 1))
      warn "the Actions API did not answer (HTTP $API_CODE; try $fails of $CI_API_TRIES)"
      [ "$fails" -lt "$CI_API_TRIES" ] || ci_refuse 7 elsewhere "the Actions API ($CI_API) did not answer $CI_API_TRIES times in a row (last HTTP $API_CODE), so the CI run of the merge commit $mc is unknown${CI_RUN:+ ($CI_RUN)}; nothing pushed, never untested"
      continue
    fi
    fails=0
    if [ "$API_LEFT" = 0 ]; then pause="$(until_reset)"; limited=1; fi
    [ "$(json_str head_sha)" = "$mc" ] || continue          # no run of it yet
    url="$(printf '%s' "$API_BODY" | grep -oE 'https://github\.com/[^"/]+/[^"/]+/actions/runs/[0-9]+' | head -n 1 || true)"
    [ -z "$url" ] || [ "$url" = "$CI_RUN" ] || { CI_RUN="$url"; say "the CI run of the merge commit: $CI_RUN"; }
    status="$(json_str status)"; concl="$(json_str conclusion)"
    [ "$status" = completed ] || continue
    if [ "$concl" = success ]; then
      [ -n "$CI_RUN" ] || ci_refuse 7 elsewhere "the Actions API says a run of the merge commit $mc succeeded but gives no run URL (html_url), so the card would have no evidence; nothing pushed"
      ci_drop
      ok "the full suite (except the schema-copy and real-Typst tests) passed in CI on the merge commit $mc: $CI_RUN"
      return 0
    fi
    if [ "$concl" = failure ]; then
      ci_refuse 5 card "the CI run ${CI_RUN:-(no URL)} of the merge commit $mc ended in failure; nothing pushed.
  Read it (factory/agents/implementer.md, step 7, links the recipe); a test that fails only on the merge needs a fix on $BRANCH"
    fi
    ci_refuse 5 elsewhere "the CI run ${CI_RUN:-(no URL)} of the merge commit $mc ended '${concl:-none}', not success; nothing pushed"
  done
}
# schema_check: the default pre-check's check of test/book-schema-copy.test.ts (see the header).
schema_check() {
  local copy="src/modules/book-model/book-schema.json" orig="$SIBLING_KR/projects/ebook-generator/architecture/book-schema.json"
  if [ ! -f "$orig" ]; then
    say "NOTE the schema-copy check (test/book-schema-copy.test.ts) is skipped: no knowledge repo at $SIBLING_KR"
    return 0
  fi
  if ! cmp -s "$M/$copy" "$orig"; then
    warn "$copy differs from $orig (or is missing): refresh the copy (see src/modules/book-model/README.md)"
    return 1
  fi
  say "the schema-copy check passed: $copy is $orig, byte for byte"
}
done_merged() { # done_merged <message> [<merge commit>]
  local at="${2:-}" how=merged
  SETTLED=1
  if [ -n "$RESULT" ]; then
    [ -n "$at" ] || { how=already; at="$(wt rev-list --merges --ancestry-path --reverse "$BRANCH..HEAD" | sed -n 1p)"; }
    [ -n "$at" ] || at="$(wt rev-parse "$BRANCH")"
    if [ "$how" = merged ]; then printf '%s %s merged %s\n' "$at" "$MAIN" "$CI_RUN"
    else printf '%s %s already\n' "$at" "$MAIN"; fi > "$RESULT" || warn "could not write $RESULT"
  fi
  app_git worktree remove --force "$M" || warn "could not remove $M"
  unlock
  rmdir "$(dirname "$M")" 2>/dev/null || true
  ok "$1"
  exit 0
}

rc=0; merge || rc=$?
after_merge "$rc" "merging $BRANCH into origin/$MAIN"

declines=0; races=0; gated=""
while :; do
  mc="$(wt rev-parse HEAD)"                           # the merge commit, tested then pushed
  if [ -n "$TESTED" ] && [ "$(wt rev-parse "HEAD^{tree}")" != "$TESTED_TREE" ]; then
    keep 5 card "the merge of $BRANCH into $MAIN is not the tree CI tested ($TESTED): $MAIN has commits it lacks; nothing pushed.
  Merge origin/$MAIN into $BRANCH, push, wait for that head's CI run to show Success, then close with that run"
  fi
  rc=0; test_head "$mc" || rc=$?
  [ "$rc" -ne 9 ] || keep 7 elsewhere "the install or suite was interrupted (it exited $STOPPED, the status of a Ctrl-C or a kill), not failed; nothing pushed"
  [ "$rc" -eq 0 ] || keep 5 card "install or suite failed on the merge of $BRANCH; nothing pushed"
  [ "$gated" = "$mc" ] || { ci_gate "$mc"; gated="$mc"; }   # a declined push tries the same commit again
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
