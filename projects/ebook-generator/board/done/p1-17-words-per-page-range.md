---
id: p1-17-words-per-page-range
title: Say which words-per-page range the A5 cost uses
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p1-16, 2026-12-20
created: 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:34:24+0530
branch: card/p1-17-words-per-page-range
---

# p1-17-words-per-page-range — Say which words-per-page range the A5 cost uses

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The review of `p1-16` passed with two small findings on one claim. Fix both **before `p1-07`**.

## Acceptance criteria

- [x] AC1 — `ai-cost.md`: C5.6 says that 225 to 330 is the spread of the typical figures, and gives
      the wider common range of `book-design` C1.2 (210 to 400) with its cost.
- [x] AC2 — `ai-cost.md`: C5.6 calls 290 an average in C1.2 and a rule of thumb in C1.3.

## Files to load

| Path | Why |
|---|---|
| the research file named in each criterion | the file to correct |
| `board/done/p1-16-prince-filters-and-a5-words.md` | §Review holds the finding |

## Out of scope

- New sources beyond what each fix needs.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | C5.6 says "typical figures" and adds 210 to 400 with ₹66.3 to ₹117.1 | Recomputed by script |
| 2 | C5.6 names C1.2's average and C1.3's rule of thumb | Compared with `book-design` C1.2 and C1.3 |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-20, independent `reviewer-research` agent

```
VERDICT: PASS

No findings.

Notes: both criteria met. The reviewer opened all four cited pages and recomputed every rupee figure
by hand. Model prices and the exchange rate were not re-checked at source; this card did not change them.
```

- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the review of p1-16.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed both criteria. Next: independent review by `reviewer-research`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. both criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
