#!/usr/bin/env bash
# Regression tests for merge-card.sh (p0f-64): a closer merges a card into the app's main
# branch in its own throwaway worktree. Runs the real script against a throwaway app repo,
# a throwaway bare origin and a rival clone; never touches this checkout or the real app.
# Usage: factory/scripts/tests/merge-card.sh      exit 0 = all passed

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"
unset FACTORY_APP_MAIN FACTORY_MERGE_INSTALL FACTORY_MERGE_RACES FACTORY_MERGE_JITTER

make_card in-progress c1 repo=ebook-app </dev/null
# p0f-67 AC3: cards in review/ that release.sh --merge closes, or refuses to
NOW="$(date +%Y-%m-%dT%H:%M:%S%z)"
graded() { printf '## Review\n\n- Round 1: %s\n\n```\nVERDICT: %s\n\n| # | Severity |\n```\n' "$1" "$1"; }
for c in rc1 rc-again rc-ci rc-ci-merged rc-m7; do graded PASS | make_card review "$c" repo=ebook-app claimed_by=me "claimed_at=$NOW" review_round=1 review_lines=1; done
graded FAIL | make_card review rc-fail repo=ebook-app claimed_by=me "claimed_at=$NOW" review_round=1 review_lines=1
graded PASS | make_card review rc-kr repo=knowledge-repo claimed_by=me "claimed_at=$NOW" review_round=1 review_lines=1
make_card done rc-root repo=ebook-app </dev/null
graded PASS | make_card review rc-chain repo=ebook-app parent=rc-root claimed_by=me "claimed_at=$NOW" review_round=1 review_lines=1
build_sandbox
MCR="${MERGE_CARD:-$A/factory/scripts/merge-card.sh}"
[ -x "$MCR" ] || abort "no executable merge-card.sh at $MCR"
# m5: a narrower --suite needs the branch head's CI run. Most checks below are about the merge,
# not CI, so they call $MC: merge-card.sh run with its own full suite, `npm test`, and an npm whose
# `test` runs the command they give as --suite. $MCR is merge-card.sh itself, called as it is.
MC="$TMP/mc"; mkdir -p "$TMP/suitebin"
printf '#!/bin/sh\n[ "$1" = test ] && exec bash -c "$MC_SUITE"\nexit 0\n' > "$TMP/suitebin/npm"
{ echo '#!/usr/bin/env bash'
  echo 'args=()'
  echo 'while [ $# -gt 0 ]; do'
  echo '  if [ "$1" = --suite ] && [ $# -ge 2 ]; then export MC_SUITE="$2"; shift 2; else args+=("$1"); shift; fi'
  echo 'done'
  echo "[ -z \"\${MC_SUITE:-}\" ] || PATH='$TMP/suitebin':\$PATH"
  echo "exec '$MCR' \${args[@]+\"\${args[@]}\"}"; } > "$MC"
chmod +x "$TMP/suitebin/npm" "$MC"
M="$TMP/ebook-app-wt/a/merge/c1"          # WT_ROOT/merge/<card-id>
ORIGIN="$TMP/aorigin.git"; RIVAL="$TMP/rival"; DECOY="$TMP/decoy"
export FACTORY_MERGE_INSTALL=: FACTORY_MERGE_JITTER=0
# A sleep that does not wait: it logs its argument, and removes the lock file named in $TMP/unlock.
mkdir -p "$TMP/fakebin"
printf '#!/bin/sh\necho "$1" >> "%s/slept"\n[ -f "%s/unlock" ] && rm -f "$(cat "%s/unlock")"\nexit 0\n' "$TMP" "$TMP" "$TMP" > "$TMP/fakebin/sleep"
chmod +x "$TMP/fakebin/sleep"      # go() puts it first on the PATH of the script under test only
# round 1 High 2: a curl that serves $TMP/ci-page.html as the CI run's page, and an npm whose test passes
printf '#!/bin/sh\necho "$@" >> "%s/curled"\n[ -f "%s/ci-page.html" ] || exit 22\ncat "%s/ci-page.html"\n' "$TMP" "$TMP" "$TMP" > "$TMP/fakebin/curl"
printf '#!/bin/sh\necho "npm $*" >> "%s/ran"\nexit 0\n' "$TMP" > "$TMP/fakebin/npm"
chmod +x "$TMP/fakebin/curl" "$TMP/fakebin/npm"
CIURL="https://github.com/o/app/actions/runs/123"
# ci_page <sha> <Success|Failure>: the run page, shaped like GitHub's, for a run of <sha>
ci_page() { printf '<html><a href="/o/app/commit/%s">x</a> master\n<span class="t">Status</span>\n  <span class="h4">%s</span> Total duration\n</html>\n' "$1" "$2" > "$TMP/ci-page.html"; }

