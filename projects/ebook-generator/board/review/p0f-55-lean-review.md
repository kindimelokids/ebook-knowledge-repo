---
id: p0f-55-lean-review
title: Lean review — no follow-up cards for paper Mediums, review depth by risk, time-boxed Phase 4
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: review
modules: [AGENTS.md, factory/standards/review-loop.md, factory/standards/severity-rubric.md, factory/agents/orchestrator.md, projects/ebook-generator/board/HANDOFF.md]
depends_on: [p0f-54-cost-levers]
repo: knowledge-repo
severity: Medium
source: owner decision 2026-12-27 ("File the card", on the retrospective's changes 1-3)
created: 2026-12-27
review_round: 1
review_lines: 1
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-28T23:35:30+0530
branch: 
---

# p0f-55-lean-review — Lean review: no follow-up cards for paper Mediums, review depth by risk, time-boxed Phase 4

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The retrospective of 2026-12-27, measured from git and the board, found these problems:
- 55% of commits are claim/release bookkeeping.
- 47% of done cards and 163 of 181 todo cards are follow-ups.
- No app code exists after 8 days.
- On paper, a follow-up chain does not converge: `risk-001` went from parent to `.f1`, then `.m1`, then `.m2`.

This card changes the review loop so that findings on paper stop spawning cards. Review depth will follow the risk
of the work, and Phase 4 closes on a time box. The two-round cap and the split for a surviving Critical/High are
unchanged.

## Acceptance criteria

- [x] AC1 — **No follow-up cards for paper Mediums and Lows** (`review-loop.md` §The loop step 5 and §Follow-up cards;
  AGENTS.md rule 6). A Medium or Low on a document card (research, spec, design, ADR, architecture, plan) is added to one
  `known-issues.md` per module or feature (path stated, INDEX-first, ≤300 lines). It is not filed as a card. The list
  is read when code for that module is planned (Phase 5) or built (Phase 6). Code cards keep today's rule.
  `split.sh`'s printed steps and `review-loop.md:175`, `:205` and `:231` agree with the new rule.
- [x] AC2 — **Review depth by risk** (`orchestrator.md` §Cost discipline, and HANDOFF's model and effort table as a
  new decision row, not an edit of the old one):
  - `xhigh` only for payment, refund and deletion *code* and for phase-gate cards;
  - a paper design or ADR gets Opus at `high`;
  - wording and spec follow-ups get Sonnet 5.5 at `low`.
  This replaces "xhigh for reviews of design, payment and gate cards" from p0f-54.
- [x] AC3 — **Time-boxed Phase 4** (HANDOFF §Next action): a written list of the remaining Phase 4 cards, each
  marked *before the gate* or *accept and record as a known issue*. It goes to the owner as one AskUserQuestion,
  so Phase 4 closes on recorded decisions, not on emptying the follow-up queue. Nothing is accepted without the
  owner's answer.
- [ ] AC4 — The 155 open `p2-….mN` spec cards are folded, unchanged in content, into one `known-issues.md` per feature
  file. Each Phase 5 planning card lists its feature's file in `Files to load`. The folded cards leave `todo/` by
  `release.sh … done --ungraded -m "folded into known-issues (p0f-55)"` or the protocol's equivalent. No card is
  hand-moved.
- [ ] AC5 — Every changed document stays at or under 300 lines with an exact INDEX. `factory/scripts/tests/any-tool.sh`
  and `board-scripts.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/review-loop.md` | §The loop, §The split, §Depth guard, §Follow-up cards |
| `factory/agents/orchestrator.md` | §Cost discipline (from p0f-54) |
| `AGENTS.md` | rule 6 |
| `projects/ebook-generator/board/HANDOFF.md` | §Next action; §Decisions made since KICKOFF, the 2026-12-27 rows |

## Out of scope

- The two-round cap, severities, the split of a surviving Critical/High, and the rule that every card gets a review.
- Batching claim/release (retrospective change 5); file it separately if the owner wants it.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (§Factory document card) on 2026-12-28, 3 items fixed
  (`standards/INDEX.md`'s line count for review-loop.md; a finding number in HANDOFF's weighing of `risk-001…m2`; who
  checks that planning lists a known-issues file).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

AC3 note: the owner works in autopilot (coordinator brief, 2026-12-28), so the list was not sent as one AskUserQuestion.
The three open choices are marked "owner-delegated 2026-12-28: recommended option" with the options weighed, for the
owner's bulk review at the `p4-12` gate (HANDOFF §Decisions 2026-12-22 is the delegation rule). AC4 and AC5 are not
ticked: see their rows.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `review-loop.md:34-36` (step 5), `:176-178` (split), `:207` (depth guard), `:232-254` (§Follow-up cards: path, INDEX, ≤300, read at Phase 5/6, code keeps the rule); `AGENTS.md:35-40` rule 6; `split.sh:62-63` printed step; agreeing text in `severity-rubric.md:15-16`, `definition-of-done.md:24-25`, `orchestrator.md:45-47`, `skills/review/SKILL.md:65` | yes |
| AC2 | `orchestrator.md:67-74` §Cost discipline; HANDOFF §Decisions, new row 2026-12-28 "Review depth by risk" (line 216); the 2026-12-27 row is unedited (line 211) | yes |
| AC3 | HANDOFF §Next action, "Phase 4, time-boxed" (lines 47-69): 14 remaining cards in 7 rows, each before the gate / deferred / accept and record, with the three delegated choices weighed | yes, delegated (note above) |
| AC4 | 155 cards folded: `grep -c '^### '` and `grep -c '^\`p2-'` over `specs/features/known-issues-f*.md` + `specs/known-issues-spec.md` = 155 each (f01 14, f02 8, f03 15, f04 10, f05 11, f06 15, f07 12, f08 7, f09 16, f10 9, f11 10, f12 10, spec 18); listed in `specs/INDEX.md`. No Phase 5 planning card exists (`board/**/p5-*`: none), so HANDOFF:44 says each must list them. **Not moved:** `release.sh:49-52` refuses `todo/` cards and `:53-57` allows `--ungraded` only from `review/`; no protocol equivalent exists. Filed `p0f-56-fold-release` | partly |
| AC5 | Line counts (`grep -c '^'`): review-loop 254, AGENTS 59, orchestrator 92, severity-rubric 65, definition-of-done 277, review SKILL 102, HANDOFF 267, specs/INDEX 49, known-issues 85-180, p0f-56 80; review-loop INDEX matches its 10 headings. `any-tool.sh` and `board-scripts.sh` **not run** (no shell in the authoring session) | partly |

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: filed on the owner's "File the card", after the retrospective (about
  3.5-6 weekly Pro allowances left at the current process, roughly 40-50% less with these changes; an estimate). Runs
  first after the weekly reset on 2026-12-29, after `p0f-54` (shared modules).
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73 (spec-writer agent): AC1-AC3 written; 155 `p2-…` cards folded into 13
  known-issues lists. Left for the coordinator, who has a shell: run `any-tool.sh` and `board-scripts.sh`, commit and
  push, and release to review. The 155 cards stay in `todo/` until `p0f-56-fold-release` adds a scripted move. The
  three accepted Phase 4 cards are folded into `architecture/known-issues-architecture.md` after `risk-001…m1` leaves
  review.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: coordinator ran the checks the writer could not: `any-tool.sh` exit 0, `board-scripts.sh` 0 failure(s), `bash -n split.sh` ok, 155 entries in the 13 known-issues lists. Committed f14a566. To review.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). AC1-AC3 met; AC4 folded (moving the cards is p0f-56); AC5 tests pass. Next: reviewer-spec.
