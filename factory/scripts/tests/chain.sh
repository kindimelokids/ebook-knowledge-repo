#!/usr/bin/env bash
# Regression tests for chain.sh and the chain guard in claim.sh (p0f-61).
# Runs the real scripts against a throwaway board, a throwaway app repo and a throwaway
# bare origin for it; never touches this checkout, the real app repo or any remote.
# Usage: factory/scripts/tests/chain.sh      exit 0 = all passed

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"
unset FACTORY_APP_MAIN

NOW="$(date +%Y-%m-%dT%H:%M:%S%z)"
verdict() { printf '## Review\n\n```\nVERDICT: %s\n\n| # | Severity |\n```\n' "$1"; }
round() { printf -- '- Round %s: 2026-12-20\n\n' "$1"; }

# code <col> <id> [parent] [modules] [k=v...]: a code card of a chain
code() {
  local col="$1" id="$2" parent="${3:-}" mods="${4:-core/x}"; shift 4 2>/dev/null || shift $#
  if [ -n "$parent" ]; then make_card "$col" "$id" repo=ebook-app "parent=$parent" "modules=[$mods]" "$@" </dev/null
  else make_card "$col" "$id" repo=ebook-app "modules=[$mods]" "$@" </dev/null; fi
}

# --- the board ------------------------------------------------------------------
# C1: members. Closed r1, r1.f1-a; open r1.f2-b, risk-001-z, risk-001-z.f1-q.
code done  r1
code done  r1.f1-a                  r1
code review r1.f2-b                 r1 core/x claimed_by=me "claimed_at=$NOW"
code todo  risk-001-z               r1.f1-a
code todo  risk-001-z.f1-q          risk-001-z
code todo  r1.m1-later              r1
make_card todo solo repo=ebook-app </dev/null
code done  lonely
make_card done d1 repo=knowledge-repo </dev/null
make_card todo d1.f1-x repo=knowledge-repo parent=d1 </dev/null
# C2: the tip. t1 -> t1.f1-a, t1.f2-b (same commit at first); t1.f3-c is open.
code done t1
code done t1.f1-a  t1
code done t1.f2-b  t1.f1-a
code todo t1.f3-c  t1.f2-b
# C3: two closed branches that diverge. C3b: a closed card with no branch on origin.
code done dv
code done dv.f1-a  dv
code done dv.f2-b  dv
code todo dv.f3-c  dv.f2-b
code done mb
code done mb.f1-a  mb
code todo mb.f2-b  mb.f1-a
# C4: the root is on main already.
code done rm
code done rm.f1-a  rm
code review rm.f2-b rm.f1-a core/x claimed_by=me "claimed_at=$NOW"
# C5: may merge. mm.f2-b is the last open card.
code done mm
code done mm.f1-a  mm
code review mm.f2-b mm core/x claimed_by=me "claimed_at=$NOW"
# C6: the claim guard. Chain cg is open (cg.f2-b waits in todo/), modules core/guard.
code done cg  "" core/guard
code done cg.f1-a cg core/guard
code todo cg.f2-b cg core/guard
make_card todo by-module   repo=ebook-app 'modules=[core/guard, core/other]' </dev/null
make_card todo by-dep      repo=ebook-app 'depends_on=[cg.f1-a]' 'modules=[core/free]' </dev/null
make_card todo by-root-dep repo=ebook-app 'depends_on=[cg]' </dev/null
make_card todo free2       repo=ebook-app 'modules=[core/free2]' </dev/null
make_card todo free        repo=ebook-app 'modules=[core/free]' </dev/null
make_card todo by-followup repo=ebook-app 'modules=[core/fu]' 'depends_on=[cg.m1-x]' </dev/null
make_card todo unmet repo=ebook-app 'depends_on=[r1.f2-b]' </dev/null
make_card done cg.m1-x     repo=ebook-app parent=cg 'modules=[core/guard]' </dev/null
# C7: a chain with every card closed: cm1 not on main, cm2 on main, cm3 no branch left.
for k in cm1 cm2 cm3; do
  code done "$k" "" "core/$k"
  code done "$k.f1-a" "$k" "core/$k"
  make_card todo "dep-$k" repo=ebook-app "depends_on=[$k.f1-a]" </dev/null
  make_card todo "mod-$k" repo=ebook-app "modules=[core/$k]" </dev/null
done
# C9: a closed chain whose branches only another app clone has: fz1 (origin reachable),
# fz2 (origin unreachable), fz3 (the app repo has no origin). Nothing fetched them here.
for k in fz1 fz2 fz3; do
  code done "$k" "" "core/$k"
  code done "$k.f1-a" "$k" "core/$k"
  make_card todo "dep-$k" repo=ebook-app "depends_on=[$k.f1-a]" </dev/null
