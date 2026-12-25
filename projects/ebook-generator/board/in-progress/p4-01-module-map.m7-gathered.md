---
id: p4-01-module-map.m7-gathered
title: "Module map: gathered findings (dropQueued interface, mandate retry limit)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m6-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:00:24+0530
branch: 
created: 2026-12-24
---

# p4-01-module-map.m7-gathered — Module map: gathered findings (dropQueued interface, mandate retry limit)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m6-gathered` round 1 (quoted on its done card). Finding 5 went to p4-06.

## Acceptance criteria

- [ ] AC1 — Findings 4 and 6 of `p4-01-module-map.m6-gathered`'s round 1 are closed: jobs' interface (or messaging's own index) supports dropping a contact's queued entries without reading the runner's storage, as a requirement on p4-06 if jobs changes; a mandate cancel entry states its retry limit and what happens when it is reached (the owner alerted with the provider ids kept), so f09 AC28's cancel is never silently lost.
- [ ] AC2 — check_map2 clean; every file ≤300 lines; INDEX exact.
- [ ] AC3 — Round-2 findings 2-4 of `p4-01-module-map.m6-gathered` (quoted on its done card): the refund-read call is either verified against Razorpay's docs or listed in Gaps with a card, and the refund retry names its queue or defers to risk-001; the done record's payment outcomes and the replay's restoreOutcomes and dropQueued are listed in Gaps as additions to ADR 0006; the INDEX row for deletion-payments.md no longer says held payments.
- [ ] AC4 — Moved from `p4-01-module-map.m6-gathered` AC6 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.
- [ ] AC5 — Round-1 findings 2-4 of `p4-01-module-map.m6-gathered.f1-restore-outcome-states` (quoted on its card): the replay never writes refunded without a refund id (re-read the provider, or keep refund-owed); the refund retry stop is set against ADR 0001 Decision 4's 'issued again once payments come in' and recorded as a divergence or deferred to risk-001; an authorized payment Razorpay auto-refunds for not being captured in time maps to a stated end state.
- [ ] AC6 — Round-2 findings of `p4-01-module-map.m6-gathered.f1-restore-outcome-states` (quoted on its card): a late capture of a plan's first payment whose mandate f09 AC28 cancelled has a stated outcome (refunded, or the plan waits for a new mandate), and OQ-D3 covers it; the open window covers recurring debits (ADR 0001 F2's about 4 days and holidays) and counts from the payment's creation, and a replay after the window still reads a payment left created or authorized once; the bound's reasoning matches Razorpay's 'within 3 days of creation'.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m6-gathered.md` | the findings |
| `projects/ebook-generator/architecture/module-map.md` | the map |
| `projects/ebook-generator/architecture/deletion-payments.md` | mandates |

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

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m6-gathered`'s round-1 FAIL (Mediums and Lows).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
