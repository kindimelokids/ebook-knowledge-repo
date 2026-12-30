#!/usr/bin/env bash
# Which follow-up cards release.sh --folded may fold, and what split.sh's printed steps say
# about Medium/Low findings (p0f-55-lean-review.m2-gathered, findings 1 and 3).
# Only a product document card's follow-up is folded into a known-issues list; a factory
# card's (phase 0, or a module in factory/ or the router) and a phase 6-8 card's stay cards.
# Usage: factory/scripts/tests/fold-scope.sh      exit 0 = all passed

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"

NOW="$(date +%Y-%m-%dT%H:%M:%S%z)"
mkdir -p "$SEED/kitest"
printf '# Known issues\n\n- fs-p0, fs-fmod, fs-fdir, fs-agents, fs-claude, fs-p6, fs-p8, fs-spec, fs-arch, fs-nophase, fs-near, fs-mixed\n' \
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
make_card todo fs-nophase </dev/null
make_card todo fs-near phase=3 'modules=[factory-notes/x.md, projects/p/AGENTS.md.bak]' </dev/null
make_card todo fs-mixed phase=5 'modules=[projects/ebook-generator/plans/milestones.md, factory/agents/planner.md]' </dev/null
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
for c in fs-p0 fs-fmod fs-fdir fs-agents fs-claude fs-mixed; do
  check "m2 F3 a factory card is not folded: $c"          not_folded "$c"
  check "m2 F3 ... it says why"                            says "factory card"
  check "m2 F3 ... and it stays in todo/"                  in_col "$A" todo "$c"
done
for c in fs-p6 fs-p8; do
  check "m2 F4 a phase 6-8 card is not folded: $c"         not_folded "$c"
  check "m2 F4 ... it says why"                            says "phase"
done
check "m2 F3 one factory card among product cards moves none" not_folded fs-spec fs-p0
check "m2 F3 ... the product card stays in todo/"        in_col "$A" todo fs-spec
check "m2 F3 ... and the checkout is clean"              equal "$(git -C "$A" status --porcelain)" ""
check "m2 F3 product document cards still fold"         fold fs-spec fs-arch fs-nophase fs-near
for c in fs-spec fs-arch fs-nophase fs-near; do
  check "m2 F3 ... $c is in done/"                         in_col "$A" "done" "$c"
done

# Finding 1: split.sh's printed step names the product document card, not "a document".
check "m2 F1 a card that failed round 2 is split"       run "$A" split fs-split slug
check "m2 F1 ... the step names a product document card" says "product document card"
check "m2 F1 ... and a factory document card's cards"    says "factory document card"
check "m2 F1 ... and no longer says 'on a document'"    silent "on a document"

finish
