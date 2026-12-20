---
id: p0f-20-combined-test-and-impl-card
title: A combined test-and-implement card has one clear Code gate
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0h-02 round 2, 2026-12-19 (finding 2)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:48:22+0530
branch: 
review_round: 1
---

# p0f-20 — A combined test-and-implement card has one clear Code gate

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Rule 3 of the gate rules says a card producing several kinds satisfies several gates. Applied to a combined test-then-implement card, **both** Code gates apply: the test-first gate demands "the tests **fail**", the implementation gate demands "full test suite passes locally". Both cannot hold at the final commit. `plan-feature/SKILL.md` makes the combined card the default — a separate `test-writer` card is only paired "for any behaviour with non-obvious invariants" — and the implementation gate itself anticipates the combined case ("by this card or by the test-first card it depends on"). A Phase 6 author must currently resolve it by inferring from the heading parentheticals which gate is theirs.

## Acceptance criteria

- [x] AC1 — A combined test-then-implement card has exactly one unambiguous applicable Code gate, stated in the standard rather than inferred.
- [x] AC2 — A separate test-first card still has a gate whose central item is a failing suite.
- [x] AC3 — `reviewer-code.md` and the standard pick the card kind the same way; neither relies on the other.
- [x] AC4 — Rule 3 is still correct for every other multi-kind card, or it gains a stated exception with the reason.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the two Code gates and rule 3 |
| `factory/agents/reviewer-code.md` | the matching checklist split |
| `factory/skills/plan-feature/SKILL.md` | where the combined card is the default |

## Out of scope

- The Phase 7 e2e gap → `p0f-21`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Rule 3 has one exception: a card that writes tests and the code for them meets only the implementation gate. The gate's heading says so too | Read |
| 2 | Unchanged | Read: "The tests **fail**" |
| 3 | Both say: go by what the card delivers. `reviewer-code.md` states it itself | Read side by side |
| 4 | Stated as "the one exception", with the reason | The other multi-kind cards in the table: each gate still covers a separate artifact |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Low | agents/reviewer-code.md:50 | "Go by what the card delivers" sorts cards into two kinds; the file has four checklists | A Phase 7 card that commits only walk scripts reads as test-first, though the gates say neither Code gate applies |
```

- Round 2: pending

Medium and Low findings are carried by `p0f-34-gates-and-reviewers-leftovers`.

## Handoff log

- 2026-12-19 sess-p0h02: filed from a review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: repaired the card. Each field had been written one place too late, so the title held the agent and the Goal held the criteria. No wording changed except the title.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. `plan-feature/SKILL.md` and `implementer.md` agree. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
