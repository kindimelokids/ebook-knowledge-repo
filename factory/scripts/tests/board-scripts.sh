#!/usr/bin/env bash
# Regression tests for claim.sh, release.sh, split.sh, worktree.sh, cleanup.sh and
# the check in gate-records.sh.
# Each check is named after the card and criterion it covers.
# Usage: factory/scripts/tests/board-scripts.sh      exit 0 = all passed

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"

NOW="$(date +%Y-%m-%dT%H:%M:%S%z)"
verdict() { printf '## Review\n\n```\nVERDICT: %s\n\n| # | Severity |\n```\n' "$1"; }

# --- seed cards ----------------------------------------------------------------
for n in 1 2 3 4 5 6 7 8; do make_card todo "kr-$n" repo=knowledge-repo </dev/null; done
make_card todo code-1 repo=ebook-app </dev/null
make_card todo code-2 repo=both </dev/null
make_card "done" p1-1 repo=ebook-app </dev/null
make_card in-progress p1-10 repo=ebook-app claimed_by=x "claimed_at=$NOW" </dev/null
make_card todo mod-a repo=ebook-app 'modules=[core/pdf, core/books]' </dev/null
make_card todo mod-b repo=ebook-app 'modules=[ui/forms, core/pdf]' </dev/null
make_card todo mod-c repo=ebook-app 'modules=[core/pdf-extra]' </dev/null
make_card todo mod-d repo=ebook-app 'modules=[core/books]' </dev/null
make_card todo dep 'depends_on=[kr-1]' </dev/null
for c in rounds blocked-verdict ungraded flags dirty dirty-app race push race-x race-y; do make_card todo "$c" </dev/null; done
make_card todo staged </dev/null
for c in link-a link-b link-c; do make_card todo "$c" repo=ebook-app </dev/null; done
make_card todo dirty-code repo=ebook-app </dev/null
printf '## Review\n' | make_card todo walk repo=ebook-app
printf '## Goal\n\nThe script looks for\nVERDICT: PASS\nand `round 2 outcome: SPLIT`.\n\n## Review\n\n- Round 1: pending\n' | make_card review prose claimed_by=me "claimed_at=$NOW"
printf '## Goal\n\n```\n## Review\nVERDICT: PASS\n```\n\n## Review\n\n- Round 1: pending\n' | make_card review fenced claimed_by=me "claimed_at=$NOW"
verdict PASS | make_card review passed claimed_by=me "claimed_at=$NOW"
{ verdict FAIL; verdict PASS; } | make_card review passed-2 claimed_by=me "claimed_at=$NOW"
{ verdict PASS; verdict FAIL; } | make_card review failed-after claimed_by=me "claimed_at=$NOW"
for c in to-split to-accept; do { verdict FAIL; verdict FAIL; } | make_card review "$c" claimed_by=me "claimed_at=$NOW" review_round=2 depth=0 'modules=[core/split, ui/split]'; done
make_card in-progress used-up claimed_by=me "claimed_at=$NOW" review_round=2 </dev/null
printf '## Goal\n\nIt failed with VERDICT: FAIL once.\n' | make_card review not-failed claimed_by=me "claimed_at=$NOW"
# The Review field, filled in exactly as the shipped template says.
awk '/^## Review/{on=1} /^## Handoff log/{on=0} on' "$FACTORY_DIR/templates/task-card.md" \
  | sed -e 's/^<the reviewer.s verdict block.*/VERDICT: PASS/' -e 's/<[^>]*>/2026-12-20/g' \
  | make_card review templated claimed_by=me "claimed_at=$NOW"
# Ways to quote a Review section, none of which is one; and ways to paste a verdict.
quoted() { printf '## Goal\n\n%s\n## Review\nVERDICT: PASS\n%s\n\n## Review\n\n- Round 1: pending\n' "$1" "$2" | make_card review "$3" claimed_by=me "claimed_at=$NOW" review_round=1; }
quoted '~~~' '~~~' q-tilde
quoted '- like this:
  ```' '  ```' q-indent
quoted '````
```' '```
````' q-long
round() { printf -- '- Round %s: 2026-12-20\n\n' "$1"; }
pasted() { make_card review "$1" claimed_by=me "claimed_at=$NOW" "review_round=$2"; }
ev='VERDICT: FAIL

It accepts this card:

