---
id: p4-01-module-map.m6-gathered
title: "Module map: gathered findings (held payments, restored queue entries, replay bypasses)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m5-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:43:30+0530
branch: 
created: 2026-12-24
---

# p4-01-module-map.m6-gathered — Module map: gathered findings (held payments, restored queue entries, replay bypasses)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m5-gathered` round 1 findings 3-7 (quoted on its card), plus ADR 0001 follow-ups.

## Acceptance criteria

- [ ] AC1 — Findings 3-7 of `p4-01-module-map.m5-gathered`'s round 1 are closed: a held payment has a settle path that records the outcome in billing (delivered or refunded, never neither); restored messaging.send entries for an erased contact are dropped before the runner starts; library's replay deletes a book despite isClosing; a done replay's mandate cancels run before billing.eraseUser or keep what they need; notifications' allowed calls list isErasing.
- [ ] AC2 — ADR 0001 follow-ups: module-map Gaps line about payments vs billing is stale (0001 now says billing); billing.mandates must not treat a UPI token in cancellation_initiated as cancelled ("not a final state", 0001 E33).
- [ ] AC3 — check_map2.py clean; both files ≤300 lines; INDEX exact.
- [ ] AC4 — From `p4-05-payment-provider.m1-round-1-mediums` round-1 finding 3: handleProviderEvent leaves a second payment on the same Razorpay order to Razorpay's own refund (never captured; refunds FAQ, E18) and refunds only one on another order, as ADR 0001's AC22 row says after `p4-05-payment-provider.m2-gathered`.
- [ ] AC5 — Round-2 finding of `p4-01-module-map.m5-gathered` (quoted on its done card): the store-outage bound names what restarts step 6 (and step 1's put) after the store answers, with a cadence, or requires one of p4-06.
- [ ] AC6 — Moved from `p4-01-module-map.m5-gathered` AC8 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/review/p4-01-module-map.m5-gathered.md` | the findings (done/ once closed) |
| `projects/ebook-generator/architecture/module-map.md` | the map |
| `projects/ebook-generator/architecture/account-deletion.md` | the deletion design |
| `projects/ebook-generator/adr/0001-payment-provider.md` | E33, Follow-ups |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC19-AC31 |

## Out of scope

- Owner answers (OQ-D1, OQ-D2 stay questions).
- risk-001.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m5-gathered`'s round 1.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