done
make_card todo plain repo=ebook-app 'modules=[core/plain]' </dev/null
# C10: the tip and the base check also read branches that only origin has.
code done tp
code done tp.f1-a tp
code todo tp.f2-b tp.f1-a
# C8: a chain's open card is not held by its own chain, and a card that is not of the chain is.
code done  oc  "" core/own
code todo  oc.f1-a oc core/own
make_card todo not-oc repo=ebook-app 'modules=[core/own]' </dev/null
# a document card on a chain's module is not a card of a chain (no repo, no branch)
make_card todo doc-on-guard 'modules=[core/guard]' </dev/null
# C11 (p0f-62 AC2): one chain card at a time. ot holds [a, b]: f1-a (in-progress) and f2-b
# (todo) are on disjoint modules. oe: f1-a (review) and f2-b (todo) are both on [].
code done  ot  "" "core/a, core/b"
code in-progress ot.f1-a ot core/a claimed_by=me "claimed_at=$NOW"
code todo  ot.f2-b ot core/b
make_card done oe repo=ebook-app 'modules=[]' </dev/null
make_card review oe.f1-a repo=ebook-app parent=oe 'modules=[]' claimed_by=me "claimed_at=$NOW" </dev/null
make_card todo oe.f2-b repo=ebook-app parent=oe 'modules=[]' </dev/null
# pr (p0f-62 AC3): a closed chain whose root branch is deleted on origin, unmerged
code done pr  "" core/pr
code done pr.f1-a pr core/pr
make_card todo dep-pr repo=ebook-app 'depends_on=[pr.f1-a]' </dev/null
# p0f-61…m1 AC6: a closed chain only origin has, read by a clone whose fetch refspec is narrowed
code done fe "" core/fe
code done fe.f1-a fe core/fe
make_card todo dep-fe repo=ebook-app 'depends_on=[fe.f1-a]' </dev/null
# p0f-61…m1 AC11: a chain with an open card whose root never reached origin
code done np "" core/np
code todo np.f1-a np core/np
# p0f-61…m1 AC5: a card in no chain, claimed after a dangling parent: is put on the board
make_card todo free3 repo=ebook-app 'modules=[core/free3]' </dev/null
# p0f-61…m3: a closed chain only origin has, asked --tip (mt) and --check-base (ib) of
# a clone whose refspec leaves out refs/heads/card/*
for k in mt ib; do
  code done "$k" "" "core/$k"
  code done "$k.f1-a" "$k" "core/$k"
  code todo "$k.f2-b" "$k.f1-a" "core/$k"
done
# AC7: cards to split
for c in to-accept to-split; do
  { printf '## Review\n\n'; round 1; verdict FAIL | sed 1,2d; round 2; verdict FAIL | sed 1,2d; } \
    | make_card review "$c" repo=ebook-app claimed_by=me "claimed_at=$NOW" review_round=2 depth=0 'modules=[core/split]'
done
build_sandbox

# --- the app repo, with an origin ------------------------------------------------
AREMOTE="$TMP/app-remote.git"
git clone -q --bare "$APP" "$AREMOTE" || abort "app remote"
git -C "$APP" remote add origin "$AREMOTE" && git -C "$APP" fetch -q origin || abort "app origin"
git -C "$APP" branch -q --set-upstream-to=origin/master master 2>/dev/null || true
branch() { # branch <id> <from-ref> [no-commit]: card/<id> on origin
  git -C "$APP" checkout -q -B "card/$1" "$2" || abort "branch $1"
  [ -n "${3:-}" ] || { echo "$1" >> "$APP/f-$1.txt"; git -C "$APP" add -A; git -C "$APP" commit -qm "$1"; }
  git -C "$APP" push -q origin "card/$1" || abort "push $1"
  git -C "$APP" checkout -q master
}
sha() { git -C "$APP" rev-parse "refs/heads/card/$1"; }

# t1: t1 -> t1.f1-a -> (t1.f2-b at the same commit)
branch t1 master; branch t1.f1-a card/t1
branch t1.f2-b card/t1.f1-a no-commit
# dv: two closed branches that diverge
branch dv master; branch dv.f1-a card/dv; branch dv.f2-b card/dv
# mb: mb has a branch, mb.f1-a has none
branch mb master
# rm: the root is merged to main; rm.f1-a is above it
branch rm master; branch rm.f1-a card/rm
git -C "$APP" checkout -q master && git -C "$APP" merge -q --ff-only card/rm && git -C "$APP" push -q origin master
# cg: open chain; cm1: closed, not on main; cm2: closed, on main; cm3: no branch
branch cg master; branch cg.f1-a card/cg
branch cm1 master; branch cm1.f1-a card/cm1
branch cm2 master; branch cm2.f1-a card/cm2
git -C "$APP" merge -q --no-edit card/cm2.f1-a && git -C "$APP" push -q origin master
git -C "$APP" fetch -q origin

# run_in <dir> <repo> <script> args: a script, called from another directory
run_in() { local dir="$1" repo="$2" s="$3"; shift 3; (cd "$dir" && "$repo/factory/scripts/$s.sh" "$@") >"$TMP/out" 2>&1; }
exits_in() { local want="$1" got=0; shift; run_in "$@" || got=$?; [ "$got" -eq "$want" ]; }
has() { grep -qxF -- "$1" "$TMP/out"; }
lacks() { ! has "$1"; }
head_before() { git -C "$A" rev-parse HEAD; }

