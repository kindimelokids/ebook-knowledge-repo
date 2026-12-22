---
id: p2-04-feature-03-generation.f1-retry-after-ended-order
title: "Feature 03: AC11 starts a new attempt after the order has ended"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-04-feature-03-generation]
repo: knowledge-repo
severity: High
parent: p2-04-feature-03-generation
depth: 1
source: review of p2-04-feature-03-generation round 2, 2026-12-23
created: 2026-12-23
claimed_by: s-Prashants-MacBook-Pro-4a0dce5d
claimed_at: 2026-12-23T00:50:30+0530
branch: 
---

# p2-04-feature-03-generation.f1-retry-after-ended-order — fix surviving finding: retry-after-ended-order

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p2-04-feature-03-generation`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-03-generation.md:73-75 (with :98-99, :140) | This is the round-1 finding 1 defect again, in AC11. AC11's Given is just "an accepted order", and a refunded order is still one. So when an attempt fails after the order has ended at the 24-hour mark, AC11 still requires a new attempt to start, with "attempt k of 4" on the progress page. AC17 only stops delivery and the ready notice. A3 ("no later attempt delivers it") assumes later attempts may still run. The fix table says AC11–AC19 were re-read so that "every criterion that starts from 'not delivered' now excludes an ended order". AC11 starts from "an accepted order" instead, so that check missed it. | Attempt 2 of an order hangs. At hour 24, AC14/AC15 refund the order. At 24:05 attempt 2 errors out. Read literally, AC11 starts attempt 3 and the page shows "attempt 3 of 4". That contradicts AC16 (the page "shows that the order ended"), and the app pays for up to two more full AI runs on an order it has already refunded (the N1 cost). A test-writer's AC11 test and AC16 test disagree for this order. |

## Reproduction

```sh
sed -n '/AC11/,/AC12/p;/AC14/,/AC18/p' projects/ebook-generator/specs/features/feature-03-generation.md
grep -n 'A3 ' projects/ebook-generator/specs/features/feature-03-generation.md
```

Then walk the scenario: attempt 2 hangs; at 24:00 AC14/AC15 refund the order; at 24:05 attempt 2 errors out.

Observed 2026-12-23: AC11's Given ("an accepted order") still matches the refunded order, so it requires attempt 3
to start and the page to show "attempt 3 of 4"; AC16 requires the page to show the order ended; AC17 only stops
delivery and the ready notice. Two criteria give opposite expected outcomes for the same order.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing one expected outcome: no attempt starts, and no
      "attempt k of 4" shows, after the order ended as in AC14 or AC15, and what happens to an attempt still running
      then is stated.
- [ ] AC2 — The **class** is addressed, not only this instance: every criterion whose Given is "an accepted
      order" or "not delivered" (at least AC1–AC4, AC11, AC12; and the timing edge filed as `.m9`) is checked for
      an order already delivered or ended, and what was found is listed on this card.
- [ ] AC3 — A regression check fails without the fix: the feature file has a criterion (or a Given) whose
      expected outcome for the reproduction scenario would be contradicted by the old AC11.
- [ ] AC4 — Any choice with more than one real answer is asked of the owner (`spec-interview`), or, under the
      coordinating session's delegation rule, recorded as "owner-delegated YYYY-MM-DD: recommended option"; recorded
      on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/specs/features/feature-03-generation.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` (F3, N4) | what it must agree with |
| `projects/ebook-generator/board/done/p2-04-feature-03-generation.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p2-04-feature-03-generation`
- Round 2: pending — fresh

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: created by split.sh from p2-04-feature-03-generation round 2 (depth 1).
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: claimed.
