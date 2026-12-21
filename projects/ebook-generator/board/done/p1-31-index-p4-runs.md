---
id: p1-31-index-p4-runs
title: Separate runs in P4-c, and generated rival books in P4-d
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-30-index-card-scope]
repo: knowledge-repo
severity: Medium
source: review of p1-30-index-card-scope round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T05:46:06+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-31-index-p4-runs — Separate runs in P4-c, and generated rival books in P4-d

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The suggested cards in `research/INDEX.md` describe each measurement as its source row gives it, and no more.

Source: review of p1-30-index-card-scope round 1.

## Acceptance criteria

- [x] AC1 (Medium) — P4-c no longer says "from the same runs": rows 9, 11 and 12 are their own runs, as
      `ai-cost.md` and `image-consistency.md` give them (5 chapters per candidate model at its lowest and default
      effort; the judge on 30 generated chapters; one GPT-Image-2.6 picture at each quality and size).
- [x] AC2 (Low) — P4-d's row 18 part says to generate one book in each rival tool and compare the images side
      by side, as `competitors.md` gives it, without "ours".

- [x] AC3 (Low, round 2 of `p1-30`) — P4-e prints one page at JPEG quality 60, 75, 85 and 95 and compares them,
      as `image-consistency.md` gives it.
- [x] AC4 — Every suggested card's "What it does" is checked part by part against the "How to settle" of each row
      given to it, and says no more than those rows (so no further wording card is needed).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `research/INDEX.md` | §What still needs a measurement or an answer, P4-c and P4-d |
| `research/ai-cost.md`, `research/image-consistency.md`, `research/competitors.md` | their "Open questions" rows |

## Leftovers

The Medium is `p1-32-index-p4b-book`.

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
| 1 | P4-c is now one step per row: row 8 (3 books per tier), row 9 (5 chapters per candidate model at lowest and default effort), row 10 (one real chapter, each provider's counter), row 11 (judge on 30 generated chapters), row 12 (one GPT-Image-2.6 picture at each quality and size). "From the same runs" is gone | Each step read against the last column of its row in `ai-cost.md` and `image-consistency.md` |
| 2 | P4-d row 18: "generate one book in each rival tool; compare the images side by side"; "ours" is gone | Read against `competitors.md` |
| 3 | P4-e row 20: "print one page at JPEG quality 60, 75, 85 and 95 and compare" | Read against `image-consistency.md` |
| 4 | All seven descriptions rewritten as the "How to settle" step of each row given to the card, labelled "Row n:". Dropped what no row asked for: "as a workflow" and "page count" (P4-a), Chrome among the engines (P4-b), 50 pictures on every model and 30 of them scored (P4-d) | `fix31.py` asserts each card names exactly the rows that point to it (P4-a 1-3, P4-b 7, P4-c 8-12, P4-d 13-18, P4-e 19-20, P4-f 21, P4-g 4-6); each step read against its source row; `cleanup.sh` findings 0 |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | research/INDEX.md:133 (P4-b, row 7) | "Build the same book in Prince, WeasyPrint, Typst and react-pdf" drops the source's "the C7 book" and how to price it ("At C5.5's rates, every 100 s for five books adds about $0.009", pdf-rendering.md:191) | P4-b times another book; its results cannot be compared with the C7 timings or P4-a |

Notes: AC1-AC4 hold. Each card has a "Row n:" step for exactly its rows; all 21 steps match their source rows; no new claim. Handoff right. 236 lines.
Not checked: fix31.py and cleanup.sh (no shell); the diff.
```

- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of `p1-30` (one Medium, one Low).
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: AC3 added from round 2 of `p1-30` (one Low); AC4, a full pass over every card, so the wording is settled once.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: evidence per criterion recorded. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). evidence per criterion
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: round 1 PASS (0 Critical/High). Its Medium is `p1-32`. Closing.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
