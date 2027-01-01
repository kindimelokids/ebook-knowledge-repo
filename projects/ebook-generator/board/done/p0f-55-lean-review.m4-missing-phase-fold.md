---
id: p0f-55-lean-review.m4-missing-phase-fold
title: "release.sh --folded refuses a card with no phase: line, and board-scripts.sh's fold fixtures carry a phase"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/release.sh, factory/scripts/tests/board-scripts.sh, factory/scripts/tests/fold-scope.sh, factory/INDEX.md, factory/standards/definition-of-done.md, factory/standards/claim-protocol.md]
depends_on: [p0f-55-lean-review.m3-gathered, p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules, p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings]
milestone: side
repo: knowledge-repo
severity: Low
source: review of p0f-55-lean-review.m2-gathered round 1, finding 3 (the part p0f-55-lean-review.m3-gathered could not close)
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2027-01-02T03:37:58+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-55-lean-review.m4-missing-phase-fold — fold refuses a card with no phase

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Finding 3 (Low) of `p0f-55-lean-review.m2-gathered` round 1, verbatim in part: "`fold_refusal` accepts anything it does
not refuse. If `phase:` is missing, [...] the card folds whenever its modules are not factory ones. INDEX:82 says only
phase 1-5 cards fold." `p0f-55-lean-review.m3-gathered` closed every other case (quoted, CRLF, `<0-8>`, `.//factory`,
`.claude/`). A missing `phase:` still folds, because `board-scripts.sh`'s p0f-56 fold fixtures (`make_card todo fold-1`
and the rest, no `phase=`) rely on it, and `board-scripts.sh` was held by `p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules`.
Reproduction: `fold-scope.sh`'s `fs-nophase` card (no `phase:`, `modules: []`) is folded by `release.sh --folded`; so is
a card whose `phase:` is empty or only a comment (`fm_get` reads both as `''`; round 1 of m3, Low 2).

## Acceptance criteria

- [ ] AC1 — `release.sh --folded` refuses a card with no `phase:` line, an empty `phase:`, or a `phase:` holding only a
  comment (`phase: # TBD`), saying its phase is not 1-5; `fold-scope.sh`'s `fs-nophase` moves to the refused set, new
  fixtures `fs-empty` (`phase:`) and `fs-comment` (`phase: # TBD`), both `modules: []`, join it, and the checks fail
  without the fix.
- [ ] AC2 — `board-scripts.sh`'s p0f-56 fold fixtures carry `phase=2` (or another 1-5 phase), and `board-scripts.sh` passes.
- [ ] AC3 — The shared refusal string in `factory/INDEX.md`'s `release.sh` row, `definition-of-done.md` §The three
  closures and `claim-protocol.md` §Releasing a card names a missing phase too, and `fold-scope.sh`'s m3 AC5 check
  greps the new string; `release.sh`'s header and `fold_refusal` comment agree.
- [ ] AC4 — `fold-scope.sh`, `board-scripts.sh`, `any-tool.sh`, `known-issues-rule.sh` and `pending-rule.sh` pass under
  `/bin/bash` 3.2; every changed document ≤300 lines with an exact INDEX.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p0f-55-lean-review.m3-gathered.md` | Pre-flight AC3 row and handoff: why this part was left |
| `factory/scripts/release.sh` | `fold_refusal` |
| `factory/scripts/tests/fold-scope.sh`, `factory/scripts/tests/board-scripts.sh` (§p0f-56 fixtures, around line 194) | the checks |

## Out of scope

- Every other case of finding 3: closed by `p0f-55-lean-review.m3-gathered`.

## Pre-flight

Tests written and committed first (1d3a4aba): `fold-scope.sh` failed 12 checks, then 0 after the fix.
Under `/bin/bash` 3.2, one at a time: `fold-scope.sh` 0 failures, `board-scripts.sh` 0 failures, `any-tool.sh`,
`known-issues-rule.sh`, `pending-rule.sh` all ok. `definition-of-done.md` 300 lines, `claim-protocol.md` 273,
`INDEX.md` 123; INDEXes unchanged (only a sentence edited).

| AC | Evidence | Met |
|---|---|---|
| AC1 | `fold_refusal` has a `''` case saying "not 1-5"; `fs-nophase` (no phase), new `fs-empty` (`phase:`) and `fs-comment` (`phase: # TBD`), all `modules: []`, are in the refused set (3 checks each); 12 checks failed before the fix | yes |
| AC2 | `board-scripts.sh`: `fold-1 fold-2 fold-3 fold-nl fold-x1 fold-x10`, `fold-claimed` and the `rb-/rs-/ro-` cards carry `phase=2`; 0 failures | yes |
| AC3 | `INDEX.md`, `definition-of-done.md`, `claim-protocol.md` now say "any card whose `phase:` is missing, empty or not 1-5"; `fold-scope.sh` m3 AC5 greps that string; `release.sh` header and `fold_refusal` comment changed to match | yes |
| AC4 | the five scripts pass under `/bin/bash` 3.2 (above); documents within 300 lines | yes |

- Mutant: drop the `''` case in `fold_refusal` (the pre-fix code) -> the 12 checks of `fs-nophase`, `fs-empty`, `fs-comment` and the AC5 greps fail.
- Mutant: the `''` message without "not 1-5" -> 4 `fold-scope.sh` checks fail ("it says why"), restored.
- Mutant: remove `phase=2` from the `board-scripts.sh` fold fixtures -> not run (11 minute script); the refusal is the same code path `fs-nophase` kills.

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: 2027-01-02

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| – | – | – | No Critical or High findings | – |

Notes:
- AC1 holds: the `''` case in `fold_refusal` (release.sh:66) refuses a missing, empty or comment-only phase.
- AC3 holds: the header, function comment and three docs say "missing, empty or not 1-5"; the m3 AC5 greps pass.
- Odd phase forms behave correctly: 0, 6, 12, 2.0, 02, 2#x, empty and comment-only refused; `2 # note`, `phase:2`, quoted, trailing space, 1 and 5 allowed. CRLF on the phase line alone is handled; a whole-file CRLF card is refused (fails safe).
- Todo dry-run: no todo card has a missing phase, so nothing is wrongly refused.
- Mutants on fold-scope.sh: `''` refusal no-op 10 failures; CR strip removed 9; phase 0 guard 4. A fourth mutant did not run (malformed sed). The baseline's one failure comes from the scratch copy lacking AGENTS.md.
````

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: filed from `p0f-55-lean-review.m3-gathered` AC3: the missing-phase case
  needs an edit to `board-scripts.sh`, outside that card's modules and held by an in-flight card.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: m3 round 1 Lows 2-3: AC1 covers an empty or comment-only `phase:`;
  `depends_on` adds `p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings` (holds `board-scripts.sh`).
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). missing/empty/comment phase refused by --folded; tests, docs and fixtures agree
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS
