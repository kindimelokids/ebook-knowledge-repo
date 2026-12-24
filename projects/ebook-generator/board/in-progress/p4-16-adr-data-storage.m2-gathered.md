---
id: p4-16-adr-data-storage.m2-gathered
title: "ADR 0006: gathered findings"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0006-data-and-storage.md]
depends_on: [p4-16-adr-data-storage.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:13:04+0530
branch: 
created: 2026-12-24
---

# p4-16-adr-data-storage.m2-gathered — ADR 0006: gathered findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b): run near the Phase 4 gate. Source: `p4-16-adr-data-storage.m1-round-1-mediums` round 1 (quoted on its card).

## Acceptance criteria

- [ ] AC1 — Findings 2-8 of `p4-16-adr-data-storage.m1-round-1-mediums`'s round 1 are closed: the pending record agrees with account-deletion.md (or a map follow-up is filed) and which record wins is stated; A2's bound carries Decision 3's condition and the shared-copy AC11 exposure is in OQ3; edge-test step 4 waits out the first URL's copy and tests a cache=0 refill; step 1 has a positive control; ₹2,596; the stream price shows cached reads; OQ1 separates Supabase and Vercel Pro.
- [ ] AC2 — ≤300 lines; adr/INDEX.md exact.
- [ ] AC3 — Round-2 finding 5 of `p4-16-adr-data-storage.m1-round-1-mediums`: replay precedence is stated per closure, not per user folder.
- [ ] AC4 — Round-1 findings 2-3 of `p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel` (quoted on its done card): reconcile order across one user's closures and the closing flag set by a recreated waiting row; :107 and LQ2 describe records as ids, states and times.
- [ ] AC5 — Round-2 findings of `p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel` (quoted on its done card): the restore runbook stops writes (or re-drains) before replacing the database, or the window names a post-drain commit; LQ2 and :93 state record life as 8 days past the put; erasing gets a record or the mid-erasure restore case and done's timing are stated.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-16-adr-data-storage.m1-round-1-mediums.md` | the findings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | the ADR |
| `projects/ebook-generator/architecture/account-deletion.md` | replay |

## Out of scope

- Accepting the ADR (the Phase 4 gate does).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-16-adr-data-storage.m1-round-1-mediums`'s round-1 FAIL (its High is fixed on that card).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
