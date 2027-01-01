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
for c in rc1 rc-again rc-ci rc-ci-merged rc-m7 rc-pre rc-red; do graded PASS | make_card review "$c" repo=ebook-app claimed_by=me "claimed_at=$NOW" review_round=1 review_lines=1; done
graded FAIL | make_card review rc-fail repo=ebook-app claimed_by=me "claimed_at=$NOW" review_round=1 review_lines=1
graded PASS | make_card review rc-kr repo=knowledge-repo claimed_by=me "claimed_at=$NOW" review_round=1 review_lines=1
make_card done rc-root repo=ebook-app </dev/null
graded PASS | make_card review rc-chain repo=ebook-app parent=rc-root claimed_by=me "claimed_at=$NOW" review_round=1 review_lines=1
# p0f-67.m4: a root of a chain (a card in review/ that another card names as its parent), and cards
# closed by a split or an accepted limitation; the marker stands below the Handoff log, where split.sh writes it
graded PASS | make_card review rc-croot repo=ebook-app claimed_by=me "claimed_at=$NOW" review_round=1 review_lines=1
make_card todo rc-kid repo=ebook-app parent=rc-croot </dev/null
make_card review rc-split repo=ebook-app claimed_by=me "claimed_at=$NOW" review_round=2 </dev/null
printf '\n## Review \xe2\x80\x94 round 2 outcome: SPLIT\n\nsplit into rc-split.m1-x\n' >> "$SEED/$BOARD_REL/review/rc-split.md"
make_card review rc-acc repo=ebook-app claimed_by=me "claimed_at=$NOW" review_round=2 </dev/null
printf '\n## Review \xe2\x80\x94 round 2 outcome: ACCEPTED LIMITATION\n\naccepted\n' >> "$SEED/$BOARD_REL/review/rc-acc.md"
build_sandbox
MCR="${MERGE_CARD:-$A/factory/scripts/merge-card.sh}"
[ -x "$MCR" ] || abort "no executable merge-card.sh at $MCR"
# $MC is merge-card.sh as most checks below call it: with a fake `sleep` and a fake `curl` first on
# its PATH, so that the CI gate (p0f-68) waits no real time and never reaches the network.
# $MCR is merge-card.sh itself; the checks that call it (gor, rel) put all of fakebin first.
MC="$TMP/mc"; mkdir -p "$TMP/gatebin"
{ echo '#!/usr/bin/env bash'
  echo "PATH='$TMP/gatebin':\$PATH"
  echo "exec '$MCR' \"\$@\""; } > "$MC"
chmod +x "$MC"
M="$TMP/ebook-app-wt/a/merge/c1"          # WT_ROOT/merge/<card-id>
ORIGIN="$TMP/aorigin.git"; RIVAL="$TMP/rival"; DECOY="$TMP/decoy"
export FACTORY_MERGE_INSTALL=: FACTORY_MERGE_JITTER=0
unset FACTORY_CI_TIMEOUT
# A sleep that does not wait: it logs its argument, and removes the lock file named in $TMP/unlock.
# With $TMP/kill-at-poll holding a signal name, a wait of 60 s or more (the CI gate's) sends that
# signal to its caller, merge-card.sh, as a closer's Ctrl-C or a kill would (p0f-68 round 1, M3 and L5).
mkdir -p "$TMP/fakebin"
printf '#!/bin/sh\necho "$1" >> "%s/slept"\n[ -f "%s/unlock" ] && rm -f "$(cat "%s/unlock")"\nif [ -f "%s/kill-at-poll" ] && [ "${1%%.*}" -ge 60 ] 2>/dev/null; then kill -"$(cat "%s/kill-at-poll")" "$PPID"; fi\nexit 0\n' "$TMP" "$TMP" "$TMP" "$TMP" "$TMP" > "$TMP/fakebin/sleep"
chmod +x "$TMP/fakebin/sleep"      # go() puts it first on the PATH of the script under test only
# A curl that never reaches the network. A github.com URL gets $TMP/ci-page.html, the CI run's page
# (round 1 High 2). An api.github.com URL (p0f-68) gets the next answer in $TMP/api-queue/ (1, 2, ...,
# each used once), else $TMP/api-default: its HTTP code on line 1, its headers, a blank line, its body,
# where @SHA@ stands for the head_sha the URL asks about. No answer file, or "down" as its code: curl
# cannot connect (exit 7, code 000). Each call is logged in $TMP/curled, an API URL also in $TMP/api-calls.
{ printf '#!/usr/bin/env bash\nT=%q\n' "$TMP"; cat <<'EOF'
echo "$@" >> "$T/curled"
url=""; hdr=/dev/null; out=/dev/stdout; fmt=""
while [ $# -gt 0 ]; do
  case "$1" in
    -D) hdr="$2"; shift 2 ;; -o) out="$2"; shift 2 ;; -w) fmt="$2"; shift 2 ;;
    --max-time|-H|--header|-u|--user) shift 2 ;; -*) shift ;; *) url="$1"; shift ;;
  esac
done
case "$url" in
  https://api.github.com/*)
    echo "$url" >> "$T/api-calls"
    n="$(ls "$T/api-queue" 2>/dev/null | sort -n | head -n 1)"
    if [ -n "$n" ]; then a="$T/api-queue/$n"; else a="$T/api-default"; fi
    code=down; [ ! -f "$a" ] || code="$(sed -n 1p "$a")"
    if [ "$code" = down ]; then [ -z "$n" ] || rm -f "$a"; [ -z "$fmt" ] || printf 000; exit 7; fi
    sha="$(printf '%s' "$url" | sed -n 's/.*head_sha=\([0-9a-f]*\).*/\1/p')"
    awk 'NR == 1 { next } /^$/ { exit } { print }' "$a" > "$hdr"
    awk 'b { print } /^$/ { b = 1 }' "$a" | sed "s/@SHA@/$sha/g" > "$out"
    [ -z "$n" ] || rm -f "$a"
    [ -z "$fmt" ] || printf '%s' "$code"
    exit 0 ;;
