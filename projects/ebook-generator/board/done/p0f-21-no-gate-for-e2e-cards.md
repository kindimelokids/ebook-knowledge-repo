---
id: p0f-21-no-gate-for-e2e-cards
title: End-to-end test cards have a gate they can satisfy
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0h-02 round 2, 2026-12-19 (finding 3)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:48:31+0530
branch: 
review_round: 1
---

# p0f-21 — End-to-end test cards have a gate they can satisfy

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Neither Code gate fits a Phase 7 e2e card (KICKOFF §7: `e2e/` tests, validator reports, 10 sample books). Such a card's tests are written **after** the code and are expected to **pass**: the test-first gate requires a failing suite, and the implementation gate requires "tests were written before the code and failed first", which an e2e card can never make true and must erase via rule 2. A Phase 7 reviewer either picks a gate whose central item is unsatisfiable, or reads "the code" as an artifact the card did not produce in order to mark it n/a.

## Acceptance criteria

- [x] AC1 — A Phase 7 e2e card has an applicable gate whose items it can satisfy, named in the standard.
- [x] AC2 — The gate covers what actually matters for e2e work: evidence committed per criterion, error paths walked deliberately, persistence checked after reload, and generated artifacts inspected by content rather than by first page.
- [x] AC3 — `e2e-tester.md` and the standard agree on it; neither relies on the other.
- [x] AC4 — **The class:** every phase in KICKOFF §7 is checked for a card kind with no applicable gate, and the result is listed phase by phase.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the Code gates |
| `factory/agents/e2e-tester.md` | what an e2e card produces |
| `KICKOFF.md` §7 | the Phase 7 outputs |

## Out of scope

- The combined test-then-implement ambiguity → `p0f-20`.
- The process-document gate → `p0f-18`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | "End-to-end card" in `definition-of-done.md` | Read |
| 2 | One item each | Read |
| 3 | `e2e-tester.md` §Done states the same in its own words; `reviewer-code.md` has a checklist for it | Read side by side |
| 4 | The table "Which gate applies" goes phase by phase. Phase 0: factory. 1: research. 2: spec. 3: design. 4: architecture, prototype. 5: plan. 6: code. 7: end-to-end. 8: code for a bug fix, operations for a sweep. **Missing until now:** 0, 7, the sweeps of 8, and prototypes (4) | KICKOFF §7, row by row |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | definition-of-done.md:79-82; this card, AC4 | Two kinds the factory names are missing: the investigation card, and the cleanup card that deletes dead code | A dead-code card fits neither likely gate; a bug that cannot be reproduced has no row |
| 2 | Low | definition-of-done.md:128-131, 248-251 | No reviewer file has a checklist for the Prototype or Operations gate | The author of a sweep card has nothing that fits to pre-flight against |

Notes: AC1 to AC3 met; the end-to-end gate can be satisfied.
```

- Round 2: pending

Search for text that cites this change (asked for by finding 2 of `p0f-18`), run 2026-12-20: `grep -rnE "definition-of-done|Which gate applies|Per-card-kind"` over `CLAUDE.md`, `README.md`, `factory/` and the project and board documents.

Medium and Low findings are carried by `p0f-34-gates-and-reviewers-leftovers`.

## Handoff log

- 2026-12-19 sess-p0h02: filed from a review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: repaired the card. Each field had been written one place too late, so the title held the agent and the Goal held the criteria. No wording changed except the title.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
