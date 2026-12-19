---
id: p0f-20-combined-test-and-impl-card
title: implementer
phase: 0
agent: Medium
status: todo
modules: []
depends_on: []
repo: knowledge-repo
severity: review of p0h-02 round 2, 2026-12-19 (finding 2)
source: Rule 3 of the gate rules says a card producing several kinds satisfies several gates. Applied to a combined test-then-implement card, **both** Code gates apply: the test-first gate demands "the tests **fail**", the implementation gate demands "full test suite passes locally". Both cannot hold at the final commit. `plan-feature/SKILL.md` makes the combined card the default — a separate `test-writer` card is only paired "for any behaviour with non-obvious invariants" — and the implementation gate itself anticipates the combined case ("by this card or by the test-first card it depends on"). A Phase 6 author must currently resolve it by inferring from the heading parentheticals which gate is theirs.
created: 2026-12-19
claimed_by:
claimed_at:
branch:
---

# p0f-20-combined-test-and-impl-card — implementer

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

- [ ] AC1 — A combined test-then-implement card has exactly one unambiguous applicable Code gate, stated in the standard rather than inferred.
- [ ] AC2 — A separate test-first card still has a gate whose central item is a failing suite.
- [ ] AC3 — `reviewer-code.md` and the standard pick the card kind the same way; neither relies on the other.
- [ ] AC4 — Rule 3 is still correct for every other multi-kind card, or it gains a stated exception with the reason.

## Acceptance criteria

| `factory/standards/definition-of-done.md` | the two Code gates and rule 3 |
| `factory/agents/reviewer-code.md` | the matching checklist split |
| `factory/skills/plan-feature/SKILL.md` | where the combined card is the default |

## Files to load

| Path | Why |
|---|---|
- The Phase 7 e2e gap → `p0f-21`.

## Out of scope

reviewer-code

## Pre-flight

- [ ] Checked against `factory/agents/.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: ``
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 sess-p0h02: filed from a review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
