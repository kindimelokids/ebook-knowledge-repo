---
id: p4-03-page-fit.m2-gathered
title: "Page fit: per-job word seeds, per-size words-written, label fixes"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/prototypes/page-fit/README.md, projects/ebook-generator/prototypes/INDEX.md]
depends_on: [p4-03-page-fit.m1-round-1-findings]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T12:55:47+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-03-page-fit.m2-gathered — Page fit: per-job word seeds, per-size words-written, label fixes

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-03-page-fit.m1-round-1-findings` round 1 (quoted on its done card). App changes go on a new branch card/p4-03-page-fit.m2-gathered cut from card/p4-03-page-fit.m1-round-1-findings, in its own worktree.

## Acceptance criteria

- [x] AC1 — Findings 1-5 of `p4-03-page-fit.m1-round-1-findings`'s round 1 are closed: each case job draws its words from its own seeded stream so any subset of biases reproduces the committed counts (shown by re-running two biases alone), and the README states the spread the word draw causes; the words-written ratio is given per size (and type) for p4-11; the rewrite maximum in Answers matches the CSV (18); case 'parts' vs 'rewrites' are labelled correctly; the case overhead estimate uses the overflowing parts' lengths or says it is a lower bound.
- [x] AC2 — README ≤300 lines with an exact INDEX; prototypes/INDEX.md row exact; the machine stated; the app branch pushed (never forced).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-03-page-fit.m1-round-1-findings.md` | the findings |
| `projects/ebook-generator/prototypes/page-fit/README.md` | the results |

## Out of scope

- Fitting a writer that learns its bias.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (Prototype or investigation card) on 2026-12-25, 4 items fixed (README's "two CSVs" now three, re-run branch now m2, stop-rule section says the word draws came after review, case table names parts per book as well as rewrites).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 3 Low), reviewer-architecture, 2026-12-25, pinned 4d9a4f1, app 905c607
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | README.md:95 | "such as Treatment" is inferred from sample lengths; ac2_bias_parts.csv has no part-name column |
  | 2 | Low | README.md:98-99 | the one-bias re-run advice omits that RESULTS must hold ac1_summary.json and that the run overwrites the four ac2_bias_* files |
  | 3 | Low | card handoff log, 4th entry | the write-up entry is dated 2026-12-24, after the 2026-12-25 claim |
  Re-ran fit_bias.py at 905c607 for {-0.15,0.15} and {0.10,0.25}: rows identical; books and renders counts equal m1. Every figure recomputed and matches. README 300, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-03-page-fit.m1-round-1-findings`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): case jobs seeded per job (two-bias run identical to the 9-bias run); 5 word draws give the spread (up to 12 rewrites at 120 pages within ±15%); words-written per type and size; Answers max 18; rewrites labelled; case overhead measured (5.4-5.8% at +15%); README 300 lines; code ebook-app `card/p4-03-page-fit.m2-gathered` 905c607, pushed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. app 905c607 pushed; per-job word seeds, subset runs identical; word-draw spread stated; words-written per size and type; Answers maxima fixed; labels fixed; case overhead measured (5.4-5.8% mean at +15%, 9.4% max).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; Lows 1-2 to `p4-03-page-fit.m3-gathered`; Low 3: the write-up entry above dated 2026-12-24 was written 2026-12-25 (after the claim).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