# --- AC1: membership --------------------------------------------------------------
check "AC1 a root lists its chain"                      exits 0 "$A" chain r1
check "AC1 ... the root is named"                       has "root r1"
check "AC1 ... a fix card is a member"                  has "closed r1.f1-a"
check "AC1 ... an open fix card is a member"            has "open r1.f2-b review"
check "AC1 ... a risk card of the chain is a member"    has "open risk-001-z todo"
check "AC1 ... and so is the fix card of the risk card" has "open risk-001-z.f1-q todo"
check "AC1 ... a follow-up (.m) card is not"            lacks "open r1.m1-later todo"
check "AC1 ... and the follow-up is named nowhere"      silent "r1.m1-later"
check "AC1 from a deep card the same chain is found"    exits 0 "$A" chain risk-001-z.f1-q
check "AC1 ... same root"                               has "root r1"
check "AC1 ... same closed card"                        has "closed r1.f1-a"
check "AC1 ... same open card"                          has "open r1.f2-b review"
check "AC1 from a risk card the root is found"          exits 0 "$A" chain risk-001-z
check "AC1 ... same root"                               has "root r1"
check "AC1 a follow-up card is in no chain"             exits 3 "$A" chain r1.m1-later
check "AC1 ... and the message says so"                 says "is not in a split-code chain"
check "AC2 a card nobody split is in no chain"          exits 3 "$A" chain solo
check "AC2 ... and the message says so"                 says "is not in a split-code chain"
check "AC2 a root with no children is in no chain"      exits 3 "$A" chain lonely
check "AC2 a document card's chain is no split-code chain" exits 3 "$A" chain d1.f1-x
check "AC2 ... and the message says why"                says "document card"
check "AC2 an unknown card is an error, not 'no chain'" exits 1 "$A" chain nowhere-at-all
check "AC2 ... and the message names it"                says "nowhere-at-all"
check "AC2 no argument is refused"                      exits 1 "$A" chain
check "AC2 an unknown flag is refused"                  exits 1 "$A" chain --nope r1

# --- AC3: the tip -----------------------------------------------------------------
check "AC3 two closed cards on one commit are no failure" exits 0 "$A" chain --tip t1.f3-c
tip="$(sed -n 1p "$TMP/out")"
check "AC3 ... one branch is printed"                   equal "$(wc -l < "$TMP/out" | tr -d ' ')" 1
check "AC3 ... it is one of the two on that commit"     bash -c 'case "$1" in origin/card/t1.f1-a|origin/card/t1.f2-b) exit 0;; esac; exit 1' _ "$tip"
git -C "$APP" checkout -q card/t1.f2-b && echo more >> "$APP/more.txt" && git -C "$APP" add -A \
  && git -C "$APP" commit -qm more && git -C "$APP" push -q origin card/t1.f2-b && git -C "$APP" checkout -q master
check "AC3 the card that holds all the others is the tip" exits 0 "$A" chain --tip t1.f3-c
check "AC3 ... and is printed as its origin branch"     equal "$(cat "$TMP/out")" "origin/card/t1.f2-b"
check "AC3 the tip does not depend on which card is asked" exits 0 "$A" chain --tip t1
check "AC3 ... same tip"                                equal "$(cat "$TMP/out")" "origin/card/t1.f2-b"
check "AC3 diverging closed branches are refused"       exits 1 "$A" chain --tip dv.f3-c
check "AC3 ... naming the first"                        says "card/dv.f1-a"
check "AC3 ... and the second"                          says "card/dv.f2-b"
check "AC3 a closed card with no branch is refused"     exits 1 "$A" chain --tip mb.f2-b
check "AC3 ... naming it"                               says "card/mb.f1-a"
check "AC3 a card in no chain has no tip"               exits 3 "$A" chain --tip solo

# --- AC4: the base check ----------------------------------------------------------
git -C "$APP" worktree add -q --detach "$TMP/wt-tip" origin/card/t1.f2-b || abort "wt"
git -C "$APP" worktree add -q --detach "$TMP/wt-f1" origin/card/t1.f1-a || abort "wt"
git -C "$APP" worktree add -q --detach "$TMP/wt-master" master || abort "wt"
check "AC4 a base that holds every closed card passes"  exits_in 0 "$TMP/wt-tip" "$A" chain --check-base t1.f3-c
check "AC4 a base short of one closed card fails"       exits_in 2 "$TMP/wt-f1" "$A" chain --check-base t1.f3-c
check "AC4 ... naming the missing branch"               says "origin/card/t1.f2-b"
check "AC4 ... and not one it holds"                    silent "missing origin/card/t1.f1-a"
check "AC4 main holds none, and every one is named"     exits_in 2 "$TMP/wt-master" "$A" chain --check-base t1.f3-c
check "AC4 ... the root"                                has "missing origin/card/t1"
check "AC4 ... the first fix"                           has "missing origin/card/t1.f1-a"
check "AC4 ... the second fix"                          has "missing origin/card/t1.f2-b"
git -C "$APP" worktree add -q --detach "$TMP/wt-rm" origin/card/rm.f1-a || abort "wt"
check "AC4 a root already on main fails the base check" exits_in 2 "$TMP/wt-rm" "$A" chain --check-base rm.f2-b
check "AC4 ... and says so"                             says "root already on main: origin/card/rm"
with_typo() { FACTORY_APP_MAIN=mian "$@"; }
check "AC1m a FACTORY_APP_MAIN naming no branch fails the base check closed" with_typo exits_in 1 "$TMP/wt-rm" "$A" chain --check-base rm.f2-b
check "AC1m ... naming FACTORY_APP_MAIN and its value"  says "FACTORY_APP_MAIN is 'mian'"
check "AC1m ... and never says the base is sound"       silent "ok: HEAD holds"
check "AC1m ... --merged gives no answer either"        with_typo exits 1 "$A" chain --merged cm1.f1-a
check "AC1m ... naming FACTORY_APP_MAIN"                says "FACTORY_APP_MAIN is 'mian'"
check "AC4 a card in no chain has no base check"        exits_in 3 "$TMP/wt-tip" "$A" chain --check-base solo
check "AC4 outside a git checkout it is an error"       exits_in 1 "$TMP" "$A" chain --check-base t1.f3-c

