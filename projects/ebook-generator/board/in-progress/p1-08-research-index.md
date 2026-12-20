---
id: p1-08-research-index
title: Assemble research/INDEX.md and close the Phase 1 gate
phase: 1
agent: researcher
status: in-progress
modules: []
depends_on: [p1-07-verification-pass]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T05:27:05+0530
branch: 
created: 2026-12-19
---

# p1-08-research-index — Assemble research/INDEX.md and close the Phase 1 gate

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Give Phase 2 a single priority-sorted entry point into the research, and state
plainly which of the KICKOFF §9 risks the research settled, which it narrowed,
and which still need a Phase 4 prototype.

## Acceptance criteria

- [ ] AC1 — `research/INDEX.md` lists every domain file with a "read it when" clause and a line count, sorted by how likely a spec session is to need it.
- [ ] AC2 — A cluster map gives, per domain, its cluster ids and the verdict counts from `verification-log.md`.
- [ ] AC3 — A table maps each KICKOFF §9 risk to `settled` / `narrowed` / `still open`, with the claim ids that justify the label. A second table lists **everything** the six files say needs a measurement, whether or not a §9 risk covers it, each with the Phase 4 prototype that would settle it, as a card suggestion.
- [ ] AC4 — Every claim a spec may rely on is listed as `CONFIRMED` or `PARTIAL`; `PARTIAL` entries state the weakened form that is safe to cite.
- [ ] AC5 — `board/HANDOFF.md` is updated with the Phase 1 gate result and the next action.
- [ ] AC6 — From the review of `p1-27`: in `book-design.md`, the answer to question 3 gives illustration credits
      with their condition ("if not in captions or elsewhere") and cites C5.1 for the front matter. The heads
      of `book-design.md` and `payments-india.md` name `p1-27`.
- [ ] AC7 — From the review of `p1-28` (two Lows): the opening lines of `verification-log.md` name every card that
      set a verdict, `p1-28` included; the "What holds" of `book-design` C6.3 keeps KDP's "should" ("KDP advises
      bleed for the whole file if one page has art to the edge").

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/standards/index-first.md` | index shape |
| `research/verification-log.md` | the counts, and how the pass was run |
| `research/verification-competitors.md` | the verdicts |
| `research/verification-book-design.md` | the verdicts |
| `research/verification-pdf-rendering.md` | the verdicts |
| `research/verification-image-consistency.md` | the verdicts |
| `research/verification-ai-cost.md` | the verdicts |
| `research/verification-payments-india.md` | the verdicts |
| `research/INDEX.md` | the index to finish; it already has the files, line counts and cluster map |
| `research/competitors.md` | headings (`grep '^#'`), and the whole section "Open questions / needs measurement" |
| `research/book-design.md` | headings (`grep '^#'`), and the whole section "Open questions / needs measurement" |
| `research/pdf-rendering.md` | headings (`grep '^#'`), and the whole section "Open questions / needs measurement" |
| `research/image-consistency.md` | headings (`grep '^#'`), and the whole section "Open questions / needs measurement" |
| `research/ai-cost.md` | headings (`grep '^#'`), and the whole section "Open questions / needs measurement" |
| `research/payments-india.md` | headings (`grep '^#'`), and the whole section "Open questions / needs measurement" |
| `KICKOFF.md` §9 | the risk list to grade |

## Out of scope

- Writing any new research. If a gap appears, file a card for it.
- Recommendations or decisions — those are Phase 4.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-research.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: under `p0f-10`, the glob in Files to load became named files, and AC5 (measurements) moved into AC3 (risks), for the limit of about five. Nothing was dropped. AC6 is now AC5.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: AC3 asks again for every measurement, as the old AC5 did; merging the two had narrowed it (`p0f-35`).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: under `p0f-43`, the one log in Files to load became seven files by name, as `p0f-42` split it.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: AC6 added from round 1 of `p1-27`: one Low finding, and the heads of two files.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: AC7 added from round 1 of `p1-28`: two Low findings, no verdict changes.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
