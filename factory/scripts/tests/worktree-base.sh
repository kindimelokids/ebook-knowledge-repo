#!/usr/bin/env bash
# Regression tests for the base of a new card branch in worktree.sh (bug-worktree-stale-base).
# The app repo's local master goes stale (nobody pulls it), so a new card's branch is cut from
# origin's main after a fetch, never from the local HEAD. Runs the real script against a
# throwaway app repo and a throwaway bare origin; never touches this checkout or any remote.
# Usage: factory/scripts/tests/worktree-base.sh      exit 0 = all passed

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"
unset FACTORY_APP_MAIN
build_sandbox

# --- the app repo, with an origin that another clone has moved on ----------------
AREMOTE="$TMP/app-remote.git"
git clone -q --bare "$APP" "$AREMOTE" || abort "app remote"
git -C "$APP" remote add origin "$AREMOTE" && git -C "$APP" fetch -q origin || abort "app origin"
APP2="$TMP/app2"; git clone -q "$AREMOTE" "$APP2" || abort "second app clone"
for n in 1 2 3; do
  echo "$n" > "$APP2/f$n.txt" && git -C "$APP2" add -A && git -C "$APP2" commit -qm "ahead $n" || abort "ahead $n"
done
git -C "$APP2" push -q origin master || abort "push ahead"
STALE="$(git -C "$APP" rev-parse HEAD)"; FRESH="$(git -C "$APP2" rev-parse HEAD)"
differ "$STALE" "$FRESH" || abort "the local master is not stale"

wt_head() { git -C "$TMP/ebook-app-wt/a/$1" rev-parse HEAD; }
br_sha()  { git -C "$APP" rev-parse "refs/heads/card/$1"; }

# --- AC1: a new branch starts at origin's main, fetched just now ----------------
check "AC1 create succeeds with a stale local master"      run "$A" worktree create fresh
check "AC1 ... the branch is cut from origin/master"       equal "$(br_sha fresh)" "$FRESH"
check "AC1 ... not from the stale local HEAD"              differ "$(br_sha fresh)" "$STALE"
check "AC1 ... and the worktree stands on it"              equal "$(wt_head fresh)" "$FRESH"
check "AC1 ... the new branch tracks nothing (no push to main)" bash -c '! git -C "$1" config --get branch.card/fresh.merge >/dev/null' _ "$APP"
check "AC1 ... the local master is left alone"             equal "$(git -C "$APP" rev-parse master)" "$STALE"
# --- AC2: it prints the base it used --------------------------------------------
check "AC2 the base sha is printed"                        says "base $FRESH"
check "AC2 ... and the ref it came from"                   says "origin/master"
check "AC2 the existing lines are kept: the OK line"       says "OK   worktree $TMP/ebook-app-wt/a/fresh on branch card/fresh"
check "AC2 ... and the cd line, last"                      equal "$(tail -n 1 "$TMP/out")" "cd $TMP/ebook-app-wt/a/fresh"

# --- a chain card: its branch, made first at chain.sh --tip, is kept as it is ----
git -C "$APP" branch -q card/chainy "$STALE" || abort "chainy"
check "chain branch made first: create succeeds"           run "$A" worktree create chainy
check "... the branch is not moved to origin/master"       equal "$(br_sha chainy)" "$STALE"
check "... the worktree stands on it"                      equal "$(wt_head chainy)" "$STALE"
check "... and its sha is printed as the base"             says "base $STALE"

# --- origin's main is found by origin/HEAD when it is not master -----------------
git -C "$APP2" checkout -q -b trunk && echo t > "$APP2/t.txt" && git -C "$APP2" add -A \
  && git -C "$APP2" commit -qm trunk && git -C "$APP2" push -q origin trunk || abort "trunk"
TRUNK="$(git -C "$APP2" rev-parse HEAD)"
git -C "$APP" fetch -q origin && git -C "$APP" remote set-head origin trunk >/dev/null || abort "set-head"
check "origin/HEAD names main: create succeeds"            run "$A" worktree create on-trunk
check "... the branch is cut from origin/trunk"            equal "$(br_sha on-trunk)" "$TRUNK"
git -C "$APP" remote set-head origin master >/dev/null || abort "set-head back"

# --- a fetch that fails: said, and origin's main as last fetched is used ---------
echo 4 > "$APP2/f4.txt" && git -C "$APP2" checkout -q master && git -C "$APP2" add -A \
  && git -C "$APP2" commit -qm "ahead 4" && git -C "$APP2" push -q origin master || abort "ahead 4"
git -C "$APP" remote set-url origin "$TMP/no-such-remote.git"
check "a failed fetch: create still succeeds"              run "$A" worktree create offline
check "... and warns that the fetch failed"                says "could not fetch origin"
check "... the branch is origin/master as last fetched"    equal "$(br_sha offline)" "$FRESH"
git -C "$APP" remote set-url origin "$AREMOTE"

# --- a failed fetch and no origin main ever fetched: the refusal names the fetch ---
git -C "$APP" update-ref -d refs/remotes/origin/master && git -C "$APP" update-ref -d refs/remotes/origin/trunk \
  && git -C "$APP" remote set-head origin -d >/dev/null && git -C "$APP" remote set-url origin "$TMP/no-such-remote.git" || abort "unfetched"
check "never fetched, fetch fails: create refuses"        refused "$A" worktree create unfetched
check "... and the refusal names the failed fetch"         says "the fetch of origin failed"
check "... no branch is left behind"                       bash -c '! git -C "$1" show-ref --verify --quiet refs/heads/card/unfetched' _ "$APP"
git -C "$APP" remote set-url origin "$AREMOTE"

# --- an app repo with no origin: the local HEAD, as before, with a warning -------
git -C "$APP" remote remove origin || abort "remove origin"
check "no origin: create still succeeds"                   run "$A" worktree create local-only
check "... from the local HEAD"                            equal "$(br_sha local-only)" "$STALE"
check "... and it says so"                                 says "no origin"
check "... and prints the base"                            says "base $STALE"

finish