```
- Round 2: x
VERDICT: PASS
```'
{ printf '## Review\n\n'; round 1; printf '````\n%s\n````\n' "$ev"; } | pasted ev-fenced 1
{ printf '## Review\n\n'; round 1; printf '%s\n' "$ev"; } | pasted ev-plain 1
{ printf '## Review\n\n'; round 1; printf '```\nVERDICT: FAIL\n\n```sh\nVERDICT: PASS\n```\n'; } | pasted ev-nested 1
{ printf '## Review\n\n'; round 1; printf '```\nVERDICT: FAIL\n\n```\n- Round 2: x\nVERDICT: PASS\n```\n'; } | pasted ev-broken 1
{ printf '## Review\n\n'; round 1; printf '  ```\n  VERDICT: PASS\n  ```\n'; } | pasted p-indent 1
{ printf '## Review\n\n'; round 1; verdict FAIL | sed 1,2d; round 2; verdict PASS | sed 1,2d; } | pasted p-rounds 2
{ printf '## Review\n\n'; round 1; printf '**VERDICT: PASS**\n'; } | pasted p-bold 1
make_card in-progress stamped repo=knowledge-repo claimed_by=x "claimed_at=$NOW" </dev/null
sed -i.bak 's|^branch:$|branch: card/stamped|' "$SEED/$BOARD_REL/in-progress/stamped.md"; rm "$SEED/$BOARD_REL/in-progress/stamped.md.bak"
for c in block-a block-b; do make_card todo "$c" 'modules=
  - core/block   # a list, one item per line
  - "core/other"' </dev/null; done
make_card todo unclosed 'modules=[core/one,
  core/two]' </dev/null
# The ways a block list went wrong: read as empty, or only in part.
make_card todo hold-1 'modules=[core/held]' </dev/null
make_card todo note-first 'modules=
  # what this card edits
  - core/held' </dev/null
make_card todo note-middle 'modules=
  - core/free

  # and
  - core/held' </dev/null
make_card todo dep-note 'depends_on=
  # first
  - kr-1' </dev/null
i=0; for v in '
  [core/held]' '
  - core/free
  core/held' '
  - core/free, core/held
  - [core/x]' '
  - part: core/held' '[core/free] core/held' 'core/free core/held' '
  -core/held' '|
  core/held'; do i=$((i+1)); make_card todo "odd-$i" "modules=$v" </dev/null; done
for c in cap-bold cap-below cap-fence cap-none cap-todo cap-stale; do printf '## Review\n' | make_card todo "$c"; done
for c in no-verdict overlap locked stale-as; do make_card todo "$c" </dev/null; done
build_sandbox

# --- p0f-02: only code cards get a branch --------------------------------------
for n in 1 2 3 4 5 6 7 8; do run "$A" claim "kr-$n" || abort "claim kr-$n"; done
check "02 AC1 a knowledge-repo card gets no branch"     equal "$(field "$A" in-progress kr-1 branch)" ""
run "$A" cleanup --card kr-1
check "02 AC1 ... and is not reported as missing one"   says "findings: 0"
check "02 AC2 an app card is claimed"                   run "$A" claim code-1
check "02 AC2 ... with a branch"                        equal "$(field "$A" in-progress code-1 branch)" "card/code-1"
check "02 AC2 a card in both repos gets a branch"       run "$A" claim code-2
check "02 AC2 ... stamped"                              equal "$(field "$A" in-progress code-2 branch)" "card/code-2"
run "$A" cleanup --card code-1
check "02 AC2 a missing code branch is still reported"  says "code-1 (in-progress/) points at missing branch"
run "$A" cleanup
check "02 AC3 eight claimed research cards, no noise"   silent "kr-"
check "32 AC5 nor for one that was stamped earlier"     silent "stamped (in-progress/)"
mv "$APP" "$APP.away"; run "$A" cleanup --card none
check "32 AC2 no app repo is not a worktree that is gone" silent "worktrees that are gone"
check "32 AC2 ... and not a finding"                    says "findings: 0"
mv "$APP.away" "$APP"

# --- p0f-01: a report changes nothing ------------------------------------------
tree_state() { git -C "$1" rev-parse HEAD; git -C "$1" status --porcelain; shasum < "$1/.git/index"; git -C "$APP" worktree list; }
git -C "$APP" branch card/p1-1
git -C "$APP" worktree add -q -b card/p1-10 "$TMP/ebook-app-wt/p1-10" || abort worktree
git -C "$APP" worktree add -q -b scratch "$TMP/gone" && rm -rf "$TMP/gone"
before="$(tree_state "$B")"
run "$B" cleanup
check "01 AC1 report leaves HEAD, index and tree alone" equal "$before" "$(tree_state "$B")"
check "01 AC2 report says the board is behind"          says "behind origin/master"
check "01 a worktree that is gone is reported"          says "worktrees that are gone"
check "01 AC4 p1-10's worktree does not block p1-1"     says "would delete merged branch card/p1-1"
run "$B" cleanup --card p1-1 --apply
check "01 AC4 ... and --apply deletes the branch"       says "deleted card/p1-1"
check "01 --apply forgets a worktree that is gone"      equal "$(git -C "$APP" worktree list | grep -c "$TMP/gone")" 0

# --- p0f-09: a flag without its value ------------------------------------------
run "$A" claim flags || abort "claim flags"
check "09 AC1 release -m with no value is refused"      refused "$A" release flags blocked -m
check "09 AC1 ... and names the flag"                   says "-m needs"
check "09 AC1 cleanup --card with no value is refused"  refused "$A" cleanup --card
check "09 AC1 ... and names the flag"                   says "--card needs"
check "09 AC1 cleanup --card '' is refused"             refused "$A" cleanup --card ""
check "09 AC1 release --claimed-as with no value"       refused "$A" release flags todo --claimed-as
check "09 AC1 ... and names the flag"                   says "--claimed-as needs"
for s in claim release split worktree; do
  check "09 AC2 $s with no arguments is refused"        refused "$A" "$s"
  check "09 AC2 ... and prints its usage"               says "usage: $s.sh"
