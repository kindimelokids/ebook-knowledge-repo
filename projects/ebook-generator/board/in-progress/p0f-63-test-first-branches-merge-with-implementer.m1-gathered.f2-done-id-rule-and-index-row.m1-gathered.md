---
id: p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row.m1-gathered
title: "tests/PENDING id rule: who removes the id of a card that closes by split or accepted limitation, and one wording across implementer.md, definition-of-done.md and reviewer-code.md"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/agents/implementer.md, factory/standards/definition-of-done.md, factory/agents/reviewer-code.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T16:50:21+0530
branch: 
created: 2026-12-30
---

# p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row.m1-gathered — the two gaps round 1 found in the PENDING id rule

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row` passed with a Medium and a Low. Source: review of `p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row` round 1. The findings are the acceptance criteria below, word for word.

Note: `factory/standards/definition-of-done.md` is at exactly 300 lines, so this card must trim wording elsewhere in that file to make room for any line it adds.

## Acceptance criteria

- [ ] AC1 — Medium: factory/agents/implementer.md:48-49, 86-87; factory/standards/definition-of-done.md:270-271. "A done card's id is removed by whichever implementer card next edits the line" names no one for two cases. (a) A line whose only ids are done cards has no open implementer card, so no "next" card exists. (b) A card that closes by SPLIT or ACCEPTED LIMITATION lands in done/ with its id still on the line, and its fix or `risk-` card is not named on that line, so Method 5 does not tell it to edit the line. Concrete failure: Implementer card A splits with `tests/x  A` on its line. `pending-rule.sh` (run on origin/master's PENDING) reports "A, a card in done/" until someone edits the line. The rule gives nobody that job. The same happens if the last card closes and forgets its id. Recovery then needs an ad hoc card, as the LEFTOVERS list in `pending-rule.sh` and the `f1-clean-pending-leftovers` card show.
  - Coordinator direction (owner-delegated 2026-12-30: recommended option): a card that closes by SPLIT or ACCEPTED LIMITATION removes its own id at closing, as any implementer does. A line left with only done ids is cleaned by whichever card next touches `tests/PENDING`, and `pending-rule.sh` failing on origin/master blocks the next merge until then.
- [ ] AC2 — Low: factory/standards/definition-of-done.md:269-271 vs factory/agents/reviewer-code.md:86-90 and implementer.md:49-51. The three files do not word the rule identically. Implementer says "no open id" and "`pending-rule.sh` must pass". Reviewer-code says "no id is left", "tests > 0", "tests unedited" and "`pending-rule.sh` is green". The DoD gate item has none of those four, and shortens "its own criteria's tests" to "its own tests". Concrete failure: A card closes against the DoD gate alone. It never runs `pending-rule.sh` and never reads "tests unedited". Only the reviewer-code walk catches either.
- [ ] AC3 — `bash factory/scripts/tests/any-tool.sh`, `known-issues-rule.sh` and `pending-rule.sh` each exit 0; every edited document is at most 300 lines.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` §Method 5, §Never | AC1, AC2 |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (the implementation gate) | AC1, AC2 |
| `factory/agents/reviewer-code.md` §Test-first card, §Implementation card | AC2 |

## Out of scope

- `pending-rule.sh`, `test-writer.md`, the app, `factory/INDEX.md`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist and `reviewer-spec.md` on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30: filed from round 1 of `p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row` (review-loop.md §Follow-up cards). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
