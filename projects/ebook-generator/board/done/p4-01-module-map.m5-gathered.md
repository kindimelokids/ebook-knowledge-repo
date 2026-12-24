---
id: p4-01-module-map.m5-gathered
title: "Module map: gathered findings (replay order, erasure leftovers, ADR alignment)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m4-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:26:38+0530
branch: 
created: 2026-12-24
review_round: 2
review_lines: 1
---

# p4-01-module-map.m5-gathered — Module map: gathered findings (replay order, erasure leftovers, ADR alignment)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Regression check](#regression-check)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m4-gathered` round 1 findings 2-4 (quoted on its card), plus alignment with ADR 0006 (`recordDue`), ADR 0007 (`p4-17-adr-sign-in.m1-round-1-mediums`) and ADR 0008 as they stand after their last cards.

## Acceptance criteria

- [x] AC1 — Findings 2-4 of `p4-01-module-map.m4-gathered`'s round 1 are closed: replay orders one user's closures by stateAt and sets the closing flag from the user's latest; every closure_requests row of an erased user is erased; no notice row or message lands after notifications.eraseUser (provider events during step 6).
- [x] AC2 — account-deletion.md follows ADR 0006's `recordDue` outbox (flag set in the committing tx, sweep by flag every 10 minutes, nothing owing a record removed, runbook drain) and the m2 card's final text.
- [x] AC3 — Alignment: billing calls accounts.markPaid when a pack is bought (0007: any payment counts as paid, author's choice); L4/L5 described as rupee budgets with no user; L5 is now a per-number count for every number (9/day across requesters).
- [x] AC4 — check_map2.py clean; both files ≤300 lines; INDEX exact.
- [x] AC5 — account-deletion.md follows p4-16.m2's 0006: the runbook stops writes (maintenance page, job runner paused) before the drain until the reconcile ends; records expire 8 days after they are written; one user's closures reconcile oldest first, an older live row set to cancelled; done is owed by the tx that moves the row to erasing and no erase step starts before it is stored; book records owed through recordDue, blobs kept until written.
- [x] AC6 — account-deletion.md §After a database restore matches 0006 item 3 after p4-16.m2: confirmed and done replays re-run the confirmation's own effects (flag, plan, mandates) in their own db.tx; done also sets row and flag to erasing before eraseUser (the shared function from p4-01.m4's round-2 fix).
- [x] AC7 — Round-2 findings 1-5 of `p4-01-module-map.m4-gathered` (quoted on its done card): replay orders one user's closures oldest first (0006); done replay waits on billing.unclaimed or handles restored unclaimed payments without refunding a delivered book; replay's steps 6 and 8 run before the job runner starts, or restored queue entries are cancelled first; the stale notice facts after a recreated row are recorded as a limitation (or re-derived); beginErasure's signature and the skip-step-7 instruction are stated.
- [ ] (moved to `p4-01-module-map.m6-gathered`, waits on the owner) AC8 (open: no owner answer in HANDOFF §Decisions yet; OQ-D1's refund stays the author's provisional choice) — Moved from `p4-01-module-map.m4-gathered` AC2: round-1 finding 8 of `p4-01-module-map.m3-deletion-hardening` (a pack payment pending at confirmation) follows the owner's Phase 4 gate answer, recorded in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.

## Regression check

