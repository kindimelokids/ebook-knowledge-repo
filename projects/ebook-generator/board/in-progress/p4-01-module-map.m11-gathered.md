---
id: p4-01-module-map.m11-gathered
title: "Module map: anchored restore assertions, owner AC"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/account-deletion.md]
depends_on: [p4-01-module-map.m10-gathered.f1-puts-after-commit-check]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:51:01+0530
branch: 
created: 2026-12-24
---

# p4-01-module-map.m11-gathered — Module map: anchored restore assertions, owner AC

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m10-gathered` round 2 finding 2 (quoted on its done card). Run after `p4-01-module-map.m10-gathered.f1-puts-after-commit-check`, which owns the same check.

## Acceptance criteria

- [ ] AC1 — Finding 2 of `p4-01-module-map.m10-gathered`'s round 2 is closed: the restored assertions (restoreOutcomes in the replay's one db.tx; restored queue entries run only after the replay; puts after the commit) match with a right boundary, so 'only after the replay begins, alongside it' and a db.tx 'of billing's own, committed after' fail; each has a mutation on the card that it catches.
- [ ] AC2 — The whole suite passes on the result.
- [ ] (owner) AC3 — Moved from `p4-01-module-map.m10-gathered` AC4 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.
- [ ] AC4 — Findings 1-3 of `p4-01-module-map.m10-gathered.f1-puts-after-commit-check`'s round 1 (quoted on its done card) are closed: check_puts's inside-the-transaction test catches any write of an owed record (written, stored, saved, put), not only the word put; its after-commit test fails when a sentence contradicting the required one is added in the same span; the class section's counts and the m6 :21 pairing are corrected.
- [ ] AC5 — The card states, in one paragraph, what these text checks can and cannot catch (a regression aid over the docs' wording, not proof of the design), so later cards do not keep hardening them against every rewording; any remaining gap of that kind is recorded there, not carded.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m10-gathered.md` | the finding |
| `projects/ebook-generator/architecture/account-deletion.md` | the done replay |

## Out of scope

- Owner answers.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m10-gathered`'s round-2 split.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
