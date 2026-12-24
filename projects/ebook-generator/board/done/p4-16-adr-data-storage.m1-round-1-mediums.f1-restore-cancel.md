---
id: p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel
title: Fix surviving finding — restore-cancel
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/adr/0006-data-and-storage.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-16-adr-data-storage.m1-round-1-mediums
depth: 1
source: review of p4-16-adr-data-storage.m1-round-1-mediums round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T20:32:13+0530
branch: 
review_round: 2
review_lines: 1
---

# p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel — fix surviving finding: restore-cancel

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Regression check](#regression-check) — the AC3 check
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p4-16-adr-data-storage.m1-round-1-mediums`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | adr/0006-data-and-storage.md:87-88, :94-98, :101-108 | Round 1's High is closed only when the backup predates the confirmation. A restore can still erase an account the user chose to keep. A successful cancel removes both `confirmed` and `cancelled`, so nothing outside the database records the cancel. The replay has no rule for a restored `closure_requests` row in `waiting` that has no record, and "`cancelled`, nothing" would not cancel such a row even if the records were still there. Lines 101-102 ("a stale record can only keep an account, never erase one") and 108 ("The cost runs the other way") therefore claim more than the design delivers. Open risks (:225) names only the opposite risk. | Backup 10:30, confirm 10:00, cancel 11:00, restore 12:00. The restored database has the row in `waiting` with closing set, and the user's folder is empty. The replay does nothing, and the `closure.steps` sweep resumes the row (account-deletion.md:69, :150 "the sweep resumes it as it stood"). It runs waiting → erasing → `eraseUser`, so the books of a kept account are erased for good. A waiting window can last up to 24 h (f01 AC24), so a daily backup often falls inside it. On 241ecc4 the 00:00 timeline erased the account; at 0fad244 the account is kept, and the 10:30 variant still erases it. |

## Reproduction

```sh
Walk on paper against 0006 §Deletion and backups and account-deletion.md:
1. Confirm 10:00, backup 10:30 (row in waiting), cancel 11:00 (records removed), restore 12:00.
2. Read what the replay and the closure.steps sweep do with the restored waiting row.
Also the class (round-2 findings 2-3 share the root): step 1's confirmed written after a cancel's removals; a failed cancel leaving cancelled beside confirmed until done.
```

Observed 2026-12-24 at 0fad244: the restored waiting row is resumed and the kept account erased.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing every restore, whatever backup time, keeping an account whose deletion was cancelled and never silently keeping an erased one (or naming the remaining window in Open risks with its length), including the step-1-versus-cancel order and the failed-cancel pair.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0006-data-and-storage.md` | the defect |
| `projects/ebook-generator/architecture/account-deletion.md` | closure states, the sweep |
| `factory/agents/architect.md` | role |
| `factory/agents/reviewer-architecture.md` | the ADR checklist |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC23-AC30 |
| `projects/ebook-generator/board/done/p4-16-adr-data-storage.m1-round-1-mediums.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Regression check

From the repo root:

```sh
f=projects/ebook-generator/adr/0006-data-and-storage.md
grep -c 'Neither has an expiry' $f                     # 0fad244: 1 (records removed on cancel); fixed: 0
grep -c 'the latest committed' $f                      # 0fad244: 0; fixed: 1 (the reconcile rule)
grep -c 'Confirm 10:00, backup 10:30, cancel' $f       # 0fad244: 0; fixed: 1 (the 10:30 timeline walked)
grep -c 'on its next pass over the row' $f             # edfc2af: 1 (record left to a pass that never comes); fixed: 0
grep -c 'whatever its state' $f                        # edfc2af: 0; fixed: 1 (the recordDue sweep reaches terminal rows)
grep -c 'cancel 11:00 and its put fails' $f            # edfc2af: 0; fixed: 1 (the put-failure timeline walked)
```

Seen 2026-12-24: on the text as reviewed at 0fad244, `1 0 0` for the first three; after round 1's fix, `0 1 1`. Round 1
FAIL (put failure): on the text as reviewed at edfc2af, all six give `0 1 1 1 0 0`; after the fix, `0 1 1 0 1 1`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: ADR card, and Prototype or investigation card for the paper walk in the reproduction; no run) on 2026-12-24, 8 items fixed; walked again after round 1 FAIL, same two kinds, 2026-12-24, 1 item fixed (the High).

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 2 Medium), reviewer-architecture, 2026-12-24, pinned edfc2af
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0006:86-88, :222-224 (account-deletion.md:69, :72) | the cancelled record can go unwritten indefinitely: if the cancel's put fails after commit, nothing guarantees a closure.steps pass for a terminal cancelled row; book records ride a separate jobs.step; a restore from a pre-cancel backup then erases the kept account for up to 7 days; "one store write, under a second" overclaims |
  | 2 | Medium | 0006:92-95 | per-closure reconcile changes the user's closing flag; with two closures, order unset and a recreated waiting row may not set closing (f01 AC25/Q4) |
  | 3 | Medium | 0006:107, :119 vs :82-83 | records now hold states and times, but :107 and LQ2 still say bare ids |
  10:30 timeline: 0fad244 erases, edfc2af keeps; 00:00 keeps on both; clock skew, restore during erasure, >8-day backups, missing row, late confirmed, failed cancel, book records found nothing else; AC3 1 0 0 / 0 1 1; f1 greps hold; 299 lines, INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: the cancelled record can go unwritten indefinitely after a failed put; nothing reaches terminal rows; "one store write" overclaims | outbox flag (author's choice, option b): the committing db.tx sets `recordDue` on the row; a 10-minute sweep selects by `recordDue` whatever the state (terminal cancelled/done rows, deleted books) and retries until the store accepts; nothing owing a record is removed; restore runbook drains the sweep first when the live database answers; the remaining window (database lost while a record is owed: under a second, up to 10 minutes after a failed put, or a Blob outage) named identically in "Why it holds" and Open risks | yes: the reviewer's put-failure timeline walked at edfc2af | inline check extended to six greps: 0 1 1 1 0 0 at edfc2af, 0 1 1 0 1 1 now; f1 greps unchanged |

- Round 2: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-architecture, 2026-12-25, pinned 3ac2352
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0006:94-95, :230-231 | "a restore chosen while the database still answers drains first, so it has no such window" overclaims: writes continue after the drain, so a commit between drain end and restore start can still owe its record |
  | 2 | Low | 0006:115, :126-127 (LQ2) | a Blob outage delays the put, so ids live 8 days past the put (11 after a 3-day outage), not 8 past the deletion as LQ2 tells the lawyer; :93 vs :92 |
  | 3 | Low | 0006:84-86, :104-105 | `erasing` has no record and done's timing vs the erase steps is unstated; a loss mid-erasure restores a cancellable waiting row although cancel is refused once erasure begins |
  Original finding and round-1 High closed: 10:30 and put-failure timelines erase at 0fad244/edfc2af, keep at PIN; 00:00 keeps on all; recordDue flag same tx, sweep by flag, nothing owing removed, idempotent rewrites; AC2 one mechanism; AC3 fails on both old pins, passes here; 300 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-16-adr-data-storage.m1-round-1-mediums round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed in 0006 §Deletion and backups. Records are never removed: `confirmed`, `cancelled`, `done` per closure id, each written after its commit and carrying the row's `stateAt`, expiring after 8 days. After a restore the runbook reconciles each closure: the latest record wins if later than the restored row's `stateAt` (or the row is missing); otherwise the row resumes. AC1: 10:30 timeline: before, the restored waiting row resumed and erased the kept account; after, `cancelled` 11:00 beats the row's 10:00, account kept; 00:00 variant also kept. AC2: a late `confirmed` carries its own earlier time and loses to the cancel; a failed cancel writes no record, so a closure that went on to erase is re-erased from `done` or resumed from its row. Remaining window (commit to record write, one store write, UNVERIFIED under a second) named in Open risks. AC3: regression check above (`1 0 0` → `0 1 1`). 0006 = 299 lines; INDEX row 299; f1 greps still nothing, nothing, 2. No architecture files touched (p4-01.m4 AC15 carries them).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Write-once records per closure id and state (confirmed/cancelled/done) with stateAt, never removed, 8-day expiry, each written after its commit (closure.steps rewrites on its next pass); reconcile: latest record later than the restored row's stateAt wins; failed cancel writes nothing; sub-second window named in Open risks; inline greps 1 0 0 at 0fad244, 0 1 1 now.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed in 0006 §Deletion and backups with option (b), marked the author's choice: the committing `db.tx` sets `recordDue` on the same row; the writer puts the record after commit and a 10-minute sweep selects by `recordDue`, not state, so terminal `cancelled`/`done` rows and deleted books are reached, retrying until the store accepts; nothing owing a record (book blobs included) is removed; a pre-restore drain runs while the live DB answers. AC1: put-failure timeline (confirm 10:00 with an order running, backup 10:30, cancel 11:00 put fails, restore 14:00): before, nothing wrote `cancelled` and the restore erased the kept account; after, the sweep writes it by 11:10 or when the store returns, and the runbook drains before restoring, account kept. AC2: `confirmed`, `cancelled`, `done` and book records share the one mechanism. True window named identically in Why it holds and Open risks: the live DB lost while a record is owed (one put, up to 10 min, or a Blob outage). Inline check extended: edfc2af `0 1 1 1 0 0`, fixed `0 1 1 0 1 1`; f1 greps nothing, nothing, 2. 0006 = 300 lines; INDEX row 300. account-deletion.md:69, :72 need the `recordDue` sweep (p4-01.m4 AC15); findings 2-3 left for p4-16.m2.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings on `p4-16-adr-data-storage.m2-gathered`; the map side (recordDue sweep rows) goes to the next p4-01 card.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
