---
id: p4-03-page-fit.m3-gathered
title: "Page fit: label the inferred part, re-run advice"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/prototypes/page-fit/README.md, projects/ebook-generator/prototypes/INDEX.md]
depends_on: [p4-03-page-fit.m2-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:31:56+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-03-page-fit.m3-gathered — Page fit: label the inferred part, re-run advice

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b); gates nothing, run before p4-12. Source: `p4-03-page-fit.m2-gathered` round 1 (quoted on its done card). Low 3 (a log date) is corrected on the done card in the closing commit.

## Acceptance criteria

- [x] AC1 — Findings 1-2 of `p4-03-page-fit.m2-gathered`'s round 1 are closed: README says the overflowing part is inferred from sample lengths (or the parts CSV gains a part-name column and it is measured); the one-bias re-run advice names ac1_summary.json as a prerequisite and says to point RESULTS at a scratch folder because the run overwrites the four ac2_bias_* files.
- [x] AC2 — README ≤300 lines with an exact INDEX; prototypes/INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p4-03-page-fit.m2-gathered.md` | the findings |
| `projects/ebook-generator/prototypes/page-fit/README.md` | lines 90-100 |

## Out of scope

- New measurements.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-25, 2 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 43c0af2
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | README.md:93 | the rewrap dropped "measured:" from item 2; with "inferred" two lines below, a reader may take the 5.4/5.6/5.8% figures as inferred |
  Treatment inference and figures check (43.0 words at +15%); re-run advice matches fit_bias.py at 905c607; no other fact lost; README 300, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-03-page-fit.m2-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 p4-03-page-fit.m3-gathered: README labels Treatment as inferred from sample lengths and the re-run advice names ac1_summary.json and a scratch RESULTS; 300 lines, INDEX exact, prototypes/INDEX count unchanged.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Treatment stated as inferred from sample lengths; re-run advice names ac1_summary.json and a scratch RESULTS folder. README 300 lines.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; Low 1 to `p4-03-page-fit.m4-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