done

# --- p0f-06: one module, one card in flight ------------------------------------
check "06 AC4 the first card claims the module"         run "$A" claim mod-a
check "06 AC4 a second card on it is refused, exit 3"   exits 3 "$B" claim mod-b
check "06 AC1 ... naming the card that holds it"        says "mod-a"
check "06 AC1 ... and the card refused"                 says "mod-b"
check "06 AC1 ... and the module"                       says "core/pdf"
check "06 AC3 a dependency refusal is exit 1"           exits 1 "$B" claim dep
check "06 a longer name is a different module"          run "$B" claim mod-c
run "$A" release mod-a review || abort "release mod-a"
check "06 a card in review/ still holds its modules"    exits 3 "$B" claim mod-d
run "$A" release mod-a todo || abort "release mod-a"
check "06 the module is free again after a release"     run "$B" claim mod-d
check "33 AC2 modules written as a block list"          run "$A" claim block-a
check "33 AC2 ... hold the module too"                  exits 3 "$B" claim block-b
check "33 AC2 ... whole, without comment or quotes"     says "module 'core/block',"
check "33 AC2 a list that is not closed is refused"     exits 1 "$B" claim unclosed
check "33 AC2 ... and the field is named"               says "modules"
run "$A" claim hold-1 || abort "claim hold-1"
check "33 AC2 a comment before the first item"          exits 3 "$B" claim note-first
check "33 AC2 a comment and a blank line in between"    exits 3 "$B" claim note-middle
check "33 AC2 a comment in depends_on"                  exits 1 "$B" claim dep-note
check "33 AC2 ... and the open dependency is named"     says "kr-1"
for i in 1 2 3 4 5 6 7 8; do
  check "33 AC2 a list in no known form is refused: $i" exits 1 "$B" claim "odd-$i"
  check "33 AC2 ... and the field is named: $i"         says "'modules'"
done

# --- p0f-15: the artifact is committed before review ----------------------------
run "$A" claim dirty || abort "claim dirty"
mkdir -p "$A/projects/ebook-generator/research"
echo x > "$A/projects/ebook-generator/research/new file.md"
check "15 AC1 an untracked artifact stops the release"  refused "$A" release dirty review
check "15 AC1 ... and is named"                         says "new file.md"
check "15 AC1 ... and the card has not moved"           in_col "$A" in-progress dirty
echo change >> "$A/factory/INDEX.md"
check "15 AC1 a changed file stops it too"              refused "$A" release dirty review
check "15 AC1 ... and is named"                         says "factory/INDEX.md"
check "15 AC3 abandoning works with a messy tree"       run "$A" release dirty todo
check "15 AC3 ... and keeps the mess"                   grep -q '^change$' "$A/factory/INDEX.md"
run "$B" cleanup --card p1-1 # fetches only: B moves the board next
run "$B" claim dirty-app || abort "claim dirty-app"
check "15 claiming works with a messy tree, when behind" run "$A" claim dirty
check "15 ... and keeps the mess"                       grep -q '^change$' "$A/factory/INDEX.md"
check "15 AC2 a code card ignores this repo's mess"     run "$A" claim dirty-code
git -C "$APP" worktree add -q -b card/dirty-code "$TMP/ebook-app-wt/dirty-code" || abort worktree
echo x > "$TMP/ebook-app-wt/dirty-code/app.js"
check "15 AC2 ... but its own worktree must be clean"   refused "$A" release dirty-code review
check "15 AC2 ... and the file is named"                says "app.js"
rm "$TMP/ebook-app-wt/dirty-code/app.js"
check "15 AC2 ... then it is released"                  run "$A" release dirty-code review
git -C "$A" checkout -q -- factory/INDEX.md; rm -rf "$A/projects/ebook-generator/research"
# Round 1: a new file that is already staged stopped the move half-way.
staged() { git -C "$A" diff --cached --name-only; }
echo x > "$A/factory/staged.md"; git -C "$A" add factory/staged.md
check "15 AC3 claiming works with a new file staged"    run "$A" claim staged
check "15 AC3 ... and so does abandoning"               run "$A" release staged todo
check "15 AC3 ... the file is still there, and staged"  equal "$(staged)" "factory/staged.md"
check "15 AC3 ... and in no commit"                     equal "$(git -C "$A" log --oneline -- factory/staged.md)" ""
check "15 AC3 ... and the move is published"            equal "$(git -C "$A" rev-list --count origin/master..HEAD)" 0
git -C "$A" rm -qf --cached factory/staged.md; rm "$A/factory/staged.md"
# Whatever stops the commit, the card must be where it was.
printf '#!/bin/sh\necho "commit hook says no" >&2\nexit 1\n' > "$A/.git/hooks/pre-commit"; chmod +x "$A/.git/hooks/pre-commit"
check "15 a commit that fails stops the claim"          refused "$A" claim staged
check "15 ... with git's own words"                     says "commit hook says no"
check "15 ... and the board as it was"                  equal "$(git -C "$A" status --porcelain)" ""
check "15 ... and stops a release too"                  refused "$A" release dirty todo
check "15 ... and the board as it was"                  equal "$(git -C "$A" status --porcelain)" ""
rm "$A/.git/hooks/pre-commit"

