---
id: p0f-55-lean-review
title: Lean review — no follow-up cards for paper Mediums, review depth by risk, time-boxed Phase 4
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: in-progress
modules: [AGENTS.md, factory/standards/review-loop.md, factory/standards/severity-rubric.md, factory/agents/orchestrator.md, projects/ebook-generator/board/HANDOFF.md]
depends_on: [p0f-54-cost-levers]
repo: knowledge-repo
severity: Medium
source: owner decision 2026-12-27 ("File the card", on the retrospective's changes 1-3)
created: 2026-12-27
review_round: 0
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

- [ ] AC1 — **No follow-up cards for paper Mediums and Lows** (`review-loop.md` §The loop step 5 and §Follow-up cards;
  AGENTS.md rule 6). A Medium or Low on a document card (research, spec, design, ADR, architecture, plan) is added to one
  `known-issues.md` per module or feature (path stated, INDEX-first, ≤300 lines). It is not filed as a card. The list
  is read when code for that module is planned (Phase 5) or built (Phase 6). Code cards keep today's rule.
  `split.sh`'s printed steps and `review-loop.md:175`, `:205` and `:231` agree with the new rule.
- [ ] AC2 — **Review depth by risk** (`orchestrator.md` §Cost discipline, and HANDOFF's model and effort table as a
  new decision row, not an edit of the old one):
  - `xhigh` only for payment, refund and deletion *code* and for phase-gate cards;
  - a paper design or ADR gets Opus at `high`;
  - wording and spec follow-ups get Sonnet 5.5 at `low`.
  This replaces "xhigh for reviews of design, payment and gate cards" from p0f-54.
- [ ] AC3 — **Time-boxed Phase 4** (HANDOFF §Next action): a written list of the remaining Phase 4 cards, each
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

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: filed on the owner's "File the card", after the retrospective (about
  3.5-6 weekly Pro allowances left at the current process, roughly 40-50% less with these changes; an estimate). Runs
  first after the weekly reset on 2026-12-29, after `p0f-54` (shared modules).
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: claimed.