# --- AC5: may merge ---------------------------------------------------------------
check "AC5 the last open card may merge"                exits 0 "$A" chain --may-merge mm.f2-b
check "AC5 a card may not merge while another is open"  exits 2 "$A" chain --may-merge mm.f1-a
check "AC5 ... naming the open card"                    says "mm.f2-b"
check "AC5 open siblings and risk cards stop a merge"   exits 2 "$A" chain --may-merge r1.f2-b
check "AC5 ... naming a risk card"                      says "risk-001-z"
check "AC5 ... and its fix card"                        says "risk-001-z.f1-q"
check "AC5 ... but not the card asking"                 silent "r1.f2-b"
check "AC5 a card in no chain has no merge question"    exits 3 "$A" chain --may-merge solo

# --- AC6: the claim guard ---------------------------------------------------------
h0="$(head_before)"
check "AC6 a card on an open chain's module is held"    exits 3 "$A" claim by-module
check "AC6 ... the message says HELD"                   says "HELD"
check "AC6 ... names the chain"                         says "split-code chain 'cg'"
check "AC6 ... names its open card"                     says "cg.f2-b"
check "AC6 ... and the module"                          says "core/guard"
check "AC6 ... the card stayed in todo/"                in_col "$A" todo by-module
check "AC6 ... nothing was committed"                   equal "$h0" "$(head_before)"
check "AC6 a card that depends on a closed chain card is held" exits 3 "$A" claim by-dep
check "AC6 ... names the chain"                         says "split-code chain 'cg'"
check "AC6 ... and its open card"                       says "cg.f2-b"
check "AC6 ... and the dependency"                      says "cg.f1-a"
check "AC6 ... and stayed in todo/"                     in_col "$A" todo by-dep
check "AC6 the root counts as a closed chain card too"  exits 3 "$A" claim by-root-dep
check "AC6 a document card on the module is held too"   exits 3 "$A" claim doc-on-guard
check "AC6 a follow-up (.m) card is no chain card"      run "$A" claim by-followup
check "AC6 a card not of the chain is held by its open card" exits 3 "$A" claim not-oc
check "AC6 ... naming the chain's open card"            says "oc.f1-a"
check "AC6 the open card of another chain is claimed"   run "$A" claim oc.f1-a
check "AC6 a card on other modules is claimed"          run "$A" claim free
check "AC6 the chain's own open card is claimed"        run "$A" claim cg.f2-b
check "AC6 ... and is in in-progress/"                  in_col "$A" in-progress cg.f2-b
h0t="$(head_before)"
check "AC1m a FACTORY_APP_MAIN naming no branch: the claim fails, not held" with_typo exits 1 "$A" claim dep-cm1
check "AC1m ... naming FACTORY_APP_MAIN"                says "FACTORY_APP_MAIN is 'mian'"
check "AC1m ... the card stayed in todo/"               in_col "$A" todo dep-cm1
check "AC1m ... nothing was committed"                  equal "$h0t" "$(head_before)"
check "AC6 a card with a closed chain, none of it merged, is held" exits 3 "$A" claim dep-cm1
check "AC6 ... says the chain has not merged"           says "has not merged"
check "AC6 ... and to merge it first"                   says "merge it first"
check "AC6 ... and what to do if it cannot be finished" says "reconcile card"
check "AC6 ... and names the root's branch"             says "card/cm1"
check "m4 dependency refusal: leave the chain held, pick a card off its modules" says "leave the chain held and pick a card off the chain's modules"
check "m4 dependency refusal: which card follows what merge-card.sh stopped on" says "which card to file, if any, follows what merge-card.sh stopped on"
check "m4 ... naming rule 5's table"                    says "split-code-cards.md rule 5's table"
check "m4 ... a conflict or a merge-only test failure: a reconcile card" says "a conflict that needs review (exit 4 \"merge conflict\"), or tests that fail only on the merge (exit 5): file a reconcile card (rule 6), naming the failing tests"
check "m4 ... an install or suite failure not the chain's: a bug card" says "an install or suite failure that is not the chain's (exit 5): file a bug card for it"
check "m4 ... both kinds fail: both cards"               says "if both kinds fail, file both, the reconcile card depending on the bug card"
check "m4 ... no right to push main: no card, a HANDOFF note" says "no right to push main (exit 6): file no card: add \`merge waits for someone who may push main\` to the HANDOFF chain line and tell the owner"
check "m4 ... git cannot make the merge commit: no card, a HANDOFF note" says "git could not make the merge commit (exit 4): file no card: add \`merge waits: git cannot make the merge commit\` to the HANDOFF chain line and tell the owner"
check "m4 ... exit 7: run it again, the table's note only after two" says "exit 7: file nothing, run it again; after the same stop twice add \`merge waits: merge-card.sh exit 7\` to the HANDOFF chain line and tell the owner"
check "m4 ... exit 1: fix the cause first, the table's note only after two" says "exit 1: file nothing, fix the cause, then run it again; after the same stop twice add \`merge waits: merge-card.sh exit 1, <the cause>\` to the HANDOFF chain line and tell the owner"
check "m4 ... no longer a reconcile card for every cause" silent "(no right to push main, or a conflict that needs review)"
h0c="$(head_before)"
check "AC6 a closed chain that has not merged holds its modules" exits 3 "$A" claim mod-cm1
check "AC6 ... says to merge it first"                  says "merge it first"
check "AC6 ... names the tip command"                   says "chain.sh --tip cm1"
check "AC6 ... says what to do if the merge cannot be finished" says "leave the chain held"
check "AC6 ... file a reconcile card"                   says "reconcile card"
check "AC6 ... and pick a card off the chain's modules" says "pick a card off the chain's modules"
check "m4 module refusal: which card follows what merge-card.sh stopped on" says "which card to file, if any, follows what merge-card.sh stopped on"
check "m4 ... naming rule 5's table"                    says "split-code-cards.md rule 5's table"
check "m4 ... a conflict or a merge-only test failure: a reconcile card" says "a conflict that needs review (exit 4 \"merge conflict\"), or tests that fail only on the merge (exit 5): file a reconcile card (rule 6), naming the failing tests"
check "m4 ... an install or suite failure not the chain's: a bug card" says "an install or suite failure that is not the chain's (exit 5): file a bug card for it"
check "m4 ... both kinds fail: both cards"               says "if both kinds fail, file both, the reconcile card depending on the bug card"
check "m4 ... no right to push main: no card, a HANDOFF note" says "no right to push main (exit 6): file no card: add \`merge waits for someone who may push main\` to the HANDOFF chain line and tell the owner"
check "m4 ... git cannot make the merge commit: no card, a HANDOFF note" says "git could not make the merge commit (exit 4): file no card: add \`merge waits: git cannot make the merge commit\` to the HANDOFF chain line and tell the owner"
check "m4 ... exit 7: run it again, the table's note only after two" says "exit 7: file nothing, run it again; after the same stop twice add \`merge waits: merge-card.sh exit 7\` to the HANDOFF chain line and tell the owner"
check "m4 ... exit 1: fix the cause first, the table's note only after two" says "exit 1: file nothing, fix the cause, then run it again; after the same stop twice add \`merge waits: merge-card.sh exit 1, <the cause>\` to the HANDOFF chain line and tell the owner"
check "m4 ... no longer a reconcile card for every cause" silent "(no right to push main, or a conflict that needs review)"
check "AC6 ... and stayed in todo/"                     in_col "$A" todo mod-cm1
check "AC6 ... nothing was committed"                   equal "$h0c" "$(head_before)"
check "AC6 a closed chain merged to main frees its modules" run "$A" claim mod-cm2
check "AC6 a closed chain whose branch is gone frees its modules" run "$A" claim mod-cm3
check "AC6 a chain merged to main frees its dependents" run "$A" claim dep-cm2
check "AC6 a chain whose branches are gone frees them"  run "$A" claim dep-cm3
check "AC6 an unmet dependency is still the old refusal" exits 1 "$A" claim unmet
check "AC6 ... and says so"                            says "not done/"


