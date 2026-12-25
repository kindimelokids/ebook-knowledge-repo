---
id: p4-03-page-fit.m1-round-1-findings
title: "Page fit: a biased writer, and the round-1 Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/prototypes/page-fit]
depends_on: [p4-03-page-fit]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:22:34+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-03-page-fit.m1-round-1-findings — Page fit: a biased writer, and the round-1 Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-03-page-fit` passed with 1 Medium and 4 Low (quoted on its done card). The Medium matters for the cost model (`p4-11`): render and rewrite counts per book were measured only with a writer whose errors cancel across chapters.

## Acceptance criteria

- [x] AC1 — The fit loop is re-run with a writer biased one way on every chapter (at least -15% and +15%), seeded per book; the README reports renders and rewrites per book for each bias and says which numbers `p4-11` should use. Where `p4-08` has measured a real model's length error, that error is used and cited.
- [x] AC2 — Round-1 Lows 2-5 are corrected in the README against the CSVs.
- [x] AC3 — Every number still says it was measured on this machine; prototypes/INDEX.md count exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-03-page-fit.md` | the findings |
| `projects/ebook-generator/prototypes/page-fit/README.md` | the results to extend |

## Out of scope

- Projecting to Vercel (p4-07).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (Prototype or investigation card) on 2026-12-25, 6 items fixed (words-written count added for p4-11, sample-case control asserted, rewrite definition stated, Low-4 ratios moved into a committed CSV, chapter-rewrite wording, render times labelled as all 477 renders).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 2 Medium, 3 Low), reviewer-architecture, 2026-12-25, pinned 9fa9c92 (app b9a2da1)
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | README.md:97, :273-276; app fit_bias.py:66-68, :101 | case jobs share one word stream, so case-part counts depend on which biases are run; a +-0.15-only re-run changed 7 of 18 case rows; the README's one-bias re-run advice gives incomparable numbers, and the word-draw spread (4-13 at 60 pages) is wider than 3 seeds show |
  | 2 | Medium | README.md:89 | "plan on 1.44" pools sizes; at +15% it is 1.44 / 1.29 / 1.60 at 24 / 60 / 120 pages; p4-11 would understate 120-page books by about 10% |
  | 3 | Low | README.md:27 | "up to 15 chapter rewrites" in a -25..+25 sentence; the CSV maximum is 18 |
  | 4 | Low | README.md:75-81, :91 | "case parts rewritten" counts rewrites, not parts |
  | 5 | Low | README.md:91-93 | the 5% case overhead uses the mean part (19.9 words); overflowing parts are likely the long ones (Treatment 38.7), nearer 10%, inferred |
  AC1 recomputed from the CSVs (243 + 9 books, 477 renders, no misses, every table matches); re-run of +-0.15 identical except case parts; AC2 language counts reproduce, Lows corrected; AC3 machine stated, 300 lines, INDEX exact, round-1 CSVs unchanged.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-03-page-fit`'s round-1 PASS (1 Medium, 4 Low).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): biased writer run (-25%..+25%, 243 books, 477 renders, no miss; at most 5 renders at ±15%, 6 at +25%); p4-08 not run, so a range is given and p4-11's inputs named; Lows 2-5 corrected; README 300 lines; code ebook-app `card/p4-03-page-fit.m1-round-1-findings` b9a2da1, pushed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. app b9a2da1 pushed; fixed bias -25..+25% x 3 seeds, 243 books, 477 renders, no misses; renders worst 5 at +-15%, 6 at +-25%; words written 1.17-1.44x; Lows 2-5 corrected; README 300 lines, machine stated.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p4-03-page-fit.m2-gathered`; p4-11 told to use the per-size ratio.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
