---
id: p4-01-module-map.m9-gathered
title: "Module map: recheck wording, recurring failed finality, consolidated check, OQ-D3 option"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m8-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:24:04+0530
branch: 
created: 2026-12-24
---

# p4-01-module-map.m9-gathered — Module map: recheck wording, recurring failed finality, consolidated check, OQ-D3 option

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m8-gathered` round 1 (quoted on its done card).

## Acceptance criteria

- [ ] AC1 — Findings 1, 2 and 4 of `p4-01-module-map.m8-gathered`'s round 1 are closed: the map row and the section lead-in say recheck closes only a decided or still-created payment and leaves an authorized one listed; 'a failed read is final' is scoped to one-time payments and tagged UNVERIFIED for renewal and retry debits (0001 F2, RQ7 (f)), or recurring debits keep being read; OQ-D3 offers resuming the paused plan on its still-live earlier mandate as an option, not only as a rejected alternative.
- [ ] AC2 — Finding 3: one consolidated regression check (check_map_all.py: every assertion from check_m4..m8 and check_f1 as they stand now) is embedded on this card and passes on the result; the card says which earlier inline copies it supersedes.
- [ ] AC3 — check_map2 clean; every file ≤300 lines; INDEX exact.
- [ ] AC4 — Moved from `p4-01-module-map.m8-gathered` AC3 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m8-gathered.md` | the findings |
| `projects/ebook-generator/architecture/deletion-payments.md` | recheck, finality |
| `projects/ebook-generator/adr/0001-payment-provider.md` | F2, RQ7 |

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

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m8-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
