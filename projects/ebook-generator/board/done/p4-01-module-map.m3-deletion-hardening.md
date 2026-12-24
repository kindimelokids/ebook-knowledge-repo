---
id: p4-01-module-map.m3-deletion-hardening
title: "Module map: deletion hardening and the round-1 follow-ons"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m2-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T11:04:38+0530
branch: 
created: 2026-12-24
review_round: 2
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
- [ ] AC2 (split: `p4-01-module-map.m3-deletion-hardening.f1-read-only-edits`, `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound`) — Findings 1-10 of `p4-01-module-map.m2-round-1-mediums`'s round 1 are closed (finding 2 by adding a prefix list to `blob-store`, or another stated way).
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
- Round 1: FAIL (0 Critical, 1 High, 7 Medium, 4 Low), reviewer-architecture, 2026-12-24, pinned ea18333
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | account-deletion.md:52-53; module-map.md:84 | library (remakes) now refuses work while isClosing, but f01 AC25 allows downloads during a waiting deletion and f08 AC22 remakes a missing file on download: the download is refused |
  | 2 | Medium | account-deletion.md:57, :59, :77-79 | a cancel before step 1 runs leaves the plan uncancelled, contradicting "the plan stays cancelled" (AC21, AC27) |
  | 3 | Medium | account-deletion.md:99-100 | a restore to a backup before a cancel resumes and erases an account the user kept |
  | 4 | Medium | module-map.md:90 vs account-deletion.md:61 | §Allowed calls omits library.running from closure's polls |
  | 5 | Medium | account-deletion.md:87 | the write-then-row backstop for images (rank 4) cannot check library's book |
  | 6 | Medium | module-map.md:30, :217-219, :251-252 | ambient db.tx (A12) has no rule for calls that must not join a caller's tx; addVersion's short lock and enqueue side effects depend on it |
  | 7 | Medium | module-map.md:221, :48, :50 | the post-race freeChecks record has no owning module or table |
  | 8 | Medium | account-deletion.md:61-65; module-map.md:46 | a pack payment pending at confirmation has no fate (spec silent: owner question) |
  | 9 | Low | account-deletion.md:98-99 | the accepted restore gap lasts until delivery, not "steps 5-7" |
  | 10 | Low | module-map.md:33, :216, :50, :218-219 | sameShape's interface does not say it ignores the disclaimer page; addVersion lacks the revision parameter |
  | 11 | Low | module-map.md:159; book-schema.md:131 | Ports table lacks list and remove; book-schema.md's D-Q2 note stale |
  | 12 | Low | account-deletion.md:49-55 | nothing stops two closure_requests rows for one user |
  m2 findings 1, 2, 8, 9, 10 closed cleanly; crash walk between every pair of steps resumes correctly; own script: 28 modules, 124 edges, none up or sideways, no cycle, 51 owned items with fates, 14 eraseUser called; 260/101/299 lines, INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: remakes refused while a deletion waits, refusing downloads | library no longer refuses remakes; downloads and remakes stay open (f01 AC25, f08 AC22); a remake still counts in step 3 and ends within 30 min (f08 AC23); library→accounts edge removed; every isClosing refusal swept against AC25 (orders, billing, fixes, edits refuse exactly AC25's list); text edits and image swaps noted as spec-silent, owner question at the gate | yes: AC25 against account-deletion.md:52-53 | check_map2.py on both files: 28 modules, 123 edges, none up or sideways, no cycle, 49/49 fates, 14 eraseUser |

- Round 2: FAIL (0 Critical, 2 High, 1 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned 1c58855
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | account-deletion.md:56-57; module-map.md:53, :87 | text edits and image swaps now allowed while a deletion waits, called spec-silent; owner's Q4 (ANSWERS-F01-F06.md:37; feature-01:205, :160, :132) makes the account read-only: nothing new |
  | 2 | High | account-deletion.md:55-56, :65-69 | erasure waits for every remake, and each download during the wait can start another (f08 AC23), so the wait is unbounded; counting remakes in step 3 goes beyond f01 AC23/AC24 and is not marked author's choice |
  | 3 | Medium | account-deletion.md:91, :65 | a remake can start after step 3 or during step 6; metering.record after metering.eraseUser leaves an id |
  | 4 | Low | account-deletion.md:52-53 | "exactly what AC25 lists" but orders also refuses a preview (backed by Q4) |
  Round-1 High closed for downloads; library→accounts edge gone; own script: 28 modules, 123 edges, none up or sideways, no cycle, 51/51 fates, 14 eraseUser; ≤300 lines, INDEX exact, links resolve.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m2-round-1-mediums`'s round-1 PASS (7 Medium, 3 Low) and the follow-ons from ADR 0007's round 1 and the schema's owner answers.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): AC1-AC5 done. Split: new `architecture/account-deletion.md` (101 lines; steps, safety table, deletion fates, restore replay), `module-map.md` 260 lines with a pointer section and links both ways; INDEX row added, counts exact. m2 findings 1-10 closed (put returns `exists`, `blob-store.list`, restored row erased without a second send, ambient `db.tx` makes close and cancel one commit each, `library.running` and a write-then-check backstop, raced page gets `validator.freeChecks`, pending per-book payment counts as running, facts read at confirmation, no render under the lock and `addVersion`'s return shown, step 7 keyed send). ADR 0007: `accounts_links`, `messaging.priceOf`, L2-L5 counts. D-Q2: `book-model.sameShape` in rule 6. ADR 0006: `library` reads `fresh` (useCache false). Script: 28 modules, 124 edges, none up or sideways, no cycle, 49/49 owned items with a fate, 14 eraseUser all in the steps. Pre-flight walked 2026-12-24, 1 item fixed (state names out of the Owns column).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Split: account-deletion.md 101 lines, module-map.md 260; checker on both files: 28 modules, 124 edges, none up or sideways, no cycle, 49/49 owned items with a fate, 14 eraseUser in steps. Card modules widened to the new file and architecture/INDEX.md.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed: downloads and remakes stay open while a deletion waits (f01 AC25, f08 AC22); `library` refuses nothing and the `library`→`accounts` edge is gone. Sweep: each `isClosing` refusal now names exactly AC25's list (orders: order, preview, per-book payment; billing: pack, plan; fixes: fix; edits: rewrite, check); text edits and swaps are on neither list and are left to Phase 5 or the owner. `account-deletion.md` 105 lines, `module-map.md` 260, INDEX exact; check_map2.py: 123 edges, none up or sideways, no cycle, 49/49 fates, 14 eraseUser.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| read-only-edits | `p4-01-module-map.m3-deletion-hardening.f1-read-only-edits` |
| remake-wait-bound | `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound` |

See standards/review-loop.md#the-split.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 split into `.f1-read-only-edits` and `.f2-remake-wait-bound`; AC2 unticked with their ids; findings 3-4 on `p4-01-module-map.m4-gathered`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 2 fix card(s)