esac
[ -f "$T/ci-page.html" ] || exit 22
cat "$T/ci-page.html"
EOF
} > "$TMP/fakebin/curl"
printf '#!/bin/sh\necho "npm $*" >> "%s/ran"\nexit 0\n' "$TMP" > "$TMP/fakebin/npm"
printf '#!/bin/sh\necho "npx $*" >> "%s/ran"\nexit 0\n' "$TMP" > "$TMP/fakebin/npx"
chmod +x "$TMP/fakebin/curl" "$TMP/fakebin/npm" "$TMP/fakebin/npx"
ln -s "$TMP/fakebin/curl" "$TMP/gatebin/curl"; ln -s "$TMP/fakebin/sleep" "$TMP/gatebin/sleep"
CIURL="https://github.com/o/app/actions/runs/123"
# ci_page <sha> <Success|Failure>: the run page, shaped like GitHub's, for a run of <sha>
ci_page() { printf '<html><a href="/o/app/commit/%s">x</a> master\n<span class="t">Status</span>\n  <span class="h4">%s</span> Total duration\n</html>\n' "$1" "$2" > "$TMP/ci-page.html"; }
# The Actions API, as the CI gate reads it (p0f-68). RUNURL is the run every answer names.
RUNURL="https://github.com/o/app/actions/runs/777"
# run_json <status> <conclusion|null> [head_sha]: a list of the test workflow's runs, shaped like
# GitHub's: one run, with nested objects that have an html_url of their own.
run_json() {
  local c="\"$2\""; [ "$2" != null ] || c=null
  printf '{"total_count":1,"workflow_runs":[{"id":777,"name":"test","head_branch":"ci-scratch/merge-c1","head_sha":"%s","path":".github/workflows/test.yml","event":"push","status":"%s","conclusion":%s,"url":"https://api.github.com/repos/o/app/actions/runs/777","html_url":"%s","jobs_url":"https://api.github.com/repos/o/app/actions/runs/777/jobs","actor":{"login":"x","html_url":"https://github.com/x"},"repository":{"html_url":"https://github.com/o/app"}}]}\n' "${3:-@SHA@}" "$1" "$c" "$RUNURL"
}
no_runs() { printf '{"total_count":0,"workflow_runs":[]}\n'; }
# api_answer <file> <code> [header...] < body
api_answer() { local f="$1" code="$2"; shift 2; { echo "$code"; [ $# -eq 0 ] || printf '%s\n' "$@"; echo; cat; } > "$f"; }
api_default() { run_json "$1" "$2" | api_answer "$TMP/api-default" 200 "x-ratelimit-remaining: 50" "x-ratelimit-reset: $(( $(date +%s) + 3000 ))"; }
# api_next <code> [header...] < body: the next answer in the queue
api_next() { local n; mkdir -p "$TMP/api-queue"; n=$(( $(ls "$TMP/api-queue" | wc -l) + 1 )); api_answer "$TMP/api-queue/$n" "$@"; }
api_calls() { [ -f "$TMP/api-calls" ] && wc -l < "$TMP/api-calls" | tr -d ' ' || echo 0; }
polls()     { [ -f "$TMP/slept" ] && awk '$1 >= 60' "$TMP/slept" | wc -l | tr -d ' ' || echo 0; }
jitters()   { [ -f "$TMP/slept" ] && awk '$1 < 60' "$TMP/slept" | wc -l | tr -d ' ' || echo 0; }
ci_branch_gone() { ! git --git-dir="$ORIGIN" rev-parse -q --verify "refs/heads/ci-scratch/merge-$1" >/dev/null; }
# ci_pushed <commit> <card>: origin got <commit> on ci-scratch/merge-<card> (its post-receive log)
ci_pushed() { grep -q "^[0-9a-f]* $1 refs/heads/ci-scratch/merge-$2\$" "$TMP/received"; }
# hook_master '<sh>': a pre-receive hook on origin that runs <sh> for each pushed ref but the CI
# gate's ci-scratch/ branches; <sh> exits 1 to decline.
hook_master() { printf '#!/bin/sh\nwhile read o n r; do case "$r" in refs/heads/ci-scratch/*) ;; *) %s ;; esac; done\nexit 0\n' "$1" > "$ORIGIN/hooks/pre-receive"; chmod +x "$ORIGIN/hooks/pre-receive"; }

g() { git -C "$APP" "$@"; }
GHURL="git@github.com:o/app.git"
# mkapp: a fresh app repo with an origin, a rival clone, card branch card/c1 (adds c1.txt;
# with $1=conflict it also edits shared.txt), and a decoy repo standing for the closer's cwd.
mkapp() {
  chmod -R u+w "$TMP/ebook-app-wt" 2>/dev/null
  rm -rf "$APP" "$ORIGIN" "$RIVAL" "$TMP/ebook-app-wt" "$DECOY" "$TMP/decoy-origin.git" "$TMP/n" "$TMP/ran" "$TMP/slept" "$TMP/unlock" \
    "$TMP/api-queue" "$TMP/api-calls" "$TMP/received" "$TMP/curled" "$TMP/kill-at-poll" "$TMP/knowledge-repo"
  # origin's URL is GitHub's, as the CI gate needs (p0f-68); git reaches the local $ORIGIN through insteadOf.
  git init -q -b master "$APP" && echo base > "$APP/shared.txt" && g add -A && g commit -qm base \
    && git clone -q --bare "$APP" "$ORIGIN" && g remote add origin "$GHURL" && g config "url.$ORIGIN.insteadOf" "$GHURL" \
    && g fetch -q origin && g branch -q -u origin/master master && git clone -q "$ORIGIN" "$RIVAL" || abort "mkapp"
  printf '#!/bin/sh\ncat >> "%s/received"\n' "$TMP" > "$ORIGIN/hooks/post-receive" && chmod +x "$ORIGIN/hooks/post-receive"
  api_default completed success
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
printf '#!/bin/sh\necho "npm $*" >> "%s/npm.log"\n' "$TMP" > "$TMP/bin/npm"
printf '#!/bin/sh\necho "npx $*" >> "%s/npm.log"\n' "$TMP" > "$TMP/bin/npx"; chmod +x "$TMP/bin/npm" "$TMP/bin/npx"; rm -f "$TMP/npm.log"
check "p0f-68 AC1 default: npm ci, then the pre-check npx tsc --noEmit" bash -c "
  cd '$DECOY'; PATH='$TMP/bin':\$PATH FACTORY_MERGE_INSTALL= '$MC' c1 >/dev/null 2>&1"
check "  the log reads npm ci then npx tsc --noEmit, and never npm test" equal "$(tr '\n' '|' < "$TMP/npm.log")" "npm ci|npx tsc --noEmit|"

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
hook_master "echo x >> '$TMP/hook'; exit 1"; rm -f "$TMP/hook"
check "a hook declines every push: exit 6 within 60 s" within 60 bash -c "cd '$DECOY'; '$MC' c1 --suite '$SUITE' >'$TMP/out' 2>&1; [ \$? -eq 6 ]"
check "  it tried exactly 3 times"                equal "$(wc -l < "$TMP/hook" | tr -d ' ')" 3
check "  p0f-68: one CI run gated all 3 tries of the one merge commit" equal "$(api_calls)" 1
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
hook_master "n=0; [ -f '$TMP/hook' ] && n=\$(wc -l < '$TMP/hook'); echo x >> '$TMP/hook'; [ \"\$n\" -ge 1 ] || exit 1"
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
slept()   { jitters; }                                          # the retries' sleeps, not the CI gate's waits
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
hook_master 'echo "protected branch: master requires review" >&2; exit 1'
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
  [ \$(awk '\$1 < 60' '$TMP/slept' | wc -l) -eq 4 ] && awk '\$1 < 60 && (\$1 < 0.1 || \$1 > 2.1) { bad = 1 } END { exit bad }' '$TMP/slept'"
check "  p0f-68: each of the 5 merge commits had its own CI run" bash -c '[ "$(sed -n "s/.*head_sha=\([0-9a-f]*\).*/\1/p" "$1" | sort -u | wc -l | tr -d " ")" = 5 ]' _ "$TMP/api-calls"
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
hook_master "n=0; [ -f '$TMP/hook' ] && n=\$(wc -l < '$TMP/hook'); echo x >> '$TMP/hook'; [ \"\$n\" -ge 1 ] || exit 1"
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
check "  it holds the merge commit pushed, main, that it merged, and the merge's CI run" equal "$(cat "$TMP/result" 2>/dev/null)" "$(origin_master) master merged $RUNURL"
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

# --- m5: the branch head's CI run (--ci); p0f-68: a --suite needs none, it is only a pre-check ------------
# gor <args>: merge-card.sh itself ($MCR), with the fake curl and npm, from the decoy repo
gor() { local got=0; (cd "$DECOY" && PATH="$TMP/fakebin:$PATH" "$MCR" "$@") >"$TMP/out" 2>&1 || got=$?; return $got; }
gorcode() { local want="$1" got=0; shift; gor "$@" || got=$?; [ "$got" -eq "$want" ]; }
no_merge_wt() { test ! -e "$M"; }
mkapp; mksuite 0; rival_push other.txt x; ORIGIN0="$(origin_master)"
check "p0f-68 AC1 --suite with no CI run of the head: a pre-check, merged, exit 0" gorcode 0 c1 --suite "$SUITE"
check "  the pre-check ran once, and the CI gate passed the merge commit" bash -c '[ "$1" = 1 ] && grep -qF "head_sha=$2" "$3"' _ "$(runs)" "$(origin_master)" "$TMP/api-calls"
check "  merged"                                         origin_has c1.txt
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
check "p0f-68 AC1 with --ci, main moved during the suite: re-merged, and CI gates the new merge, exit 0" gorcode 0 c1 --suite "$SUITE" --ci "$CIURL"
check "  the card and the rival's commit are on origin"  bash -c 'git --git-dir="$1" cat-file -e master:c1.txt && git --git-dir="$1" cat-file -e master:race.txt' _ "$ORIGIN"
check "  two merge commits, two CI runs"                 equal "$(sed -n 's/.*head_sha=\([0-9a-f]*\).*/\1/p' "$TMP/api-calls" | sort -u | wc -l | tr -d ' ')" 2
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
# p0f-67.m4: each refusal below is given a card that would merge without it: its branch card/<id> is on
# origin, the head's CI run passed, the suite passes. So the check fails if the refusal goes; a missing
# branch would also exit 1.
# refused_merge <card> <name> <text the message holds>
refused_merge() {
  mkcard "$1"; ci_page "$(g rev-parse "card/$1")" Success
  check "$2" relcode 1 "$1" done --merge --suite "$SUITE" --ci "$CIURL"
  check "  it says: $3"                                says "$3"
  check "  the suite never ran"                         bash -c '[ "$1" = 0 ]' _ "$(runs)"
  check "  nothing pushed to the app"                   nothing_pushed
  check "  the board did not move"                     board_still
}
refused_merge rc-chain "p0f-67.m4 AC1 --merge on a split-code chain card with a branch: refused" "split-code-cards.md"
refused_merge rc-croot "p0f-67.m4 AC2 --merge on the root of a split-code chain: refused" "split-code-cards.md"
refused_merge rc-split "p0f-67.m4 AC3 --merge on a card closed by a split: refused" "split or an accepted limitation"
refused_merge rc-acc "p0f-67.m4 AC3 --merge on a card closed by an accepted limitation: refused" "split or an accepted limitation"
ci_page "$(g rev-parse card/rc1)" Success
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
check "  p0f-68: it ran the pre-check, never npm test, and the closure says so" bash -c 'grep -q "^npx tsc --noEmit" "$1/ran" && ! grep -q "^npm test" "$1/ran" && grep -q "^- Closure:.*ran \`npx tsc --noEmit\` and the schema-copy check on the merge commit" "$2"' _ "$TMP" "$RC"
check "  p0f-68 AC1: the closure names the merge commit's CI run" bash -c 'grep "^- Closure:" "$1" | grep -qF "the full suite passed in CI on it ($2)"' _ "$RC" "$RUNURL"
check "  p0f-68 AC1: the handoff log line names it too" bash -c 'awk "/^## Handoff log/{p=1} p" "$1" | grep "merged card/rc1 as" | grep -qF "$2"' _ "$RC" "$RUNURL"
check "  p0f-68 AC1: the CI branch is gone"           ci_branch_gone rc1
check "  the merge worktree is gone"                  test ! -e "$TMP/ebook-app-wt/a/merge/rc1"
check "  the board checkout is clean"                 test -z "$(git -C "$A" status --porcelain)"
check "  and says what comes next"                    says "cleanup.sh --card rc1"

mkapp; mksuite 0; mkcard rc-again; go rc-again --suite "$SUITE"; MERGED="$(origin_master)"; KR0="$(kr_origin)"
check "p0f-67 AC3 a card already merged: exit 0"      relcode 0 rc-again done --merge
check "  the closure names the merge that brought it in" grep -q "\`$(git --git-dir="$ORIGIN" rev-parse --short "$MERGED")\`" "$A/$BOARD_REL/done/rc-again.md"
check "  in one knowledge-repo commit"                equal "$(git --git-dir="$REMOTE" rev-list --count "$KR0..master")" 1
check "  the closure says no suite ran, not the full suite" bash -c 'grep "^- Closure:" "$1" | grep -q "no suite ran" && ! grep -q "the full suite" "$1"' _ "$A/$BOARD_REL/done/rc-again.md"

# --- p0f-68: a --suite needs no CI run of the head, the merge's own CI run gates it ----------------
mkapp; mksuite 0; mkcard rc-pre; KR0="$(kr_origin)"
check "p0f-68 AC1 release.sh --merge --suite without --ci: merged, exit 0" relcode 0 rc-pre done --merge --suite "$SUITE"
check "  merged, the card in done/"                   bash -c 'git --git-dir="$1" cat-file -e master:rc-pre.txt && [ -f "$2" ]' _ "$ORIGIN" "$A/$BOARD_REL/done/rc-pre.md"
check "  the closure names the pre-check and the merge's CI run" bash -c 'grep "^- Closure:" "$1" | grep -qF "ran \`$2\` on the merge commit, and the full suite passed in CI on it ($3)"' _ "$A/$BOARD_REL/done/rc-pre.md" "$SUITE" "$RUNURL"
mkapp; mksuite 0; mkcard rc-red; KR0="$(kr_origin)"; api_default completed failure
check "p0f-68 AC1 release.sh --merge, the merge's CI run fails: merge-card's exit 5" relcode 5 rc-red done --merge
check "  it names the run"                            says "$RUNURL"
check "  the card stays in review/, nothing pushed, the board unmoved" in_col "$A" review rc-red
check "  ..."                                         nothing_pushed
check "  ..."                                         board_still
g worktree remove --force "$TMP/ebook-app-wt/a/merge/rc-red" 2>/dev/null

# --- round 1 High 2: the branch head's CI run, when one is given ----------------------------------
RCI="$A/$BOARD_REL/done/rc-ci.md"
mkapp; mksuite 0; mkcard rc-ci; KR0="$(kr_origin)"; HEADCI="$(g rev-parse card/rc-ci)"; ci_page "$HEADCI" Success; rm -f "$TMP/curled"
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
check "  the closure names the suite that ran"        bash -c 'grep "^- Closure:" "$1" | grep -qF "ran \`$2\` on the merge commit"' _ "$RCI" "$SUITE"
check "  ... and the CI run"                          bash -c 'grep "^- Closure:" "$1" | grep -qF "$2"' _ "$RCI" "$CIURL"
check "  ... and p0f-68: the merge commit's CI run"   bash -c 'grep "^- Closure:" "$1" | grep -qF "the full suite passed in CI on it ($2)"' _ "$RCI" "$RUNURL"
check "  ... and never that npm test ran on the Mac"  bash -c '! grep -q "npm test" "$1"' _ "$RCI"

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
check "  the page was read once"                         equal "$(grep -vc api.github.com "$TMP/curled")" 1
check "  the closure names the pre-check, the head's run and the merge's" bash -c 'grep "^- Closure:" "$1" | grep -qF "ran \`npx tsc --noEmit\` and the schema-copy check on the merge commit" && grep "^- Closure:" "$1" | grep -qF "$2" && grep "^- Closure:" "$1" | grep -qF "$3"' _ "$A/$BOARD_REL/done/rc-m7.md" "$CIURL" "$RUNURL"
check "m7 AC3 the merge-card.sh header no longer says release.sh keeps a copy" bash -c '! grep -qiE "keeps (its own|a) copy" "$1"' _ "$MCR"

# --- p0f-68: the CI gate. The merge commit goes to ci-scratch/merge-<id>, its run in CI must pass ---
mkapp; mksuite 0; rm -f "$TMP/result"
check "p0f-68 AC1 the merge commit's CI run succeeds: merged, exit 0" code 0 c1 --suite "$SUITE" --result "$TMP/result"
MC1="$(origin_master)"
check "  the merge commit went to ci-scratch/merge-c1 first" ci_pushed "$MC1" c1
check "  ... and the branch is deleted afterwards"     ci_branch_gone c1
check "  it asked the API about the test workflow's run of that very commit" \
  grep -qF "https://api.github.com/repos/o/app/actions/workflows/test.yml/runs?head_sha=$MC1" "$TMP/api-calls"
check "  the run URL is printed"                       says "$RUNURL"
check "  ... and in the --result file"                 equal "$(cut -d' ' -f4 "$TMP/result")" "$RUNURL"
check "  it waited 180 s before its one API call"      equal "$(polls)|$(api_calls)|$(awk '$1 >= 60' "$TMP/slept")" "1|1|180"
check "  no token, no login: curl gets no header or user" bash -c '! grep -qiE -- "(^| )(-H|--header|-u|--user|--oauth2-bearer)( |$)|authorization|token" "$1"' _ "$TMP/curled"
check "  the script has no token and never force-pushes" bash -c '! grep -qiE "authorization|GITHUB_TOKEN|GH_TOKEN" "$1" && ! grep -E "wt push|git push" "$1" | grep -qE -- "--force|push -f|[\" ]\+[^ ]*:"' _ "$MCR"

mkapp; mksuite 0; api_default in_progress null
run_json queued null | api_next 200; run_json in_progress null | api_next 200; run_json completed success | api_next 200
check "p0f-68 AC1 queued, then in progress, then success: merged, exit 0" code 0 c1 --suite "$SUITE"
check "  3 API calls, each after 180 s"                equal "$(api_calls)|$(awk '$1 >= 60' "$TMP/slept" | sort -u)" "3|180"
check "  merged"                                        origin_has c1.txt
mkapp; mksuite 0; no_runs | api_next 200; run_json completed success | api_next 200
check "p0f-68 AC1 no run yet on the first look, then success: exit 0" code 0 c1 --suite "$SUITE"
check "  2 API calls"                                  equal "$(api_calls)" 2

for concl in failure cancelled timed_out; do
  mkapp; mksuite 0; api_default completed "$concl"
  check "p0f-68 AC1 the merge commit's CI run ends $concl: exit 5" code 5 c1 --suite "$SUITE"
  check "  it names the run URL and how it ended"       bash -c 'grep -qF "$2" "$1" && grep -qF "$3" "$1"' _ "$TMP/out" "$RUNURL" "$concl"
  check "  nothing pushed, the merge worktree kept"     bash -c 'test -d "$1" && [ "$2" = "$3" ]' _ "$M" "$ORIGIN0" "$(origin_master)"
  check "  the CI branch is deleted"                    ci_branch_gone c1
  check "  the app and caller are untouched"            untouched
done

mkapp; mksuite 0; api_default in_progress null
check "p0f-68 AC2 a run that never ends: exit 5 after the default 30 min" code 5 c1 --suite "$SUITE"
check "  10 API calls, 180 s apart, 1800 s in all"      equal "$(api_calls)|$(awk '$1 >= 60 { t += $1 } END { print t }' "$TMP/slept")" "10|1800"
check "  it names the run URL and the timeout"          bash -c 'grep -qF "$2" "$1" && grep -qF FACTORY_CI_TIMEOUT "$1"' _ "$TMP/out" "$RUNURL"
check "  nothing pushed, the CI branch deleted"         bash -c '[ "$1" = "$2" ] && ! git --git-dir="$3" rev-parse -q --verify refs/heads/ci-scratch/merge-c1' _ "$ORIGIN0" "$(origin_master)" "$ORIGIN"
mkapp; mksuite 0; api_default in_progress null
FACTORY_CI_TIMEOUT=9 check "p0f-68 AC2 FACTORY_CI_TIMEOUT=9: exit 5 after 9 min, 3 API calls" code 5 c1 --suite "$SUITE"
check "  3 calls, 540 s"                                equal "$(api_calls)|$(awk '$1 >= 60 { t += $1 } END { print t }' "$TMP/slept")" "3|540"
mkapp; mksuite 0; no_runs | api_answer "$TMP/api-default" 200
FACTORY_CI_TIMEOUT=6 check "p0f-68 AC2 no run of the commit ever shows: exit 5" code 5 c1 --suite "$SUITE"
check "  it says no run was found"                      says "no run"
mkapp; mksuite 0; run_json completed success 0000000000000000000000000000000000000000 | api_answer "$TMP/api-default" 200
FACTORY_CI_TIMEOUT=6 check "p0f-68 AC1 a run of another commit is not taken: exit 5, nothing pushed" code 5 c1 --suite "$SUITE"
check "  nothing pushed"                                nothing_pushed
for bad in 0 abc; do
  mkapp; mksuite 0
  FACTORY_CI_TIMEOUT=$bad check "p0f-68 AC2 FACTORY_CI_TIMEOUT=$bad: refused, exit 1, nothing ran" code 1 c1 --suite "$SUITE"
  check "  nothing ran or was pushed"                    bash -c '[ "$1" = 0 ] && [ "$2" = "$3" ]' _ "$(runs)" "$ORIGIN0" "$(origin_master)"
done

mkapp; mksuite 0; rm -f "$TMP/api-default"
check "p0f-68 AC2 the API cannot be reached: refused, exit 7, never pushed untested" code 7 c1 --suite "$SUITE"
check "  3 tries, 180 s apart"                          equal "$(api_calls)|$(awk '$1 >= 60' "$TMP/slept" | sort -u)" "3|180"
check "  it says the API did not answer"                says "Actions API"
check "  nothing pushed, the CI branch deleted"         bash -c '[ "$1" = "$2" ] && ! git --git-dir="$3" rev-parse -q --verify refs/heads/ci-scratch/merge-c1' _ "$ORIGIN0" "$(origin_master)" "$ORIGIN"
mkapp; mksuite 0; echo '{"message":"Not Found"}' | api_answer "$TMP/api-default" 404
check "p0f-68 AC2 the API answers 404 each time: refused, exit 7" code 7 c1 --suite "$SUITE"
check "  it names the HTTP code"                        says "404"
check "  nothing pushed"                                nothing_pushed
mkapp; mksuite 0; echo | api_next down; echo | api_next down
check "p0f-68 AC2 the API is down twice, then answers success: exit 0" code 0 c1 --suite "$SUITE"
check "  merged after 3 calls"                          bash -c '[ "$1" = 3 ] && git --git-dir="$2" cat-file -e master:c1.txt' _ "$(api_calls)" "$ORIGIN"

mkapp; mksuite 0; RESET=$(( $(date +%s) + 600 ))
echo '{"message":"API rate limit exceeded for 1.2.3.4."}' | api_next 403 "X-RateLimit-Limit: 60" "X-RateLimit-Remaining: 0" "X-RateLimit-Reset: $RESET"
check "p0f-68 AC6 a 403 rate-limit answer: it waits for X-RateLimit-Reset, then merges, exit 0" code 0 c1 --suite "$SUITE"
check "  the wait after the 403 lasts until the reset (600 s, give or take)" bash -c 'awk "\$1 >= 60" "$1" | sed -n 2p | awk "{ exit !(\$1 >= 590 && \$1 <= 610) }"' _ "$TMP/slept"
check "  2 API calls in all"                            equal "$(api_calls)" 2
check "  it says it waits for the rate limit"           says "rate limit"
check "  merged"                                        origin_has c1.txt
mkapp; mksuite 0; RESET=$(( $(date +%s) + 3000 ))
echo '{"message":"API rate limit exceeded"}' | api_next 403 "x-ratelimit-remaining: 0" "x-ratelimit-reset: $RESET"
FACTORY_CI_TIMEOUT=10 check "p0f-68 AC6 a reset past the timeout: exit 5, nothing pushed" code 5 c1 --suite "$SUITE"
check "  it names the rate limit and the timeout"       bash -c 'grep -qF "rate limit" "$1" && grep -qF FACTORY_CI_TIMEOUT "$1"' _ "$TMP/out"
check "  1 API call: it did not poll into the limit"     equal "$(api_calls)" 1
mkapp; mksuite 0; RESET=$(( $(date +%s) + 400 ))
run_json in_progress null | api_next 200 "x-ratelimit-remaining: 0" "x-ratelimit-reset: $RESET"
check "p0f-68 AC6 the last call of the hour (remaining 0): the next waits for the reset, exit 0" code 0 c1 --suite "$SUITE"
check "  the second wait lasts until the reset"         bash -c 'awk "\$1 >= 60" "$1" | sed -n 2p | awk "{ exit !(\$1 >= 390 && \$1 <= 410) }"' _ "$TMP/slept"
check "p0f-68 AC6 the poll interval is 180 s, fixed"    grep -qE '^CI_POLL=180( |$)' "$MCR"

mkapp; mksuite 0; git -C "$RIVAL" push -q origin "master:refs/heads/ci-scratch/merge-c1"
check "p0f-68 AC1 a ci-scratch/merge-c1 left by an earlier run: replaced, merged, exit 0" code 0 c1 --suite "$SUITE"
check "  the branch is gone"                            ci_branch_gone c1
mkapp; mksuite 0
printf '#!/bin/sh\nwhile read o n r; do case "$r" in refs/heads/ci-scratch/*) echo "no ci-scratch here" >&2; exit 1 ;; esac; done\nexit 0\n' > "$ORIGIN/hooks/pre-receive"; chmod +x "$ORIGIN/hooks/pre-receive"
check "p0f-68 AC1 origin refuses the CI branch: exit 7, nothing pushed" code 7 c1 --suite "$SUITE"
check "  git's words are shown"                         says "no ci-scratch here"
check "  nothing pushed, no API call"                   bash -c '[ "$1" = 0 ] && [ "$2" = "$3" ]' _ "$(api_calls)" "$ORIGIN0" "$(origin_master)"
mkapp; mksuite 1
check "p0f-68 AC1 the local pre-check fails: exit 5, no CI branch, no API call" code 5 c1 --suite "$SUITE"
check "  nothing went to ci-scratch, no API call"       bash -c '{ [ ! -s "$1" ] || ! grep -q ci-scratch "$1"; } && [ "$2" = 0 ]' _ "$TMP/received" "$(api_calls)"
mkapp; mksuite 0; g remote set-url origin "$ORIGIN"; g config --unset "url.$ORIGIN.insteadOf"; APP0="$(app_state)"
check "p0f-68 AC1 an origin that is not on GitHub: refused, exit 1, nothing done" code 1 c1 --suite "$SUITE"
check "  it says so"                                    says "not a GitHub repository"
check "  nothing ran or was pushed, no worktree"        bash -c '[ "$1" = 0 ] && [ ! -e "$2" ] && [ "$3" = "$4" ]' _ "$(runs)" "$M" "$ORIGIN0" "$(origin_master)"
for u in https://github.com/o/app.git https://github.com/o/app ssh://git@github.com/o/app.git; do
  mkapp; mksuite 0; g remote set-url origin "$u"; g config "url.$ORIGIN.insteadOf" "$u"
  check "p0f-68 AC1 origin $u: the API URL names o/app, exit 0" code 0 c1 --suite "$SUITE"
  check "  ..."                                         grep -qF "https://api.github.com/repos/o/app/actions/workflows/test.yml/runs?" "$TMP/api-calls"
done

# --- p0f-68 round 1 folds ---------------------------------------------------------------------------
# M3, L5: a closer's Ctrl-C (INT) or a kill (TERM) during the wait deletes the CI branch and says so.
# A shell started in the background ignores INT, and bash cannot trap a signal ignored on entry:
# perl gives merge-card.sh the default handlers a closer's terminal gives it.
code_dfl() { local want="$1" got=0; shift
  (cd "$DECOY" && PATH="$TMP/fakebin:$PATH" perl -e '$SIG{INT} = "DEFAULT"; $SIG{TERM} = "DEFAULT"; exec @ARGV or die' "$MC" "$@") >"$TMP/out" 2>&1 || got=$?
  [ "$got" -eq "$want" ]; }
for sig in TERM INT; do
  mkapp; mksuite 0; echo "$sig" > "$TMP/kill-at-poll"
  want=143; [ "$sig" = INT ] && want=130
  check "p0f-68 M3/L5 SIG$sig while it waits for the CI run: exit $want" code_dfl "$want" c1 --suite "$SUITE"
  check "  the CI branch is deleted"                   ci_branch_gone c1
  check "  it was pushed first"                        bash -c 'grep -q "refs/heads/ci-scratch/merge-c1" "$1"' _ "$TMP/received"
  check "  it says it stopped unexpectedly"            says "stopped unexpectedly"
  check "  nothing pushed, the worktree kept"          bash -c 'test -d "$1" && [ "$2" = "$3" ]' _ "$M" "$ORIGIN0" "$(origin_master)"
done
# L6: a success that names no run cannot be the card's evidence: refused, exit 7.
mkapp; mksuite 0
printf '{"total_count":1,"workflow_runs":[{"id":777,"head_sha":"@SHA@","status":"completed","conclusion":"success","repository":{"html_url":"https://github.com/o/app"}}]}\n' | api_answer "$TMP/api-default" 200
check "p0f-68 L6 a success answer with no run URL: refused, exit 7" code 7 c1 --suite "$SUITE"
check "  it says the answer names no run"              says "no run URL"
check "  nothing pushed, the CI branch deleted"        bash -c '[ "$1" = "$2" ] && ! git --git-dir="$3" rev-parse -q --verify refs/heads/ci-scratch/merge-c1' _ "$ORIGIN0" "$(origin_master)" "$ORIGIN"
# M4: the default pre-check is tsc plus the schema-copy check against the sibling knowledge repo
# (dirname of the app)/knowledge-repo, as test/book-schema-copy.test.ts makes it; skipped, saying so, without it.
SCHEMA_KR="$TMP/knowledge-repo/projects/ebook-generator/architecture"
mkapp; mksuite 0
check "p0f-68 M4 default pre-check, no sibling knowledge repo: merged, exit 0" code 0 c1
check "  tsc ran"                                      grep -q "^npx tsc --noEmit" "$TMP/ran"
check "  it says the schema-copy check was skipped, and why" bash -c 'grep -q "schema-copy check" "$1" && grep -q "skipped" "$1" && grep -qF "$2" "$1"' _ "$TMP/out" "$TMP/knowledge-repo"
mkapp; mksuite 0; mkdir -p "$SCHEMA_KR"; echo '{"v":1}' > "$SCHEMA_KR/book-schema.json"
mkdir -p "$RIVAL/src/modules/book-model"; echo '{"v":1}' > "$RIVAL/src/modules/book-model/book-schema.json"; rival_push src/modules/book-model/book-schema.json '{"v":1}'; ORIGIN0="$(origin_master)"
check "p0f-68 M4 the copy matches the sibling's schema: merged, exit 0" code 0 c1
check "  merged"                                        origin_has c1.txt
check "  it says the check passed"                      says "schema-copy check passed"
mkapp; mksuite 0; mkdir -p "$SCHEMA_KR"; echo '{"v":2}' > "$SCHEMA_KR/book-schema.json"
mkdir -p "$RIVAL/src/modules/book-model"; rival_push src/modules/book-model/book-schema.json '{"v":1}'; ORIGIN0="$(origin_master)"
check "p0f-68 M4 the copy differs from the sibling's schema: exit 5" code 5 c1
check "  it names the file to refresh"                  says "src/modules/book-model/book-schema.json"
check "  no CI branch, no API call, nothing pushed"     bash -c '[ "$1" = 0 ] && [ "$2" = "$3" ]' _ "$(api_calls)" "$ORIGIN0" "$(origin_master)"
mkapp; mksuite 0; mkdir -p "$SCHEMA_KR"; echo '{"v":2}' > "$SCHEMA_KR/book-schema.json"
mkdir -p "$RIVAL/src/modules/book-model"; rival_push src/modules/book-model/book-schema.json '{"v":1}'; ORIGIN0="$(origin_master)"
check "p0f-68 M4 a --suite replaces the default pre-check, schema check included: exit 0" code 0 c1 --suite "$SUITE"
check "  merged"                                        origin_has c1.txt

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


# --- p0f-64.m2 -------------------------------------------------------------------------------------
# AC1: a merge worktree made from another knowledge-repo checkout (ebook-app-wt/<other>/merge/<id>)
B="$TMP/ebook-app-wt/b/merge/c1"
mkapp; g worktree add -q --detach "$B" origin/master; cl
check "m2 AC1 another checkout's merge worktree of a live card: live, no finding" bash -c "grep -qF 'live: $B' '$TMP/out'"
check "  and its merge/ is not stray in this checkout"     silent "stray"
check "  no finding"                                        equal "$(findings)" "$BASE"
card_to in-progress done; cl
check "m2 AC1 the card is in done/: an orphan, with advice that can work" bash -c "grep -qF 'orphan: $B' '$TMP/out' && grep -qF 'worktree remove --force' '$TMP/out'"
check "  the advice does not name worktree.sh"              silent "worktree.sh remove c1"
check "  the orphan is the one finding more"                equal "$(findings)" "$((DBASE+1))"
cl --card c1 --apply
check "m2 AC1 --card c1 --apply removes it"                 test ! -e "$B"
check "  without a warning that there is no worktree"        silent "no worktree at"
check "  and the other checkout's merge/ goes with it"       test ! -e "$TMP/ebook-app-wt/b/merge"
check "  no worktree stays registered"                       test "$(g worktree list | wc -l | tr -d ' ')" = 1
cl
check "  the finding is gone"                                equal "$(findings)" "$DBASE"
card_to done in-progress
# a detached worktree of the app repo at an unrelated <dir>/merge/<x> is no merge worktree of any checkout: left alone
U="$TMP/unrelated/merge/foo"
mkapp; g worktree add -q --detach "$U" origin/master; cl
check "m2 L2 a detached worktree at an unrelated <dir>/merge/<x> is not listed as an orphan" silent "orphan: $U"
cl --apply
check "  --apply leaves it alone"                           test -d "$U"
check "  and it stays registered"                            test "$(g worktree list | wc -l | tr -d ' ')" = 2
g worktree remove --force "$U"

# AC2: git itself failing in the tree check is not a clean tree
mkapp
check "m2 AC2 the suite corrupts the index: exit 5, nothing pushed" code 5 c1 --suite 'echo good > c1.txt && grep -q good c1.txt && printf garbage > "$(git rev-parse --git-dir)/index"'
check "  it does not say merged"                            silent "and pushed"
check "  nothing pushed"                                     nothing_pushed
check "  it says git failed"                                 says "git failed"

# AC3: the worktree add makes the worktree, then fails (a post-checkout hook)
mkapp; mksuite 0
printf '#!/bin/sh\nexit 1\n' > "$APP/.git/hooks/post-checkout"; chmod +x "$APP/.git/hooks/post-checkout"
check "m2 AC3 post-checkout hook fails the worktree add: exit 1"  code 1 c1 --suite "$SUITE"
check "  it says so"                                         says "cannot make the merge worktree"
check "  nothing is left: no directory, no registered worktree, no merge/" bash -c '[ ! -e "$1" ] && [ ! -e "$2" ] && [ "$3" = 1 ]' _ "$M" "$(dirname "$M")" "$(g worktree list | wc -l | tr -d ' ')"
check "  nothing pushed, the suite never ran"                bash -c '[ "$1" = "$2" ] && [ "$3" = 0 ]' _ "$ORIGIN0" "$(origin_master)" "$(runs)"
rm -f "$APP/.git/hooks/post-checkout"
check "  a rerun after the cause is gone merges: exit 0"     code 0 c1 --suite "$SUITE"
check "  and the card is on origin"                          origin_has c1.txt

# AC4: the retry waits (X10, X11) and a failed cleaning before a suite run (X32)
export FACTORY_MERGE_JITTER=3; : > "$TMP/jit-all"; JC=""
for i in 1 2 3 4; do
  mkapp; mksuite 0; hook_master "exit 1"; go c1 --suite "$SUITE"
  JC="$JC$(jitters) "; awk '$1 < 60' "$TMP/slept" >> "$TMP/jit-all"
done
export FACTORY_MERGE_JITTER=0
check "m2 AC4 3 declined pushes wait between tries: 2 waits each run" equal "$JC" "2 2 2 2 "
check "  each wait is 0.1 s plus at most FACTORY_MERGE_JITTER s"  bash -c 'awk "\$1 < 0.1 || \$1 > 3.101 { bad = 1 } END { exit bad }" "$1"' _ "$TMP/jit-all"
check "  the random part is there: the 8 waits are not all alike" bash -c '[ "$(sort -u "$1" | wc -l | tr -d " ")" -gt 1 ]' _ "$TMP/jit-all"
mkapp; mksuite 0 other.txt rival; go c1 --suite "$SUITE"
check "m2 AC4 a lost race waits before it merges again (0.1 s with no jitter)" equal "$(jitters):$(awk '$1 < 60' "$TMP/slept")" "1:0.100"

mkapp; printf '*.tmp\nnode_modules\n' >> "$APP/.git/info/exclude"; rm -f "$TMP/hook" "$TMP/ran"
printf '#!/usr/bin/env bash\necho x >> "%s/ran"\nmkdir -p d.tmp && touch d.tmp/f && chmod a-w d.tmp\nexit 0\n' "$TMP" > "$TMP/suite7.sh"; chmod +x "$TMP/suite7.sh"
hook_master "echo x >> '$TMP/hook'; exit 1"
check "m2 AC4 clean cannot remove the first run's files: exit 5 before a second run" code 5 c1 --suite "$TMP/suite7.sh"
check "  the suite ran once"                                 equal "$(runs)" 1
check "  nothing pushed to master"                           nothing_pushed
mkapp; rm -f "$TMP/ran"
printf '#!/usr/bin/env bash\necho x >> "%s/ran"\ntouch "$(git rev-parse --git-dir)/index.lock"\nexit 0\n' "$TMP" > "$TMP/suite8.sh"; chmod +x "$TMP/suite8.sh"
hook_master "exit 1"
check "m2 AC4 reset --hard fails (index locked): exit 5 before a second run" code 5 c1 --suite "$TMP/suite8.sh"
check "  the suite ran once"                                 equal "$(runs)" 1
check "  nothing pushed to master"                           nothing_pushed

# AC6: a suite that catches Ctrl-C and exits 130 (or 143 after a TERM) was stopped, not failed
mkapp
check "m2 AC6 the suite exits 130: exit 7, not the card's fault" code 7 c1 --suite 'exit 130'
check "  it says the suite was interrupted"                   says "interrupted"
check "  its advice does not say to fix the card"             silent "fix card/c1"
check "  nothing pushed, the worktree kept"                   bash -c '[ "$1" = "$2" ] && [ -d "$3" ]' _ "$ORIGIN0" "$(origin_master)" "$M"
mkapp
check "m2 AC6 the suite exits 143: exit 7"                    code 7 c1 --suite 'exit 143'
mkapp
check "m2 AC6 the install exits 130: exit 7"                   bash -c "cd '$DECOY'; FACTORY_MERGE_INSTALL='exit 130' '$MC' c1 --suite true >/dev/null 2>&1; [ \$? -eq 7 ]"
mkapp
check "m2 AC6 any other failing exit stays the card's: exit 5" code 5 c1 --suite 'exit 2'
check "  and says to fix the card"                            says "fix card/c1"

# --- p0f-64.m2.m1: a live merge of a done card; the double-run window; the exit 7 row ------------------
# AC1: a merge that waits (its suite blocks), its card already in done/ (a chain-tip merge), cleanup meanwhile
live_merge() { # live_merge <where>: start merge-card.sh c1 with a suite that waits for $TMP/go-on
  rm -f "$TMP/go-on" "$TMP/ran"
  { echo '#!/usr/bin/env bash'; echo "echo x >> '$TMP/ran'"
    echo "n=0; while [ ! -e '$TMP/go-on' ] && [ \$n -lt 300 ]; do sleep 0.1; n=\$((n+1)); done"; echo "exit 0"; } > "$TMP/suite-wait.sh"
  chmod +x "$TMP/suite-wait.sh"
  ( cd "$DECOY" && exec "$MC" c1 --suite "$TMP/suite-wait.sh" ) >"$TMP/out-live" 2>&1 &
  LIVEPID=$!
  local n=0; while [ ! -e "$TMP/ran" ] && [ "$n" -lt 150 ]; do /bin/sleep 0.2; n=$((n+1)); done
}
wait_live() { touch "$TMP/go-on"; local got=0; wait "$LIVEPID" || got=$?; return $got; }
mkapp; card_to in-progress done; live_merge
cl --apply
check "m2.m1 AC1 cleanup --apply leaves the worktree of a running merge"  test -d "$M"
check "  and says that it is live"                           says "live merge: $M"
check "  it is no finding"                                   equal "$(findings)" "$DBASE"
cl --card c1 --apply
check "m2.m1 AC1 --card c1 --apply leaves it too"            test -d "$M"
check "  the merge ends 0 and the card is on origin"          wait_live
check "  origin has the card"                                origin_has c1.txt
check "  the worktree, its lock and merge/ are gone"          test ! -e "$M" -a ! -e "$M.lock" -a ! -e "$WTR/merge"
card_to done in-progress
# a merge that stops (suite fails) keeps its worktree but not its lock
mkapp; mksuite 1; go c1 --suite "$SUITE"
check "m2.m1 AC1 a merge that stops keeps the worktree, and drops its lock" test -d "$M" -a ! -e "$M.lock"
# a stale lock (a dead pid) protects nothing
mkapp; mksuite 1; go c1 --suite "$SUITE"; card_to in-progress done
( exit 0 ) & DEAD=$!; wait "$DEAD"; mkdir "$M.lock"; echo "$DEAD" > "$M.lock/pid"
cl --apply
check "m2.m1 AC1 a stale lock (dead pid) does not protect: the worktree is removed" test ! -e "$M"
check "  and the stale lock goes with it"                    test ! -e "$M.lock"
card_to done in-progress

# AC2: a second closer's directory appears between the existence check and the mkdir
mkapp; mksuite 0; rm -f "$TMP/mkdir-race"
printf '#!/bin/sh\nlast=""; for a; do last="$a"; done\nif [ -f "%s/mkdir-race" ] && [ "$last" = "%s" ] && [ "$1" != -p ]; then /bin/mkdir -p "$last" && echo other > "$last/theirs"; fi\nexec /bin/mkdir "$@"\n' "$TMP" "$M" > "$TMP/fakebin/mkdir"
chmod +x "$TMP/fakebin/mkdir"; : > "$TMP/mkdir-race"
check "m2.m1 AC2 the directory was made by another closer: exit 1"   code 1 c1 --suite "$SUITE"
check "  it says the directory exists"                       says "already exists"
check "  the other closer's directory and file are untouched" test "$(cat "$M/theirs" 2>/dev/null)" = other
check "  the suite never ran, nothing pushed"                bash -c '[ "$1" = "$2" ] && [ "$3" = 0 ]' _ "$ORIGIN0" "$(origin_master)" "$(runs)"
rm -f "$TMP/mkdir-race" "$TMP/fakebin/mkdir"
# a second closer of the same card, while the first runs: refused, and the first's worktree stays
mkapp; mksuite 0; live_merge
check "m2.m1 AC2 a second merge of the same card while one runs: exit 1" code 1 c1 --suite "$SUITE"
check "  it names the running merge"                         says "already running"
check "  the first one's worktree stays"                     test -d "$M" -a -e "$M.lock"
check "  and the first one still merges: exit 0"             wait_live
check "  the card is on origin"                              origin_has c1.txt

# round 1 H1: merge-card.sh takes over a stale lock (a dead pid) and merges
( exit 0 ) & DEAD=$!; wait "$DEAD"
mkapp; mksuite 0; mkdir -p "$(dirname "$M")" "$M.lock"; echo "$DEAD" > "$M.lock/pid"
check "m2.m1 H1 a stale lock (dead pid) is taken over: exit 0"     code 0 c1 --suite "$SUITE"
check "  the card is on origin"                              origin_has c1.txt
check "  the lock, the worktree and merge/ are gone"         test ! -e "$M.lock" -a ! -e "$M" -a ! -e "$WTR/merge"
# round 1 M2: a lock directory whose pid file is not written yet is a live run for a short grace period
mkapp; mksuite 0; mkdir -p "$M.lock"; sleep 300 & SL=$!
( /bin/sleep 0.5; echo "$SL" > "$M.lock/pid" ) &
check "m2.m1 M2 an empty lock (pid not written yet) is live: exit 1, already running" code 1 c1 --suite "$SUITE"
check "  it names the run"                                   says "already running (pid $SL)"
check "  the lock is still the other run's"                   test "$(cat "$M.lock/pid")" = "$SL"
kill "$SL" 2>/dev/null; wait 2>/dev/null
# round 1 M2: two runs start at once on a stale lock: exactly one holds a lock that survives
for round in 1 2 3; do
  mkapp; mksuite 0; ( exit 0 ) & DEAD=$!; wait "$DEAD"
  rm -f "$TMP/go-on" "$TMP/ran"
  { echo '#!/usr/bin/env bash'; echo "echo x >> '$TMP/ran'"
    echo "n=0; while [ ! -e '$TMP/go-on' ] && [ \$n -lt 300 ]; do /bin/sleep 0.1; n=\$((n+1)); done"; echo "exit 0"; } > "$TMP/suite-wait.sh"
  chmod +x "$TMP/suite-wait.sh"
  mkdir -p "$(dirname "$M")" "$M.lock"; echo "$DEAD" > "$M.lock/pid"
  ( cd "$DECOY" && exec "$MC" c1 --suite "$TMP/suite-wait.sh" ) >"$TMP/out-a" 2>&1 & PA=$!
  ( cd "$DECOY" && exec "$MC" c1 --suite "$TMP/suite-wait.sh" ) >"$TMP/out-b" 2>&1 & PB=$!
  n=0; while [ ! -e "$TMP/ran" ] && [ "$n" -lt 100 ]; do /bin/sleep 0.2; n=$((n+1)); done; /bin/sleep 1
  alive=0; holder=""; for q in "$PA" "$PB"; do if kill -0 "$q" 2>/dev/null; then alive=$((alive+1)); holder="$q"; fi; done
  check "m2.m1 M2 round $round: a double start on a stale lock: one run stays, holding a lock that survives" bash -c '[ "$1" = 1 ] && [ "$(cat "$2/pid")" = "$3" ]' _ "$alive" "$M.lock" "$holder"
  touch "$TMP/go-on"; wait "$PA" "$PB" 2>/dev/null || true
  check "  the survivor merged; the lock is gone"           bash -c '[ ! -e "$1" ] && [ "$(git --git-dir="$2" cat-file -e master:c1.txt 2>&1; echo $?)" = 0 ]' _ "$M.lock" "$ORIGIN"
done
# round 1 M2: another run takes over the stale lock after this one read it: this run must not remove the new lock
mkapp; mksuite 0; ( exit 0 ) & DEAD=$!; wait "$DEAD"; sleep 300 & SL=$!
mkdir -p "$M.lock"; echo "$DEAD" > "$M.lock/pid"; echo "$SL" > "$TMP/take-race"
printf '#!/bin/sh\nlast=""; for a; do last="$a"; done\nif [ -f "%s/take-race" ] && [ "$last" = "%s" ]; then cat "%s/take-race" > "%s/pid"; fi\nexec /bin/mkdir "$@"\n' "$TMP" "$M.lock.take" "$TMP" "$M.lock" > "$TMP/fakebin/mkdir"
chmod +x "$TMP/fakebin/mkdir"
check "m2.m1 M2 a run took the lock over meanwhile: exit 1, already running" code 1 c1 --suite "$SUITE"
check "  it names that run"                                  says "already running (pid $SL)"
check "  and its lock is still there"                        test "$(cat "$M.lock/pid" 2>/dev/null)" = "$SL"
kill "$SL" 2>/dev/null; wait 2>/dev/null; rm -f "$TMP/take-race" "$TMP/fakebin/mkdir" "$M.lock/pid"; rmdir "$M.lock" 2>/dev/null
# round 1 M2: another run is taking over right now (its guard directory is there): this run stops and leaves the lock
mkapp; mksuite 0; ( exit 0 ) & DEAD=$!; wait "$DEAD"
mkdir -p "$M.lock" "$M.lock.take"; echo "$DEAD" > "$M.lock/pid"
check "m2.m1 M2 a takeover in progress by another run: exit 1, nothing touched" code 1 c1 --suite "$SUITE"
check "  it says so"                                         says "taking over a stale lock"
check "  the lock and the guard are untouched"               test "$(cat "$M.lock/pid")" = "$DEAD" -a -d "$M.lock.take"
rmdir "$M.lock.take"; rm -f "$M.lock/pid"; rmdir "$M.lock" "$(dirname "$M")" 2>/dev/null
# round 1 L4: unlock removes the lock only if it holds this run's pid
mkapp; mksuite 0
printf '#!/usr/bin/env bash\nmkdir -p "$(dirname "%s")"; echo 1 > "%s/pid"\nexit 0\n' "$M" "$M.lock" > "$TMP/suite-steal.sh"; chmod +x "$TMP/suite-steal.sh"
check "m2.m1 L4 a lock that holds another pid at the end: the merge still ends 0" code 0 c1 --suite "$TMP/suite-steal.sh"
check "  and it leaves that lock alone"                      test "$(cat "$M.lock/pid" 2>/dev/null)" = 1
rm -f "$M.lock/pid"; rmdir "$M.lock" "$(dirname "$M")" 2>/dev/null
# round 1 L3: "already running" is named in the exit 1 header and in the rule 5 row
check "m2.m1 L3 the exit 1 header of merge-card.sh names it"   bash -c 'sed -n "/^# Exit codes/,/^#   4 /p" "$1" | grep -q "already running"' _ "$MCR"
check "  and the exit 1 row of rule 5"                        bash -c 'grep "^   | exit 1 |" "$1" | grep -q "already running"' _ "$A/factory/standards/split-code-cards.md"

# AC3: the exit 7 row of the rule 5 table
SC="$A/factory/standards/split-code-cards.md"
check "m2.m1 AC3 the exit 7 row names an interrupted install or suite (130, 143)" bash -c 'grep "^   | exit 7 |" "$1" | grep -q "130" && grep "^   | exit 7 |" "$1" | grep -q "143"' _ "$SC"

finish
