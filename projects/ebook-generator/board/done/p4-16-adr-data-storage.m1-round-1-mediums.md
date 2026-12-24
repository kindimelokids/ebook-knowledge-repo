---
id: p4-16-adr-data-storage.m1-round-1-mediums
title: "ADR 0006: round 1's Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0006-data-and-storage.md]
depends_on: [p4-16-adr-data-storage]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:49:32+0530
branch: 
created: 2026-12-24
review_round: 2
review_lines: 1
---

# p4-16-adr-data-storage.m1-round-1-mediums — ADR 0006: round 1's Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Regression check](#regression-check) — round 1's High (stale pending closure record)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`p4-16-adr-data-storage` round 1 had 5 Medium and 2 Low (quoted on its card). ADR 0006 is proposed, so it can still be edited until the Phase 4 gate.

## Acceptance criteria

- [x] AC1 — Findings 2-8 of `p4-16-adr-data-storage`'s round 1 are closed in adr/0006-data-and-storage.md, each checked against its cited page.
- [x] AC2 — OQ1 as asked of the owner states the per-book comparison with the Basic price, what a 'no' means, and any plan the choice requires.
- [x] AC3 — A list operation, if added to `blob-store`, is carried to the module map through `p4-01-module-map.m2-round-1-mediums` or a new card.
- [x] AC4 — ≤300 lines; adr/INDEX.md exact.
- [ ] AC5 (split: `p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel`) — Findings 4-5 of `p4-16-adr-data-storage.f1-expired-url-cache`'s round 1 (quoted on that card): Decision 3's cached reads for function inputs agree with the library/ fresh-only constraint; the 94.5 MB figure is cited to the row that states it.
- [x] AC6 — Round-2 findings of `p4-16-adr-data-storage.f1-expired-url-cache` (quoted on its done card): the per-pathname shared-copy open point is named, tested by the edge test (a second URL for the same object) and bounded; the 60 s after-delete gap is moved out of 'meets the spec' and follows the owner's Phase 4 gate answer; the edge test reads an outright refusal and separates delete invalidation from max age.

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

## Regression check

Round 1's High: a pending closure record outlived a cancel, so a restore erased a kept account. From the repo root:

```sh
f=projects/ebook-generator/adr/0006-data-and-storage.md
grep -c 'then removes the pending one' $f                                  # 241ecc4: 1; fixed: 0
grep -c '<closureId>.cancelled.json' $f                                    # 241ecc4: 0; fixed: 1
grep -c 'Backup 00:00, confirm 10:00, cancel 11:00, restore 12:00' $f     # 241ecc4: 0; fixed: 1 (the timeline walked)
```

