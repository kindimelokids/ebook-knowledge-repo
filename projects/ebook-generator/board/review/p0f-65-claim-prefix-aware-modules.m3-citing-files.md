---
id: p0f-65-claim-prefix-aware-modules.m3-citing-files
title: "Two live documents still say claim.sh compares exact strings"
phase: 0
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/module-map-choices.md, projects/ebook-generator/plans/feature-02-order.md]
depends_on: []
milestone: side
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T16:29:31+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-65-claim-prefix-aware-modules.m3-citing-files — Two live documents still say claim.sh compares exact strings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: the search of `projects/` and `factory/` for the exact-string rule, `p0f-65-claim-prefix-aware-modules.m2-gathered` AC2. `claim.sh` has compared module entries by prefix since `p0f-65` (2026-12-29); two documents outside that card's modules still reason from the old rule. A planner reading them would think `src/app` must be named whole for a reason that no longer holds.

## Acceptance criteria

- [ ] AC1 — `architecture/module-map-choices.md` A22 (lines 55-58, "a card lists `src/app` whole in `modules:` … since `claim.sh` compares entries as exact strings") gives the reason that holds now: `claim.sh` compares by prefix on whole path segments (`claim-protocol.md` §Module exclusivity), so `src/app` is named whole because one card edits route glue and screens across it, not because of the comparison. The choice itself (A22) is not changed; if the choice needs changing, that is ADR 0013's, not this card's.
- [ ] AC2 — `plans/feature-02-order.md:83` ("which `claim.sh`'s exact match does not compare with `ebook-app/test`") says that the cards named hold `ebook-app/test` by prefix, or is marked as the state before `p0f-65`, whichever the surrounding paragraph needs. A grep for `exact string|exact match|compares exact` over both files returns nothing that describes the current rule.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/module-map-choices.md` §A22 | AC1 |
| `projects/ebook-generator/plans/feature-02-order.md` lines 78-90 | AC2 |
| `factory/standards/claim-protocol.md` §Module exclusivity | the rule as landed |

## Out of scope

- `adr/0011-app-route-split.md` lines 56 and 125: an accepted ADR (2026-12-30) is superseded, never edited; both sentences are dated ("until then", "compared") and true of the time they describe.
- `plans/phase-5-gate.md:153`: the gate packet's own record of a measurement run before `p0f-65`.
- `architecture/known-issues-architecture-part2.md:279`: a review finding quoted word for word.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (for `module-map-choices.md`) and `factory/agents/reviewer-plan.md`'s (for `plans/feature-02-order.md`: module exclusivity, field completeness) on 2026-12-30, 1 item fixed (a sentence in the feature-02-order paragraph that read "none of the two may run beside ... while the other holds" was reworded). Card fields and `modules:` of the two files unchanged; no card or ADR edited.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `architecture/module-map-choices.md` lines 57-62: `src/app` named whole "because one card edits route glue and screens across it"; the exact-string rule is stated as the old second reason; since `p0f-65` it compares by prefix on whole path segments, cited to `claim-protocol.md` §Module exclusivity (link resolves: `../../../factory/standards/claim-protocol.md`). The A22 choice is unchanged; ADR 0013 named for a narrower one. | yes |
| AC2 | `plans/feature-02-order.md` lines 83-90: the two one-file cards hold `ebook-app/test` by prefix; the "exact strings" clause is marked as the state before `p0f-65`; `claim.sh` refuses any pair (exit 3), citing §Module exclusivity. `grep -nE "exact string\|exact match\|compares exact"` over both files returns two hits (module-map-choices.md:58, feature-02-order.md:85), both inside the sentences that mark the exact-string rule as the past one. | yes |

Line counts: module-map-choices.md 186, feature-02-order.md 243 (both under 300, each opens with `## INDEX`). Decision taken: owner-delegated 2026-12-30: recommended option (state the old rule as dated beside the current one, rather than delete the history).

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4 (planner, `p0f-65…m2-gathered`): filed from the search of `projects/` and `factory/` for the exact-string rule. No card in `in-progress/` or `review/` or `todo/` holds either file in `modules:` (checked 2026-12-30).
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4 (planner, `p0f-65…m2-gathered` round 1 findings 3, 4): `depends_on` emptied (m3 needs nothing of m2); Pre-flight names both checklists.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). AC1 and AC2 done: A22 and feature-02-order.md:83 restated as prefix on whole path segments; next: reviewer-architecture round 1
