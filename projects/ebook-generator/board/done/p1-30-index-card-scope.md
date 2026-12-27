---
id: p1-30-index-card-scope
title: Suggested Phase 4 cards that cover every question given to them
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-29-index-leftovers]
repo: knowledge-repo
severity: Medium
source: review of p1-29-index-leftovers round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T05:39:51+0530
branch: 
created: 2026-12-21
review_round: 2
review_lines: 1
---

# p1-30-index-card-scope — Suggested Phase 4 cards that cover every question given to them

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

A Phase 4 planner who scopes a card from its "What it does" in `research/INDEX.md` covers every question the
table gives that card.

Source: review of p1-29-index-leftovers round 1.

## Acceptance criteria

- [x] AC1 (Medium) — P4-d's "What it does" covers the seed questions (rows 15 and 16) and restyling uploads that
      carry facts (row 17); P4-c's covers counting judge failures on 30 chapters (row 11).
- [x] AC2 — Every suggested card P4-a to P4-g covers each row given to it, checked row by row.
- [x] AC3 (Low, round 2 of `p1-29`) — Row 34 (one real foreign payment) says it waits on row 31, the business
      type, since it needs a Razorpay account approved for international payments (`payments-india` C1.3).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `research/INDEX.md` | §What still needs a measurement or an answer |

## Leftovers

Round 1's Medium and Low are `p1-31`; round 2's Low is AC3 of `p1-31`.

## Out of scope

- Any claim or verdict.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-21, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | P4-d now adds the seed tests (rows 15, 16), restyling 10 real uploads that carry facts (row 17) and the rivals' books (row 18); P4-c adds the judge on 30 chapters (row 11), thinking tokens (9), the JSON share (10) and the GPT-Image-2.6 picture (12) | Each row read against the "How to settle" of its source file's Open questions |
| 2 | Row by row: P4-a rows 1-3 (adds 20 cold calls and 25-page parts merged with `pdf-lib`, for row 3); P4-b row 7; P4-c rows 8-12; P4-d rows 13-18; P4-e rows 19-20; P4-f row 21; P4-g rows 4-6 | All 21 card rows read against their card; the script from `p1-29` lists no row without a card, *ask* or *desk* |
| 3 | Row 34: "*Desk*, after row 31", and it needs a Razorpay account whose international payments the banks have approved (C1.3, in its safe form "bank approval") | `git diff`; `cleanup.sh` findings 0 |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | research/INDEX.md:135 (P4-d), row 14 at :155; AC2 and its evidence | "30 to 50 pictures ... compare early and late pictures" does not ensure a picture 50, which row 14 and image-consistency.md:131 ("Make 50 ... compare numbers 1, 25 and 50") need | A planner scopes P4-d at 30 pictures; drift by picture 50 stays unanswered; the card closes with a false tick |
| 2 | Medium | research/INDEX.md:134 (P4-c) | "From the same runs" is a way of working no source row gives; rows 9, 11 and 12 are settled by separate runs | Thinking tokens at the second effort level and GPT-Image-2.6 at every quality and size never come out of the book runs |
| 3 | Low | research/INDEX.md:135 (P4-d, row 18) | "Set one book from each rival beside ours" drops generating a book in each tool and adds "ours" | A planner waits for our book, or buys a sample instead of generating one |

Notes: AC1 and AC3 hold, and the handoff. AC2 holds for every row but 14.
Not checked: the diff (no shell); source URLs.
```

**Fixes before round 2**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | `grep '^| \*\*P4-d'` on INDEX.md: "the same 30 to 50 pictures ... compare early and late pictures" | P4-d: "Make the same 50 pictures on each of 3 or 4 models from one reference; score 30 of them blind, and compare numbers 1, 25 and 50 for drift" (rows 13 and 14 as their sources give them) | The same grep shows "compare numbers 1, 25 and 50" |

Findings 2 (Medium) and 3 (Low) are not fixed in the loop: filed as `p1-31-index-p4-runs`.

- Round 2: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Low | research/INDEX.md:136 (P4-e, row 20) | "test JPEG quality on paper" leaves out the source's "Print one page at quality 60, 75, 85 and 95 and compare" (image-consistency.md:134) | A planner prints at one quality and "how low can it go" stays open |

Notes: round 1's High checked in the file: P4-d makes 50 pictures per model and compares 1, 25 and 50; the fix went no further. AC1-AC3 hold, all 21 card rows read against their sources; 43 questions in 42 rows; handoff right.
Not checked: the diff (no shell); source URLs.
```


## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of `p1-29` (one Medium).
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: AC3 added from round 2 of `p1-29` (one Low).
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: evidence per criterion recorded. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). evidence per criterion
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL; fixing the High
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: round 1 FAIL (1 High, 1 Medium, 1 Low). Fixed the High; the others are `p1-31`. Next: round 2 by a fresh reviewer.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). round 2: fix of the High
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: round 2 PASS (0 Critical/High). Its Low is AC3 of `p1-31`. Closing.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
