---
id: p4-03-page-fit.m1-round-1-findings
title: "Page fit: a biased writer, and the round-1 Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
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
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-03-page-fit`'s round-1 PASS (1 Medium, 4 Low).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): biased writer run (-25%..+25%, 243 books, 477 renders, no miss; at most 5 renders at ±15%, 6 at +25%); p4-08 not run, so a range is given and p4-11's inputs named; Lows 2-5 corrected; README 300 lines; code ebook-app `card/p4-03-page-fit.m1-round-1-findings` b9a2da1, pushed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. app b9a2da1 pushed; fixed bias -25..+25% x 3 seeds, 243 books, 477 renders, no misses; renders worst 5 at +-15%, 6 at +-25%; words written 1.17-1.44x; Lows 2-5 corrected; README 300 lines, machine stated.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
