#!/usr/bin/env bash
# Regression tests for merge-card.sh (p0f-64): a closer merges a card into the app's main
# branch in its own throwaway worktree. Runs the real script against a throwaway app repo,
# a throwaway bare origin and a rival clone; never touches this checkout or the real app.
# Usage: factory/scripts/tests/merge-card.sh      exit 0 = all passed

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"
unset FACTORY_APP_MAIN FACTORY_MERGE_INSTALL FACTORY_MERGE_TRIES

make_card in-progress c1 repo=ebook-app </dev/null
build_sandbox
MC="${MERGE_CARD:-$A/factory/scripts/merge-card.sh}"
[ -x "$MC" ] || abort "no executable merge-card.sh at $MC"
M="$TMP/ebook-app-wt/a/merge/c1"          # WT_ROOT/merge/<card-id>
ORIGIN="$TMP/aorigin.git"; RIVAL="$TMP/rival"; DECOY="$TMP/decoy"
export FACTORY_MERGE_INSTALL=:

g() { git -C "$APP" "$@"; }
# mkapp: a fresh app repo with an origin, a rival clone, card branch card/c1 (adds c1.txt;
# with $1=conflict it also edits shared.txt), and a decoy repo standing for the closer's cwd.
mkapp() {
  rm -rf "$APP" "$ORIGIN" "$RIVAL" "$TMP/ebook-app-wt" "$DECOY" "$TMP/decoy-origin.git" "$TMP/n" "$TMP/ran"
  git init -q -b master "$APP" && echo base > "$APP/shared.txt" && g add -A && g commit -qm base \
    && git clone -q --bare "$APP" "$ORIGIN" && g remote add origin "$ORIGIN" && g fetch -q origin \
    && g branch -q -u origin/master master && git clone -q "$ORIGIN" "$RIVAL" || abort "mkapp"
  git -C "$RIVAL" checkout -q -b card/c1 && echo c1 > "$RIVAL/c1.txt"
  [ "${1:-}" = conflict ] && echo card > "$RIVAL/shared.txt"
  git -C "$RIVAL" add -A && git -C "$RIVAL" commit -qm c1 && git -C "$RIVAL" push -q origin card/c1 \
    && git -C "$RIVAL" checkout -q master && g fetch -q origin card/c1:card/c1 || abort "mkapp card"
  git init -q -b master "$DECOY" && echo d > "$DECOY/d" && git -C "$DECOY" add -A && git -C "$DECOY" commit -qm d \
    && git clone -q --bare "$DECOY" "$TMP/decoy-origin.git" && git -C "$DECOY" remote add origin "$TMP/decoy-origin.git" \
    && git -C "$DECOY" fetch -q origin && echo ahead > "$DECOY/ahead" && git -C "$DECOY" add -A \
    && git -C "$DECOY" commit -qm ahead && echo dirty >> "$DECOY/d" || abort "mkapp decoy"
  APP0="$(app_state)"; DECOY0="$(decoy_state)"; ORIGIN0="$(origin_master)"
}
app_state()    { printf '%s|%s|%s|%s' "$(g rev-parse HEAD)" "$(g symbolic-ref HEAD)" "$(g rev-parse refs/heads/master)" "$(g status --porcelain)"; }
decoy_state()  { printf '%s|%s|%s' "$(git -C "$DECOY" rev-parse HEAD)" "$(git -C "$DECOY" status --porcelain)" "$(git -C "$DECOY" rev-parse origin/master)"; }
origin_master() { git --git-dir="$ORIGIN" rev-parse refs/heads/master; }
origin_has()   { git --git-dir="$ORIGIN" cat-file -e "master:$1" 2>/dev/null; }
untouched()    { equal "$APP0" "$(app_state)" && equal "$DECOY0" "$(decoy_state)"; }
nothing_pushed() { equal "$ORIGIN0" "$(origin_master)"; }
# go <args>: run the script from the decoy repo, as a closer standing in another checkout.
go() { local got=0; (cd "$DECOY" && "$MC" "$@") >"$TMP/out" 2>&1 || got=$?; return $got; }
code() { local want="$1" got=0; shift; go "$@" || got=$?; [ "$got" -eq "$want" ]; }
rival_push() { # rival_push <file> <text>: the rival lands a commit on master
  git -C "$RIVAL" checkout -q master && git -C "$RIVAL" pull -q --rebase && echo "$2" > "$RIVAL/$1" \
    && git -C "$RIVAL" add -A && git -C "$RIVAL" commit -qm "rival $1" && git -C "$RIVAL" push -q origin master
}
# A suite script: counts its runs, logs where it ran, and on its first run lets the rival land
# <file>=<text> on master (the world moving while the suite runs).
mksuite() { # mksuite <exit-code> [file text]
  { echo '#!/usr/bin/env bash'
    echo "echo x >> '$TMP/ran'; pwd -P >> '$TMP/ran.dir'"
    if [ -n "${2:-}" ]; then
      echo "[ \"\$(wc -l < '$TMP/ran')\" -eq 1 ] && { git -C '$RIVAL' checkout -q master && git -C '$RIVAL' pull -q --rebase && echo '$3' > '$RIVAL/$2' && git -C '$RIVAL' add -A && git -C '$RIVAL' commit -qm 'rival $2' && git -C '$RIVAL' push -q origin master; }"
    fi
    echo "exit $1"; } > "$TMP/suite.sh"; chmod +x "$TMP/suite.sh"
}
runs() { [ -f "$TMP/ran" ] && wc -l < "$TMP/ran" | tr -d ' ' || echo 0; }
SUITE="$TMP/suite.sh"