g() { git -C "$APP" "$@"; }
# mkapp: a fresh app repo with an origin, a rival clone, card branch card/c1 (adds c1.txt;
# with $1=conflict it also edits shared.txt), and a decoy repo standing for the closer's cwd.
mkapp() {
  chmod -R u+w "$TMP/ebook-app-wt" 2>/dev/null
  rm -rf "$APP" "$ORIGIN" "$RIVAL" "$TMP/ebook-app-wt" "$DECOY" "$TMP/decoy-origin.git" "$TMP/n" "$TMP/ran" "$TMP/slept" "$TMP/unlock"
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
go() { local got=0; (cd "$DECOY" && PATH="$TMP/fakebin:$PATH" "$MC" "$@") >"$TMP/out" 2>&1 || got=$?; return $got; }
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

# =====================================================================================
# p0f-64.m1-gathered. Each block names the criterion it holds.
idle()    { [ "$(runs)" = 0 ] && nothing_pushed; }              # the suite never ran and nothing was pushed
lacks()   { ! origin_has "$1"; }
slept()   { [ -f "$TMP/slept" ] && wc -l < "$TMP/slept" | tr -d ' ' || echo 0; }
on_branch() { git --git-dir="$ORIGIN" cat-file -e "$1:$2" 2>/dev/null; }     # on_branch <branch> <file>
branch_at() { git --git-dir="$ORIGIN" rev-parse "$1"; }
LOCK="$APP/.git/refs/remotes/origin/master.lock"                 # what a concurrent fetch holds
# mkracesuite <k> [lock]: on each of its first k runs the rival lands a commit on master (a race
# lost); with "lock" it also takes the fetch lock on its first run.
mkracesuite() {
  { echo '#!/usr/bin/env bash'
    echo "echo x >> '$TMP/ran'; n=\$(wc -l < '$TMP/ran' | tr -d ' ')"
    echo "if [ \"\$n\" -le $1 ]; then git -C '$RIVAL' checkout -q master && git -C '$RIVAL' pull -q --rebase && echo r > \"$RIVAL/race\$n.txt\" && git -C '$RIVAL' add -A && git -C '$RIVAL' commit -qm \"race\$n\" && git -C '$RIVAL' push -q origin master; fi"
    [ -n "${2:-}" ] && echo "[ \"\$n\" -eq 1 ] && touch '$LOCK'"
    echo "exit 0"; } > "$TMP/suite.sh"; chmod +x "$TMP/suite.sh"
}
mkmain() { # origin also holds a stale main beside master; the app has no origin/HEAD
  git --git-dir="$ORIGIN" branch main master && g fetch -q origin || abort "mkmain"; MAIN0="$(branch_at main)"; MASTER0="$(branch_at master)"
}

# --- AC1: the reason is shown, and the advice does not blame the card ---------------------
mkapp; mksuite 0
printf '#!/bin/sh\necho "protected branch: master requires review" >&2\nexit 1\n' > "$ORIGIN/hooks/pre-receive"; chmod +x "$ORIGIN/hooks/pre-receive"
check "AC1 a hook declines with a message: exit 6"   code 6 c1 --suite "$SUITE"
check "  the hook's message is shown"                says "protected branch: master requires review"
check "  the advice does not say to fix the card"    silent "fix card/c1"
check "  the worktree is kept and its path printed"  test -d "$M" -a -n "$(grep -F "$M" "$TMP/out")"

mkapp; mksuite 0; g config commit.gpgsign true; g config gpg.program false
check "AC1 the merge fails without a conflict (signing): exit 4" code 4 c1 --suite "$SUITE"
check "  git's own message is shown"                 says "gpg failed"
check "  it is not called a conflict"                silent "conflict"
check "  the advice does not say to fix the card"    silent "fix card/c1"
check "  the suite never ran, nothing pushed"        idle

mkapp conflict; mksuite 0; rival_push shared.txt rival; ORIGIN0="$(origin_master)"
check "AC1 a real conflict: exit 4"                   code 4 c1 --suite "$SUITE"
check "  it is called a conflict and says to fix the card" bash -c "grep -q 'merge conflict' '$TMP/out' && grep -q 'fix card/c1' '$TMP/out'"

# --- AC2: contention between closers is not a failure ---------------------------------------
mkapp; mkracesuite 4
FACTORY_MERGE_JITTER=2 check "AC2 4 lost races in a row: exit 0" code 0 c1 --suite "$SUITE"
check "  the suite ran again after each: 5 runs"     equal "$(runs)" 5
check "  the card and the last rival commit are on origin" bash -c "git --git-dir='$ORIGIN' cat-file -e master:c1.txt && git --git-dir='$ORIGIN' cat-file -e master:race4.txt"
check "  it slept before each of the 4 retries, 0.1 s to 2.1 s each" bash -c "
  [ \$(wc -l < '$TMP/slept') -eq 4 ] && awk '\$1 < 0.1 || \$1 > 2.1 { bad = 1 } END { exit bad }' '$TMP/slept'"
check "  the app and caller are untouched"           untouched

mkapp; mkracesuite 9
FACTORY_MERGE_RACES=2 check "AC2 origin keeps moving past the cap: exit 7, not 6" code 7 c1 --suite "$SUITE"
check "  3 suite runs: the cap counts lost races"    equal "$(runs)" 3
check "  nothing of ours is on origin"                lacks c1.txt
check "  the message names the lost races, not a hook" bash -c "grep -q 'lost the race' '$TMP/out' && ! grep -qi 'hook' '$TMP/out'"
check "  worktree kept, and the advice does not blame the card" bash -c "test -d '$M' && ! grep -q 'fix card/c1' '$TMP/out'"

mkapp; mkracesuite 1 lock; echo "$LOCK" > "$TMP/unlock"
check "AC2 a concurrent fetch's ref lock in the retry loop: retried, exit 0" code 0 c1 --suite "$SUITE"
check "  the card is on origin"                      origin_has c1.txt
check "  it slept to retry the fetch"                test "$(slept)" -ge 1

mkapp; mkracesuite 1 lock
check "AC2 the lock never clears: exit 7 within 60 s, not 1" within 60 bash -c "cd '$DECOY'; PATH='$TMP/fakebin':\$PATH '$MC' c1 --suite '$SUITE' >'$TMP/out' 2>&1; [ \$? -eq 7 ]"
check "  it says it cannot fetch"                    says "cannot fetch"
check "  the fetch was tried 5 times (4 sleeps)"     equal "$(slept)" 4
check "  the worktree is kept; nothing of ours pushed" bash -c "test -d '$M'"
check "  the card is not on origin"                   lacks c1.txt

mkapp; mksuite 0; rival_push other.txt r; touch "$LOCK"; echo "$LOCK" > "$TMP/unlock"
check "AC2 the lock on the first fetch: retried, exit 0" code 0 c1 --suite "$SUITE"
check "  the card is on origin"                      origin_has c1.txt
mkapp; mksuite 0; rival_push other.txt r; touch "$LOCK"
check "AC7 the first fetch never works: exit 1 within 60 s, nothing made" within 60 bash -c "cd '$DECOY'; PATH='$TMP/fakebin':\$PATH '$MC' c1 --suite '$SUITE' >'$TMP/out' 2>&1; [ \$? -eq 1 ]"
check "  it says it cannot fetch"                    says "cannot fetch"
check "  no worktree, no merge directory"            test ! -e "$TMP/ebook-app-wt/a/merge" -a "$(g worktree list | wc -l | tr -d ' ')" = 1

# --- AC7: a failure after the worktree exists is never exit 1 --------------------------------
mkapp
printf '#!/usr/bin/env bash\necho x >> "%s/ran"\n[ $(wc -l < "%s/ran") -eq 1 ] && { git -C "%s" checkout -q master; git -C "%s" pull -q --rebase; echo r > "%s/o.txt"; git -C "%s" add -A; git -C "%s" commit -qm r; git -C "%s" push -q origin master; chmod a-w "$PWD"; }\nexit 0\n' "$TMP" "$TMP" "$RIVAL" "$RIVAL" "$RIVAL" "$RIVAL" "$RIVAL" "$RIVAL" > "$TMP/suite4.sh"; chmod +x "$TMP/suite4.sh"
check "AC7 git fails unexpectedly after the worktree is made: exit 7" code 7 c1 --suite "$TMP/suite4.sh"
check "  the kept worktree's path is printed"        bash -c "test -d '$M' && grep -qF '$M' '$TMP/out'"
check "  nothing of ours is on origin"               lacks c1.txt
check "AC7 the header lists exit 7 and the worktree remove run on the app repo" bash -c "
  grep -q '^#   7 ' '$MCR' && grep -q 'worktree add, worktree prune and worktree remove' '$MCR'"
check "AC7 the DoD lists exit 7"                     grep -qF '**7**' "$A/factory/standards/definition-of-done.md"

# --- AC3: which branch is main -----------------------------------------------------------------
mkapp; mkmain; mksuite 0
check "AC3 main and master both there, nothing says which: exit 1" code 1 c1 --suite "$SUITE"
check "  it asks for FACTORY_APP_MAIN"               says "FACTORY_APP_MAIN"
check "  nothing pushed to either, no worktree"      bash -c "test ! -e '$M' && [ '$(branch_at main)' = '$MAIN0' ] && [ '$(branch_at master)' = '$MASTER0' ]"
mkapp; mkmain; mksuite 0
FACTORY_APP_MAIN=master check "AC3 FACTORY_APP_MAIN=master beats a stale main: exit 0" code 0 c1 --suite "$SUITE"
check "  the card is on master"                      on_branch master c1.txt
check "  main is unmoved"                            equal "$(branch_at main)" "$MAIN0"
mkapp; mkmain; mksuite 0
FACTORY_APP_MAIN=main check "AC3 FACTORY_APP_MAIN=main: the card goes to main" code 0 c1 --suite "$SUITE"
check "  the card is on main, master is unmoved"     bash -c "git --git-dir='$ORIGIN' cat-file -e main:c1.txt && [ '$(branch_at master)' = '$MASTER0' ]"
mkapp; mkmain; mksuite 0; g symbolic-ref refs/remotes/origin/HEAD refs/remotes/origin/master
check "AC3 origin/HEAD names master: exit 0"          code 0 c1 --suite "$SUITE"
check "  the card is on master, main is unmoved"     bash -c "git --git-dir='$ORIGIN' cat-file -e master:c1.txt && [ '$(branch_at main)' = '$MAIN0' ]"
mkapp; mkmain; mksuite 0; g symbolic-ref refs/remotes/origin/HEAD refs/remotes/origin/main
check "AC3 origin/HEAD names main: exit 0"            code 0 c1 --suite "$SUITE"
check "  the card is on main, master is unmoved"     bash -c "git --git-dir='$ORIGIN' cat-file -e main:c1.txt && [ '$(branch_at master)' = '$MASTER0' ]"
mkapp; mksuite 0
git --git-dir="$ORIGIN" branch -m master main && git --git-dir="$ORIGIN" symbolic-ref HEAD refs/heads/main && g fetch -q --prune origin || abort "only main"
check "AC3 origin holds only main: exit 0"            code 0 c1 --suite "$SUITE"
check "  the card is on main"                         on_branch main c1.txt

# --- AC6: the re-merge finds the card already merged; the merge is --no-ff -----------------------
mkapp
printf '#!/usr/bin/env bash\necho x >> "%s/ran"\n[ $(wc -l < "%s/ran") -eq 1 ] && { git -C "%s" checkout -q master; git -C "%s" pull -q --rebase; git -C "%s" merge -q --no-ff card/c1 -m rival-merge; git -C "%s" push -q origin master; }\nexit 0\n' "$TMP" "$TMP" "$RIVAL" "$RIVAL" "$RIVAL" "$RIVAL" > "$TMP/suite5.sh"; chmod +x "$TMP/suite5.sh"
check "AC6 a rival lands the same card while the suite runs: exit 0" code 0 c1 --suite "$TMP/suite5.sh"
check "  says already merged"                        says "already merged"
check "  the suite ran once, origin is the rival's own commit" equal "$(runs)|$(origin_master)" "1|$(git -C "$RIVAL" rev-parse HEAD)"
check "  the worktree is gone"                        test ! -e "$M"
mkapp; mksuite 0
check "AC6 a card that could fast-forward is still merged with a merge commit" code 0 c1 --suite "$SUITE"
check "  master's tip has two parents"                bash -c "git --git-dir='$ORIGIN' rev-parse -q --verify master^2 >/dev/null"

# --- AC9-AC11: the tree-clean check cannot be switched off or hidden from ------------------------
mkapp; g config status.showUntrackedFiles no
check "AC9 status.showUntrackedFiles=no: a file the suite adds still counts: exit 5" code 5 c1 --suite 'touch new.txt'
check "  nothing pushed"                              nothing_pushed

mkapp; echo dist/ >> "$APP/.git/info/exclude"; rm -f "$TMP/stale" "$TMP/hook"
printf '#!/usr/bin/env bash\n[ -e dist/fx/marker ] && echo stale >> "%s/stale"\nmkdir -p dist/fx && git -C dist/fx init -q && touch dist/fx/marker\nexit 0\n' "$TMP" > "$TMP/suite6.sh"; chmod +x "$TMP/suite6.sh"
printf '#!/bin/sh\nn=0; [ -f "%s/hook" ] && n=$(wc -l < "%s/hook")\necho x >> "%s/hook"\n[ "$n" -ge 1 ]\n' "$TMP" "$TMP" "$TMP" > "$ORIGIN/hooks/pre-receive"; chmod +x "$ORIGIN/hooks/pre-receive"
check "AC10 first push declined: the re-run succeeds, exit 0" code 0 c1 --suite "$TMP/suite6.sh"
check "  the re-run did not see a nested repo from the first run" test ! -e "$TMP/stale"

mkapp
check "AC11 suite marks a file skip-worktree and edits it: exit 5" code 5 c1 --suite 'git update-index --skip-worktree c1.txt; echo good > c1.txt'
check "  the message says why"                       says "skip-worktree"
check "  nothing pushed"                              nothing_pushed
mkapp
check "AC11 suite marks a file assume-unchanged and edits it: exit 5" code 5 c1 --suite 'git update-index --assume-unchanged c1.txt; echo good > c1.txt'
check "  nothing pushed"                              nothing_pushed

# --- p0f-67 AC1: the one full-suite run, on the merge result, catches what the card's tests miss ---
# The card adds c1.txt; a test of a module the card never touched fails once c1.txt is there.
# pre-review.sh --tests would not run it (tests/pre-review.sh, AC1); the merge's full suite does.
mkapp; rival_push b.test.sh '[ ! -e c1.txt ] || { echo "b.test.sh: c1.txt breaks module b"; exit 1; }'; ORIGIN0="$(origin_master)"
printf '#!/usr/bin/env bash\nshopt -s nullglob\nfor t in *.test.sh; do bash "$t" || { echo "failed: $t"; exit 1; }; done\n' > "$TMP/fullsuite.sh"
chmod +x "$TMP/fullsuite.sh"
check "p0f-67 AC1 a failing test in an untouched module: exit 5" code 5 c1 --suite "$TMP/fullsuite.sh"
check "  the full suite's failure names that test"    says "failed: b.test.sh"
check "  nothing pushed"                              nothing_pushed
mkapp
check "p0f-67 AC1 without the breaking test the same suite passes: exit 0" code 0 c1 --suite "$TMP/fullsuite.sh"

# --- p0f-67 AC3: merge, record and release in one command ---------------------------------------
mkapp; mksuite 0; rm -f "$TMP/result"
check "p0f-67 AC3 --result <file>: exit 0"            code 0 c1 --suite "$SUITE" --result "$TMP/result"
check "  it holds the merge commit pushed, main, and that it merged" equal "$(cat "$TMP/result" 2>/dev/null)" "$(origin_master) master merged"
MERGED="$(origin_master)"; rm -f "$TMP/result"
check "  already merged: exit 0"                      code 0 c1 --suite "$SUITE" --result "$TMP/result"
check "  it holds the merge commit that brought it in, and that nothing ran" equal "$(cat "$TMP/result" 2>/dev/null)" "$MERGED master already"
check "p0f-67 AC3 --result with no file: exit 1"      code 1 c1 --result
# round 1 High 2: --tested <sha>: the merge must be the very tree CI passed, or nothing is pushed
mkapp; mksuite 0; HEAD1="$(g rev-parse card/c1)"
check "round 1 High 2 --tested the card's head, main not moved: exit 0" code 0 c1 --suite "$SUITE" --tested "$HEAD1"
check "  merged"                                      origin_has c1.txt
mkapp; mksuite 0 race.txt x; HEAD1="$(g rev-parse card/c1)"
check "round 1 High 2 --tested: main moved during the suite, so the re-merge is another tree: exit 5" code 5 c1 --suite "$SUITE" --tested "$HEAD1"
check "  it says why"                                 says "not the tree CI tested"
check "  the card is not on origin"                   bash -c '! git --git-dir="$1" cat-file -e master:c1.txt 2>/dev/null' _ "$ORIGIN"
mkapp; rival_push other.txt x; ORIGIN0="$(origin_master)"; mksuite 0; HEAD1="$(g rev-parse card/c1)"
check "round 1 High 2 --tested: the card lacks main's latest commit: exit 5" code 5 c1 --suite "$SUITE" --tested "$HEAD1"
check "  before the suite ran"                        equal "$(runs)" 0
check "  nothing pushed"                              nothing_pushed
mkapp
check "round 1 High 2 --tested with no commit: exit 1" code 1 c1 --tested nosuch

# --- m5: merge-card.sh --suite narrows the merge suite only with the branch head's CI run ------------
# gor <args>: merge-card.sh itself ($MCR), with the fake curl and npm, from the decoy repo
gor() { local got=0; (cd "$DECOY" && PATH="$TMP/fakebin:$PATH" "$MCR" "$@") >"$TMP/out" 2>&1 || got=$?; return $got; }
gorcode() { local want="$1" got=0; shift; gor "$@" || got=$?; [ "$got" -eq "$want" ]; }
no_merge_wt() { test ! -e "$M"; }
mkapp; mksuite 0; rival_push other.txt x; ORIGIN0="$(origin_master)"; OM0="$(g rev-parse refs/remotes/origin/master)"
check "m5 AC2 --suite with no CI run: refused, exit 1"   gorcode 1 c1 --suite "$SUITE"
check "  it says --suite needs --ci or --tested"         bash -c 'grep -qF -- "--ci <run-url>" "$1" && grep -qF -- "--tested" "$1"' _ "$TMP/out"
check "  nothing fetched"                                equal "$OM0" "$(g rev-parse refs/remotes/origin/master)"
check "  no merge worktree made"                         no_merge_wt
check "  nothing ran"                                    equal "$(runs)" 0
check "  nothing pushed"                                 nothing_pushed
check "  the app and the caller are untouched"           untouched
mkapp; mksuite 0; HEAD1="$(g rev-parse card/c1)"; ci_page "$(origin_master)" Success; rm -f "$TMP/curled"
check "m5 AC2 --suite with a CI run of another commit: refused, exit 1" gorcode 1 c1 --suite "$SUITE" --ci "$CIURL"
check "  it read the run's page"                         grep -qF "$CIURL" "$TMP/curled"
check "  it names the head it wanted"                    says "$HEAD1"
check "  nothing ran"                                    equal "$(runs)" 0
check "  nothing pushed"                                 nothing_pushed
check "  no merge worktree made"                         no_merge_wt
ci_page "$HEAD1" Failure
check "m5 AC1 a CI run of the head that did not succeed: refused, exit 1" gorcode 1 c1 --suite "$SUITE" --ci "$CIURL"
check "  it says so"                                     says "Status Success"
check "  nothing ran, nothing pushed"                    bash -c '[ "$1" = 0 ] && [ "$2" = "$3" ]' _ "$(runs)" "$ORIGIN0" "$(origin_master)"
rm -f "$TMP/ci-page.html"
check "m5 AC1 a run page it cannot read: refused, exit 1" gorcode 1 c1 --suite "$SUITE" --ci "$CIURL"
check "  it says so"                                     says "cannot read $CIURL"
check "m5 AC1 --ci that is no Actions run: refused, exit 1" gorcode 1 c1 --suite "$SUITE" --ci "https://example.com/runs/1"
check "  it says what it takes"                          says "actions/runs/<id>"
ci_page "$HEAD1" Success
check "m5 AC1 --ci and --tested together: refused, exit 1" gorcode 1 c1 --suite "$SUITE" --ci "$CIURL" --tested "$HEAD1"
check "  it says they exclude each other"                says "exclude each other"
ci_page "$(origin_master)" Success
check "m5 AC1 --ci without --suite is checked too: another commit's run, refused" gorcode 1 c1 --ci "$CIURL"
check "  it names the head it wanted"                    says "$HEAD1"
ci_page "$HEAD1" Success; rival_push other.txt x; ORIGIN0="$(origin_master)"
check "m5 AC1 the head lacks main's latest commit: refused, exit 1" gorcode 1 c1 --suite "$SUITE" --ci "$CIURL"
check "  it says so"                                     says "does not contain"
check "  nothing ran, nothing pushed"                    bash -c '[ "$1" = 0 ] && [ "$2" = "$3" ]' _ "$(runs)" "$ORIGIN0" "$(origin_master)"
mkapp; mksuite 0; HEAD1="$(g rev-parse card/c1)"; ci_page "$HEAD1" Success
check "m5 AC2 --suite with the head's passing CI run: merged, exit 0" gorcode 0 c1 --suite "$SUITE" --ci "$CIURL"
check "  merged"                                         origin_has c1.txt
check "  the narrower suite ran once, and no npm"        bash -c '[ "$(cat "$1")" = x ]' _ "$TMP/ran"
mkapp; mksuite 0 race.txt x; HEAD1="$(g rev-parse card/c1)"; ci_page "$HEAD1" Success
check "m5 AC1 with --ci, main moved during the suite: the re-merge is another tree, exit 5" gorcode 5 c1 --suite "$SUITE" --ci "$CIURL"
check "  it says why"                                    says "not the tree CI tested"
check "  the card is not on origin"                      bash -c '! git --git-dir="$1" cat-file -e master:c1.txt 2>/dev/null' _ "$ORIGIN"
mkapp; mksuite 0; go c1 --suite "$SUITE"; g fetch -q origin; rm -f "$TMP/ran"; ORIGIN0="$(origin_master)"; rm -f "$TMP/result"
check "m5 AC1 --suite with no CI run on a card already merged: exit 0, nothing ran" gorcode 0 c1 --suite "$SUITE" --result "$TMP/result"
check "  it says so, and nothing ran or was pushed"      bash -c 'grep -q "already merged" "$1" && [ "$2" = 0 ] && [ "$3" = "$4" ]' _ "$TMP/out" "$(runs)" "$ORIGIN0" "$(origin_master)"
check "  the result names the merge already made"        equal "$(cut -d' ' -f2- "$TMP/result" 2>/dev/null)" "master already"

# mkcard <id>: a branch card/<id> on origin and in the app repo, adding <id>.txt to master's tip
mkcard() {
  git -C "$RIVAL" checkout -q master && git -C "$RIVAL" pull -q --rebase && git -C "$RIVAL" checkout -q -b "card/$1" \
    && echo "$1" > "$RIVAL/$1.txt" && git -C "$RIVAL" add -A && git -C "$RIVAL" commit -qm "$1" \
    && git -C "$RIVAL" push -q origin "card/$1" && git -C "$RIVAL" checkout -q master \
    && g fetch -q origin "card/$1:card/$1" || abort "mkcard $1"
  ORIGIN0="$(origin_master)"
}
# rel <args>: release.sh as the session that holds the seeded cards, from the decoy repo
rel() { local got=0; (cd "$DECOY" && FACTORY_SESSION=me PATH="$TMP/fakebin:$PATH" "$A/factory/scripts/release.sh" "$@") >"$TMP/out" 2>&1 || got=$?; return $got; }
relcode() { local want="$1" got=0; shift; rel "$@" || got=$?; [ "$got" -eq "$want" ]; }
kr_origin() { git --git-dir="$REMOTE" rev-parse refs/heads/master; }
board_still() { equal "$KR0" "$(kr_origin)" && test -z "$(git -C "$A" status --porcelain)"; }
RC="$A/$BOARD_REL/done/rc1.md"

mkapp; mksuite 0; mkcard rc1; KR0="$(kr_origin)"; ci_page "$(g rev-parse card/rc1)" Success
check "p0f-67 AC3 --merge on a card with a FAIL: refused, exit 1" relcode 1 rc-fail done --merge --suite "$SUITE" --ci "$CIURL"
check "  the suite never ran, nothing pushed, the board unmoved" bash -c '[ "$1" = 0 ]' _ "$(runs)"
check "  nothing pushed to the app"                   nothing_pushed
check "  the board did not move"                      board_still
check "p0f-67 AC3 --merge to todo/: refused"          relcode 1 rc1 todo --merge -m x
check "p0f-67 AC3 --suite without --merge: refused"   relcode 1 rc1 done --suite "$SUITE"
check "p0f-67 AC3 --merge on a knowledge-repo card: refused" relcode 1 rc-kr done --merge
check "  it says why"                                 says "app"
check "p0f-67 AC3 --merge on a split-code chain card: refused" relcode 1 rc-chain done --merge
check "  it points to the chain's own rules"          says "split-code-cards.md"
check "  nothing pushed, the board unmoved"           bash -c '[ "$1" = 0 ]' _ "$(runs)"
check "  ..."                                         board_still
mksuite 1
check "p0f-67 AC3 the merge's suite fails: merge-card's exit 5" relcode 5 rc1 done --merge --suite "$SUITE" --ci "$CIURL"
check "  the card stays in review/"                   in_col "$A" review rc1
check "  nothing pushed to the app"                   nothing_pushed
check "  the board did not move"                      board_still
g worktree remove --force "$TMP/ebook-app-wt/a/merge/rc1" 2>/dev/null; rm -f "$TMP/ran"
mksuite 0
check "p0f-67 AC3 one command merges, records and releases: exit 0" relcode 0 rc1 done --merge
check "  the card is merged into origin's master"     origin_has rc1.txt
check "  the card is in done/"                        in_col "$A" done rc1
check "  in one knowledge-repo commit"                equal "$(git --git-dir="$REMOTE" rev-list --count "$KR0..master")" 1
check "  which touches only the card"                 equal "$(git --git-dir="$REMOTE" diff --name-only "$KR0" master | sed 's|.*/||' | sort -u | tr '\n' ' ')" "rc1.md "
check "  the closure line names the round's verdict and the merge commit" \
  grep -q "^- Closure: Passed (round 1, \`VERDICT: PASS\`), .*\`$(git --git-dir="$ORIGIN" rev-parse --short master)\`" "$RC"
check "  in the Review section, below the verdict"    bash -c 'awk "/^VERDICT: PASS/{v=NR} /^- Closure:/{c=NR} /^## Handoff log/{h=NR} END{exit !(v && c > v && h > c)}" "$1"' _ "$RC"
check "  the handoff log names the merge"             bash -c 'awk "/^## Handoff log/{p=1} p" "$1" | grep -q "merged card/rc1 as"' _ "$RC"
check "  ... in one sentence, with one full stop"     bash -c '! grep -q "^- Closure:.*\.\.$" "$1"' _ "$RC"
check "  it ran the full suite, and the closure says so" bash -c 'grep -q "^npm test" "$1/ran" && grep -q "^- Closure:.*the full suite (\`npm test\`)" "$2"' _ "$TMP" "$RC"
check "  the merge worktree is gone"                  test ! -e "$TMP/ebook-app-wt/a/merge/rc1"
check "  the board checkout is clean"                 test -z "$(git -C "$A" status --porcelain)"
check "  and says what comes next"                    says "cleanup.sh --card rc1"

mkapp; mksuite 0; mkcard rc-again; go rc-again --suite "$SUITE"; MERGED="$(origin_master)"; KR0="$(kr_origin)"
check "p0f-67 AC3 a card already merged: exit 0"      relcode 0 rc-again done --merge
check "  the closure names the merge that brought it in" grep -q "\`$(git --git-dir="$ORIGIN" rev-parse --short "$MERGED")\`" "$A/$BOARD_REL/done/rc-again.md"
check "  in one knowledge-repo commit"                equal "$(git --git-dir="$REMOTE" rev-list --count "$KR0..master")" 1
check "  the closure says no suite ran, not the full suite" bash -c 'grep "^- Closure:" "$1" | grep -q "no suite ran" && ! grep -q "the full suite" "$1"' _ "$A/$BOARD_REL/done/rc-again.md"

# --- round 1 High 2: a narrowed merge suite needs the branch head's CI run ----------------------
RCI="$A/$BOARD_REL/done/rc-ci.md"
mkapp; mksuite 0; mkcard rc-ci; KR0="$(kr_origin)"; HEADCI="$(g rev-parse card/rc-ci)"; ci_page "$HEADCI" Success; rm -f "$TMP/curled"
check "round 1 High 2 --suite without --ci: refused, exit 1" relcode 1 rc-ci done --merge --suite "$SUITE"
check "  it says --suite needs --ci"                  says "--ci"
check "  nothing ran, nothing pushed, the board unmoved" equal "$(runs)" 0
check "  ..."                                         nothing_pushed
check "  ..."                                         board_still
check "round 1 High 2 --ci without --merge: refused"  relcode 1 rc-ci done --ci "$CIURL"
check "round 1 High 2 --ci that is no Actions run: refused" relcode 1 rc-ci done --merge --suite "$SUITE" --ci "https://example.com/runs/1"
ci_page "$(git --git-dir="$ORIGIN" rev-parse master)" Success
check "round 1 High 2 a CI run of another commit: refused" relcode 1 rc-ci done --merge --suite "$SUITE" --ci "$CIURL"
check "  it read the run's page"                      grep -qF "$CIURL" "$TMP/curled"
check "  it names the head it wanted"                 says "$HEADCI"
check "  nothing ran, nothing pushed, the board unmoved" equal "$(runs)" 0
check "  ..."                                         nothing_pushed
check "  ..."                                         board_still
ci_page "$HEADCI" Failure
check "round 1 High 2 a CI run that did not succeed: refused" relcode 1 rc-ci done --merge --suite "$SUITE" --ci "$CIURL"
check "  it says so"                                  says "Success"
rm -f "$TMP/ci-page.html"
check "round 1 High 2 a run page it cannot read: refused" relcode 1 rc-ci done --merge --suite "$SUITE" --ci "$CIURL"
ci_page "$HEADCI" Success; rival_push other.txt x; ORIGIN0="$(origin_master)"
check "round 1 High 2 the head lacks main's latest commit: refused" relcode 1 rc-ci done --merge --suite "$SUITE" --ci "$CIURL"
check "  it says so"                                  says "does not contain"
check "  nothing ran, nothing pushed, the board unmoved" equal "$(runs)" 0
check "  ..."                                         nothing_pushed
check "  ..."                                         board_still
mkapp; mksuite 0; mkcard rc-ci; KR0="$(kr_origin)"; HEADCI="$(g rev-parse card/rc-ci)"; ci_page "$HEADCI" Success
check "round 1 High 2 a narrowed suite with the head's passing CI run: exit 0" relcode 0 rc-ci done --merge --suite "$SUITE" --ci "$CIURL"
check "  merged"                                      origin_has rc-ci.txt
check "  the closure names the suite that ran"        bash -c 'grep "^- Closure:" "$1" | grep -qF "ran \`$2\` on the merge result"' _ "$RCI" "$SUITE"
check "  ... and the CI run"                          bash -c 'grep "^- Closure:" "$1" | grep -qF "$2"' _ "$RCI" "$CIURL"
check "  ... and never says the full suite ran on the merge" bash -c '! grep -q "the full suite on the merge result" "$1" && ! grep -q "the full suite (" "$1"' _ "$RCI"

mkapp; mksuite 0; mkcard rc-ci-merged; HEADCI="$(g rev-parse card/rc-ci-merged)"; go rc-ci-merged --suite "$SUITE"; rm -f "$TMP/ran"
ci_page "$HEADCI" Success; ORIGIN0="$(origin_master)"
check "m5 AC1 release.sh --merge --ci --suite on a card already merged: exit 0" relcode 0 rc-ci-merged done --merge --suite "$SUITE" --ci "$CIURL"
check "  nothing ran, nothing pushed"                    bash -c '[ "$1" = 0 ] && [ "$2" = "$3" ]' _ "$(runs)" "$ORIGIN0" "$(origin_master)"
check "  the card is in done/"                           in_col "$A" done rc-ci-merged

# --- m7: one CI-run check. release.sh --merge --ci passes --ci to merge-card.sh and has no copy ---------
RS="$A/factory/scripts/release.sh"
check "m7 AC1 release.sh reads no CI page itself"        bash -c '! grep -qE "curl|Status Success" "$1"' _ "$RS"
check "  it gives merge-card.sh --ci, never --tested"    bash -c 'grep -qF -- "--ci \"\$CI\"" "$1" && ! grep -qF -- "--tested" "$1"' _ "$RS"
mkapp; mksuite 0; mkcard rc-m7; KR0="$(kr_origin)"; ci_page "$(origin_master)" Success
check "m7 AC1 a CI run of another commit: refused by merge-card.sh, exit 1" relcode 1 rc-m7 done --merge --ci "$CIURL"
check "  it is merge-card.sh that refused"               says "merge-card.sh exited 1"
check "  it names the head it wanted"                    says "$(g rev-parse card/rc-m7)"
check "  nothing pushed, the board unmoved"              nothing_pushed
check "  ..."                                            board_still
ci_page "$(g rev-parse card/rc-m7)" Success; rm -f "$TMP/curled"
check "m7 AC1 --ci without --suite, the head's passing run: exit 0" relcode 0 rc-m7 done --merge --ci "$CIURL"
check "  the page was read once"                         equal "$(wc -l < "$TMP/curled" | tr -d ' ')" 1
check "  the full suite ran, and the closure names it and the run" bash -c 'grep "^- Closure:" "$1" | grep -qF "the full suite (\`npm test\`)" && grep "^- Closure:" "$1" | grep -qF "$2"' _ "$A/$BOARD_REL/done/rc-m7.md" "$CIURL"
check "m7 AC3 the merge-card.sh header no longer says release.sh keeps a copy" bash -c '! grep -qiE "keeps (its own|a) copy" "$1"' _ "$MCR"

# --- AC4: cleanup.sh and the merge worktrees ----------------------------------------------------
CL="$A/factory/scripts/cleanup.sh"; WTR="$TMP/ebook-app-wt/a"
cl() { "$CL" "$@" >"$TMP/out" 2>&1; }
findings() { sed -n 's/^findings: \([0-9]*\).*/\1/p' "$TMP/out"; }
card_to() { mv "$A/$BOARD_REL/$1/c1.md" "$A/$BOARD_REL/$2/c1.md"; }
mkapp; cl; BASE="$(findings)"; card_to in-progress done; cl; DBASE="$(findings)"; card_to done in-progress   # without a merge worktree, card live and card done
mkapp; mksuite 1; go c1 --suite "$SUITE"
cl
check "AC4 a kept merge worktree of a live card: listed as live" says "live: $M"
check "  its parent merge/ is not stray"             silent "stray"
check "  and it is no finding"                       equal "$(findings)" "$BASE"

card_to in-progress done; cl
check "AC4 the card is in done/: the worktree is an orphan, with advice that can work" bash -c "grep -q 'orphan: $M' '$TMP/out' && grep -qF 'worktree remove --force' '$TMP/out'"
check "  the advice does not name worktree.sh"       silent "worktree.sh remove c1"
check "  merge/ is still not stray"                   silent "stray"
check "  the orphan is the one finding more"          equal "$(findings)" "$((DBASE+1))"
cl --card c1 --apply
check "AC4 --card c1 --apply removes the merge worktree" test ! -e "$M"
check "  without a warning that there is no worktree" silent "no worktree at"
check "  and merge/ goes with it"                     test ! -e "$WTR/merge"
check "  no worktree stays registered"                test "$(g worktree list | wc -l | tr -d ' ')" = 1

mkapp; mksuite 1; go c1 --suite "$SUITE"; echo junk > "$M/junk"; cl --apply
check "AC4 a merge worktree with edits is not removed, and says so" bash -c "test -e '$M/junk' && grep -q 'refusing' '$TMP/out'"
card_to done in-progress

mkapp; mksuite 1; go c1 --suite "$SUITE"; mv "$A/$BOARD_REL/in-progress/c1.md" "$TMP/c1.md.away"; cl
check "AC4 a merge worktree of a card that is not on the board: an orphan, not unseen" says "orphan: $M"
mv "$TMP/c1.md.away" "$A/$BOARD_REL/in-progress/c1.md"

mkapp; mkdir -p "$WTR/merge/zzz"; cl
check "AC4 a directory in merge/ that git does not know is stray" says "stray: $WTR/merge/zzz"
mkapp; mkdir -p "$WTR/merge"; cl
check "AC4 an empty merge/ is no stray"               silent "stray"
check "  and no finding"                              equal "$(findings)" "$BASE"

finish
