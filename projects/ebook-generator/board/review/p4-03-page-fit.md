---
id: p4-03-page-fit
title: "Prototype: how many words fit a page, and how many renders hit the ordered page count"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/prototypes/page-fit]
depends_on: []
repo: both
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T02:25:19+0530
branch: card/p4-03-page-fit
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p4-03-page-fit — Prototype: how many words fit a page, and how many renders hit the ordered page count

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Research rows 4, 5 and 6 (P4-g): a book must land on the page count the user paid for. This measures it with the Phase 3 themes in headless Chrome, which is installed. Prototype code goes in `../ebook-app` on branch `card/<id>` in its own worktree (`factory/scripts/worktree.sh`); the measured results, the commands that produced them and the raw numbers go in `projects/ebook-generator/prototypes/<name>/README.md` with an INDEX. A prototype is thrown away after Phase 4: no app code builds on it.

## Acceptance criteria

- [x] AC1 — For each of the four themes and the Hindi and Urdu samples: measured words per page for body text, and pages taken by each extra, from rendered PDFs (the numbers and the script that counts them).
- [x] AC2 — A fit loop (write, render, count, adjust) reaches the ordered page count for 24, 60 and 120-page books of each type; the README reports renders needed per book, the time each took, and the misses.
- [x] AC3 — Long case pages: what happens when a case's text exceeds one page, measured, with the rule the writer must follow.
- [x] AC4 — Every number is measured on this machine and says so; nothing is projected to Vercel (that is `p4-07`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/design/book-themes/INDEX.md` | the themes to measure |
| `projects/ebook-generator/research/book-design.md` | the conventions to compare with |

## Out of scope

- Other renderers (`p4-04`); any AI call.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 6 items fixed (grow pages scaled by Chrome, grow page shared with contents, misleading PDF column, mislabelled timing, dead code, macOS version).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): prototype run, all four ACs answered in `prototypes/page-fit/README.md` with 13 result files beside it; code uncommitted in ebook-app `card/p4-03-page-fit` `prototypes/page-fit`; stop rule not in an earlier commit; `prototypes/` has no INDEX.md yet.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Code: ebook-app branch card/p4-03-page-fit (a3b1783). The orchestrator added prototypes/INDEX.md and project INDEX row 8. Open: the stop rule was written before results but not in an earlier commit (README says so).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