# --- usage ----------------------------------------------------------------------
mkapp
check "no card id: exit 1"                        code 1
check "unknown card branch: exit 1, nothing pushed"  code 1 nosuch --suite true
check "  and the app and caller are untouched"    untouched

# --- the plain case ---------------------------------------------------------------
mkapp; mksuite 0
check "merge: exit 0"                             code 0 c1 --suite "$SUITE"
check "  the card is on origin's master"          origin_has c1.txt
check "  the suite ran once, in WT_ROOT/merge/<id>" equal "$(runs)|$(cat "$TMP/ran.dir")" "1|$M"
check "  the worktree is gone, and its parent"    test ! -e "$TMP/ebook-app-wt/a/merge"
check "  the shared app checkout and the caller are untouched"   untouched
check "  no worktree stays registered"            test "$(g worktree list | wc -l | tr -d ' ')" = 1

# --- the suite and install are what push is gated on ----------------------------------
mkapp; mksuite 1
check "suite fails on the first run: exit 5"      code 5 c1 --suite "$SUITE"
check "  nothing pushed"                          nothing_pushed
check "  the worktree is kept and its path printed"  test -d "$M" -a -n "$(grep -F "$M" "$TMP/out")"
check "  the app and caller are untouched"        untouched
check "  cleanup.sh sees the kept worktree"       bash -c "'$A/factory/scripts/cleanup.sh' 2>&1 | grep -qF '$M'"

mkapp; mksuite 0
check "install fails: exit 5, nothing pushed, suite never ran" bash -c "
  cd '$DECOY'; FACTORY_MERGE_INSTALL=false '$MC' c1 --suite '$SUITE' >/dev/null 2>&1; [ \$? -eq 5 ]" 
check "  nothing pushed, suite not run"           test "$(runs)" = 0 && nothing_pushed

mkapp; echo node_modules >> "$APP/.git/info/exclude"
check "install runs in the worktree before the suite" bash -c "
  cd '$DECOY'; FACTORY_MERGE_INSTALL='mkdir -p node_modules && touch node_modules/installed.flag' '$MC' c1 --suite 'test -f node_modules/installed.flag' >/dev/null 2>&1"
check "  and the card is on origin"               origin_has c1.txt

mkapp; mkdir -p "$TMP/bin"
printf '#!/bin/sh\necho "$*" >> "%s/npm.log"\n' "$TMP" > "$TMP/bin/npm"; chmod +x "$TMP/bin/npm"; rm -f "$TMP/npm.log"
check "default: npm ci, then npm test"            bash -c "
  cd '$DECOY'; PATH='$TMP/bin':\$PATH FACTORY_MERGE_INSTALL= '$MC' c1 >/dev/null 2>&1"
check "  the log reads ci then test"              equal "$(tr '\n' ' ' < "$TMP/npm.log")" "ci test "

