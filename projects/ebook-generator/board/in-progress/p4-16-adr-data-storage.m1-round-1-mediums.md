---
id: p4-16-adr-data-storage.m1-round-1-mediums
title: "ADR 0006: round 1's Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0006-data-and-storage.md]
depends_on: [p4-16-adr-data-storage]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:49:32+0530
branch: 
created: 2026-12-24
---

# p4-16-adr-data-storage.m1-round-1-mediums — ADR 0006: round 1's Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-16-adr-data-storage` round 1 had 5 Medium and 2 Low (quoted on its card). ADR 0006 is proposed, so it can still be edited until the Phase 4 gate.

## Acceptance criteria

- [ ] AC1 — Findings 2-8 of `p4-16-adr-data-storage`'s round 1 are closed in adr/0006-data-and-storage.md, each checked against its cited page.
- [ ] AC2 — OQ1 as asked of the owner states the per-book comparison with the Basic price, what a 'no' means, and any plan the choice requires.
- [ ] AC3 — A list operation, if added to `blob-store`, is carried to the module map through `p4-01-module-map.m2-round-1-mediums` or a new card.
- [ ] AC4 — ≤300 lines; adr/INDEX.md exact.
- [ ] AC5 — Findings 4-5 of `p4-16-adr-data-storage.f1-expired-url-cache`'s round 1 (quoted on that card): Decision 3's cached reads for function inputs agree with the library/ fresh-only constraint; the 94.5 MB figure is cited to the row that states it.
- [ ] AC6 — Round-2 findings of `p4-16-adr-data-storage.f1-expired-url-cache` (quoted on its done card): the per-pathname shared-copy open point is named, tested by the edge test (a second URL for the same object) and bounded; the 60 s after-delete gap is moved out of 'meets the spec' and follows the owner's Phase 4 gate answer; the edge test reads an outright refusal and separates delete invalidation from max age.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-16-adr-data-storage.md` | the findings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | the ADR |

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

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-16-adr-data-storage`'s round-1 FAIL (its Mediums and Lows).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