# --- p0f-61 round 1, High 1-2: a chain is merged only when origin shows it ---------------
# The branches are pushed from a second clone, so no ref of them is here until a fetch.
APP2="$TMP/app2"; git clone -q "$AREMOTE" "$APP2" || abort "second app clone"
push2() { # push2 <id> <from-ref>
  git -C "$APP2" fetch -q origin && git -C "$APP2" checkout -q -B "card/$1" "$2" \
    && echo "$1" > "$APP2/g-$1.txt" && git -C "$APP2" add -A && git -C "$APP2" commit -qm "$1" \
    && git -C "$APP2" push -q origin "card/$1" || abort "push2 $1"
}
push2 fz1 origin/master; push2 fz1.f1-a card/fz1
check "FETCH the app clone has not seen the branches"     bash -c '! git -C "$1" rev-parse -q --verify refs/remotes/origin/card/fz1 >/dev/null' _ "$APP"
h0="$(head_before)"
check "FETCH origin reachable: a branch only origin has holds the card" exits 3 "$A" claim dep-fz1
check "FETCH ... because the chain has not merged"        says "has not merged"
check "FETCH ... naming the chain"                        says "split-code chain 'fz1'"
check "FETCH ... and the card stayed in todo/"            in_col "$A" todo dep-fz1
push2 tp origin/master; push2 tp.f1-a card/tp
check "FETCH --tip fetches before it reads the branches"  exits 0 "$A" chain --tip tp.f2-b
check "FETCH ... and finds the tip only origin had"       equal "$(cat "$TMP/out")" "origin/card/tp.f1-a"
push2 fz2 origin/master; push2 fz2.f1-a card/fz2     # after every fetch above: fz2 is not here
good_url="$(git -C "$APP" remote get-url origin)"
git -C "$APP" remote set-url origin "$TMP/no-such-origin.git"
check "FETCH the app clone has never seen fz2"            bash -c '! git -C "$1" rev-parse -q --verify refs/remotes/origin/card/fz2 >/dev/null' _ "$APP"
check "FETCH origin unreachable: the card is held, not claimed" exits 3 "$A" claim dep-fz2
check "FETCH ... and the message names the fetch failure" says "cannot fetch origin"
check "FETCH ... and says the chain has not merged"       says "has not merged"
check "FETCH ... the card stayed in todo/"                in_col "$A" todo dep-fz2
check "FETCH ... nothing was committed"                   equal "$h0" "$(head_before)"
check "FETCH a card that touches no chain needs no origin" run "$A" claim plain
check "AC7f --tip with origin unreachable gives no answer" exits 1 "$A" chain --tip t1.f3-c
check "AC7f ... naming the fetch failure"                 says "cannot fetch origin"
check "AC7f ... and prints no branch"                     silent "origin/card/t1.f2-b"
check "AC7f --check-base with origin unreachable gives no answer" exits_in 1 "$TMP/wt-tip" "$A" chain --check-base t1.f3-c
check "AC7f ... naming the fetch failure"                 says "cannot fetch origin"
check "AC7f ... and never says the base is sound"         silent "ok: HEAD holds"
git -C "$APP" remote set-url origin "$good_url"
push2 fz3 origin/master; push2 fz3.f1-a card/fz3
git -C "$APP" remote remove origin
check "FETCH no origin: the card is held, not claimed"    exits 3 "$A" claim dep-fz3
check "FETCH ... and the message says there is no origin" says "no origin"
check "FETCH ... the card stayed in todo/"                in_col "$A" todo dep-fz3
check "AC7f --tip with no origin gives no answer"         exits 1 "$A" chain --tip t1.f3-c
check "AC7f ... and says there is no origin"              says "no origin"
check "AC7f --check-base with no origin gives no answer"  exits_in 1 "$TMP/wt-tip" "$A" chain --check-base t1.f3-c
check "AC7f ... and says there is no origin"              says "no origin"
git -C "$APP" remote add origin "$good_url" && git -C "$APP" fetch -q origin
check "FETCH origin back: the branch is seen, and holds"  exits 3 "$A" claim dep-fz3

