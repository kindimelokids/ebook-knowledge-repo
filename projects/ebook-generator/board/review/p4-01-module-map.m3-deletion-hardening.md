---
id: p4-01-module-map.m3-deletion-hardening
title: "Module map: deletion hardening and the round-1 follow-ons"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m2-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T11:04:38+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-01-module-map.m3-deletion-hardening — Module map: deletion hardening and the round-1 follow-ons

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-01-module-map.m2-round-1-mediums` passed with 7 Medium and 3 Low (quoted on its done card). ADRs 0007 and the book schema add items. The map is at 298 of 300 lines, so this card also splits it.

## Acceptance criteria

- [x] AC1 — The map is split so every document stays ≤300 lines: §Account deletion (and anything else that needs room) moves to its own document under architecture/, with an INDEX row and links both ways.
- [x] AC2 — Findings 1-10 of `p4-01-module-map.m2-round-1-mediums`'s round 1 are closed (finding 2 by adding a prefix list to `blob-store`, or another stated way).
- [x] AC3 — From ADR 0007 (revised): `accounts_links` with a deletion row; `messaging.priceOf(contact, kind)` for the daily SMS budget; the code limits' counts in `accounts_rate_limits`.
- [x] AC4 — From the book schema (owner decision D-Q2): rule 6 adds that a user's own edit keeps the same set of parts as its madeFrom version.
- [x] AC5 — The check script still finds no upward edge, no cycle, and every owned item with a deletion fate; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m2-round-1-mediums.md` | the findings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | blob-store |
| `projects/ebook-generator/adr/0007-sign-in.md` | accounts additions |
| `projects/ebook-generator/architecture/book-schema.md` | D-Q2 |

## Out of scope

- Accepting any ADR (the Phase 4 gate does).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 1 items fixed (state names moved out of the closure row's owned-data column).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m2-round-1-mediums`'s round-1 PASS (7 Medium, 3 Low) and the follow-ons from ADR 0007's round 1 and the schema's owner answers.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): AC1-AC5 done. Split: new `architecture/account-deletion.md` (101 lines; steps, safety table, deletion fates, restore replay), `module-map.md` 260 lines with a pointer section and links both ways; INDEX row added, counts exact. m2 findings 1-10 closed (put returns `exists`, `blob-store.list`, restored row erased without a second send, ambient `db.tx` makes close and cancel one commit each, `library.running` and a write-then-check backstop, raced page gets `validator.freeChecks`, pending per-book payment counts as running, facts read at confirmation, no render under the lock and `addVersion`'s return shown, step 7 keyed send). ADR 0007: `accounts_links`, `messaging.priceOf`, L2-L5 counts. D-Q2: `book-model.sameShape` in rule 6. ADR 0006: `library` reads `fresh` (useCache false). Script: 28 modules, 124 edges, none up or sideways, no cycle, 49/49 owned items with a fate, 14 eraseUser all in the steps. Pre-flight walked 2026-12-24, 1 item fixed (state names out of the Owns column).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Split: account-deletion.md 101 lines, module-map.md 260; checker on both files: 28 modules, 124 edges, none up or sideways, no cycle, 49/49 owned items with a fate, 14 eraseUser in steps. Card modules widened to the new file and architecture/INDEX.md.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
