---
id: p4-03-page-fit.m2-gathered
title: "Page fit: per-job word seeds, per-size words-written, label fixes"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/prototypes/page-fit/README.md, projects/ebook-generator/prototypes/INDEX.md]
depends_on: [p4-03-page-fit.m1-round-1-findings]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T12:55:47+0530
branch: 
created: 2026-12-24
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

- [ ] AC1 — Findings 1-5 of `p4-03-page-fit.m1-round-1-findings`'s round 1 are closed: each case job draws its words from its own seeded stream so any subset of biases reproduces the committed counts (shown by re-running two biases alone), and the README states the spread the word draw causes; the words-written ratio is given per size (and type) for p4-11; the rewrite maximum in Answers matches the CSV (18); case 'parts' vs 'rewrites' are labelled correctly; the case overhead estimate uses the overflowing parts' lengths or says it is a lower bound.
- [ ] AC2 — README ≤300 lines with an exact INDEX; prototypes/INDEX.md row exact; the machine stated; the app branch pushed (never forced).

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

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-03-page-fit.m1-round-1-findings`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
