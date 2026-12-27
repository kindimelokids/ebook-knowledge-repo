---
id: p1-08-research-index
title: Assemble research/INDEX.md and close the Phase 1 gate
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-07-verification-pass]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T05:27:05+0530
branch: 
created: 2026-12-19
review_round: 1
review_lines: 1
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

- [x] AC1 — `research/INDEX.md` lists every domain file with a "read it when" clause and a line count, sorted by how likely a spec session is to need it.
- [x] AC2 — A cluster map gives, per domain, its cluster ids and the verdict counts from `verification-log.md`.
- [x] AC3 — A table maps each KICKOFF §9 risk to `settled` / `narrowed` / `still open`, with the claim ids that justify the label. A second table lists **everything** the six files say needs a measurement, whether or not a §9 risk covers it, each with the Phase 4 prototype that would settle it, as a card suggestion.
- [x] AC4 — Every claim a spec may rely on is listed as `CONFIRMED` or `PARTIAL`; `PARTIAL` entries state the weakened form that is safe to cite.
- [x] AC5 — `board/HANDOFF.md` is updated with the Phase 1 gate result and the next action.
- [x] AC6 — From the review of `p1-27`: in `book-design.md`, the answer to question 3 gives illustration credits
      with their condition ("if not in captions or elsewhere") and cites C5.1 for the front matter. The heads
      of `book-design.md` and `payments-india.md` name `p1-27`.
- [x] AC7 — From the review of `p1-28` (two Lows): the opening lines of `verification-log.md` name every card that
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

## Leftovers

One Medium and four Lows, none a verdict: filed as `p1-29-index-leftovers`.

## Out of scope

- Writing any new research. If a gap appears, file a card for it.
- Recommendations or decisions — those are Phase 4.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-21, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `research/INDEX.md`: the file table keeps every domain and verification file with "read it when" and exact line counts; a list of the five sections, most needed first | `cleanup.sh`: INDEX.md drift none, findings 0 |
| 2 | §Verdict counts gives per file the clusters, claims and four verdicts from the log, beside the cluster map | Script `idx08.py` counts the verdicts in every row file and asserts they equal the log's line for that file; totals 51 / 308 / 228 / 60 / 0 / 20 |
| 3 | §KICKOFF §9 risks after Phase 1 grades R1–R6 (R1, R2, R5 narrowed; R3, R4, R6 still open) with claim ids. §What still needs a measurement lists all 43 questions of the six "Open questions" sections in 42 rows (one asked by two files), each with a suggested Phase 4 card P4-a to P4-f or the person to ask | Each cited id read against its row: all `CONFIRMED`, or `PARTIAL` cited as "safe form"; the questions counted per file: 5, 6, 6, 8, 7, 11 |
| 4 | §What a spec may cite: `CONFIRMED` ids per file, the `UNSOURCED` ones not to cite, and all 60 `PARTIAL` claims with what does not hold and the safe form, copied from each row file's "What does not hold" | `idx08.py` asserts the claim ids in each domain file equal its rows, and the `PARTIAL` set equals the "What does not hold" set |
| 5 | `HANDOFF.md`: state, next action (Phase 2 by `spec-interview`), board, Done so far with the gate row, and the risks paragraph from the grades | Read; 125 lines |
| 6 | `book-design.md` question 3: credits "if they are not in captions", and C5.1 cited for the front matter; both heads name `p1-27` | `git diff` |
| 7 | `verification-log.md` head names `p1-28`; C6.3's "What holds" says KDP "advises" bleed ("should") | `git diff` |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | research/INDEX.md:117 | R1 says AI batch jobs "can take up to 24 hours" (ai-cost C6.1); C6.1 says Google's 24 h is a target and a job expires after 48 h | A batch wait set at 24 h fails Google jobs still running, which are retried and paid twice |
| 2 | Low | research/book-design.md:24 | The credits condition drops "or elsewhere" (C5.2) | A credits page is added when the credits are on the copyright page |
| 3 | Low | research/INDEX.md:131, 144-145, 161-168 | Rows 5 and 6 go to P4-a, whose description does not cover a render per book type at 3 type sizes; rows 22-29 have neither a card nor *ask* | The words-per-page measurement is left out of Phase 4; rows 22-29 get no card |
| 4 | Low | research/INDEX.md:121 | R5's "business type decides foreign cards" rests on the part of C1.3 that does not hold; C3.7 (CONFIRMED) is not cited | A spec cites the failing part of a PARTIAL claim |
| 5 | Low | board/HANDOFF.md:4 | "Last updated by" names the other session | The next session asks the wrong checkout |

Notes: AC1-AC7 hold. All six files checked id by id: CONFIRMED and UNSOURCED lists, all 60 PARTIAL rows word for word, counts against the log. Labels justified; 43 questions in 42 rows, none missing.
Not checked: git diff (no shell); verdicts against web sources (upstream reviews own that).
```

- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: under `p0f-10`, the glob in Files to load became named files, and AC5 (measurements) moved into AC3 (risks), for the limit of about five. Nothing was dropped. AC6 is now AC5.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: AC3 asks again for every measurement, as the old AC5 did; merging the two had narrowed it (`p0f-35`).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: under `p0f-43`, the one log in Files to load became seven files by name, as `p0f-42` split it.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: AC6 added from round 1 of `p1-27`: one Low finding, and the heads of two files.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: AC7 added from round 1 of `p1-28`: two Low findings, no verdict changes.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: evidence per criterion recorded. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). evidence per criterion
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
