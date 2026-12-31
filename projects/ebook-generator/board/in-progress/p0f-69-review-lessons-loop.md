---
id: p0f-69-review-lessons-loop
title: "Review lessons loop: implementers self-review against recurring findings, and every High feeds the list"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/standards/review-lessons.md, factory/standards/INDEX.md, factory/agents/implementer.md, factory/agents/reviewer-code.md, factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-31T10:30:12+0530
branch: 
created: 2026-12-31
---

# p0f-69-review-lessons-loop — Review lessons loop: implementers self-review against recurring findings, and every High feeds the list

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Owner question, 2026-12-31: "How can the review comments be addressed in implementation itself? Is there any feedback
in loop, so the same review comment doesn't come again?" Today there is no such loop. Findings stay on each card,
and the next implementer never sees them. About 1 in 5 first rounds failed on 2026-12-31, mostly on recurring
classes:
- a test that does not assert what its name says (mutants survive);
- a shape or URL that clashes with the module map or a later card's ACs;
- figures measured against a stale theme;
- layout checked by text present rather than position or overflow;
- Devanagari letter-spacing.

The coordinator put a 7-point self-review into the agents' start brief the same day (owner-delegated 2026-12-31:
recommended option). This card makes it durable and self-updating.

## Acceptance criteria

- [ ] AC1 — `factory/standards/review-lessons.md` (≤300 lines, exact INDEX) lists the recurring finding classes. Each
  class carries a one-line self-check, an example card id and a count. It starts with the seven classes above, plus
  "count everything the card names". Its counts come from the review verdicts on done/ cards. The search used to get
  them is named on this card.
- [ ] AC2 — `implementer.md` gains a self-review step before release, pointing to review-lessons.md. It includes
  self-run mutants, listed in the Pre-flight with the test that killed each.
- [ ] AC3 — `reviewer-code.md`: when a round finds a Critical or High, the reviewer names the review-lessons class it
  belongs to, or proposes a new class in the verdict notes. The closer adds new classes and bumps the counts.
- [ ] AC4 — `pre-review.sh --write` writes a "Self-review" block into the Pre-flight, one unticked line per class. It
  warns, but does not fail, when a code card's Pre-flight lists no mutants. Self-test in `tests/pre-review.sh`.
- [ ] AC5 — All `factory/scripts/tests/*.sh` pass under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role and the step to extend |
| `factory/agents/reviewer-code.md` | the verdict notes |
| `factory/standards/review-loop.md` | §Pre-flight; do not grow it past 300 lines (point to the new file) |
| `/private/tmp/claude-501/s/911132847170/scratchpad/start-brief.md` | the self-review the coordinator added |

## Out of scope

- Changing what blocks a review (the severity rubric stays).
- A mutation-testing tool in CI. That is a possible later card, once the self-run mutants show their cost.

## Pre-flight

- [ ] Checked against the acceptance criteria.

## Review

- Round 1: pending

## Handoff log

- 2026-12-31 coordinator: filed from the owner's question; the start-brief self-review is in force for every new agent now.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
