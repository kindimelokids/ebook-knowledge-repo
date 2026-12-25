---
id: p4-01-module-map.m6-gathered.f1-restore-outcome-states
title: Fix surviving finding — restore-outcome-states
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/architecture/deletion-payments.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-01-module-map.m6-gathered
depth: 1
source: review of p4-01-module-map.m6-gathered round 2, 2026-12-25
created: 2026-12-25
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T02:03:13+0530
branch: 
review_round: 2
review_lines: 1
---

# p4-01-module-map.m6-gathered.f1-restore-outcome-states — fix surviving finding: restore-outcome-states

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Fix and class](#fix-and-class)
5. [Regression check](#regression-check)
6. [Files to load](#files-to-load)
7. [Out of scope](#out-of-scope)
8. [Pre-flight](#pre-flight)
9. [Review](#review)
10. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p4-01-module-map.m6-gathered`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | deletion-payments.md:72-80 (module-map.md:46 `outcomes`, `restoreOutcomes`; account-deletion.md:118) | The H1 fix assumes every payment of the user has one of two outcomes, `delivered` or `refunded`, and says "Step 3 left none `unclaimed`, so each has one". Step 3 does not wait for pending payments ("not a pending payment", :118). So these payments have neither outcome: one still pending at step 4 (exactly f01 AC22a's case), a failed or declined attempt, and a same-order duplicate that Razorpay auto-refunded and never captured. `restoreOutcomes` then marks "every other" payment `refunded`, issues a refund, and retries a refusal "until it succeeds", with the owner alerted and no limit on retries. Razorpay accepts a refund only on a payment in the `captured` state; anything else gets a 400 error (https://razorpay.com/docs/api/refunds/create-normal.md). | A user had one declined card attempt and then deleted the account. The database is restored from a backup and the `done` replay runs. `billing` writes a refund that never happened into the payment records the law requires (SPEC F1). It then retries a refund Razorpay can never accept, alerting the owner on every retry, forever. The same happens to an auto-refunded duplicate if the provider lists no refund for it. |

## Reproduction

```sh
Walk, at fb8c4f0 (pin-p4-01-module-map.m6-gathered-r2):
1. A user makes one declined card attempt (payment row failed), then closes the account.
2. Steps 1-8 run; step 4 stores billing.outcomes(userId) in the done record.
3. The database is restored from a backup older than step 4; the done replay runs restoreOutcomes.
4. Read deletion-payments.md:72-80 for what happens to the declined payment.
```

Observed 2026-12-25 (round-2 reviewer): the declined payment is neither delivered nor refunded in the record, so it is marked refunded and a refund is issued and retried for ever; Razorpay refuses refunds on non-captured payments.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing: every payment state billing can hold (pending, failed or declined, authorized, captured, auto-refunded duplicate, refunded, delivered) gets a stated restore outcome; only a captured, undelivered payment is refunded; no false refund is written to the kept records; any retry has a bound and an owner alert.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Fix and class

**AC1, the reproduction after the fix.** One declined card attempt, then the account closed. Step 4 records the
payment as `failed`. After a restore from before step 4, the restored state is `failed` (or `created`, if the backup
predates the decline); the replay takes the later, `failed`, and keeps it: no refund issued, nothing written that did
not happen, no retry. Before (fb8c4f0) it was marked `refunded` and a refund Razorpay refuses (not `captured`) was
retried for ever. A same-order duplicate stays `auto-refunded`; a payment pending at step 4 stays `created` or
`authorized`, `billing` reads it at the provider after the replay, and if it is captured the normal path refunds it
(f01 AC22a). Only a `captured` (`unclaimed`) payment becomes `refund-owed`. Refunds issue only on a payment the provider
shows captured, record `refunded` only with its refund id, and retry every 6 hours for 7 days with the owner alerted.

**AC2, the class: every place that took a payment's outcome as two-valued.** deletion-payments.md §Payments after a
restore (rewritten: a state table of all eight states); its handoff paragraph ("every confirmed payment ends delivered
or refunded" now reads captured, with `refund-owed` named); account-deletion.md step 4 and 5, the `done` record row and
the `done` replay bullet; module-map.md `billing.outcomes`, `restoreOutcomes` and `refund` (the captured-only rule and
retry bound now on every refund, not only a restore's). Checked and left: the `orders` row ("from form to delivered or
refunded" is an order, not a payment) and the redelivery sentence (it is about a captured `unclaimed` payment only).

**Round-1 High (late authorization), after the fix.** Timeline: a plan payment pending at confirmation times out
`failed` at 10 minutes; on day 2 Razorpay authorizes and captures it; the live `payment.captured` arrives; later a
restore. Before (0bad3c2): the live capture was "not forward" after `failed` and dropped; the replay kept `failed`
with no provider read; the user was charged and never refunded. After: `failed` sits before `authorized` and
`captured` on the payment's path and is not final while open (6 days, from the two Razorpay pages quoted with the
date); the live capture is taken, the account is closing or erased, so it is refunded at once (f01 AC22a); after the
restore the replay keeps the later state, and if that is still `failed` it reads the payment at the provider while
open, finds it captured and refunds it through the normal path (or records the provider's refund, never a second
one). Class: every rule that took a provider state as final: the state order, the restore table's `failed` row,
`handleProviderEvent`'s forward rule (doc and map), `finalNoticeFacts` (an open `failed` counts as pending, doc and
map), `orders`' `PaymentFailed` handling (map row and the safety table), the handoff to `orders`; `auto-refunded`,
`refunded` and UPI's `cancellation_initiated` were checked and are handled. New owner question OQ-D3: f09 AC20 tells
the user a failed payment charged nothing, yet it may be captured later.

## Regression check

From `projects/ebook-generator/architecture/`: `python3 -I check_f1.py account-deletion.md deletion-payments.md
module-map.md`. Exits 1 at fb8c4f0 (30 failures) and at 0bad3c2 (17: the round-1 High, late authorization), 0 now. `check_m6.py` (on the parent card) still passes, with three
strings updated for the new wording.

```python
# usage (from architecture/): python3 -I check_f1.py account-deletion.md deletion-payments.md module-map.md
# p4-01...m6.f1: a restore gives every payment state its own outcome; only a captured, undelivered payment is refunded
import re,sys
d=open(sys.argv[1]).read(); dp=open(sys.argv[2]).read(); m=open(sys.argv[3]).read(); f=[]
n=lambda t: re.sub(r'\s+',' ',t)
bil=[l for l in m.splitlines() if l.startswith('| 4 | `billing` |')][0]
sec=dp.split('## Payments after a restore')[1].split('\n## ')[0] if '## Payments after a restore' in dp else ''
pr=n(sec)
states=['created','authorized','failed','captured','auto-refunded','delivered','refund-owed','refunded']
# AC1: every state has a stated restore outcome, in a table row of its own
rows=[l for l in sec.splitlines() if l.startswith('| `')]
for st in states:
    if not any(re.match(r'\| [^|]*`'+re.escape(st)+r'`',l) for l in rows): f.append('no restore outcome for '+st)
    if '`'+st+'`' not in bil: f.append('map outcomes lacks '+st)
for st in ['created','authorized','failed','auto-refunded','delivered','refunded']:
    r=[l for l in rows if re.match(r'\| [^|]*`'+re.escape(st)+r'`',l)]
    if r and 'Kept' not in r[0].split('|')[2]: f.append(st+' not kept as it is')
cap=[l for l in rows if l.startswith('| `captured`')]
if not cap or '`refund-owed`' not in cap[0] or 'the only case a restore refunds' not in cap[0]: f.append('captured undelivered not the only refunded state')
if 'Never refunded while not captured' not in pr: f.append('pending payment may be refunded uncaptured')
if 'whenever it is captured, the normal path refunds it at once' not in pr: f.append('pending at step 4 has no end (f01 AC22a)')
if 'the **later** of its recorded and its restored state' not in pr or 'nothing that did not happen is written' not in pr: f.append('restore may write a state that did not happen')
if 'records `refunded` only with the provider\'s refund id' not in pr: f.append('refunded written without a provider refund')
if 'create-normal.md' not in pr: f.append('captured-only refund rule unsourced')
# retry bound and owner alert
if not re.search(r'retried every 6 hours for 7 days',pr) or 'owner alerted' not in pr: f.append('refund retry unbounded or unalerted')
if 'until it succeeds' in pr: f.append('retry for ever remains')
if 'retried every 6 hours for 7 days' not in bil: f.append('map refund retry unbounded')
# round-1 High: failed is not final (Razorpay late authorization); a later capture is taken and refunded for an erased user
dpn=n(dp); dn=n(d)
if '**`failed` is not final**' not in pr: f.append('LA: failed treated as final')
for w in ['late-authorization.md','capture-settings.md','read 2026-12-25','"marked as `Failed` due to timeout"','polls the bank at various intervals for 3 days','auto-captured']:
    if w not in pr: f.append('LA: Razorpay pages not quoted: '+w)
if 'is **open** until it is 6 days old' not in pr: f.append('LA: no late-authorization window')
fr=[l for l in rows if '`failed`' in l.split('|')[1]]
if not fr or 'While **open**' not in fr[0] or 'reads the payment at the provider' not in fr[0] or 'late authorization' not in fr[0]: f.append('LA: restore keeps failed without reading the provider')
if re.search(r'\| `failed` \| Kept\. Nothing refunded',sec): f.append('LA: failed row final')
if re.search(r'end a path early: `failed`',pr) or 'from `created` or `authorized`)' in pr: f.append('LA: state order ends at failed')
if '**A capture is always taken**' not in dpn or 'one after `failed`, Razorpay' not in dpn: f.append('LA: live capture after failed dropped')
if 'a capture after `failed` does move it' not in bil: f.append('LA: map drops a capture after failed')
if 'still open to late authorization' not in bil or 'still open to late authorization' not in dn: f.append('LA: notice facts treat failed as final')
orow=[l for l in m.splitlines() if l.startswith('| `orders` (7) |')][0]
if 'late capture after it' not in orow or 'late capture after it is still a `PaymentConfirmed`' not in dn: f.append('LA: orders treats PaymentFailed as final')
if 'A late capture after `failed` comes this way too' not in dpn: f.append('LA: handoff ignores a late capture')
if '**OQ-D3' not in d: f.append('LA: AC20 vs late capture not put to the owner')
# AC2: no other place assumes a binary outcome
for t,name in [(d,'account-deletion.md'),(dp,'deletion-payments.md'),(m,'module-map.md')]:
    tn=n(t)
    for pat in [r'each payment id with `delivered` or `refunded`',r'any other refunded',r'every other payment refunded',r'every other one, a restored `unclaimed` one included, becomes `refunded`',r'every confirmed payment ends delivered or refunded',r'so each has one']:
        if re.search(pat,tn): f.append(f'{name}: binary outcome: {pat[:30]}')
print('FAIL' if f else 'PASS',len(f),f); sys.exit(1 if f else 0)
```

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/deletion-payments.md` | the defect |
| `projects/ebook-generator/architecture/account-deletion.md` | step 3, step 4, the done replay |
| `projects/ebook-generator/adr/0001-payment-provider.md` | payment states, E18, Decision 4 |
| `projects/ebook-generator/board/done/p4-01-module-map.m6-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-25, 1 item fixed: `billing.refund` now states the captured-only rule and the retry bound in the map row, so one behaviour (how a refund is retried) is stated in the one module that owns it.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 3 Medium), reviewer-architecture, 2026-12-25, pinned 0bad3c2
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | deletion-payments.md:72-76, :87 (with :19, :80-82; module-map.md:46) | the state order ends a payment at failed, but Razorpay late authorization moves a timed-out Failed payment to Authorized within 3 days and auto-capture then captures it (late-authorization.md, capture-settings.md); a payment.captured after failed is dropped as not forward, the replay keeps failed with no provider read, and the erased (or live) user is charged and never refunded (SPEC F1, f01 AC22a, f09 AC21/AC22) |
  | 2 | Medium | deletion-payments.md:80-82, :92 vs :94-96; module-map.md:46 | the replay can write refunded from the done record alone, with no refund id or billing_refunds row, against the file's own rule |
  | 3 | Medium | deletion-payments.md:96-99; module-map.md:46 vs 0001:62-64 | the 6-hourly-for-7-days stop diverges from ADR 0001's "issued again once payments come in", unrecorded and not pointed at risk-001 |
  | 4 | Medium | deletion-payments.md:76, :86 | auto-refunded covers only same-order duplicates; Razorpay also auto-refunds an authorized payment not captured within 3 days; the provider read has no state to map it to |
  Reproduction fixed (declined stays failed, no refund); every other state walks; captured-only rule re-fetched and holds; GET /v1/payments/:id returns no refund id. check_f1 30 failures at fb8c4f0, 0 here; check_map2, m5, m6, readonly pass; m4 passes on the joined files; 274/268/122, INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: failed was treated as final, so a Razorpay late authorization (Failed, then Authorized and captured within 3 days) was dropped live and never read on restore; the user was charged and never refunded | failed now precedes authorized and captured and stays open 6 days (author's bound; late-authorization.md and capture-settings.md quoted, 2026-12-25); a capture is taken over any state not past it; the restore reads an open failed or pending payment at the provider, and a capture for an erased user is refunded at once; finalNoticeFacts, orders' PaymentFailed and the handoff updated; OQ-D3 added | yes: the reviewer's timeline at 0bad3c2 | check_f1 (17 failures at 0bad3c2), 0 now |

- Round 2: PASS (0 Critical, 0 High, 2 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned f9dfb4b
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | deletion-payments.md:35-39, :57-59; account-deletion.md:264-268 | the sweep missed f09 AC28: a plan's first payment that times out failed has its mandate cancelled; a late capture then starts a plan with no live mandate ("every plan has one"); OQ-D3 asks only about AC20's wording |
  | 2 | Medium | deletion-payments.md:86-88, :98 | the 6-day open bound comes from one-time pages; ADR 0001 F2 says a recurring debit can take about 4 days or longer over holidays; reads start only when the replay runs, so a replay after day 6 reads nothing and a captured-and-refunded renewal stays created in the kept record |
  | 3 | Low | deletion-payments.md:87 | the bound adds 3 days polling + 3 days capture timeout, but Razorpay counts the timeout from creation |
  Original finding and round-1 High closed on both before pins (declined stays failed, reads stop at 6 days; late capture taken and refunded at once; restore records the provider's refund, never a second). Quotes re-fetched; refunded/refund-owed guarded; finalNoticeFacts conditional and honest. check_f1 17 at 0bad3c2, 0 here; check_map2, m4 (joined), m5, m6, readonly pass; 274/273/133, INDEX exact.
  ```

## Handoff log

- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-01-module-map.m6-gathered round 2 (depth 1).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed. Restore gives every billing state its own outcome (created, authorized, failed, captured, auto-refunded, delivered, refund-owed, refunded): each payment takes the later of its recorded and restored state; only captured-undelivered becomes refund-owed; refunds only on a provider-captured payment, `refunded` only with a refund id, retried every 6 hours for 7 days with the owner alerted; a pending payment is re-read at the provider and refunded by the normal path if captured (f01 AC22a). check_f1 30 failures at fb8c4f0, 0 now; check_map2 clean; m4, m5, m6, readonly pass. module-map.md 274, account-deletion.md 268, deletion-payments.md 122, INDEX exact.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. every payment state gets a restore outcome (later of recorded and restored); only captured becomes refund-owed; refund only on provider-captured, recorded with the refund id; refusal retried 6-hourly for 7 days (author), owner alerted; check_f1 30 failures before, 0 now.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (1 High) -> in-progress; Mediums 2-4 to `p4-01-module-map.m7-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: 1 High
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed: `failed` is not final while Razorpay's late authorization can follow (pages re-read and quoted 2026-12-25); a capture is taken over any state not past it; the restore reads an open `failed` payment at the provider; facts, orders and the handoff updated; OQ-D3 added for the owner. check_f1 17 failures at 0bad3c2, 0 now; check_map2 clean; m4, m5, m6, readonly pass. module-map.md 274, account-deletion.md 273, deletion-payments.md 133, INDEX exact.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; the original finding and round 1's High are closed; Mediums and the Low to `p4-01-module-map.m7-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