refused_git() { ! git -C "$APP" "$@"; }

# --- p0f-04: two rounds, counted -----------------------------------------------
record() { # record <card> <verdict>: paste a verdict on a card in review/
  local f="$A/$BOARD_REL/review/$1.md"
  { printf '\n'; verdict "$2"; } >> "$f"; publish "$A" "verdict $1" || abort "publish $1"; }
run "$A" claim rounds || abort "claim rounds"
check "04 AC4 round 1 is released"                      run "$A" release rounds review
check "04 AC1 ... and counted on the card"              equal "$(field "$A" review rounds review_round)" 1
record rounds FAIL
check "04 AC4 round 1 FAIL goes back to the author"     run "$A" release rounds in-progress
check "04 AC4 round 2 is released"                      run "$A" release rounds review
check "04 AC3 ... and the card shows round 2"           equal "$(field "$A" review rounds review_round)" 2
record rounds FAIL
check "04 AC2 no third attempt after round 2 FAIL"      refused "$A" release rounds in-progress
check "04 AC2 ... and the message names the split"      says "split.sh rounds"
check "04 a used-up card cannot leave for todo/"        refused "$A" release rounds todo
FACTORY_SESSION=me \
check "04 AC2 a third release to review/ is refused"    refused "$A" release used-up review
check "04 AC2 ... and the message names the split"      says "split.sh used-up"
run "$A" claim blocked-verdict && run "$A" release blocked-verdict review || abort "blocked-verdict"
record blocked-verdict BLOCKED
check "04 a round nobody could grade goes back"         run "$A" release blocked-verdict in-progress
check "04 ... and is not spent"                         equal "$(field "$A" in-progress blocked-verdict review_round)" 0
run "$A" claim ungraded && run "$A" release ungraded review && run "$A" release ungraded todo || abort "ungraded"
check "04 a round abandoned ungraded is not spent"      equal "$(field "$A" todo ungraded review_round)" 0
check "33 AC1 ... and the card says so"                 grep -q 'round 1 has no verdict' "$A/$BOARD_REL/todo/ungraded.md"
run "$A" claim no-verdict && run "$A" release no-verdict review || abort "no-verdict"
check "33 AC1 back to the author needs the verdict"     refused "$A" release no-verdict in-progress
check "33 AC1 ... and says what to do if none exists"   says "VERDICT: BLOCKED"
record no-verdict BLOCKED; run "$A" release no-verdict in-progress || abort "no-verdict back"
check "33 AC1 ... which gives the round back"           equal "$(field "$A" in-progress no-verdict review_round)" 0
run "$A" release no-verdict review && record no-verdict FAIL
check "33 AC1 ... so the first FAIL leaves a fix step"  run "$A" release no-verdict in-progress

# Round 1 of p0f-33: a FAIL that the scripts could not read gave the round back, so
# a card could be graded any number of times.
paste() { # paste <card> <text>: at the end of the Review section
  local f="$A/$BOARD_REL/review/$1.md"
  TEXT="$2" awk '/^## Handoff log/ { print ENVIRON["TEXT"] "\n" } { print }' "$f" > "$TMP/card" && cp "$TMP/card" "$f"
  publish "$A" "paste $1" || abort "paste $1"; }
twice() { # twice <card> <round 1 text> <round 2 text>: up to the end of round 2
  run "$A" claim "$1" && run "$A" release "$1" review || abort "$1"
  paste "$1" "$2"; run "$A" release "$1" in-progress && run "$A" release "$1" review || abort "$1 round 2"
  paste "$1" "$3"; }
no_third() { # no_third <card> <name>
  check "33 AC1 no third round: $2"                     refused "$A" release "$1" in-progress
  check "33 AC1 ... nor through todo/: $2"              refused "$A" release "$1" todo
  check "33 AC1 ... and both stay counted: $2"          equal "$(field "$A" review "$1" review_round)" 2; }
fail='```
VERDICT: FAIL
```'
twice cap-bold "- **Round 1:** today

$fail" "- **Round 2:** today

$fail"
no_third cap-bold "bold round lines"
twice cap-below "- Round 1: below
- Round 2: below

$fail" "$fail"
no_third cap-below "both blocks under the last line"
twice cap-fence '- Round 1: today

```
VERDICT: FAIL