# --- p0f-62 AC2: one chain card at a time ---------------------------------------------------
h0="$(head_before)"
check "AC2b a chain card is held while a sibling is in-progress, on disjoint modules" exits 3 "$A" claim ot.f2-b
check "AC2b ... the message says HELD"                  says "HELD"
check "AC2b ... names the card in flight"               says "ot.f1-a"
check "AC2b ... and the chain"                          says "split-code chain 'ot'"
check "AC2b ... the card stayed in todo/"               in_col "$A" todo ot.f2-b
check "AC2b ... nothing was committed"                  equal "$h0" "$(head_before)"
check "AC2b a chain card is held while a sibling is in review/, both on []" exits 3 "$A" claim oe.f2-b
check "AC2b ... names the card in flight"               says "oe.f1-a"
check "AC2b ... the card stayed in todo/"               in_col "$A" todo oe.f2-b
check "AC2b ... nothing was committed"                  equal "$h0" "$(head_before)"
check "AC2b a card outside the chain is not held by it" run "$A" claim free2

# --- p0f-62 AC3: chain.sh --merged -----------------------------------------------------------
check "AC3m the root is in main: merged"                exits 0 "$A" chain --merged cm2.f1-a
check "AC3m ... said"                                   says "merged"
check "AC3m asked of the root itself"                   exits 0 "$A" chain --merged cm2
check "AC3m the root is not in main: not merged"        exits 2 "$A" chain --merged cm1.f1-a
check "AC3m ... said"                                   says "not merged"
check "AC3m ... naming the root's branch"               says "card/cm1"
check "AC3m no branch of the root on origin: merged"    exits 0 "$A" chain --merged cm3.f1-a
check "AC3m a card in no chain has no merged answer"    exits 3 "$A" chain --merged solo
check "AC3m an unknown card is an error"                exits 1 "$A" chain --merged nowhere-at-all
push2 pr origin/master; push2 pr.f1-a card/pr
git -C "$APP" fetch -q origin
check "AC3m the clone has seen the branch pr"           bash -c 'git -C "$1" rev-parse -q --verify refs/remotes/origin/card/pr >/dev/null' _ "$APP"
git -C "$APP2" push -q origin --delete card/pr card/pr.f1-a || abort "delete pr"
# The claim runs first: a chain.sh --merged run before it would prune card/pr for it.
check "AC3m the claim guard prunes: a deleted root branch frees the card" run "$A" claim dep-pr
check "AC3m a branch deleted on origin is merged: the fetch prunes" exits 0 "$A" chain --merged pr.f1-a
git -C "$APP" remote set-url origin "$TMP/no-such-origin.git"
check "AC3m a failed fetch cannot tell"                 exits 1 "$A" chain --merged cm1.f1-a
check "AC3m ... and says so"                            says "cannot fetch origin"
git -C "$APP" remote set-url origin "$good_url"
git -C "$APP" remote remove origin
check "AC3m no origin cannot tell"                      exits 1 "$A" chain --merged cm1.f1-a
check "AC3m ... and says so"                            says "no origin"
git -C "$APP" remote add origin "$good_url" && git -C "$APP" fetch -q origin
A3SRC="$TMP/a3src"; git init -q -b trunk "$A3SRC" && git -C "$A3SRC" commit -q --allow-empty -m t \
  && git -C "$A3SRC" checkout -q -b card/cm1 && git -C "$A3SRC" commit -q --allow-empty -m c \
  && git -C "$A3SRC" checkout -q trunk && git clone -q --bare "$A3SRC" "$TMP/a3.git" \
  && git clone -q "$TMP/a3.git" "$TMP/app3" && git -C "$TMP/app3" remote set-head origin -d || abort "app3"
