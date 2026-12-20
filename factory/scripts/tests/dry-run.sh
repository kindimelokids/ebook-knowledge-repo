#!/usr/bin/env bash
# The factory dry run: two sessions on one board, start to finish, in a sandbox.
# Prints what each step really says, for a report to quote. It asserts only the exit
# codes; the detailed checks are in board-scripts.sh and session-identity.sh.
# Usage: factory/scripts/tests/dry-run.sh      exit 0 = every step ended as expected

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"
OLD="$(date -v-3d +%Y-%m-%dT%H:%M:%S%z 2>/dev/null || date -d '3 days ago' +%Y-%m-%dT%H:%M:%S%z)"

review() { printf '## Review\n\n- Reviewer agent: `reviewer-code`\n'; }
review | make_card todo dry-01 repo=ebook-app 'modules=[dry/one]'
review | make_card todo dry-02 repo=ebook-app 'modules=[dry/two]'
review | make_card todo dry-03 repo=ebook-app 'depends_on=[dry-01]'
review | make_card todo dry-04 repo=ebook-app 'modules=[dry/two]'
make_card todo dry-05 </dev/null
make_card in-progress dry-old claimed_by=sess-gone "claimed_at=$OLD" </dev/null
make_card in-progress dry-hand claimed_by=sess-gone </dev/null
build_sandbox

show() { sed -e "s|$TMP|<tmp>|g" -e 's/^/      /' "$TMP/out"; }
step() { # step <expected exit> <session> <what> <script> <args...>
  local want="$1" who="$2" what="$3" got=0; shift 3
  if [ "$who" = A ]; then run "$A" "$@" || got=$?; else run "$B" "$@" || got=$?; fi
  printf '\n[%s] %s\n   $ %s   -> exit %s\n' "$who" "$what" "$*" "$got"; show
  [ "$got" -eq "$want" ] || { printf '   UNEXPECTED: wanted exit %s\n' "$want"; failures=$((failures+1)); }
}
record() { # record <card> <round> <verdict>, by A: fill in the line of the round
  awk -v n="$2" -v v="$3" 'index($0, "- Round " n ": pending") == 1 { $0 = "- Round " n ": today\n\n```\nVERDICT: " v "\n```" } { print }' \
    "$A/$BOARD_REL/review/$1.md" > "$TMP/card" && cp "$TMP/card" "$A/$BOARD_REL/review/$1.md"
  publish "$A" "verdict $1" || abort "record $1"; }

printf '== claiming ==\n'
for who in A B; do
  ( repo="$TMP/$(echo "$who" | tr AB ab)"; r=0
    "$repo/factory/scripts/claim.sh" dry-01 >"$TMP/race.$who" 2>&1 || r=$?; echo "$r" > "$TMP/race.$who.code" ) &
done; wait
win=A; [ "$(cat "$TMP/race.A.code")" = 0 ] || win=B
lose=B; [ "$win" = A ] || lose=A
printf '\n[A+B] both claim dry-01 at the same moment\n   winner -> exit %s\n' "$(cat "$TMP/race.$win.code")"
sed 's/^/      /' "$TMP/race.$win"
printf '   loser -> exit %s\n' "$(cat "$TMP/race.$lose.code")"; sed 's/^/      /' "$TMP/race.$lose"
[ "$(cat "$TMP/race.$win.code")$(cat "$TMP/race.$lose.code")" = 02 ] || failures=$((failures+1))
# The steps below call the winner A.
[ "$win" = A ] || { t="$A"; A="$B"; B="$t"; }
printf '   loser afterwards: %s uncommitted, %s commits ahead of origin\n' \
  "$(git -C "$B" status --porcelain | wc -l | tr -d ' ')" "$(git -C "$B" rev-list --count origin/master..HEAD)"
step 0 B "the loser takes another card"               claim dry-02
step 1 B "a card whose dependency is not done"        claim dry-03
step 2 B "a card that is already taken"               claim dry-01
step 3 A "a card whose module is in use"              claim dry-04
step 1 B "a card that does not exist"                 claim dry-99

printf '\n== a push that fails for another reason ==\n'
before="$(git -C "$B" rev-parse HEAD)"
git -C "$B" remote set-url --push origin "$TMP/nowhere.git"
git -C "$A" pull -q --rebase
step 1 B "no access to the remote"                    release dry-02 todo
git -C "$B" remote set-url --push origin "$REMOTE"; git -C "$B" reset -q --hard "$before"

printf '\n== a push that is rejected, and tried again ==\n'
# The moment before B's claim is pushed, A publishes something else.
printf '#!/bin/sh\nunset GIT_DIR\nrm -- "$0"\ngit -C "%s" pull -q --rebase && git -C "%s" commit -q --allow-empty -m other && git -C "%s" push -q\n' "$A" "$A" "$A" \
  > "$B/.git/hooks/pre-push" && chmod +x "$B/.git/hooks/pre-push"
step 0 B "origin moves while claiming"                claim dry-05

printf '\n== working ==\n'
step 0 A "a worktree for dry-01"                      worktree create dry-01
step 0 B "a worktree for dry-02"                      worktree create dry-02
W1="$TMP/ebook-app-wt/$(basename "$A")/dry-01"; W2="$TMP/ebook-app-wt/$(basename "$B")/dry-02"
echo one > "$W1/one.txt"
printf '\n   dry-02 sees dry-01'"'"'s file: %s\n' "$([ -e "$W2/one.txt" ] && echo yes || echo no)"
step 1 A "removing a worktree with uncommitted work"  worktree remove dry-01
step 1 A "review, with the work not committed"        release dry-01 review
git -C "$W1" add -A && git -C "$W1" commit -qm "dry-01: one"

printf '\n== moves that are refused ==\n'
step 1 A "done, straight from in-progress"            release dry-01 "done"
step 1 A "somebody else's card"                       release dry-02 todo
step 1 A "blocked, with no reason"                    release dry-01 blocked
step 1 A "blocked, because of a review"               release dry-01 blocked --external -m "round 2 failed"
step 1 A "a column that does not exist"               release dry-01 finished

printf '\n== the review loop ==\n'
step 0 A "round 1"                                    release dry-01 review
step 1 A "done, with no verdict"                      release dry-01 "done"
record dry-01 1 FAIL
step 0 A "round 1 failed"                             release dry-01 in-progress
step 0 A "round 2"                                    release dry-01 review
record dry-01 2 PASS
git -C "$APP" merge -q card/dry-01
step 0 A "round 2 passed, branch merged"              release dry-01 "done"

printf '\n== cleaning up ==\n'
step 0 A "report only"                                cleanup --card dry-01
printf '\n   worktree still there: %s\n' "$([ -d "$W1" ] && echo yes || echo no)"
step 0 A "and for real"                               cleanup --card dry-01 --apply
printf '\n   worktree still there: %s · card/dry-01 still there: %s\n' "$([ -d "$W1" ] && echo yes || echo no)" \
  "$(git -C "$APP" show-ref --quiet refs/heads/card/dry-01 && echo yes || echo no)"
step 0 A "once more"                                  cleanup --card dry-01
step 0 B "the dependency is done now"                 claim dry-03
step 0 A "the old claims"                             cleanup
step 1 A "breaking a live claim"                      release dry-02 todo --force-stale -m "looks idle"
step 0 A "breaking a stale one"                       release dry-old todo --force-stale -m "session is gone"
printf '\n   on the card: %s\n' "$(grep 'STALE CLAIM' "$A/$BOARD_REL/todo/dry-old.md")"

printf '\n%s unexpected step(s)\n' "$failures"
[ "$failures" -eq 0 ]
