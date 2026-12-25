---
id: risk-001-provider-refund-outside-tx
title: Accepted limitation — provider-refund-outside-tx
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/provider-calls.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race
source: review of p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race round 2, 2026-12-24 — accepted at the decomposition limit
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T14:02:22+0530
branch: 
review_round: 2
review_lines: 1
---

# risk-001-provider-refund-outside-tx — accepted limitation: provider-refund-outside-tx

## INDEX
1. [What was accepted](#what-was-accepted)
2. [Why it was accepted](#why-it-was-accepted)
3. [Acceptance criteria](#acceptance-criteria)
4. [Walk, fix and class](#walk-fix-and-class) — AC1, AC2, AC4, AC5, the check changes, check_r1
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## What was accepted

A Critical/High finding on `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race` survived three bounded review loops on
progressively narrower cards. From `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race`'s round-2 verdict:

> | 1 | High | account-deletion.md:103-106, :112-122 (the claim is at :119-120); module-map.md:46 | Round 1's High is closed for database state only. The claim/refundUnclaimed compare-and-set means "the first run that commits decides". But the money moves through a provider refund call, and that call cannot join a `db.tx`. Neither file says whether the call happens before or after the commit, or how it is retried. Lines :103-106 and :112-115 put the refund "at once", inside the deciding tx. ADR 0001 F5 says "A refund can fail". `billing` owns no queue that could retry a refund: it owns only `billing.renewals` and `billing.events`. So the doc's claims "never delivered and refunded" and "exactly once" do not hold for money. | Call inside the tx: a per-book payment is `unclaimed` and the user confirms deletion. The `orders` handler sees closing, `refundUnclaimed` returns true, and Razorpay makes the refund. Then the call times out, or the worker dies, before the commit. The tx rolls back and the payment is still `unclaimed`. The user cancels the deletion (AC27). On redelivery the account is not closing, `claim` returns true and the order is accepted. The book is delivered and the payment is refunded, which breaks f03 AC17 ("never both") and f09 AC21. `handleProviderEvent`'s refund for a closing account has the same window (refund made, commit lost, cancel, redelivery publishes `PaymentConfirmed`). Call after the commit: the payment is marked out of `unclaimed`, the refund fails (F5), nothing retries it, step 3 goes on, and the payment ends neither delivered nor refunded. |

```sh
# paper walk against architecture/account-deletion.md and module-map.md (no code yet)
# 1. per-book payment unclaimed; user confirms deletion
# 2. orders handler: isClosing true -> refundUnclaimed true -> provider refund made
# 3. worker dies before commit; tx rolls back; payment still unclaimed
# 4. user cancels (f01 AC27); PaymentConfirmed redelivered; claim true -> order accepted
# result: delivered and refunded. Variant: refund after commit fails, nothing retries -> neither
```

## Why it was accepted

Decomposition reached depth 2. Further splitting was judged not to help.
Work proceeded deliberately with this defect known and recorded — it was not
dismissed, and it keeps its original severity.

- Cost of living with it: a narrow window (a provider refund made, then the deciding tx lost, then a cancel and a redelivery; or a refund failing after commit with no retry). The owner can lose one book's price and generation cost, or a user can be left with a payment neither delivered nor refunded until noticed. It needs a crash or a provider failure at a precise moment, around a deletion. The fix is a standard pattern (a refund intent row written in the tx, an idempotent provider call keyed by it, a retry queue) best settled with p4-06 (job runner) and ADR 0001's refund handling.
- What would change the decision: p4-06 choosing a job runner with transactional enqueue, or ADR 0001 defining refund retries; either lets this card add a `billing.refunds` intent queue and close the finding. Must be closed before Phase 6 builds F1 deletion or F9 refunds.

## Acceptance criteria

- [x] AC1 — The finding is reproduced, and either fixed or shown not to be real.
- [x] AC2 — If fixed, the class is addressed, not only this instance.
- [ ] (moved to `risk-001-provider-refund-outside-tx.f1-failed-refund-bound`) AC3 — `board/HANDOFF.md` no longer lists it under Known gaps.
- [ ] AC4 (broken by round-2 finding 1, fixed on `risk-001-provider-refund-outside-tx.f1-failed-refund-bound`) — From `p4-01-module-map.m7-gathered`: billing's refund queue owns the retry schedule and stop for a refused refund (the map now leaves it refund-owed with the owner alerted at once), set against ADR 0001 Decision 4's 'issued again once payments come in'.
- [x] AC5 — From `p4-01-module-map.m7-gathered` round-1 finding 5: load architecture/deletion-payments.md (its refund step) and ADR 0001 Decision 4 ('issued again once payments come in') before closing; the schedule the queue sets is consistent with both.

This card is claimable by anyone, at any time. It gates nothing.

## Walk, fix and class

**AC1, the paper walk** against the text before this card (2026-12-25, copies in the session scratchpad).
- **The first failure (a refund inside the tx, then the commit lost) was already unreachable.** account-deletion.md
  step 3 and the handoff in deletion-payments.md put the provider call after the deciding commit, and map rule 9
  forbids a call inside a `db.tx`.
- **The second failure was real.** Nothing named who makes the call after the commit ("the provider call after it is
  `risk-001`'s"), and `billing` owned no refund queue. A crash between the commit and the call left the payment
  `refund-owed` with nothing to issue it. The owner was alerted only on a refusal, so this case was silent. A
  refusal for low balance waited on the owner alone.
- **After the fix** (round 1's Highs included), `billing.refund` only decides, inside the caller's `db.tx`:
  `refund-owed`, an intent row in state `owed`, and an entry on `billing.refunds`. The entry runs only once that
  commit lands, and a 10-minute sweep, under its own job key, re-enqueues any row still owed. It reads the payment and
  its refunds first, and refunds with `X-Refund-Idempotency` and `receipt` set to `rf-<paymentId>-<attempt>`. It
  records `refund-pending`, then `refunded` only once the provider shows the refund `processed`:
  - a crash before the commit makes no refund, and a redelivery decides afresh, so a book is never both delivered and
    refunded (f03 AC17);
  - a crash after the call is found by the next read;
  - a timeout is retried with the same key, never a second refund.

The design is in [provider-calls.md](../../architecture/provider-calls.md) (149 lines), with its alternatives
rejected: a call inside the tx, a call right after the commit with no queue, one job key per refund, `refunded` on the
first answer, a row-id key, and a fixed retry window. Razorpay pages were re-fetched 2026-12-25: create-normal.md,
fetch-multiple-refund-payment.md, faqs.md, balances.md, errors.md, webhooks/refunds.md and refunds/how-to-integrate.md.

**AC2, the class**: every call that moves money or changes state at the provider is in provider-calls.md's table.
- **Mandate cancels** already had **the same shape**: decided in the tx, an entry keyed by the mandate, a re-read
  before each retry. Only their stop differs: 14 days for a mandate, the provider's 6 months for a refund.
- **Renewal debits:** a retry goes to the same recorded order, so a second payment there is auto-refunded (E18).
- **Checkout** moves no money until the user pays. **Capture** is never called.
- **Reads** are safe to repeat. **Message, file and AI calls** are not money, and each is mapped elsewhere.

**AC4, AC5.** I read deletion-payments.md's refund step and ADR 0001 Decision 4.
- **Low balance:** the refund stays `owed`, and the owner is alerted at once. It is issued again on every capture we
  record ("once payments come in", Decision 4; Razorpay's faqs.md: "once you receive further payments"). A daily
  retry backs it up (author's choice). It is never abandoned for low balance.
- **Transient errors** are retried with the same key.
- **The stop** is the provider's: "Refund is not supported by the bank because the payment is more than 6 months old"
  (errors.md). The payment then stays `refund-owed` on the admin's screen for the owner. ADR 0001 E6's page no
  longer states the 6 months; errors.md does. That is noted in provider-calls.md, and ADR 0001 is not edited.

**AC3, for the coordinator** (HANDOFF is not edited here): remove the Known-gaps line that begins
"**Accepted limitation `risk-001-provider-refund-outside-tx` (High, 2026-12-24):**", ending
"(likely with p4-06 and ADR 0001)." (HANDOFF.md:159 at a05a414).

**Check changes.** The design rewords three sentences the suite anchors on ("is `risk-001`'s"). Each assertion is
re-anchored on the new wording in the session's check_map_all.py. The m9 card's copy is unchanged; these three lines
supersede it. The old alternatives are dropped, not kept beside the new ones, so the text cannot go back to deferring:

| Part, line | Was | Now | Why |
|---|---|---|---|
| f1 :209 | "retried every 6 hours for 7 days" or "is `risk-001`'s" (restore section) | "**It is issued again by `billing.refunds`**" | the queue now issues it |
| f1 :211 | the same, in the map's billing row | "a refusal for low balance retried by `billing.refunds`" | the row names the queue |
| m7 :254 | "is `risk-001`'s"; "its retry is `risk-001`'s" | the two above; `billing.refunds` still required in Gaps | the same |

**Results, 2026-12-25:**

| Check | Result |
|---|---|
| check_map_all, re-anchored | ALL PASS 0 |
| check_map_all, unchanged copy | fails these 3 lines |
| check_m10 | PASS 0 |
| check_puts | PASS 0 |
| check_m11 | PASS 0 |
| check_map2 | clean: 126 edges, 0 bad, no cycle, 55/55 fates, 14 eraseUser |
| readonly | PASS |
| check_r1 | FAIL 57 on the text before this card; FAIL 28 on the round-1 text (H1 8, H2 9, H3 7, and 4 re-anchored); PASS 0 now |

Files: module-map 280, account-deletion 280, deletion-payments 206, provider-calls 149 lines; INDEX exact, with the new row 4.

**check_r1's own changes in round 2.** Four round-1 assertions now anchor on the reworded text, because the
design changed: "enqueues one entry under that key" and "A sweep every 10 minutes" became "and enqueues an entry" and
"the sweep enqueues it again every 10 minutes" (H1: no single key); "both set to the key" became "are both set to the
current attempt's key" (H3); and "**The stop.**" became "**The stop**:" (the table was rewritten).

```python
# risk-001: refunds decided in the tx, issued after commit by billing.refunds with a key; retry and stop set; class mapped
# usage (from architecture/): python3 -I check_r1.py account-deletion.md deletion-payments.md module-map.md INDEX.md provider-calls.md
import re,sys,os
def check_r1(argv):
    n=lambda t: re.sub(r'\s+',' ',t); f=[]
    d,dp,m,ix=(n(open(p).read()) for p in argv[1:5])
    m=n(open(argv[3]).read())
    pc=n(open(argv[5]).read()) if os.path.exists(argv[5]) else ''
    if not pc: f.append('r1: provider-calls.md missing')
    bil=([l for l in open(argv[3]).read().splitlines() if l.startswith('| 4 | `billing` |')] or [''])[0]
    # AC1: decide in the tx, call after commit, key, read first, record by compare-and-set
    for w in ['**never made inside a `db.tx`**','and enqueues an entry','the sweep enqueues it again every 10 minutes','Reads the provider first',
              'Records the result in its own short `db.tx`, by compare-and-set','**A lost decision loses its call**',
              '`X-Refund-Idempotency` header and `receipt` are both set to the current attempt\'s key','create-normal.md','fetch-multiple-refund-payment.md',
              '"`receipt` is treated as an idempotency key"','"delivered or refunded, never both"','read on 2026-12-25']:
        if w not in pc: f.append('r1 AC1: '+w[:50])
    if 'decides only, inside the caller\'s `db.tx`' not in bil or '`billing.refunds`, `billing.events`' not in bil: f.append('r1 AC1: map row does not own or describe billing.refunds')
    if not re.search(r'`billing\.refunds`, `generation\.attempts`',d): f.append('r1 AC1: billing.refunds has no fate')
    if "`risk-001`'s" in d+dp or '(`risk-001-provider-refund-outside-tx`)' in d: f.append('r1 AC1: docs still defer to risk-001')
    # AC2: the class
    for w in ['| Cancel a mandate at the provider |','**The same shape**','| A renewal or retry debit |','| Checkout (`billing.pay`) |','| Capture |','| A message, a file, an AI call |']:
        if w not in pc: f.append('r1 AC2: class row missing: '+w[:40])
    # AC4, AC5: retry and stop against ADR 0001 Decision 4
    for w in ['"is issued again once payments come in (E18), and the admin is alerted at once"','**Issued again once payments come in**',
              'a daily retry backs it up (author\'s choice','Never abandoned for low balance','**The stop**:','more than 6 months old',
              'refunds/errors.md','refunds/faqs.md','| No answer, a timeout, a 5xx']:
        if w not in pc: f.append('r1 AC4/5: '+w[:50])
    if '**It is issued again by `billing.refunds`**' not in dp: f.append('r1 AC5: the refund step does not name the queue')
    # round-1 H1: a job key per trigger; refused/stopped states; every trigger enqueues; an outage ends in a retry or an alert
    for w in ['**Job keys name the trigger, never the refund alone**','`<provider key>:cap:<capture event id>`','`<provider key>:day:<date>`',
              '`<provider key>:sweep:<10-minute slot>`','Two states wait: `refused`','`stopped`','**However long the outage.**',
              'A row that has stayed `owed` for 24 hours alerts the owner once']:
        if w not in pc: f.append('r1 H1: '+w[:50])
    # round-1 H2: refund-pending until processed; a failed refund back to owed, alerted; a retry is a new attempt
    for w in ['**`refunded` only when the provider shows the refund `processed`**','`refund.failed`','webhooks/refunds.md',
              '"Retry or reconcile; it will not resolve itself"','**A new attempt, with a new key, follows any refusal or failure.**',
              '"Duplicate receipt found for this refund request"','| A refund, `failed`, or later `refund.failed` | `owed`, next attempt']:
        if w not in pc: f.append('r1 H2: '+w[:50])
    if '| `refund-pending` |' not in dp or '`refund-pending`, `refunded`, for the `done` record' not in m: f.append('r1 H2: refund-pending not a payment state')
    if 'refund.processed` and `refund.failed`, settle a refund row by its receipt' not in bil: f.append('r1 H2: map ignores refund events')
    # round-1 H3: keys unique across a restore; header scope, window and reuse after a 400 UNVERIFIED with fallbacks
    for w in ['`rf-<paymentId>-<attempt>`','A row id is not used','**Header scope**','**How long a key is remembered:**',
              '**Whether a key can be reused after a 400:**','not a row id, so a restore cannot bring back one already used']:
        if w not in pc: f.append('r1 H3: '+w[:50])
    if 'rf_<refund row id>' in pc: f.append('r1 H3: row-id key remains')
    if '## Alternatives rejected' not in pc: f.append('r1: no alternatives rejected')
    if not re.search(r'\| \d+ \| \[provider-calls\.md\]\(provider-calls\.md\) \|[^|]*\| \d+ \|',ix): f.append('r1: INDEX lacks provider-calls.md')
    return f
if __name__=='__main__':
    r=check_r1(sys.argv); print('r1','FAIL' if r else 'PASS',len(r),r); sys.exit(1 if r else 0)
```

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-25, 1 item fixed: the new queue `billing.refunds` lacked a deletion fate; account-deletion.md's queue row now lists it (map rule 8).

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 3 High, 1 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned f2d7772
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | provider-calls.md:19-21, :73-74, :87; module-map.md:31; p4-06 :38-41 | every retry re-enqueues under the refund's key, but jobs keeps at most one entry per key ever; no refused state on the intent; no p4-06 requirement for billing.refunds; a low-balance refusal or a long outage leaves the refund never issued again and (outage) unalerted |
  | 2 | High | provider-calls.md:44-45, :55; deletion-payments.md:89, :113-116 | a pending refund (or any success response) is recorded refunded, and nothing moves it back when Razorpay later marks it failed; a retry then hits a duplicate receipt or replays the failed refund; the user is unpaid, the record says refunded, no alert |
  | 3 | High | provider-calls.md:31-32, :53-54 | rf_<row id> is reused after a restore from backup (the sequence resets); header scope and reuse after a 400 are unverified and not flagged; payment B can get 409 (stuck, unalerted) or A's refund recorded as B's |
  | 4 | Medium | provider-calls.md:71-77 | no default row in the answer table: dispute, operation in progress, duplicate receipt, method not supported, amount over the remainder (dashboard partial refund), PayPal balance on USD |
  | 5 | Low | module-map.md:274-276; adr/0001 :64-66, :205 | ADR 0001 Decision 4 still says billing has no refund queue; the Gaps follow-up for the next 0001 card was dropped |
  First failure unreachable, second real; all checks pass; fates and AC30 hold; Razorpay pages re-fetched.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: retries re-enqueue under the refund's one job key, which `jobs` keeps once ever; no refused state; no p4-06 requirement; an outage or low balance never issued again, unalerted | job keys name the trigger (`<provider key>:decided`, `:cap:<event>`, `:day:<date>`, `:sweep:<slot>`); row states `owed`, `pending`, `processed`, `refused`, `stopped`; the row, not the queue, is the record; the sweep re-enqueues every 10 minutes after any runner limit; 24 hours `owed` alerts the owner; p4-06 AC text given to the coordinator | yes: paper walk at f2d7772, a second enqueue under `rf_<row>` is a duplicate key and does nothing | check_r1 H1 (8 failures on the round-1 text, 0 now) |
| 2 | High: a pending refund recorded `refunded`, never moved back when it fails; a retry hits the duplicate receipt or replays the failure | payment `refund-pending` until `processed`; `refund.failed` (by receipt) or a daily read moves it back to `refund-owed`, next attempt, owner alerted; a new attempt always has a new key and receipt (webhooks/refunds.md, how-to-integrate.md, read 2026-12-25) | yes: at f2d7772 step 5 records `refunded` on any success answer, and no event or read revisits it | check_r1 H2 (9, 0 now) |
| 3 | High: `rf_<row id>` reused after a restore; header scope and reuse after a 400 unverified | key `rf-<paymentId>-<attempt>`; the attempt is raised past any failed receipt the provider lists; header scope, key window and reuse after a 400 tagged `UNVERIFIED`, each with its fallback | yes: a restore resets the row sequence, so payment B's row can take A's id and key | check_r1 H3 (7, 0 now) |

- Round 2: FAIL (0 Critical, 1 High, 3 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 8bbb7ae
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | provider-calls.md:115, :120, :61-64, :122-124 | new in the H2 fix: a failed refund always gets a new attempt with no bound; the 6-month stop fires only on the 400 text, but Razorpay documents the 6-month rule under the refund's failed status; a refund refused past 6 months then nudged fails, returns to owed, is resent by the sweep, about 144 failed refunds and alerts a day, never stopped |
  | 2 | Medium | deletion-payments.md:22-23, :74 | refund-pending missing from the "except over one already past it" list; a capture event could move a refund-pending payment back to captured |
  | 3 | Medium | deletion-payments.md:135; provider-calls.md:39, :65 | a replayed refund-pending with no pending row after a restore has no row or read to settle it |
  | 4 | Medium | deletion-payments.md:146 | regression: link to #a-refused-refund-retry-and-stop points at a removed section |
  | 5 | Low | provider-calls.md:21-22, :85-92, :122-123 | the scheduler for the refund sweeps is not stated as a requirement on p4-06 in the doc |
  Round-1 Highs hold (H1 per-trigger keys and states; H2 refund-pending, refund.failed, new key per attempt; H3 key unique across restores). No other regression; checks pass; INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed by split.sh --accept from p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race at depth 2.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: AC1, AC2, AC4, AC5 done: the finding's second failure reproduced and fixed with `billing.refunds` (decide in the tx, keyed call after commit, read first, retry on payments in, stop at the provider's 6 months); class mapped in provider-calls.md; 3 suite anchors re-pointed; check_r1 34 to 0. AC3 is the coordinator's at closure.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Second failure real (no owner of the post-commit call); billing.refunds queue with intent row, key, sweep, read-before-refund, X-Refund-Idempotency + receipt; class table; retry on every capture + daily backup (author), stop at the provider's 6-month refusal. 3 check_map_all anchors re-anchored. check_r1 34 before, 0 now. AC3 at closure.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (3 High, 1 Medium, 1 Low); back to in-progress for the fix round.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix round
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round-1 Highs fixed: trigger job keys, row states and the outage alert (H1); `refund-pending` until processed, failed refunds back to owed (H2); keys from the payment id and attempt, three `UNVERIFIED` with fallbacks (H3); check_r1 28 on the round-1 text, 0 now; Medium and Low left for closure.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| failed-refund-bound | `risk-001-provider-refund-outside-tx.f1-failed-refund-bound` |

See standards/review-loop.md#the-split.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; finding 1 split to `risk-001-provider-refund-outside-tx.f1-failed-refund-bound` (with AC3, the HANDOFF line); findings 2-5 and round-1 findings 4-5 to `risk-001-provider-refund-outside-tx.m1-gathered`; p4-06 AC8 added.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 1 fix card(s)
