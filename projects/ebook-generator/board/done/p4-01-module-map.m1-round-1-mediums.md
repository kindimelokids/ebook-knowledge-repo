---
id: p4-01-module-map.m1-round-1-mediums
title: "Module map: the round-1 Mediums and Low"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md]
depends_on: [p4-01-module-map]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:35:47+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-01-module-map.m1-round-1-mediums — Module map: the round-1 Mediums and Low

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-01-module-map` round 1 had 3 Medium and 1 Low findings (quoted on its done card). Rule 6 makes each a card.

## Acceptance criteria

- [x] AC1 — Findings 2-5 of `p4-01-module-map`'s round-1 verdict are closed in module-map.md: the deletion-waiting state is readable by every module that must refuse work, the four missing downward edges are listed (or the flow is re-routed and says so), core sign-in messages have a delivery path that keeps wording in `languages`, and one module owns the image model per tier.
- [x] AC2 — Allowed calls still have no upward or sideways edge and no cycle; INDEX counts exact.
- [x] AC3 — Round-2 findings 1-6 of `p4-01-module-map` (quoted on its done card) are closed: the deletion job keeps the contact where a resumed job can read it and nothing keeps it after; a waiting deletion stops free previews (f01 AC24); refund notices queued before the erase steps are sent (AC26); quotes carry a key `catalog.eraseUser` can find (AC30); tables in rank order.
- [x] AC4 — Finding 5 of `p4-02-book-schema`'s round 1 (quoted on its done card): one module owns the cross-version rules (same profile in every version, numbering without gaps, madeFrom lower than number, a disclaimer page keeps its order-time wording, f04 AC12, AC27, f07 AC15), and `library.addVersion` takes `madeFrom`.
- [x] AC5 — From p4-02 round 1 (the schema adds Profile.orderedAt): `content-policy.disclaimer` can return the wording in force at a given time (f04 AC12), so a later version adding a disclaimer page for the first time gets the order-time wording.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/board/done/p4-01-module-map.md` | the findings |

## Out of scope

- Picking any vendor.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 3 items fixed (a two-module boundary-test row, A8-A10 dated, stale no-ADR Gaps line).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 5 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned f6e9b1d
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | module-map.md:242-243 (rule 6), :50 | a disclaimer page is kept only if it is in madeFrom; f04 AC27 and f07 AC15 cover any later version of the book: V2 (rewrite) gets the page, an edit of V1 makes V4 without it, and addVersion accepts it |
  | 2 | Medium | module-map.md:120-124 | the confirmation steps (setClosing, stopPreviews, closeAccount, enqueue) are not durable steps and their order is unstated |
  | 3 | Medium | module-map.md:122, :124-127 | nothing refuses cancel once the erase steps have started (AC27) |
  | 4 | Medium | module-map.md:56, :123-127, :142 | the final message's AC22/AC22a text has no source after billing.eraseUser |
  | 5 | Medium | module-map.md:38, :139, :187 | messaging.send keeps the contact in a job payload; the job-runner port does not require deleting finished payloads (AC28) |
  | 6 | Medium | module-map.md:52, :121 | a preview attempt mid-step when stopPreviews is called can save after library.eraseUser (AC23, AC30) |
  | 7 | Low | card AC3; done/p4-01-module-map.md:82 | round-2 finding 6 (Fixes-table columns) called n/a but still open |
  Own script: 28 modules, 121 calls, none up or sideways, no cycle; 45 items each with a deletion row; 14 eraseUser all called; round-1 findings 2-5 closed; messaging and rank moves broke nothing; A8-A10 labelled; INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: a disclaimer page kept only if in madeFrom | Rule 6 checks every cross-version rule against all the book's versions (`library_versions`); once any version had a page, every later version carries every kind and wording any version had; a new kind gets the order-time wording; `library.disclaimerOf(bookId)` added; the other rules swept (none madeFrom-only) | yes: the V1/V2/V4 case | the case is written into rule 6; check script re-run (28 modules, 121 edges, no up/sideways edge, no cycle, 45 items with deletion rows, 14 eraseUser) |

- Round 2: PASS (0 Critical, 0 High, 1 Medium, 0 Low), reviewer-architecture, 2026-12-24, pinned f2c1c80
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | module-map.md:248-249, :50 | two jobs that can each add a disclaimer kind race: the later one's addVersion is refused; whether it re-reads disclaimerOf and re-renders, or fails and refunds, is unstated |
  Round-1 High closed (V1/V2/V4 and two more cases walked); other cross-version rules book-wide; own script: 28 modules, 121 edges, none up or sideways, no cycle, 45 items with deletion fates, 14 eraseUser called; INDEX exact.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map`'s round-1 FAIL (its Mediums and Low).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): AC1-AC5 closed in `architecture/module-map.md` (277 lines, INDEX count exact): new rank-1 `messaging` (sign-in messages; `accounts` 2, `notifications`/`ledger` 3, `billing` 4); deletion-waiting flag in `accounts` (`setClosing`/`isClosing`); 4 missing edges added; image model per tier owned by `images`; closure keeps the contact in `closure_requests` until its last step, stops previews, refund notices carry their contact; quotes keyed by `userId`; rows in rank order; `library.addVersion(..., madeFrom)` owns the cross-version rules; `content-policy.disclaimer(kind, lang, at)`. Script: 28 modules, 121 edges, none up or sideways, no cycle, 45 owned items all in the deletion table, 14 `eraseUser` all called. Pre-flight walked 2026-12-24, 3 items fixed. Round-2 finding 6 (the done card's Fixes table columns) is a board record, not this file: n/a here. `book-schema.md` lines 150-153 and 167 now point at gaps this map closes.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. check_map.py: 28 modules, 121 calls, none up or sideways, no cycle, 45 owned items each with a deletion row, 14 eraseUser all called. New rank-1 module messaging (A8).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed in `architecture/module-map.md` (281 lines, INDEX exact): rule 6 is now book-wide; `library.addVersion` checks every rule against all the book's versions in `library_versions`, never `madeFrom` alone; once any version had a disclaimer page every later one keeps every kind and wording; new `library.disclaimerOf(bookId)` for `generation` and `edits`. Sweep: profile (vs version 1), numbering (library assigns highest+1) and `madeFrom` (any version of the book) were already book-wide, now said so. Check script: no upward/sideways edge, no cycle, 45/45 owned items in the deletion table.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; the Medium added to `p4-01-module-map.m2-round-1-mediums` as AC6.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