with_app3() { FACTORY_APP_ROOT="$TMP/app3" "$@"; }
check "AC3m main not found cannot tell"                 with_app3 exits 1 "$A" chain --merged cm1.f1-a
check "AC3m ... and names FACTORY_APP_MAIN"             says "FACTORY_APP_MAIN"

# --- p0f-61…m1 AC6: a fetch refspec that leaves out refs/heads/card/* --------------------------
git -C "$APP" config remote.origin.fetch '+refs/heads/master:refs/remotes/origin/master'
push2 fe origin/master; push2 fe.f1-a card/fe
check "AC6n the narrowed clone has not seen fe"         bash -c '! git -C "$1" rev-parse -q --verify refs/remotes/origin/card/fe >/dev/null' _ "$APP"
h0="$(head_before)"
check "AC6n a branch only origin has holds the card, whatever the refspec" exits 3 "$A" claim dep-fe
check "AC6n ... naming the chain"                       says "split-code chain 'fe'"
check "AC6n ... and its root's branch, not on main"     says "origin/card/fe is not in"
check "AC6n ... the card stayed in todo/"               in_col "$A" todo dep-fe
check "AC6n ... nothing was committed"                  equal "$h0" "$(head_before)"
check "AC6n --merged does not read it as gone"          exits 2 "$A" chain --merged fe.f1-a
check "AC6n --tip finds the branch too"                 exits 0 "$A" chain --tip fe
check "AC6n ... the closed card's branch"               equal "$(cat "$TMP/out")" "origin/card/fe.f1-a"
git -C "$APP2" push -q origin --delete card/fe card/fe.f1-a || abort "delete fe"
check "AC6n a branch deleted on origin is still seen as gone" exits 0 "$A" chain --merged fe.f1-a
check "AC6n ... and frees the card"                     run "$A" claim dep-fe
git -C "$APP" config remote.origin.fetch '+refs/heads/*:refs/remotes/origin/*'

# --- p0f-61…m1 AC11: --merged and an open chain whose root never reached origin ---------------
check "AC11 an open card, no root branch on origin: not merged" exits 2 "$A" chain --merged np.f1-a
check "AC11 ... said"                                   says "not merged"
check "AC11 ... naming the open card"                   says "np.f1-a"

# --- p0f-61…m3 AC2: --tip and --check-base fetch every branch, whatever the clone's refspec -----
# Nothing before these checks has fetched card/mt or the new commit of card/ib.f1-a, so only the
# fetch of --tip and --check-base themselves can show them (the claim in AC6n fetched card/fe first).
git -C "$APP" config remote.origin.fetch '+refs/heads/master:refs/remotes/origin/master'
push2 ib origin/master; push2 ib.f1-a card/ib
git -C "$APP" fetch -q origin '+refs/heads/*:refs/remotes/origin/*' || abort "fetch ib"
git -C "$APP" worktree add -q --detach "$TMP/wt-ib" origin/card/ib.f1-a || abort "wt-ib"
echo newer > "$APP2/g-ib-newer.txt"; git -C "$APP2" add -A && git -C "$APP2" commit -qm "ib newer" \
  && git -C "$APP2" push -q origin card/ib.f1-a || abort "push2 ib newer"
push2 mt origin/master; push2 mt.f1-a card/mt     # after the full fetch above: mt is not here
check "AC2m the narrowed clone has not seen mt"          bash -c '! git -C "$1" rev-parse -q --verify refs/remotes/origin/card/mt >/dev/null' _ "$APP"
check "AC2m --tip finds a branch no earlier call fetched" exits 0 "$A" chain --tip mt.f2-b
check "AC2m ... the closed card's branch"               equal "$(cat "$TMP/out")" "origin/card/mt.f1-a"
check "AC2m --check-base reads a branch updated on origin since the last fetch" exits_in 2 "$TMP/wt-ib" "$A" chain --check-base ib.f2-b
check "AC2m ... naming the branch the base lacks"       says "missing origin/card/ib.f1-a"
check "AC2m ... and never says the base is sound"       silent "ok: HEAD holds"
git -C "$APP" config remote.origin.fetch '+refs/heads/*:refs/remotes/origin/*'

