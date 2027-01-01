#!/usr/bin/env bash
# Which follow-up cards release.sh --folded may fold, and what split.sh's printed steps say
# about Medium/Low findings (p0f-55-lean-review.m2-gathered, findings 1 and 3; .m3-gathered, ACs 2-5; .m4-missing-phase-fold).
# Only a product document card's follow-up (phase 1-5) is folded into a known-issues list; a
# factory card's (phase 0, or a module in factory/, .claude/ or the router) and the card of any
# other phase (6-8, '<0-8>', missing, empty or only a comment) stay cards.
# Usage: factory/scripts/tests/fold-scope.sh      exit 0 = all passed

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"

NOW="$(date +%Y-%m-%dT%H:%M:%S%z)"
mkdir -p "$SEED/kitest"
printf '# Known issues\n\n- fs-p0, fs-fmod, fs-fdir, fs-agents, fs-claude, fs-p6, fs-p8, fs-spec, fs-arch, fs-nophase, fs-near, fs-mixed,\n'\
'  fs-empty, fs-comment, fs-tmpl, fs-q0, fs-q6, fs-cr0, fs-cr6, fs-dslash, fs-dotdot, fs-dotclaude, fs-q3, fs-cr3\n' \
  > "$SEED/kitest/known-issues-t.md"
make_card todo fs-p0 phase=0 'modules=[]' </dev/null
make_card todo fs-fmod phase=2 'modules=[factory/standards/review-loop.md]' </dev/null
make_card todo fs-fdir phase=4 'modules=[factory]' </dev/null
make_card todo fs-agents phase=5 'modules=[AGENTS.md]' </dev/null
make_card todo fs-claude phase=5 'modules=[CLAUDE.md]' </dev/null
make_card todo fs-p6 phase=6 'modules=[]' </dev/null
make_card todo fs-p8 phase=8 'modules=[]' </dev/null
make_card todo fs-spec phase=2 'modules=[projects/ebook-generator/specs/features/feature-01.md]' </dev/null
make_card todo fs-arch phase=4 'modules=[]' </dev/null
make_card todo fs-nophase 'modules=[]' </dev/null
make_card todo fs-empty phase= 'modules=[]' </dev/null
make_card todo fs-comment 'phase=# TBD' 'modules=[]' </dev/null
make_card todo fs-near phase=3 'modules=[factory-notes/x.md, projects/p/AGENTS.md.bak]' </dev/null
make_card todo fs-mixed phase=5 'modules=[projects/ebook-generator/plans/milestones.md, factory/agents/planner.md]' </dev/null
make_card todo fs-tmpl 'phase=<0-8>' 'modules=[]' </dev/null
make_card todo fs-q0 'phase="0"' 'modules=[]' </dev/null
make_card todo fs-q6 "phase='6'" 'modules=[]' </dev/null
make_card todo fs-cr0 $'phase=0\r' 'modules=[]' </dev/null
make_card todo fs-cr6 $'phase=6\r' 'modules=[]' </dev/null
make_card todo fs-dslash phase=3 'modules=[.//factory/x.md]' </dev/null
make_card todo fs-dotdot phase=3 'modules=[././factory/x.md]' </dev/null
make_card todo fs-dotclaude phase=3 'modules=[.claude/agents]' </dev/null
make_card todo fs-q3 'phase="3"' 'modules=[projects/ebook-generator/specs/spec.md]' </dev/null
make_card todo fs-cr3 $'phase=3\r' 'modules=[]' </dev/null
twice_failed() {
  printf '## Review\n\n- Round 1: 2026-12-20\n\n```\nVERDICT: FAIL\n\n| # | Severity |\n```\n\n'
  printf -- '- Round 2: 2026-12-20\n\n```\nVERDICT: FAIL\n\n| # | Severity |\n```\n'
}
twice_failed | make_card review fs-split claimed_by=me "claimed_at=$NOW" review_round=2 depth=0 'modules=[core/x]'
build_sandbox
export FACTORY_SESSION=me

KI=kitest/known-issues-t.md
fold() { run "$A" release --folded "$KI" -m "folded into known-issues-t.md" "$@"; }
not_folded() { ! fold "$@"; }
for c in fs-p0 fs-fmod fs-fdir fs-agents fs-claude fs-mixed fs-q0 fs-cr0 fs-dslash fs-dotdot fs-dotclaude; do
  check "m2 F3 a factory card is not folded: $c"          not_folded "$c"
  check "m2 F3 ... it says why"                            says "factory card"
  check "m2 F3 ... and it stays in todo/"                  in_col "$A" todo "$c"
done
for c in fs-p6 fs-p8 fs-q6 fs-cr6; do
  check "m2 F4 a phase 6-8 card is not folded: $c"         not_folded "$c"
  check "m2 F4 ... it says why"                            says "is a phase"
done
# m3 AC3: a filled-in phase folds only if it is 1-5; the template's '<0-8>' is no product phase.
for c in fs-tmpl fs-nophase fs-empty fs-comment; do
  check "m3 AC3 a card with no phase 1-5 is not folded: $c" not_folded "$c"
  check "m3 AC3 ... it says why"                           says "not 1-5"
  check "m3 AC3 ... and it stays in todo/"                 in_col "$A" todo "$c"
done
check "m2 F3 one factory card among product cards moves none" not_folded fs-spec fs-p0
check "m2 F3 ... the product card stays in todo/"        in_col "$A" todo fs-spec
check "m2 F3 ... and the checkout is clean"              equal "$(git -C "$A" status --porcelain)" ""
check "m2 F3 product document cards still fold"         fold fs-spec fs-arch fs-near fs-q3 fs-cr3
for c in fs-spec fs-arch fs-near fs-q3 fs-cr3; do
  check "m2 F3 ... $c is in done/"                         in_col "$A" "done" "$c"
done

# Finding 1: split.sh's printed step names the product document card, not "a document".
check "m2 F1 a card that failed round 2 is split"       run "$A" split fs-split slug
check "m2 F1 ... the step names a product document card" says "product document card"
check "m2 F1 ... and a factory document card's cards"    says "factory document card"
check "m2 F1 ... and no longer says 'on a document'"    silent "on a document"
# m3 AC2: one test everywhere, the card's phase, never "before its code is planned".
check "m3 AC2 ... the step names the Phase 1-5 test"     says "Phase 1-5"
check "m3 AC2 ... and not the time test"                 silent "code is planned"
KR="$FACTORY_DIR/.."
for d in AGENTS.md factory/agents/orchestrator.md factory/standards/review-loop.md; do
  check "m3 AC1-2 $d names the Phase 1-5 test"           grep -qF "Phase 1-5" "$KR/$d"
  check "m3 AC1-2 ... and no 'once/before code is planned' test" \
    eval "! grep -qE '(once|before its) code is planned' '$KR/$d'"
done
# m3 AC5: the three texts that list --folded's refusals use the same words.
REFUSALS='a code card, a factory card (phase 0, or a module in `factory/`, `.claude/`, `AGENTS.md` or `CLAUDE.md`) and any card whose `phase:` is missing, empty or not 1-5'
for d in factory/INDEX.md factory/standards/definition-of-done.md factory/standards/claim-protocol.md; do
  check "m3 AC5 $d names every --folded refusal"         grep -qF "$REFUSALS" "$KR/$d"
done

finish