Seen 2026-12-24: on the text as reviewed at 241ecc4, `1 0 0`; after the fix, `0 1 1`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card) on 2026-12-24, 13 items fixed; re-checked for round 2 on 2026-12-24, 4 items fixed (the High; records' expiry needing an op the port lacks, replaced by removal; a lingering `confirmed` after a crash, closed by per-user folders and the `done` sweep; the f1 grep).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 3 Medium, 4 Low), reviewer-architecture, 2026-12-24, pinned 241ecc4
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0006:88-94 | the pending closure record is removed only when the closure finishes, not on cancel (f01 AC27) or a rolled-back confirmation; a restore replays it and erases an account the user chose to keep |
  | 2 | Medium | 0006:88-95, :197-199 vs account-deletion.md | the pending record is not in the map or account-deletion.md; their replay erases every record at once; which record wins in steps 5-8; recreated request lacks finalNoticeFacts |
  | 3 | Medium | 0006:135 (A2), :134 vs :50-53 | A2 still states the 120 s bound unconditionally; the shared-copy f08 AC11 exposure is not put to the owner |
  | 4 | Medium | 0006:206-207, :52-53 | edge-test step 4 cannot separate shared from per-URL copies (timing; cache=0 reads may refill) |
  | 5 | Low | 0006:204 | step 1 has no positive control |
  | 6 | Low | 0006:160 | ₹2,595 should be ₹2,596 |
  | 7 | Low | 0006:126 | the stream price assumes every read fresh; overstated |
  | 8 | Low | 0006:115-120 | OQ1's "no" removes only Supabase, not Vercel Pro |
  Figures recomputed and correct otherwise; E3, E9-E14, E25 quotes accurate; f1 greps hold; 298 lines, INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: the pending closure record survives a cancel or a rolled-back confirmation, and a restore erases a kept account | per-user folder `closure/erasures/<userId>/`, write-once records: `confirmed` written by closure.steps' first step after the confirmation commits; `cancelled` written before the cancel's commit, then `confirmed` and `cancelled` removed; cancel refused once erasure begins; `done` after the last erase step, 8-day expiry, then the folder cleared; replay: done > cancelled > confirmed-alone (recreate in waiting, recheck running work); crash points stated; the cost (a confirmation seconds before a database loss can come back) under Open risks | yes: walked backup 00:00, confirm 10:00, cancel 11:00, restore 12:00 at 241ecc4 | inline greps print 1 0 0 at 241ecc4, 0 1 1 now; f1 greps still nothing, nothing, 2 |

- Round 2: FAIL (0 Critical, 1 High, 3 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned 0fad244
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0006:87-88, :94-98, :101-108 | a successful cancel removes both records, so a backup taken after the confirmation (10:30, inside the waiting window) restores a waiting row with no record; the sweep resumes it and erases a kept account; :101-102 and :108 overclaim |
  | 2 | Medium | 0006:85-88 | step 1's write of confirmed can land after a cancel's removals, leaving confirmed alone forever |
  | 3 | Medium | 0006:103-104, :225 | a failed cancel leaves cancelled beside confirmed for the whole wait and erasure; a database loss before done keeps an erased account; Open risks names only a seconds-long window |
  | 4 | Medium | board/todo/p4-01-module-map.m4-gathered.md:48 | m4's AC15 still describes the superseded pending-record design |
  | 5 | Low | 0006:95-97, :107-108 | precedence per closure or per user folder is not stated |
  Inline check FAIL on 241ecc4, PASS on 0fad244; f1 greps hold; 300 lines, INDEX exact; AC1-AC6 not regressed; cancel refused once erasure begins matches AC27; done > cancelled sound; 8-day done outlasts 7-day backups.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-16-adr-data-storage`'s round-1 FAIL (its Mediums and Lows).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed in 0006 (298 lines; adr/INDEX.md row 298). AC1: OQ1 rewritten (F2); Flat Rate CDN and the $20 credit stated, not netted, with eligibility caveat, E25 (F3); restore replay lists prefixes via `blob-store.list` (F4); pending closure record at confirmation (F5); Postgres error lines in the logs row and LQ2 (F6); E3 re-read, daily vs PITR wording (F7); ₹25.9 → ₹26.0, ₹9,200 → ₹9,230 (F8). AC2: OQ1 has ₹23 vs ₹20, what no means (Neon, Singapore), Vercel Pro. AC3: `list(prefix, under)` already in the map via `p4-01-module-map.m2-round-1-mediums`, named. AC5: all `library/` reads fresh, functions included; E20 now states 200 pages 94.5 MB. AC6: shared-per-pathname copy named and bounded, edge test step 4; after-delete gap now 'not met as it stands', follows OQ3 at the gate; edge test step 1 reads outright refusal, step 6 separates delete invalidation (Z, default max age). f1 regression greps still: nothing, nothing, 2.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Findings 2-8 and f1 round-2 items closed; OQ1 rewritten (₹23/book at 100, Pro needed, Neon = Singapore); library/ reads from origin; shared-copy open point bounded and tested; new OQ3 (accept the 60 s or stream, ~$22.50/month); f1 greps still pass.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed in 0006's restore rule. Records per closure under `closure/erasures/<userId>/`: `confirmed` written after the confirmation tx commits (by closure.steps' first step); `cancelled` written before the cancel tx commits, then `confirmed` and `cancelled` removed; `done` (8 days) after erasure, then the user's other records removed. Replay precedence done > cancelled > confirmed; confirmed alone recreates the closure in `waiting`. Crash cases stated; residual (a closure or book deletion lost if the database fails before its record is written) is in Open risks. Timeline walked: before, the account is erased; after, `confirmed` + `cancelled` → kept. AC2-style sweep: done, book records and the blob sweep cannot go stale towards erasing. Regression check added to this card. Architecture files untouched (the matching account-deletion.md update is on p4-01.m4: per-user folder, three record kinds, precedence). 0006 = 300 lines; INDEX row 300; f1 greps still nothing, nothing, 2.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| restore-cancel | `p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel` |

See standards/review-loop.md#the-split.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 split into `.f1-restore-cancel` (findings 2-3 ride on its AC2); AC5 unticked (the pending record came with AC5's closure work); finding 4 fixed on p4-01.m4 AC15; finding 5 on `p4-16-adr-data-storage.m2-gathered`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 1 fix card(s)
