---
id: p4-12-architecture-gate
title: "The Phase 4 gate packet: decisions, prototypes passed, open risks"
phase: 4
agent: orchestrator
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/phase-4-gate.md]
depends_on: [p4-01-module-map, p4-02-book-schema, p4-04-renderer-bench, p4-10-print-files, p4-11-cost-model]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T04:18:04+0530
branch: 
created: 2026-12-23
---

# p4-12-architecture-gate — The Phase 4 gate packet: decisions, prototypes passed, open risks

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

KICKOFF §7: the Phase 4 gate is review plus prototypes pass.

## Acceptance criteria

- [ ] AC1 — `architecture/phase-4-gate.md` lists each ADR, prototype and document with its verdict, what each prototype proved, and every risk R1-R6 as settled or still open with its owner.
- [ ] AC2 — Questions only the owner, a lawyer or an accountant can answer are listed for the owner.
- [ ] AC3 — (owner) Moved from `p4-01-module-map.m11-gathered` AC3: a pack payment pending at confirmation follows the owner's Phase 4 gate answer to OQ-D1 (HANDOFF gate list); the module map's provisional refund, labelled the author's choice, is changed to match the answer if it differs.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |

## Out of scope

- Phase 5 planning.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). The gate packet lists every deferred item (hosting, image AI, live payments, SMS/email, print services) with what would switch it on; owner questions take the recommended option, marked delegated, for one batch review.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision: the Phase 4 gate passes with `p4-07` and `p4-09` deferred; they run before launch, not before Phase 5 (HANDOFF §Decisions). The packet passes with these two listed as deferred, each with its risk and what would switch it on; KICKOFF §7 "prototypes pass" applies to the prototypes that run locally.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: restored: commit ba64af6 had truncated this card to its last log line (a script bug: the file was opened for writing before it was read). Content from ba64af6^ plus the 2026-12-28 line, unchanged.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
