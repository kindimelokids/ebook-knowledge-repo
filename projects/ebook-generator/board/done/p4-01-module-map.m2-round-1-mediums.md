---
id: p4-01-module-map.m2-round-1-mediums
title: "Module map: m1's round-1 Mediums, and the ADR follow-ons"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md]
depends_on: [p4-01-module-map.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:53:37+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-01-module-map.m2-round-1-mediums — Module map: m1's round-1 Mediums, and the ADR follow-ons

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-01-module-map.m1-round-1-mediums` round 1 had 5 Medium and 1 Low (quoted on its card). ADR 0006 (data and storage) and ADR 0007 (sign-in), both proposed, also need the map to change.

## Acceptance criteria

- [x] AC1 — Findings 2-7 of `p4-01-module-map.m1-round-1-mediums`'s round 1 are closed in module-map.md (finding 7: the done card's Fixes-table columns are recorded by the orchestrator as not reproducible after the fact).
- [x] AC2 — From ADR 0007: `accounts.handle(request)` and the tables `accounts_verifications` and `accounts_rate_limits`, each with a deletion row.
- [x] AC3 — From ADR 0006: an expiry option on `blob-store.put`; the `closure/` prefix; the erasure-record prefixes `closure/erasures/` and `library/erasures/` with deletion rows; the post-restore replay step.
- [x] AC4 — The check script still finds no upward edge, no cycle, and every owned item with a deletion fate; INDEX exact.
- [x] AC5 — From ADR 0008: each SMS's DLT template ID lives in the `languages` catalogue beside its wording, and `messaging` reads it from there.
- [x] AC6 — Round-2 Medium of `p4-01-module-map.m1-round-1-mediums` (quoted on its done card): when `addVersion` refuses a job because another job added a disclaimer kind meanwhile, the map says what happens (re-read `disclaimerOf` and re-render within the same attempt, or not), checked against f07 AC19 and the fix and rewrite criteria.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m1-round-1-mediums.md` | the findings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | its module-map follow-ups |
| `projects/ebook-generator/adr/0007-sign-in.md` | its module-map follow-ups |

## Out of scope

- Accepting either ADR (the Phase 4 gate does).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 1 items fixed (first draft split the race policy across generation and edits; moved into library).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 7 Medium, 3 Low), reviewer-architecture, 2026-12-24, pinned 294d6b9
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | module-map.md:130; 0006 Decision 2 | step 6's fixed-key put is refused on retry (no overwrite); "already exists" not treated as done |
  | 2 | Medium | module-map.md:32, :136-138 | replayErasures needs to list a prefix; blob-store has no list |
  | 3 | Medium | module-map.md:136-138, :161, :131-132 | a restored closure_requests row is not handled by the replay (second final message, or contact left) |
  | 4 | Medium | module-map.md:121, :125-126, :56 | cancel's two writes not atomic; step 1 check-then-set races cancel |
  | 5 | Medium | module-map.md:125, :163, :50 | a library.remake during the wait, or an in-flight preview image write, can land after library.eraseUser |
  | 6 | Medium | module-map.md:262-266 | addVersion's added page and re-render bypass the validator; the stored check record is stale |
  | 7 | Medium | module-map.md:52, :125, :46 | orders.running vs an accepted order awaiting per-book payment unstated |
  | 8 | Low | module-map.md:127-128, :46 | finalNoticeFacts read at step 5, not as of confirmation |
  | 9 | Low | module-map.md:262-263, :50 | book-row lock held across a multi-format render; addVersion's return not shown |
  | 10 | Low | module-map.md:120-122, :133 | step 1 async leaves an ordering gap; step 8 send-then-erase not idempotent |
  AC1-AC5 met; round-1 findings 2-6 of m1 closed; own script: 28 modules, 122 edges, none up or sideways, no cycle, 50/50 deletion fates, 14 eraseUser called; 298 lines; INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m1-round-1-mediums`'s round-1 FAIL (its Mediums and Low) and the follow-ups ADRs 0006 and 0007 list.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): AC1-AC6 closed in `architecture/module-map.md` (298 lines, INDEX exact). m1 r1 findings: 2 closure steps are numbered `jobs.step`s with a restart sweep; 3 `cancel` only while `waiting`, a compare-and-set to `erasing`; 4 `billing.finalNoticeFacts` stored on the closure row before erasure; 5 `jobs` port must delete a done or abandoned payload (requirement on p4-06); 6 a stopped preview counts in `orders.running` until `JobEnded`; 7 (the done card's Fixes-table columns) cannot be reproduced after the fact, for the orchestrator to note. m1 r2 race: `addVersion` adds a raced kind under the book lock and re-renders; refuses only outside N..N+2 (A11). ADR 0007: `accounts.handle`, `accounts_verifications`, `accounts_rate_limits`; ADR 0006: `put` expiry, `closure/`, both erasure-record prefixes, `replayErasures` on closure and library; ADR 0008: `languages.sms` returns the DLT template id. Script: 28 modules, 122 edges, none up or sideways, no cycle, 50/50 owned items with a deletion fate, 14 eraseUser called. Pre-flight walked 2026-12-24, 1 item fixed (the race policy moved into `library` so one module holds it).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: AC1 finding 7 (done/p4-01-module-map.md's Fixes table lacks Reproduced?/Verified by) recorded as not reproducible after the fact; the table is history and is not edited.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. map 298 lines; check script: 28 modules, 122 edges, none up or sideways, no cycle, 50 owned items with deletion fates, 14 eraseUser
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p4-01-module-map.m3-deletion-hardening`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
