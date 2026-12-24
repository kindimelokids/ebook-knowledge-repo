---
id: p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel
title: Fix surviving finding — restore-cancel
phase: 4
agent: architect
status: in-progress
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
---

# p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel — fix surviving finding: restore-cancel

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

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

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing every restore, whatever backup time, keeping an account whose deletion was cancelled and never silently keeping an erased one (or naming the remaining window in Open risks with its length), including the step-1-versus-cancel order and the failed-cancel pair.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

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

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `p4-16-adr-data-storage.m1-round-1-mediums`
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-16-adr-data-storage.m1-round-1-mediums round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