# --- p0f-61…m3 AC1: a merge-base error is never read as "not on main" ----------------------------
# origin/HEAD points at a branch that origin no longer has (its main was renamed and pruned);
# chain_main returns it without looking, so only chain_in can see the error.
git -C "$APP" symbolic-ref refs/remotes/origin/HEAD refs/remotes/origin/renamed-away || abort "dangling HEAD"
check "AC1b a dangling origin/HEAD fails the base check closed" exits_in 1 "$TMP/wt-tip" "$A" chain --check-base t1.f3-c
check "AC1b ... naming the git question that failed"    says "git cannot tell whether origin/card/t1 is in origin/renamed-away"
check "AC1b ... and never says the base is sound"       silent "ok: HEAD holds"
check "AC1b --merged gives no answer either"            exits 1 "$A" chain --merged cm1.f1-a
check "AC1b ... naming the git question that failed"    says "git cannot tell whether origin/card/cm1 is in origin/renamed-away"
git -C "$APP" symbolic-ref --delete refs/remotes/origin/HEAD || abort "delete dangling HEAD"

# --- p0f-61…m3 AC3: a failed lenient fetch never stops the strict one -----------------------------
# chain_fetch only warns; chain_fetch_or_die, run after it in the same shell, must still fetch and fail.
git -C "$APP" remote set-url origin "$TMP/no-such-origin.git"
not() { ! "$@"; }
lenient_then_strict() {
  FACTORY_APP_ROOT="$APP" bash -c 'source "$1/factory/scripts/lib.sh"; chain_fetch; chain_fetch_or_die "the branches of a chain"' _ "$A" >"$TMP/out" 2>&1
}
check "AC3f a failed chain_fetch does not stop chain_fetch_or_die failing" not lenient_then_strict
check "AC3f ... the lenient fetch warned"               says "WARN could not fetch origin"
check "AC3f ... and the strict one named the failed fetch" says "cannot fetch origin in $APP, so the branches of a chain cannot be read"
git -C "$APP" remote set-url origin "$good_url"

# --- AC7: what split.sh writes -----------------------------------------------------
export FACTORY_SESSION=me
check "AC7 a finding is accepted as a limitation"       run "$A" split --accept to-accept slug
risk="$(basename "$A/$BOARD_REL"/todo/risk-*-slug.md .md)"
check "AC7 the risk card no longer says it gates nothing" bash -c '! grep -q "gates nothing" "$1"' _ "$A/$BOARD_REL/todo/$risk.md"
check "AC7 ... it says the chain's scope stays off main" grep -q "stays off main until this card passes" "$A/$BOARD_REL/todo/$risk.md"
check "AC7 the closing note no longer says nothing waits" bash -c '! grep -q "Nothing waits on this" "$1" "$2"' _ "$A/$BOARD_REL/review/to-accept.md" "$TMP/out"
check "AC7 ... it says the scope stays off main"        grep -q "stays off main until the .risk-. card passes" "$A/$BOARD_REL/review/to-accept.md"
check "AC7 a fix card is not touched by it"             run "$A" split to-split slug
check "AC7 ... and has no such line"                    bash -c '! grep -q "stays off main" "$1"' _ "$A/$BOARD_REL/todo/to-split.f1-slug.md"
unset FACTORY_SESSION

# --- AC8: the index lists it ---------------------------------------------------------
check "AC8 factory/INDEX.md lists chain.sh"             grep -q 'scripts/chain.sh' "$FACTORY_DIR/INDEX.md"

# --- p0f-61…m1 AC2: the exit-code table names every HELD cause ------------------------------
held_has() { grep '^| 3 | `HELD`' "$FACTORY_DIR/standards/claim-protocol.md" | grep -qF -- "$1"; }
check "AC2d the HELD row names a dependency on an unmerged chain" held_has "a dependency on a closed card of a chain that has not merged"
check "AC2d ... and a merge that cannot be seen"        held_has "whose merge cannot be seen (no \`origin\`, or a failed fetch)"

# --- p0f-61…m1 AC5: a dangling parent: stops every claim with modules or depends_on -----------
make_card todo orphan.f1-a repo=ebook-app parent=orphan 'modules=[core/orphan]' </dev/null
cp "$SEED/$BOARD_REL/todo/orphan.f1-a.md" "$A/$BOARD_REL/todo/" && publish "$A" "a dangling parent" || abort "orphan"
h0="$(head_before)"
check "AC5d a dangling parent: stops the claim of a card in no chain" exits 1 "$A" claim free3
check "AC5d ... naming the card"                        says "card 'orphan.f1-a' names parent 'orphan'"
check "AC5d ... the card stayed in todo/"               in_col "$A" todo free3
check "AC5d ... nothing was committed"                  equal "$h0" "$(head_before)"
check "AC5d a card with no modules and no depends_on is claimed" run "$A" claim solo
check "AC5d chain.sh's header states the rule"          grep -q 'dangling parent' "$FACTORY_DIR/scripts/chain.sh"
check "AC5d claim-protocol.md states it"                grep -q 'stops every card declaring a module or a dependency' "$FACTORY_DIR/standards/claim-protocol.md"

finish
