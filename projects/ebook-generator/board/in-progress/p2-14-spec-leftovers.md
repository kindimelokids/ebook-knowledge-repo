---
id: p2-14-spec-leftovers
title: "SPEC.md: the Medium and Low findings of round 1, before any feature file"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-01-spec]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T01:00:03+0530
branch: 
severity: Medium
source: review of p2-01-spec rounds 1 and 2, 2026-12-22
created: 2026-12-22
---

# p2-14-spec-leftovers — SPEC.md: the Medium and Low findings of round 1, before any feature file

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

SPEC.md and the 12 feature cards leave no gap that a feature-file writer would fill with a guess. Do this before
any of `p2-02` to `p2-13` is claimed.

Source: review of p2-01-spec round 1 (findings 6 to 16).

## Acceptance criteria

- [ ] AC1 (6) — The owner's 3 retries fit N4's 30 minutes (ask how, if they cannot). When generation fails, a buyer who paid the per-book price gets back what they paid, as the owner
      decides (ask); F3 and F10 agree.
- [ ] AC2 (7) — KICKOFF §6's "QnA" input is in F2, or the owner says it is the MCQs (ask).
- [ ] AC3 (8) — N1 and C8 say whether ₹20 is the cost or the price of a Basic book, as the owner decides (ask).
- [ ] AC4 (9) — HANDOFF's decisions record the "keep original" exception for uploads, and C4 states it.
- [ ] AC5 (10) — "Left to Phase 4" names `research/INDEX.md`'s risks so they cannot be read as SPEC.md's R-ids.
- [ ] AC6 (11) — C7 keeps RBI's rules and drops one provider's retry schedule.
- [ ] AC7 (12) — F5 to F12 each have Trigger, Steps, Success and Failure modes, as F1 to F4 do; every failure
      mode is the owner's answer or follows from one (ask where it does not).
- [ ] AC8 (13) — Each feature card loads what its criteria must trace to (KICKOFF §3 and §6, and the research
      rows its flow cites); the feature index and `specs/INDEX.md` are updated by one card at the end, not by
      each feature card in parallel.
- [ ] AC9 (14, 15, 16) — "the hosting" leaves Scope's Phase 4 list (C1 locks it); HANDOFF's board lists each card
      once; the tier names and the four reader levels trace to an owner answer (ask if they do not).
- [ ] AC10 (round 2: 2) — N5's rule for a reflowing EPUB's text styles agrees with KDP's rule for reflowable
      body text (`book-design` C7.2, safe form).
- [ ] AC11 (round 2: 3) — SPEC.md says whether readability has a free programmatic check (KICKOFF §3), and if
      not, HANDOFF's decisions record that narrowing.
- [ ] AC12 (round 2: 4) — "The editor shows the page count while the user edits" traces to an owner answer, or
      goes.
- [ ] AC13 (round 2: 5) — The glossary defines the AI judge, the AI check for sensitive content and the paid
      "check with AI", and says whether the paid check can set off R24.
- [ ] AC14 (from `p2-01-spec.f1`) — SPEC.md says how long the free outline and chapter 1, and a 7-day fix, may
      take, as the owner decides (ask).
- [ ] AC15 (from round 1 of `p2-01-spec.f1`) — F4 says what happens when the AI judge finds medical, legal or
      financial content in a book whose topic the order-time check did not flag (no confirmation exists), as the
      owner decides (ask); F4's reason no longer claims a confirmation that may not exist.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/skills/spec-interview/SKILL.md` | how to ask |
| `specs/SPEC.md` | the findings' lines |
| `KICKOFF.md` §3, §6 | settled |
| `board/review/` or `board/done/p2-01-spec.md` | round 1's findings |

## Out of scope

- The feature files themselves.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-01` (8 Medium, 3 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC10 to AC13 added from round 2 of `p2-01` (3 Medium, 1 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: owner answers already given (asked with the fix card, to ask once): AC1 — a failed per-book
  order is retried up to 3 times, then the money is refunded automatically; AC2 — QnA is open questions with
  model answers, separate from MCQs; AC3 — ₹20 is the buyer's price of a Basic book, not our cost. AC14 added.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC15 added from `p2-01-spec.f1`. Note for AC13: R24 now acts at order time only.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