Save as `check_m5.py`; run `python3 -I check_m5.py projects/ebook-generator/architecture/account-deletion.md projects/ebook-generator/architecture/module-map.md`.
One test per AC (AC4 is check_map2's), reading the map's rows as well as the doc. Exits 1 on the text this card
started from (34 failures) and at caa7b1e (10: the two round-1 Highs), 0 now. `check_m4.py` (on `p4-01-module-map.m4-gathered`) still passes, with two of its
strings updated for this card's wording (L5 per number; the job runner paused).

```python
# usage: python3 -I check_m5.py account-deletion.md module-map.md
import re,sys
d=open(sys.argv[1]).read(); dn=re.sub(r'\s+',' ',d); m=open(sys.argv[2]).read(); mn=re.sub(r'\s+',' ',m); f=[]
def row(start):
    r=[l for l in m.splitlines() if l.startswith(start)]; return r[0] if r else ''
def sec(h):
    return re.sub(r'\s+',' ',d.split('## '+h)[1].split('\n## ')[0]) if '## '+h in d else ''
rs=sec('After a database restore'); er=sec('Erasure records'); steps=sec('The steps')
# AC1 (m4 r1 2-4)
if "one user's closures oldest first" not in rs: f.append('AC1: replay order unset')
if not re.search(r'erase \*\*every\*\* `closure_requests` row of the user',steps): f.append('AC1: step 8 leaves earlier rows')
if 'accounts.isErasing' not in row('| 3 | `notifications` |') or 'reads `accounts.isErasing` in its own `db.tx`' not in dn: f.append('AC1: notice after notifications.eraseUser')
# AC2 recordDue outbox
for w in ['`recordDue`','every 10 minutes','**Nothing that owes a record is removed**','A store outage delays records']:
    if w not in er: f.append('AC2: records lack '+w)
if 'runs the record sweep until nothing is owed' not in rs: f.append('AC2: no runbook drain')
# AC3 0007 alignment
if 'a pack or a plan' not in row('| 2 | `accounts` |') or 'a pack, or a plan' not in row('| 4 | `billing` |'): f.append('AC3: markPaid not on a pack')
if 'L5 per number across requesters, known or new' not in row('| 2 | `accounts` |'): f.append('AC3: L5 not per number')
if 'L4 is a rupee budget with no user' not in row('| 2 | `accounts` |'): f.append('AC3: L4 not a rupee budget')
ar=[l for l in d.splitlines() if l.startswith('| `accounts_rate_limits`')]
if not ar or 'L5 (per number across requesters, known or new)' not in ar[0]: f.append('AC3: deletion row L5 per known number')
if 'stays on L6' in m: f.append('AC3: pack buyer still on L6')
# AC5 0006 m2
for w in ['maintenance page','job runner is paused','8 days after it is written']:
    if w not in dn: f.append('AC5: lacks '+w)
if not re.search(r'older closure whose row comes back live is set `cancelled`',rs): f.append('AC5: older live row not cancelled')
if not re.search(r'with `stateAt` and `recordDue`, storing them: the `done` record is owed from this commit',steps): f.append('AC5: done not owed at erasing')
if "a deleted book's row and blobs stay until its record is stored" not in er: f.append('AC5: book blobs not kept')
# AC6 replay re-runs the confirmation in its own tx
if "replay is one `db.tx`" not in rs: f.append('AC6: replay tx unstated')
if not re.search(r"- `done`: `confirmClosure`, then `beginErasure\(closureId, stateAt, \{bookIds",rs): f.append('AC6: done does not re-run confirmation then erasing')
# AC7 (m4 r2 1-5)
if 'holdUnclaimed(userId)' not in row('| 4 | `billing` |') or 'billing.holdUnclaimed(userId)' not in rs: f.append('AC7: restored unclaimed refunds a delivered book')
if 'runs steps 6 and 8 itself' not in rs or 'not as jobs' not in rs: f.append('AC7: replay steps 6, 8 as jobs')
if '**Stale notice facts.**' not in rs: f.append('AC7: stale facts not a limitation')
if 'beginErasure(closureId, stateAt, {bookIds?, recheck})' not in steps: f.append('AC7: beginErasure signature')
if '**Step 7 never runs**' not in rs: f.append('AC7: skip-step-7 unstated')
# round-1 High 1: one closure's replay is one db.tx, on every multi-function path
if 'each in its own `db.tx`' in rs or 'its own `db.tx` with the record' in rs: f.append('H1: replay functions commit separately')
if "**One closure's replay is one `db.tx`**" not in rs: f.append('H1: one-tx replay rule unstated')
for w in ['- `cancelled`: `confirmClosure`, then `cancelClosure`, in the one `db.tx`','`billing.holdUnclaimed(userId)`, all in the one `db.tx`','After that commit the replay puts']:
    if w not in rs: f.append('H1: path not one tx: '+w[:40])
# round-1 High 2: a store outage delays the start of erasure; no text claims otherwise
if re.search(r'never a user.s cancel or deletion',dn): f.append('H2: claims a store outage never delays deletion')
if re.search(r'only a handler that cannot commit at all, the database down, does',dn): f.append('H2: claims only a database outage holds erasure')
if 'A store outage delays records and the start of erasure' not in er: f.append('H2: records bullet does not say erasure waits')
if '**A store outage delays erasure.**' not in rs or 'one sweep (10 minutes)' not in rs: f.append('H2: limitation and bound missing')
# p4-16.m3 rule in the map
if not re.search(r"blob sweep never deletes an erasure record \(`closure/erasures/`, `library/erasures/`\), per p4-16\.m3",mn): f.append('p4-16.m3 blob-sweep rule missing')
# AC8 stays the owner's
if "Until the answer, the map refunds it (author's provisional choice)" not in dn: f.append('AC8: OQ-D1 provisional label gone')
print('FAIL' if f else 'PASS',len(f),f); sys.exit(1 if f else 0)
```

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/review/p4-01-module-map.m4-gathered.md` | the findings (done/ once closed) |
| `projects/ebook-generator/architecture/module-map.md` | the map |
| `projects/ebook-generator/architecture/account-deletion.md` | the deletion design |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | §Deletion and backups |
| `projects/ebook-generator/adr/0007-sign-in.md` | §Limits |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC19-AC31 |

## Out of scope

- Owner answers (OQ-D1, OQ-D2 stay questions).
- risk-001.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-25, 0 items fixed: one responsibility and interface per module, the new `holdUnclaimed` and `isErasing` reads keep each behaviour in one module, no vendor type, every proposed ADR's module present.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 2 High, 4 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned caa7b1e
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | account-deletion.md:241-243 (vs 0006:101-102) | replay runs confirmClosure and cancelClosure each in its own db.tx; a crash between them leaves the row waiting at the cancelled record's stateAt, a re-run finds the record "not later", the row resumes and the kept account is erased (f01 AC27); contradicts 0006's one db.tx |
  | 2 | High | account-deletion.md:166, :116-118 vs :126-127, :171 | says a store outage never delays a deletion, yet step 5 holds every erase step until done is stored; a Blob outage delays erasure (f01 AC23/AC24 "at once"), neither acknowledged nor a listed limitation |
  | 3 | Medium | account-deletion.md:251-254; module-map.md:46 vs :55, :103, :207-208 | a held payment has no path out: admin refuses once isErasing, billing has no settle function; breaks "delivered or refunded, never neither" |
  | 4 | Medium | account-deletion.md:259-261, :265-268 | restored messaging.send entries have no row to check: a delivered final text is resent after a done replay |
  | 5 | Medium | account-deletion.md:262 vs :97, module-map.md:84 | library.replayErasures' deleteBook is refused while isClosing; a deleted book returns (f08 AC24) |
  | 6 | Medium | account-deletion.md:245-247, :254 vs :50, :70 | done replay re-enqueues mandate cancels that run after billing.eraseUser and do nothing; the Razorpay token stays live (f01 AC21, f09 AC28) |
  | 7 | Low | module-map.md:75 | notifications' allowed calls omit the isErasing read |
  m4 round-1 findings 2-4 closed; 0007/0008 aligned; AC8 labelled provisional; check_map2 clean; check_m5 27 failures before, pass here; check_m4 and check_readonly pass; 273/285 lines, INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: replay ran each function in its own db.tx; a crash between confirmClosure and cancelClosure resumed and erased a kept account | one closure's replay is one db.tx on every path (confirmed; cancelled = confirmClosure + cancelClosure; done = confirmClosure + beginErasure + holdUnclaimed, steps 6 and 8 after the commit); a crash leaves the row as restored and the re-run replays it whole | yes: the reviewer's timeline at caa7b1e | check_m5 (5 of its 10 failures at caa7b1e), 0 now |
| 2 | High: the doc said a store outage never delays a deletion, but step 5 holds erasure until done is stored | step 3 and the Erasure records bullet say a store outage delays the start of erasure, never a cancel (as ADR 0006); an accepted limitation bounds it at the outage plus one 10-minute sweep; no other "never delayed" claim remains | yes: at caa7b1e an outage holds step 5 while the text claims no delay | check_m5 (5 of its 10 failures at caa7b1e), 0 now |

- Round 2: PASS (0 Critical, 0 High, 1 Medium), reviewer-architecture, 2026-12-25, pinned c5968b8
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | account-deletion.md:277-279 (vs :74-75, :107, :126; module-map.md:31) | the store-outage bound "one 10-minute sweep" counts the record sweep, but step 6 then waits on step 5's jobs retry or the closure.steps lag sweep, neither with a stated cadence; step 1's put waits the same way |
  Both Highs closed: one db.tx replay walked at both pins; crash in steps 6/8, lock order, two closures all hold; outage delay stated everywhere; check_map2 clean; check_m5 10 failures at caa7b1e, 0 here; check_m4 and check_readonly pass; 273/293 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m4-gathered`'s round 1.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): AC1-AC7 done, AC8 open (owner). Replay: writes stopped and records drained first, one user's closures oldest first, older live row set cancelled, each closure re-run through confirmClosure/cancelClosure/beginErasure in its own db.tx, done path holds restored unclaimed payments (`billing.holdUnclaimed`) and runs steps 6 and 8 itself, step 7 never; stale facts and lost message listed as accepted limitations. ADR 0006 recordDue outbox in Erasure records; step 8 erases every closure row of the user; notices silent from step 4 (`isErasing`). 0007: markPaid on a pack, L5 per number, L4 a rupee budget. Map rule 8 gains the blob-sweep rule per p4-16.m3. check_map2 clean (126 edges, 53/53 fates, 14 eraseUser); check_readonly and check_m4 pass; check_m5 27 failures before, 0 now. module-map.md 273, account-deletion.md 285, INDEX exact.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC1-AC7; AC8 waits on the owner (OQ-D1). Oldest-first reconcile; step 8 erases every closure row; notify silent from step 4; recordDue outbox; markPaid on any payment; L5 per number; runbook stops writes; done owed at step 4; replay via confirmClosure/cancelClosure/beginErasure; holdUnclaimed in done replay; replay runs steps 6 and 8 itself; stale facts a limitation; sweep never deletes erasure records. check_m5 27 failures before, 0 now.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (2 High); findings 3-7 filed as `p4-01-module-map.m6-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the Highs
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 Highs fixed. H1: one closure's replay is one `db.tx` (confirmed; cancelled = confirmClosure + cancelClosure; done = confirmClosure + beginErasure + holdUnclaimed, steps 6 and 8 after the commit), so a crash mid-replay leaves the row as restored and the re-run replays it whole. H2: a store outage delays the start of erasure (step 5 waits for `done`), stated in step 3 and Erasure records, and listed as an accepted limitation bounded by the outage plus one 10-minute sweep. check_m5: 10 failures at caa7b1e, 0 now; check_m4, check_readonly pass; check_map2 clean. account-deletion.md 293, module-map.md 273, INDEX exact.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; the Medium and AC8 (owner) moved to `p4-01-module-map.m6-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2); AC8 moved to m6 (owner)
