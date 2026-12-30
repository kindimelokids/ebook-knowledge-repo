---
id: p0f-67-faster-card-cycle.m8-light-row-wording
title: "review-loop.md: the light row's \"The review\" column names the reads reviewer-code.md's light notes make"
phase: 0
agent: implementer
reviewer: reviewer-spec
status: done
modules: [factory/standards/review-loop.md]
depends_on: [p0f-67-faster-card-cycle.m2-light-tier-module-map]
milestone: side
repo: knowledge-repo
severity: Low
source: review of p0f-67-faster-card-cycle.m2-light-tier-module-map round 1, finding 4, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-77b1158a
claimed_at: 2026-12-31T01:53:33+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-67-faster-card-cycle.m8-light-row-wording — review-loop.md: the light row names the light review's extra reads

## INDEX
1. [Finding](#finding)
2. [Goal](#goal)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Finding

Source: review of `p0f-67-faster-card-cycle.m2-light-tier-module-map` round 1, finding 4 (Low), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | factory/agents/reviewer-code.md:47-49 vs factory/standards/review-loop.md:113 | The light row in review-loop.md says "the diff, the card's tests … and its criteria". reviewer-code.md now makes a conditional map-row read and an `adr/` search part of every light review, not an optional extra. AC2's claim that the row "still matches" holds only through the general rule "You may review deeper than the tier" (reviewer-code.md:53). | No failure scenario identified. A reader of review-loop.md alone does not learn that a light review can read a map row. |

## Goal

A reader of `review-loop.md` alone learns that a light review also reads, when the diff calls for them, the module
map's §Allowed calls, one §Modules row per changed interface, and the ADR lines an added dependency's search finds.
Factory document card; reviewer `reviewer-spec`.

## Acceptance criteria

- [ ] AC1 — `factory/standards/review-loop.md` §Review depth, light row, "The review" column names the conditional reads
  that `factory/agents/reviewer-code.md`'s *Light:* checklist notes make, in words that agree with them.
- [ ] AC2 — `review-loop.md` keeps its INDEX exact and stays at most 300 lines (it is at 300 now: shorten elsewhere in
  §Review depth if needed); `factory/scripts/tests/pre-review.sh` still passes under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/review-loop.md` §Review depth | the row to change |
| `factory/agents/reviewer-code.md` §Review depth, §Checklist (*Light:* notes) | what it must agree with |

## Out of scope

- `reviewer-code.md` itself and the tier rule (`pre-review.sh`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-31, 0 items fixed.
  - AC1 met: the light row of review-loop.md §Review depth now lists the conditional reads (§Allowed calls, one §Modules row per changed interface, the changed module's `index.ts`, the ADR lines an added dependency's search finds), matching reviewer-code.md:47-50.
  - AC2 met: 300 lines (a table cell, no line added), INDEX untouched; any-tool, fold-scope, known-issues-rule and pre-review tests pass under /bin/bash 3.2.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/standards/review-loop.md:113 | The light row names the four conditional reads but not their conditions. reviewer-code.md:122-138 gives them: a diff-added import for §Allowed calls, a changed exported name or signature for the §Modules row, and a diff-added `package.json` dependency for the ADR search. The row only says "when the diff calls for it", and the cell has no room for more. | No failure found. The row points to reviewer-code.md §Review depth, and a reader of the row alone would not learn the triggers. |

Notes:
- AC1 met: the row's four reads match reviewer-code.md:48-50, with the same qualifiers, and it points to reviewer-code.md §Review depth.
- AC2 met: review-loop.md ends at line 300; INDEX of 11 entries exact.
- Not run: the diff of 174cfa10 or pre-review.sh tests; current file text checked.
````

- Closure: Passed (round 1 `VERDICT: PASS`, 1 Low), 2026-12-31. The Low is accepted, coordinator 2026-12-31: the row links the triggers' source; no room in the cell. No card needed. Knowledge-repo card: no app merge.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926 (implementer of `p0f-67-faster-card-cycle.m2-light-tier-module-map`, round 1
  fix; owner-delegated 2026-12-31: recommended option): filed from the round 1 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: released to done/. round 1 PASS
