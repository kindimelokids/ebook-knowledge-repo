---
id: p1-32-index-p4b-book
title: P4-b names the C7 book and how to price it
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-31-index-p4-runs]
repo: knowledge-repo
severity: Medium
source: review of p1-31-index-p4-runs round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T05:48:56+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-32-index-p4b-book — P4-b names the C7 book and how to price it

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

P4-b's step for row 7 gives the book and the pricing as `pdf-rendering.md` gives them.

Source: review of p1-31-index-p4-runs round 1.

## Acceptance criteria

- [x] AC1 (Medium) — P4-b's row 7 step builds the `pdf-rendering` C7 book in Prince, WeasyPrint, Typst and
      react-pdf, times each, and prices it at C5.5's rates, as `pdf-rendering.md`'s open question says.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `research/INDEX.md` | P4-b |
| `research/pdf-rendering.md` | its "Open questions" row on engine speed |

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
| 1 | P4-b row 7: "build the `pdf-rendering` C7 book in Prince, WeasyPrint, Typst and react-pdf and time each; price it at C5.5's rates (every 100 s for five books adds about $0.009), per 1000 pages" | Read against `pdf-rendering.md`'s open question on engine speed; `cleanup.sh` findings 0 |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|

Notes: P4-b row 7 matches pdf-rendering.md:191 with nothing dropped or added; "$0.009" checked from C5.5's rates (C1.6 and C1.3, CONFIRMED); C7 and C5.5 are named as setup and rates, not cited as results. Handoff right.
Not checked: cleanup.sh and the diff (no shell).
```

- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of `p1-31` (one Medium).
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: evidence per criterion recorded. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). evidence per criterion
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: round 1 PASS, no findings. Closing.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