```sh
x
```
```' "- Round 2: today

$fail"
no_third cap-fence "a fence inside the first"
check "33 AC1 ... and the message speaks of fences"     says "fence"
twice cap-none "- Round 1: today

$fail" "- Round 2: pending"
check "33 AC1 a FAIL not pasted yet stops the move"     refused "$A" release cap-none in-progress
check "33 AC1 ... and stays counted"                    equal "$(field "$A" review cap-none review_round)" 2
paste cap-none "$fail"
check "33 AC1 ... then there is no third round"         refused "$A" release cap-none in-progress
check "33 AC1 ... and it can be split"                  run "$A" split cap-none slug
twice cap-todo "- Round 1: today

$fail" "- Round 2: pending"
check "33 AC1 an ungraded round 2 can be abandoned"     run "$A" release cap-todo todo
check "33 AC1 ... with a warning"                       says "round 2 has no verdict"
check "33 AC1 ... and only that round is given back"    equal "$(field "$A" todo cap-todo review_round)" 1
# A BLOCKED from before does not speak for the round after it.
run "$A" claim cap-stale && run "$A" release cap-stale review || abort cap-stale
paste cap-stale '- Round 1: today

VERDICT: BLOCKED'
run "$A" release cap-stale in-progress && run "$A" release cap-stale review || abort "cap-stale again"
check "33 AC1 an old BLOCKED gives back nothing"        refused "$A" release cap-stale in-progress
check "33 AC1 ... and the round stays counted"          equal "$(field "$A" review cap-stale review_round)" 1

# --- p0f-27, p0f-11: what closes a card -----------------------------------------
export FACTORY_SESSION=me
check "27 AC1 a marker in the Goal closes nothing"      refused "$A" release prose "done"
check "27 AC1 ... and the message shows the shape"      says "VERDICT: PASS"
check "27 AC1 a quoted Review section closes nothing"   refused "$A" release fenced "done"
for c in q-tilde q-indent q-long; do
  check "31 AC1 nor does one quoted another way: $c"    refused "$A" release "$c" "done"
done
for c in ev-fenced ev-plain ev-nested ev-broken; do
  check "31 AC2 a PASS quoted as evidence: $c"          refused "$A" release "$c" "done"
done
check "31 AC2 ... more verdicts than rounds is said"    says "quote"
check "31 AC2 the reviewer's own FAIL can go back"      run "$A" release ev-fenced in-progress
check "31 AC3 a verdict indented under its bullet"      run "$A" release p-indent "done"
check "31 AC2 one verdict per round, the last counts"   run "$A" release p-rounds "done"
check "31 AC3 a bold verdict is refused"                refused "$A" release p-bold "done"
check "31 AC3 ... and the message says what to change"  says "nothing else on that line"
check "27 AC2 a pasted PASS block is accepted"          run "$A" release passed "done"
check "27 AC2 FAIL then PASS is accepted"               run "$A" release passed-2 "done"
check "27 the last verdict counts: PASS then FAIL"      refused "$A" release failed-after "done"
check "11 AC1 the filled-in template is accepted"       run "$A" release templated "done"
check "27 a split needs a verdict, not a mention"       refused "$A" split not-failed slug
board_done="$FACTORY_DIR/../projects"
for f in "$board_done"/*/board/done/*.md; do
  [ -f "$f" ] || continue
  closed="$(bash -c 'source "$1"; card_closure "$2"' _ "$FACTORY_DIR/scripts/lib.sh" "$f" 2>/dev/null)"
  [ -n "$closed" ] || check "27 AC2 $(basename "$f") still matches" false
done
check "27 AC2 the cards already in done/ were checked"  same "${closed:+yes}" yes

# --- p0f-28: the printed steps are in the right order ---------------------------
line_of() { grep -nF -m1 -- "$1" "$TMP/out" | cut -d: -f1; }
before_release() { local a r; a="$(line_of "$1")"; r="$(line_of 'release.sh ')"; [ -n "$a" ] && [ -n "$r" ] && [ "$a" -lt "$r" ]; }
check "28 a card that failed round 2 is split"          run "$A" split to-split slug
check "28 AC1 fill in the fix card before the release"  before_release "to-split.f1-slug.md"
check "28 AC1 commit before the release"                before_release "commit"
check "33 AC5 finish the gate before the release"       before_release "definition-of-done.md"
check "33 AC2 a fix card keeps its parent's modules"    equal "$(field "$A" todo to-split.f1-slug modules)" "[core/split, ui/split]"
check "27 AC2 the split marker is accepted"             run "$A" release to-split "done"
check "28 a finding is accepted as a limitation"        run "$A" split --accept to-accept slug
check "28 AC1 fill in the risk card before the release" before_release "risk-"
check "28 AC1 Known gaps comes before the release"      before_release "Known gaps"
risk="$(basename "$A/$BOARD_REL"/todo/risk-*-slug.md .md)"
check "33 AC5 a risk card asks for the severity"        equal "$(field "$A" todo "$risk" severity)" "<Critical | High, as the reviewer graded it>"
for slot in '<finding, verbatim>' '<the exact command or steps' '<what it costs' '<what would change'; do
  check "33 AC5 ... and for $slot"                      grep -qF "$slot" "$A/$BOARD_REL/todo/$risk.md"
done
check "33 AC2 ... and keeps the modules"                equal "$(field "$A" todo "$risk" modules)" "[core/split, ui/split]"
check "27 AC2 the accepted marker is accepted"          run "$A" release to-accept "done"
unset FACTORY_SESSION

# --- p0f-03: the closing order, walked; p0f-30: links out of a worktree ----------
# A session works inside its worktree and calls the scripts as ../knowledge-repo/...,
# so this walk does the same wherever the app repo's CLAUDE.md says so.
worktree_of() { git -C "$APP" worktree list --porcelain | awk -v b="branch refs/heads/card/$1" '/^worktree /{p=substr($0,10)} $0==b{print p}'; }
run "$A" claim walk && run "$A" worktree create walk || abort "walk"
WT="$(worktree_of walk)"; [ -d "$WT" ] || abort "walk has no worktree"; LINK="$WT/../knowledge-repo"
check "30 AC1 the knowledge repo is beside the worktree" test "$LINK" -ef "$A"
mkdir "$WT/.claude"      # git leaves it out: the sandbox app has none
check "30 AC1 a link written for the app repo resolves"  test -d "$WT/.claude/../../knowledge-repo/factory/skills"
echo x > "$WT/app.js"
check "30 uncommitted work is seen through the link"    refused "$LINK" release walk review
check "30 ... and named"                                says "app.js"
git -C "$WT" add -A && git -C "$WT" commit -qm walk || abort "walk commit"
run "$A" cleanup --card walk
check "03 AC3 the worktree is live in in-progress/"     says "(card in in-progress/)"
check "03 AC3 ... and not reported as something to remove" says "findings: 0"
check "30 a release through the link works"             run "$LINK" release walk review
run "$LINK" cleanup --card walk --apply
check "03 AC3 ... and live in review/, even on --apply" test -d "$WT"
check "30 ... seen through the link"                    says "(card in review/)"
record walk PASS
git -C "$APP" merge -q card/walk || abort "walk merge"
check "03 AC2 the card reaches done/"                   run "$A" release walk "done"
run "$LINK" cleanup --card walk --apply
check "03 AC2 cleanup then removes the worktree"        test ! -d "$WT"
check "03 AC2 ... and the branch"                       refused_git show-ref --verify --quiet refs/heads/card/walk
run "$A" cleanup --card walk
check "03 AC2 ... and nothing is left to report"        says "findings: 0"
# Two checkouts: each worktree belongs to the one that made it.
run "$A" claim link-a && run "$A" worktree create link-a || abort "link-a"
run "$B" claim link-b && run "$B" worktree create link-b || abort "link-b"
WA="$(worktree_of link-a)"; WB="$(worktree_of link-b)"
check "30 A's worktree still leads to A"                test "$WA/../knowledge-repo" -ef "$A"
check "30 B's worktree leads to B"                      test "$WB/../knowledge-repo" -ef "$B"
headb="$(git -C "$B" rev-parse HEAD)"
check "30 A claims from inside its worktree"            run "$WA/../knowledge-repo" claim link-c
check "30 ... under its own name"                       same "$(owner "$A" in-progress link-c)" "$(id_in "$A")"
check "30 ... and B's checkout does not move"           equal "$headb" "$(git -C "$B" rev-parse HEAD)"
check "30 a worktree made from its own worktree"        run "$WA/../knowledge-repo" worktree create link-c
check "30 ... stands beside the first"                  same "$(dirname "$(worktree_of link-c)")" "$(dirname "$WA")"
run "$A" cleanup
check "30 AC2 the link is not taken for a worktree"     silent "/knowledge-repo/knowledge-repo"
check "30 the full report sees every checkout's worktrees" says "$WB (card in"
mkdir "$(dirname "$WA")/left over"; run "$A" cleanup
check "30 a directory that is no card's worktree"       says "stray: $(dirname "$WA")/left over"
rmdir "$(dirname "$WA")/left over"
FACTORY_WT_ROOT="$(dirname "$WA")" \
check "30 a directory in use by another checkout"       refused "$B" worktree create link-b2
check "30 ... is refused, naming the variable"          says "FACTORY_WT_ROOT"
check "30 ... and its link is left alone"               test "$WA/../knowledge-repo" -ef "$A"

# --- p0f-05, p0f-16: the indexes ------------------------------------------------
clone drift; D="$TMP/drift"
P="$D/projects/ebook-generator"
run "$D" cleanup
check "16 the shipped indexes have no drift"            silent "drift:"
mkdir -p "$P/plans"; echo x > "$P/plans/plan-feature-01.md"
printf '# INDEX\n\n| # | Path |\n|---|---|\n| 1 | board/ |\n' > "$P/INDEX.md"
run "$D" cleanup
check "05 AC4 a directory nobody lists is reported"     says "plans/ is not listed in"
printf '| 2 | plans/ |\n' >> "$P/INDEX.md"
run "$D" cleanup
check "05 AC4 a directory with files needs an index"    says "plans/ has documents but no INDEX.md"
printf '# INDEX\n\n| File | Lines |\n|---|---|\n| [plan-feature-01.md](plan-feature-01.md) | 9 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "16 AC3 a wrong exact line count is reported"     says "plan-feature-01.md has 1 lines, not 9"
run "$D" cleanup --card none
check "32 AC1 drift is not held against one card"       says "findings: 0"
echo x > "$P/plans/b.md"
printf '# INDEX\n\n| File | Cards |\n|---|---|\n| [plan-feature-01.md](plan-feature-01.md) | 6 |\n\n| File | Lines | Status |\n|---|---|---|\n| [b.md](b.md) | 1 | a \\| b, superseded by [plan-feature-01.md](plan-feature-01.md) |\n| [plan-feature-01.md](plan-feature-01.md) | 7 | 3 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "32 AC3 a count of something else is left alone"  silent "lines, not 6"
check "32 AC3 ... and so is a count in another column"  silent "lines, not 3"
check "32 AC3 the Lines column counts anywhere"         says "plan-feature-01.md has 1 lines, not 7"
check "32 AC3 ... for the document the row lists"       silent "b.md has"
rm "$P/plans/b.md"; echo x > "$P/plans/feature-01.md"
run "$D" cleanup
check "32 AC4 part of a listed name is not listed"      says "feature-01.md is not listed in"
rm "$P/plans/feature-01.md"
mkdir -p "$P/prototypes/pdf" "$P/architecture" "$P/adr"; echo x > "$P/prototypes/pdf/README.md"; echo '{}' > "$P/architecture/book.json"; : > "$P/adr/.gitkeep"
run "$D" cleanup
check "32 AC4 documents in a subdirectory count"        says "prototypes/ has documents but no INDEX.md"
check "32 AC4 ... and so do other kinds of document"    says "architecture/ has documents but no INDEX.md"
check "32 AC4 an empty directory is fine"               silent "adr/ has documents"
rm -r "$P/prototypes" "$P/architecture" "$P/adr"
seq 1 100 > "$P/plans/plan-feature-01.md"
printf '# INDEX\n\n| File | Lines |\n|---|---|\n| [plan-feature-01.md](plan-feature-01.md) | ~95 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "16 AC1 a rounded count within 10% is fine"      silent "plan-feature-01.md has"
sed -i.bak 's/~95/~70/' "$P/plans/INDEX.md"; rm "$P/plans/INDEX.md.bak"
run "$D" cleanup
check "16 AC1 ... and outside it is reported"           says "plan-feature-01.md has 100 lines, not ~70"
echo ': "${FACTORY_BRAND_NEW:-1}"' >> "$D/factory/scripts/worktree.sh"
run "$D" cleanup
check "16 AC3 an undocumented variable is reported"     says "FACTORY_BRAND_NEW"

# --- p0f-17: numbers from the environment ---------------------------------------
# A push target with another history, so every push is a genuine non-fast-forward.
git init -q --bare "$TMP/other.git"
git init -q -b master "$TMP/other" && git -C "$TMP/other" commit -q --allow-empty -m other \
  && git -C "$TMP/other" push -q "$TMP/other.git" master || abort "other remote"
clone stuck; S="$TMP/stuck"; git -C "$S" remote set-url --push origin "$TMP/other.git"
for bad in 4x "" 0 -1 1.5 99999999999999999999; do
  claim_bad() { FACTORY_CLAIM_ATTEMPTS="$bad" run "$S" claim race; }
  within 10 claim_bad; code=$?          # the defect was an endless loop
  check "17 AC1 attempts '$bad' is refused"             equal "$code" 1
  check "17 AC1 ... and named"                          says "FACTORY_CLAIM_ATTEMPTS"
done
claim_4x() { FACTORY_CLAIM_ATTEMPTS=4x run "$S" claim race; }
within 30 claim_4x; code=$?
check "17 AC3 a non-numeric limit terminates"           equal "$code" 1
echo edit >> "$S/factory/INDEX.md"; echo new > "$S/factory/new.md"; git -C "$S" add factory/new.md
claim_2() { FACTORY_CLAIM_ATTEMPTS=2 run "$S" claim race; }
within 30 claim_2; code=$?
check "17 AC2 the limit holds against rejections"       equal "$code" 2
check "17 AC2 ... at exactly that many attempts"        says "rejected 2 times"
check "14 AC2 a real rejection is retried as a race"    says "attempt 1/2"
check "15 undoing a lost claim keeps an edited file"    grep -q '^edit$' "$S/factory/INDEX.md"
check "15 ... and a new one that was staged"            test -f "$S/factory/new.md"
git -C "$S" reset -q; git -C "$S" checkout -q -- factory/INDEX.md; rm "$S/factory/new.md"
for s in "cleanup" "release race todo --force-stale -m x"; do
  FACTORY_STALE_HOURS=4x \
  check "17 AC4 stale hours '4x' is refused by ${s%% *}" refused "$S" $s
  check "17 AC4 ... and named"                          says "FACTORY_STALE_HOURS"
done
FACTORY_STALE_HOURS=08 check "17 a leading zero is fine" run "$S" cleanup --card none

# --- p0f-14: say why a push failed ----------------------------------------------
clone deny; N="$TMP/deny"; before="$(git -C "$N" rev-parse HEAD)"
git -C "$N" remote set-url --push origin "$TMP/nowhere.git"
check "14 AC3 an unreachable push target: exit 1"       exits 1 "$N" claim push
check "14 AC1 ... with git's own words"                 says "does not appear to be a git repository"
check "14 AC1 ... and no retry"                         silent "re-checking the board"
check "14 AC1 ... and the claim undone"                 equal "$before" "$(git -C "$N" rev-parse HEAD)"
git -C "$N" remote set-url --push origin "$REMOTE"
printf '#!/bin/sh\necho "this account is read-only" >&2\nexit 1\n' > "$REMOTE/hooks/pre-receive"; chmod +x "$REMOTE/hooks/pre-receive"
check "14 AC3 a refusing hook: exit 1"                  exits 1 "$N" claim push
check "14 AC1 ... with the remote's own words"          says "this account is read-only"
check "14 AC1 ... and no retry"                         silent "re-checking the board"
check "14 AC4 release reports it too"                   refused "$A" release flags todo
check "14 AC4 ... with the remote's own words"          says "this account is read-only"
rm "$REMOTE/hooks/pre-receive"
git -C "$A" push -q || abort "push after the hook"

touch "$REMOTE/refs/heads/master.lock"
stuck_lock() { FACTORY_CLAIM_ATTEMPTS=2 run "$N" claim locked; }
stuck_lock; code=$?
check "33 AC3 a lock that never goes away: exit 2"      equal "$code" 2
check "33 AC3 ... with git's own words"                 says "master.lock"
rm "$REMOTE/refs/heads/master.lock"
git -C "$N" pull -q --rebase; echo mine >> "$N/CLASH"; git -C "$N" add CLASH && git -C "$N" commit -qm clash && git -C "$N" push -q || abort clash
git -C "$A" pull -q --rebase; echo theirs > "$N/CLASH"; git -C "$N" commit -qam clash2 && git -C "$N" push -q || abort clash2
echo ours > "$A/CLASH"
check "33 AC5 edits that git cannot put back: refused"  refused "$A" claim overlap
check "33 AC5 ... the file is named"                    says "CLASH"
check "33 AC5 ... before the card moves"                in_col "$A" todo overlap
check "33 AC5 ... and the edit is safe"                 test "$(git -C "$A" show stash@{0}:CLASH)" = ours
git -C "$A" reset -q --hard; git -C "$A" stash drop -q
run "$A" claim stale-as || abort stale-as
check "33 AC4 --claimed-as does not break a claim"      refused "$B" release stale-as todo --claimed-as "$(owner "$A" in-progress stale-as)" --force-stale
check "33 AC4 ... and the message names both"           says "--force-stale"

# --- the race itself still has one winner ---------------------------------------
git -C "$B" pull -q --rebase
claim_code() { local r=0; "$1/factory/scripts/claim.sh" "$2" >"$TMP/$3" 2>&1 || r=$?; echo "$r" > "$TMP/$3.code"; }
claim_code "$A" race r1 & claim_code "$B" race r2 & wait
check "RACE one card, two sessions: one winner, one 2"  equal "$(sort "$TMP/r1.code" "$TMP/r2.code" | tr '\n' ' ')" "0 2 "
claim_code "$A" race-x r3 & claim_code "$B" race-y r4 & wait
check "RACE two cards, two sessions: both win"          equal "$(cat "$TMP/r3.code" "$TMP/r4.code" | tr '\n' ' ')" "0 0 "

# --- p0f-29, p0f-35: the records of the gates ------------------------------------
DOD="$FACTORY_DIR/standards/definition-of-done.md"
gates() { printf '%s\n' "$1" > "$TMP/record.md"; "$FACTORY_DIR/scripts/tests/gate-records.sh" "$DOD" "$TMP/record.md" >"$TMP/out" 2>&1; }
not_gates() { ! gates "$1"; }
check "35 AC3 right counts are fine"                    gates "Gates: Research ×3, Design ×2, Spec ×1."
check "35 AC3 a wrong count is found"                   not_gates "Gates: Research ×3, Design ×1."
check "35 AC3 ... and named"                            says "says Design ×1, the standard has ×2"
check "35 AC3 also for a kind with one gate"            not_gates "Gates: Spec ×2, Design ×2."
check "35 AC3 a split gate called clean is found"       not_gates "| **Design** | clean |"
check "35 AC3 a quoted count is not a record"           gates 'It said "Research ×3, Design ×1".'
check "35 AC3 the board agrees with the gates"          "$FACTORY_DIR/scripts/tests/gate-records.sh"

finish
