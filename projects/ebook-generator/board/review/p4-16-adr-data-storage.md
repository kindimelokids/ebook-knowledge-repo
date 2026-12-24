---
id: p4-16-adr-data-storage
title: "ADR: the database and file storage"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0006-data-and-storage.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:36:00+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p4-16-adr-data-storage — ADR: the database and file storage

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The module map's `db` and `blob-store` ports have no deciding card and no evidence card.

## Acceptance criteria

- [x] AC1 — `adr/0006-data-and-storage.md` follows `factory/templates/adr.md` and decides the database and file storage, citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact.
- [x] AC2 — It covers India data residency where the research names it, backups, cost at the expected scale, and how it works with the hosting the `p4-06` ADR picks (or states the assumption if `p4-06` is not yet accepted).
- [x] AC3 — The decision names the port's module from the module map, keeps every vendor type inside that module's adapter, records at least two rejected alternatives with why, and states what would make the team revisit it.
- [x] AC4 — `adr/INDEX.md` lists it with its exact line count.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/architecture/module-map.md` | §Ports the map does not decide, and the module that holds this port |

## Out of scope

- Writing app code.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 9 items fixed (one decision for both ports, prices tagged unmeasured with a bill trigger, totals UNVERIFIED, Supabase Storage cost corrected, two paraphrases unquoted, an unsourced Neon claim removed, two claims narrowed, a source for the storage saving, a table row).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): wrote `adr/0006-data-and-storage.md` (253 lines, proposed): Supabase Postgres in Mumbai `ap-south-1` + a private Vercel Blob store in `bom1`; downloads via the app then 60 s origin-read signed URLs; daily backups 7 days, erasure records (8-day TTL) replayed after any restore. Pre-flight against reviewer-architecture ADR checklist on 2026-12-24: 9 items fixed. Not done here: the `adr/INDEX.md` row (AC4, the coordinator adds it), ticking the pre-flight line, commit. Open: LQ1, LQ2 (lawyer), OQ1, OQ2 (owner); follow-ups listed in the ADR §Consequences.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Status proposed. Follow-ups filed on p4-01-module-map.m2 (blob expiry, closure/ prefix, erasure records, replay).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
