---
id: p4-01-module-map.m6-gathered
title: "Module map: gathered findings (held payments, restored queue entries, replay bypasses)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/architecture/deletion-payments.md]
depends_on: [p4-01-module-map.m5-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:43:30+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-01-module-map.m6-gathered — Module map: gathered findings (held payments, restored queue entries, replay bypasses)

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

Gathered per speed-up (b). Source: `p4-01-module-map.m5-gathered` round 1 findings 3-7 (quoted on its card), plus ADR 0001 follow-ups.

## Acceptance criteria

- [x] AC1 — Findings 3-7 of `p4-01-module-map.m5-gathered`'s round 1 are closed: a held payment has a settle path that records the outcome in billing (delivered or refunded, never neither); restored messaging.send entries for an erased contact are dropped before the runner starts; library's replay deletes a book despite isClosing; a done replay's mandate cancels run before billing.eraseUser or keep what they need; notifications' allowed calls list isErasing.
- [x] AC2 — ADR 0001 follow-ups: module-map Gaps line about payments vs billing is stale (0001 now says billing); billing.mandates must not treat a UPI token in cancellation_initiated as cancelled ("not a final state", 0001 E33).
- [x] AC3 — check_map2.py clean; both files ≤300 lines; INDEX exact.
- [x] AC4 — From `p4-05-payment-provider.m1-round-1-mediums` round-1 finding 3: handleProviderEvent leaves a second payment on the same Razorpay order to Razorpay's own refund (never captured; refunds FAQ, E18) and refunds only one on another order, as ADR 0001's AC22 row says after `p4-05-payment-provider.m2-gathered`.
- [x] AC5 — Round-2 finding of `p4-01-module-map.m5-gathered` (quoted on its done card): the store-outage bound names what restarts step 6 (and step 1's put) after the store answers, with a cadence, or requires one of p4-06.
- [ ] (owner) AC6 (open: no owner answer in HANDOFF §Decisions yet; OQ-D1's refund stays the author's provisional choice) — Moved from `p4-01-module-map.m5-gathered` AC8 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.

## Regression check

Save as `check_m6.py`; from `projects/ebook-generator/architecture/` run
`python3 -I check_m6.py account-deletion.md deletion-payments.md module-map.md INDEX.md`. One test per AC, reading the
map's rows as well as the docs. Exits 1 on the text this card started from (15 failures, run in a copy of the
directory), 0 now. With the payments section split out, `check_m4.py` and `check_m5.py` take the two deletion files
joined: `cat account-deletion.md deletion-payments.md > /tmp/ad.md` and pass `/tmp/ad.md`; both pass, `check_m5`
with two strings updated for this card's wording.

```python
# usage (from architecture/): python3 -I check_m6.py account-deletion.md deletion-payments.md module-map.md INDEX.md
import re,sys,os
d=open(sys.argv[1]).read(); dp=open(sys.argv[2]).read() if os.path.exists(sys.argv[2]) else ''
m=open(sys.argv[3]).read(); ix=open(sys.argv[4]).read(); f=[]
n=lambda t: re.sub(r'\s+',' ',t); dn=n(d); pn=n(dp)
def row(start):
    r=[l for l in m.splitlines() if l.startswith(start)]; return r[0] if r else ''
rs=n(d.split('## After a database restore')[1].split('\n## ')[0]) if '## After a database restore' in d else ''
bil=row('| 4 | `billing` |')
# AC1: m5 round-1 findings 3-7
if 'settleHeld(paymentId, delivered \\| refunded)' not in bil: f.append('AC1: billing has no settle path')
if '## Held payments' not in dp or 'never neither' not in n(dp.split('## Held payments')[1].split('\n## ')[0]) or 'belongs to no user' not in pn: f.append('AC1: held payment has no end state or no settler')
if 'dropQueued(contact)' not in row('| 1 | `messaging` |') or '`messaging.dropQueued(contact)`' not in rs or 'before the runner starts' not in rs: f.append('AC1: restored messaging entries resend')
if '`replayErasures` deletes regardless' not in row('| 5 | `library` |') or 'not refused while `isClosing` is set' not in rs: f.append('AC1: replay deleteBook refused while closing')
if "provider's customer and token ids" not in bil or "provider's customer and token ids" not in pn: f.append('AC1: mandate cancels need erased rows')
if 'isErasing' not in row('| `notifications` (3) |'): f.append('AC1: notifications calls lack isErasing')
# AC2: ADR 0001 follow-ups
if 'one name must win' in m: f.append('AC2: stale payments-vs-billing gap')
if '`cancellation_initiated` is not' not in bil or 'until it reads `cancelled`' not in pn: f.append('AC2: UPI cancellation_initiated taken as done')
# AC3: INDEX exact for every file it lists
for fn,cnt in re.findall(r'\[([\w.-]+\.md)\]\([\w.-]+\.md\) \|[^|]*\| (\d+) \|',ix):
    p=os.path.join(os.path.dirname(sys.argv[4]) or '.',fn)
    if not os.path.exists(p): f.append('AC3: INDEX lists missing '+fn)
    elif sum(1 for _ in open(p))!=int(cnt): f.append('AC3: INDEX count wrong for '+fn)
for p in [sys.argv[1],sys.argv[2],sys.argv[3]]:
    if os.path.exists(p) and sum(1 for _ in open(p))>300: f.append('AC3: over 300 lines '+p)
if dp and 'deletion-payments.md' not in ix: f.append('AC3: deletion-payments.md not in INDEX')
# AC4: duplicate on the same provider order is the provider's to refund
if 'second payment on the same provider order is only recorded' not in bil: f.append('AC4: map refunds a same-order duplicate')
if 'second payment on the same provider order' not in pn or 'on **another** provider order' not in pn: f.append('AC4: doc refunds a same-order duplicate')
# AC5: what restarts erasure after a store outage, with a cadence
for w in ["`jobs`' retry of step 5","`closure.steps` sweep every 10 minutes","a requirement on `p4-06`","at most 10 minutes after the store answers again"]:
    if w not in rs: f.append('AC5: bound lacks '+w)
if not re.search(r'1\. Try once to put the `confirmed` record.*?on a store fault go on',dn): f.append('AC5: step 1 waits on the store')
# ADR 0006 after m4: a done record always replays
if 'or the record is `done`' not in rs: f.append('done record does not always replay')
# AC6 stays the owner's
if "author's provisional" not in dn+pn: f.append('AC6: OQ-D1 provisional label gone')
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
| `projects/ebook-generator/board/review/p4-01-module-map.m5-gathered.md` | the findings (done/ once closed) |
| `projects/ebook-generator/architecture/module-map.md` | the map |
| `projects/ebook-generator/architecture/account-deletion.md` | the deletion design |
| `projects/ebook-generator/adr/0001-payment-provider.md` | E33, Follow-ups |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC19-AC31 |

## Out of scope

- Owner answers (OQ-D1, OQ-D2 stay questions).
- risk-001.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-25, 1 item fixed: `holdUnclaimed` sat inside `refundUnclaimed`'s parenthesis in the billing row, so its compare-and-set note read as its own; moved after it.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 3 High, 2 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned ec48bcf
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | deletion-payments.md:69-71 (vs account-deletion.md:114-117) | settleHeld's provider check is unsound: refundUnclaimed commits before the provider refund, which may be refused (0001 F5 low balance) or lost to a restore; the admin sees no refund and settles "delivered" for a user who paid, got no book and is never refunded |
  | 2 | High | account-deletion.md:227-230 (with :120-123, :129-130, :137; module-map.md:39) | dropQueued uses the contact beginErasure read from accounts.profile, which returns none once erased; step 7 enqueues the final text after step 6, so every backup holding it lacks the contact and the final text is sent twice after a restore |
  | 3 | High | deletion-payments.md:23-25; module-map.md:46 | a same-order second payment is "recorded and nothing more"; f09 AC22 (and AC20's second clause) require telling the user by email and in the app with the bank's time |
  | 4 | Medium | module-map.md:31, :38 | dropQueued cannot be built on jobs' interface (defineQueue, enqueue, step) and messaging keeps no contact index |
  | 5 | Medium | account-deletion.md:74-75, :251-254; p4-06 card | the 10-minute closure.steps sweep is a "requirement on p4-06" that p4-06's card does not carry |
  | 6 | Low | deletion-payments.md:85-87 | a mandate entry done on token.cancelled has no stated retry limit; an abandoned entry loses its ids and the cancel is never confirmed (f09 AC28) |
  Fixed and held: library replay; UPI cancellation_initiated; notifications isErasing; stale Gaps line; step 1 once; held payment owner-free vs admin row and f01 AC30; provider ids in payloads. Split loses nothing; anchors resolve; check_m6 15 failures before, 0 at pin; check_map2, m4, m5, readonly pass; 272/268/93, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m5-gathered`'s round 1.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): AC1-AC5 done, AC6 open (owner). Payments split into `architecture/deletion-payments.md` (93 lines). Held payments end by `billing.settleHeld` (admin, no user so not refused); done replay calls `messaging.dropQueued(contact)` before the runner starts; library replay deletes despite isClosing; `billing.mandates` entries carry the provider's ids and finish only when final (UPI `cancellation_initiated` is not); notifications calls list isErasing; stale 0001 Gaps line removed; a same-order duplicate is Razorpay's refund; step 1 no longer waits on the store, and the outage bound names jobs' retry and the 10-minute closure.steps sweep (requirement on p4-06). check_map2 clean (126 edges, 53/53 fates, 14 eraseUser); check_readonly, check_m4, check_m5 pass; check_m6 15 failures before, 0 now. module-map.md 272, account-deletion.md 268, deletion-payments.md 93, INDEX exact.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC1-AC5; AC6 waits on the owner (OQ-D1). billing.settleHeld; messaging.dropQueued in the done replay; library replay not refused; mandate entries carry provider ids; notifications lists isErasing; UPI cancellation_initiated not final; same-order duplicates left to Razorpay; outage bound names the 10-minute closure.steps sweep (requirement on p4-06); payments split into deletion-payments.md. check_m6 15 failures before, 0 now.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (3 High) -> in-progress for the Highs; finding 5 added to p4-06, 4 and 6 filed as `p4-01-module-map.m7-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: 3 High