# --- merge conflicts --------------------------------------------------------------
mkapp conflict; mksuite 0; rival_push shared.txt rival; ORIGIN0="$(origin_master)"
check "conflict on the first merge: exit 4"       code 4 c1 --suite "$SUITE"
check "  nothing pushed, suite not run"           test "$(runs)" = 0 && nothing_pushed
check "  worktree kept, path printed"             test -d "$M" -a -n "$(grep -F "$M" "$TMP/out")"
check "  the app and caller are untouched"        untouched

# --- origin moved: re-fetch, re-merge, re-run, push --------------------------------------
mkapp; mksuite 0 other.txt rival
check "origin moved during the suite: exit 0"     code 0 c1 --suite "$SUITE"
check "  the suite ran twice"                     equal "$(runs)" 2
check "  origin holds the rival's commit and the card" bash -c "
  git --git-dir='$ORIGIN' cat-file -e master:other.txt && git --git-dir='$ORIGIN' cat-file -e master:c1.txt 2>/dev/null"
check "  the card was merged on top of the rival's commit" git --git-dir="$ORIGIN" merge-base --is-ancestor "$(git -C "$RIVAL" rev-parse HEAD)" master
check "  the app and caller are untouched"        untouched

mkapp conflict; mksuite 0 shared.txt rival
check "conflict on the re-merge: exit 4"          code 4 c1 --suite "$SUITE"
check "  origin has only the rival's commit"      bash -c "! git --git-dir='$ORIGIN' cat-file -e master:c1.txt 2>/dev/null"
check "  the worktree is kept and its path printed" test -d "$M" -a -n "$(grep -F "$M" "$TMP/out")"
check "  the app and caller are untouched"        untouched

mkapp; mksuite 0 other.txt rival; : > "$TMP/n"
check "suite fails on the re-run: exit 5, only the rival's commit on origin" bash -c "
  printf '#!/usr/bin/env bash\necho x >> \"%s/ran\"\n[ \$(wc -l < \"%s/ran\") -eq 1 ] && { git -C \"%s\" checkout -q master; git -C \"%s\" pull -q --rebase; echo r > \"%s/o.txt\"; git -C \"%s\" add -A; git -C \"%s\" commit -qm r; git -C \"%s\" push -q origin master; exit 0; }\nexit 1\n' '$TMP' '$TMP' '$RIVAL' '$RIVAL' '$RIVAL' '$RIVAL' '$RIVAL' '$RIVAL' > '$TMP/suite2.sh'
  rm -f '$TMP/ran'; chmod +x '$TMP/suite2.sh'; cd '$DECOY'; '$MC' c1 --suite '$TMP/suite2.sh' >/dev/null 2>&1; [ \$? -eq 5 ] && ! git --git-dir='$ORIGIN' cat-file -e master:c1.txt 2>/dev/null"

# --- a push that is declined -----------------------------------------------------------
mkapp; mksuite 0
printf '#!/bin/sh\necho x >> "%s/hook"\nexit 1\n' "$TMP" > "$ORIGIN/hooks/pre-receive"; chmod +x "$ORIGIN/hooks/pre-receive"; rm -f "$TMP/hook"
check "a hook declines every push: exit 6 within 60 s" within 60 bash -c "cd '$DECOY'; '$MC' c1 --suite '$SUITE' >'$TMP/out' 2>&1; [ \$? -eq 6 ]"
check "  it tried exactly 3 times"                equal "$(wc -l < "$TMP/hook" | tr -d ' ')" 3
check "  nothing pushed, worktree kept"           test -d "$M" && nothing_pushed
check "  the app and caller are untouched"        untouched

# --- the suite must leave the tree as it found it (p0f-64.f1) -----------------------------
mkapp
check "suite edits a tracked file: exit 5, nothing pushed" code 5 c1 --suite 'echo changed > c1.txt'
check "  the message names the edit"             says "c1.txt"
check "  the worktree is kept"                    test -d "$M"
check "  the app and caller are untouched"        untouched

mkapp
check "suite adds an untracked file: exit 5, nothing pushed" code 5 c1 --suite 'touch new.txt'
check "  nothing pushed"                          nothing_pushed

mkapp
check "suite commits: exit 5, nothing pushed"     code 5 c1 --suite 'git commit -q --allow-empty -m made-by-suite'
check "  the message says HEAD moved"             says "HEAD"
check "  nothing pushed"                          nothing_pushed

