---
id: p1-16-prince-filters-and-a5-words
title: Correct the Prince filter wording and the A5 word count
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p1-15, 2026-12-20
created: 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:30:58+0530
branch: card/p1-16-prince-filters-and-a5-words
---

# p1-16-prince-filters-and-a5-words — Correct the Prince filter wording and the A5 word count

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The review of `p1-15` passed with two small findings. Fix both **before `p1-07`**, so that it
verifies claims that no longer change.

## Acceptance criteria

- [x] AC1 — `pdf-rendering.md`: C6.5 says that with Prince's default setting filters are drawn at
      96 DPI, and that the default rises only when a fixed DPI is set.
- [x] AC2 — `ai-cost.md`: C5.6 uses a words-per-page figure for a size close to A5, or says that its
      100 pages are 6×9 and not the A5 of C5, and every figure in the claim is recomputed.

## Files to load

| Path | Why |
|---|---|
| the research file named in each criterion | the file to correct |
| `board/done/p1-15-correction-leftovers.md` | §Review holds the finding |

## Out of scope

- New sources beyond what each fix needs.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | C6.5 says filters default to 96 DPI and rise only with a fixed DPI or their own setting | Re-read Prince's output page: `--pdf-dpi=auto` gives "-prince-filter-resolution defaults to 96dpi"; "filter resolution can be changed independently" |
| 2 | C5.6 uses 290 words a page, from 5.5×8.5 in, the listed size nearest A5, and gives the cost over the sources' whole range | Recomputed by script: 29,000 words gives ₹3.12 and ₹87.68; 22,500 gives ₹70.30; 33,000 gives ₹98.37 |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-20, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ai-cost.md:140 (C5.6) | Says C1.1 to C1.4 "run from 225 to 330 words a page" at 5.5×8.5. That is the spread of the typical figures; `book-design` C1.2 also gives a common range of 210 to 400. This card calls it "the sources' whole range", which is wrong. | ₹70.3 to ₹98.4 is read as the full Sonnet 5.5 range. 210 to 400 words gives about ₹66.3 to ₹117.1. |
| 2 | Low | ai-cost.md:140 (C5.6) | Calls 290 "the average in both C1.2 and C1.3". C1.3 is a rule of thumb, not an average. | A reader counts two measured averages where there is one. |

Notes: both criteria are met. All arithmetic matches. No old wording or figure is left in either
file. Structure passes. Prices and the exchange rate were not re-checked at source.
```

- Round 2: pending (must be a **fresh** reviewer)

Both findings are in `p1-17-words-per-page-range`.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the review of p1-15.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed both criteria. Next: independent review by `reviewer-research`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. both criteria closed; ready for round 1
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
