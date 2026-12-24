---
id: p4-01-module-map.m5-gathered
title: "Module map: gathered findings (replay order, erasure leftovers, ADR alignment)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m4-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:26:38+0530
branch: 
created: 2026-12-24
---

# p4-01-module-map.m5-gathered — Module map: gathered findings (replay order, erasure leftovers, ADR alignment)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m4-gathered` round 1 findings 2-4 (quoted on its card), plus alignment with ADR 0006 (`recordDue`), ADR 0007 (`p4-17-adr-sign-in.m1-round-1-mediums`) and ADR 0008 as they stand after their last cards.

## Acceptance criteria

- [ ] AC1 — Findings 2-4 of `p4-01-module-map.m4-gathered`'s round 1 are closed: replay orders one user's closures by stateAt and sets the closing flag from the user's latest; every closure_requests row of an erased user is erased; no notice row or message lands after notifications.eraseUser (provider events during step 6).
- [ ] AC2 — account-deletion.md follows ADR 0006's `recordDue` outbox (flag set in the committing tx, sweep by flag every 10 minutes, nothing owing a record removed, runbook drain) and the m2 card's final text.
- [ ] AC3 — Alignment: billing calls accounts.markPaid when a pack is bought (0007: any payment counts as paid, author's choice); L4/L5 described as rupee budgets with no user; L5 is now a per-number count for every number (9/day across requesters).
- [ ] AC4 — check_map2.py clean; both files ≤300 lines; INDEX exact.
- [ ] AC5 — account-deletion.md follows p4-16.m2's 0006: the runbook stops writes (maintenance page, job runner paused) before the drain until the reconcile ends; records expire 8 days after they are written; one user's closures reconcile oldest first, an older live row set to cancelled; done is owed by the tx that moves the row to erasing and no erase step starts before it is stored; book records owed through recordDue, blobs kept until written.
- [ ] AC6 — account-deletion.md §After a database restore matches 0006 item 3 after p4-16.m2: confirmed and done replays re-run the confirmation's own effects (flag, plan, mandates) in their own db.tx; done also sets row and flag to erasing before eraseUser (the shared function from p4-01.m4's round-2 fix).
- [ ] AC7 — Round-2 findings 1-5 of `p4-01-module-map.m4-gathered` (quoted on its done card): replay orders one user's closures oldest first (0006); done replay waits on billing.unclaimed or handles restored unclaimed payments without refunding a delivered book; replay's steps 6 and 8 run before the job runner starts, or restored queue entries are cancelled first; the stale notice facts after a recreated row are recorded as a limitation (or re-derived); beginErasure's signature and the skip-step-7 instruction are stated.
- [ ] AC8 — Moved from `p4-01-module-map.m4-gathered` AC2: round-1 finding 8 of `p4-01-module-map.m3-deletion-hardening` (a pack payment pending at confirmation) follows the owner's Phase 4 gate answer, recorded in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/review/p4-01-module-map.m4-gathered.md` | the findings (done/ once closed) |
| `projects/ebook-generator/architecture/module-map.md` | the map |
| `projects/ebook-generator/architecture/account-deletion.md` | the deletion design |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | §Deletion and backups |
| `projects/ebook-generator/adr/0007-sign-in.md` | §Limits |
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

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m4-gathered`'s round 1.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