mkapp; printf '*.tmp\nnode_modules\n' >> "$APP/.git/info/exclude"
printf '#!/usr/bin/env bash\n[ -e cache.tmp ] && echo stale >> "%s/stale"\ntouch cache.tmp\n[ -e node_modules/k ] && echo kept >> "%s/kept"\nmkdir -p node_modules && touch node_modules/k\nexit 0\n' "$TMP" "$TMP" > "$TMP/suite3.sh"; chmod +x "$TMP/suite3.sh"
rm -f "$TMP/stale" "$TMP/kept" "$TMP/hook"
printf '#!/bin/sh\nn=0; [ -f "%s/hook" ] && n=$(wc -l < "%s/hook")\necho x >> "%s/hook"\n[ "$n" -ge 1 ]\n' "$TMP" "$TMP" "$TMP" > "$ORIGIN/hooks/pre-receive"; chmod +x "$ORIGIN/hooks/pre-receive"
check "first push declined, origin unmoved: the re-run succeeds, exit 0" code 0 c1 --suite "$TMP/suite3.sh"
check "  the card is on origin"                   origin_has c1.txt
check "  the re-run did not see the first run's ignored file" test ! -e "$TMP/stale"
check "  node_modules was kept for the re-run"    test -e "$TMP/kept"

# The install is held to the same check as the suite.
mkapp
check "install edits a tracked file: exit 5, nothing pushed" bash -c "
  cd '$DECOY'; FACTORY_MERGE_INSTALL='echo x >> shared.txt' '$MC' c1 --suite true >/dev/null 2>&1; [ \$? -eq 5 ]"
check "  nothing pushed"                          nothing_pushed
mkapp
check "install writes a non-ignored file (a lockfile): exit 5, nothing pushed" bash -c "
  cd '$DECOY'; FACTORY_MERGE_INSTALL='touch package-lock.json' '$MC' c1 --suite true >/dev/null 2>&1; [ \$? -eq 5 ]"
check "  nothing pushed"                          nothing_pushed
mkapp
check "install commits: exit 5, nothing pushed"   bash -c "
  cd '$DECOY'; FACTORY_MERGE_INSTALL='git commit -q --allow-empty -m by-install' '$MC' c1 --suite true >/dev/null 2>&1; [ \$? -eq 5 ]"
check "  nothing pushed"                          nothing_pushed

# --- leftovers of an earlier run ---------------------------------------------------------
mkapp; mksuite 0
g worktree add -q --detach "$M" origin/master 2>/dev/null || { mkdir -p "$(dirname "$M")"; g worktree add -q --detach "$M" origin/master; }
rm -rf "$M"; APP0="$(app_state)"
check "stale worktree, directory gone: pruned and recreated, exit 0" code 0 c1 --suite "$SUITE"
check "  the card is on origin"                   origin_has c1.txt
check "  the app and caller are untouched"        untouched

mkapp; mksuite 0
g worktree add -q --detach "$M" origin/master
git -C "$M" merge -q --no-ff card/c1 -m old; echo edit > "$M/shared.txt"; APP0="$(app_state)"
check "stale worktree, directory present with a dirty tree and an old commit: exit 1" code 1 c1 --suite "$SUITE"
check "  not reused: suite not run, nothing pushed" test "$(runs)" = 0 && nothing_pushed
check "  the dirty edit is still there"           test "$(cat "$M/shared.txt")" = edit
check "  it says how to remove it"                says "worktree remove"

mkapp; mksuite 0; mkdir -p "$M"; echo x > "$M/f"
check "a plain directory in the way: exit 1, left alone" code 1 c1 --suite "$SUITE"
check "  nothing pushed, directory intact"        test -f "$M/f" && nothing_pushed

# --- already merged ------------------------------------------------------------------
mkapp; mksuite 0
git -C "$RIVAL" checkout -q master && git -C "$RIVAL" merge -q --no-ff card/c1 -m m 2>/dev/null || git -C "$RIVAL" merge -q --no-ff origin/card/c1 -m m
git -C "$RIVAL" push -q origin master; ORIGIN0="$(origin_master)"
check "branch already merged: exit 0"             code 0 c1 --suite "$SUITE"
check "  says already merged"                     says "already merged"
check "  no suite run, nothing pushed, no worktree"  test "$(runs)" = 0 -a ! -e "$M" && nothing_pushed
check "  the app and caller are untouched"        untouched

finish
