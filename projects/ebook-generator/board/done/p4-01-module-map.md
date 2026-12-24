---
id: p4-01-module-map
title: "The module map: every feature's modules, their boundaries, and the core-first slice"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T22:30:33+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-01-module-map — The module map: every feature's modules, their boundaries, and the core-first slice

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Phase 5 splits work into cards that never touch the same files. That needs a module map first: which module owns which behaviour and data, and which calls are allowed between them.

## Acceptance criteria

- [x] AC1 — `architecture/module-map.md` maps every flow F1-F12 of SPEC.md to the modules that carry it; each module has one owner of its data, and no file, table or job queue belongs to two modules.
- [x] AC2 — Allowed calls between modules are listed, and no cycle exists (a table or diagram that shows it).
- [x] AC3 — The core-first slice (owner 2026-12-23: order, pay, download the PDF, in English and Hindi) is marked: the modules it needs, and what each later feature adds.
- [x] AC4 — Choices that wait for an ADR (hosting, jobs, renderer, payment provider, AI provider) are named as ports the map does not decide, each with the card that decides it.
- [x] AC5 — `architecture/INDEX.md` lists every document in the folder with exact line counts.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/specs/SPEC.md` | flows F1-F12, roles, NFRs |
| `projects/ebook-generator/specs/GLOSSARY.md` | terms |

## Out of scope

- Picking any vendor or library (ADR cards do).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 6 items fixed (table prefixes, event queues, admin lists and notEnded, tier settings, A6 risk link, validator core scope).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 3 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned c2001d8
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | module-map.md:98, :53, :86 | F1 deletion only partly mapped: account-closure's calls leave out generation, validator, metering; those and orders, edits, fixes, notifications have no erase in their interfaces; rule 2 forbids cross-module SQL; feature-01 AC28/AC30 fail |
  | 2 | Medium | module-map.md:53, :83-86 | "deletion waiting" (f01 AC25) lives in rank-9 closure_requests; orders, billing, edits, fixes must refuse work while it waits but cannot read it |
  | 3 | Medium | module-map.md:83, :81, :69, :79 | missing downward edges: orders→images, library→notifications/jobs, accounts→jobs, validator→layout |
  | 4 | Medium | module-map.md:36, :72, :152 | no delivery path for core sign-in messages (email link, reset, codes): accounts (rank 1) cannot call notifications (rank 2) |
  | 5 | Low | module-map.md:37, :45, :173 | no module owns the image model per tier |
  44 owned items unique; no upward edge; ports name real cards; core slice matches the owner; A1-A7 labelled; INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix |
|---|---|---|
| 1 | High: F1 deletion only partly mapped | 14 modules gain an idempotent `eraseUser(userId, bookIds)`; `account-closure` moves to rank 10 (`app` 11) and calls each as its own `jobs.step` after `running(userId)` is false; `notifications.sendFinal` keeps no address; new §Account deletion table gives every owned table, prefix and queue its fate (erased, anonymised, kept for a stated legal reason tagged UNVERIFIED, or nothing to erase); rule 8 keeps it complete |

- Round 2: PASS (0 Critical, 0 High, 4 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned a47b17e
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | module-map.md:118-122, :144 | closure reads contact once; where it is kept between steps is unnamed: a resumed job loses it or the runner keeps it (AC28) |
  | 2 | Medium | module-map.md:87, :118, :51 | nothing stops a free preview at confirmation (AC24); closure never calls generation.stop |
  | 3 | Medium | module-map.md:144, :118 | a refund notice queued by the last failing order is dropped by "a step for an erased id does nothing" (AC26) |
  | 4 | Medium | module-map.md:38, :129 | catalog.quote takes no user or book, so catalog.eraseUser cannot find the user's quotes (AC30) |
  | 5 | Low | module-map.md:54-55, :87-88 | rank-10 row listed before rank-9 |
  | 6 | Low | card Fixes table | no "Reproduced?"/"Verified by" columns |
  Round-1 High closed (script: 44 items each with a deletion fate; 14 eraseUser, all called; no upward edge, no cycle); AC1-AC5 hold; INDEX exact.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9 (architect): wrote `architecture/module-map.md` (27 modules, ranks 0-10, every call points down; F1-F12 mapped; core-first slice; 10 ports) and `architecture/INDEX.md`. Gaps for the orchestrator: no card decides the render engine, the text or image AI provider, file storage, the database, sign-in, or email and SMS; each needs an ADR card before Phase 6. `p4-02`, `p4-11`, `p4-12` write into `architecture/` without `architecture/INDEX.md` in `modules`. `p4-02` should take the back-cover cap's value from `layout` (module map A5). Pre-flight not yet ticked on the card (board edits other than this log are not this session's).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC4: the orchestrator filed p4-13..p4-18 for the ports no card decided and named them in §Ports; project INDEX row 7 updated by the orchestrator.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed in `architecture/module-map.md` (now 254 lines; INDEX count updated): `eraseUser(userId, bookIds)` on the 14 modules that hold user or book data; `account-closure` moved to rank 10 (`app` 11) and calls all 14; new §Account deletion walks every owned table, prefix and queue (erased, anonymised, or kept as payment records, `UNVERIFIED` which ones, for a lawyer); rule 8 added. The four mediums are untouched, except that closure now also calls `catalog`, `metering`, `images`, `validator`, `generation` and `admin`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; its findings added to `p4-01-module-map.m1-round-1-mediums` as AC3.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
