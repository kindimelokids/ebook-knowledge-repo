---
id: p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race
title: Fix surviving finding — payment-confirm-race
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound
depth: 2
source: review of p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T20:15:08+0530
branch: 
review_round: 1
review_lines: 1
---

# p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race — fix surviving finding: payment-confirm-race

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

Paste the reviewer's row and its concrete failure from `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | account-deletion.md:77-80, :101-108; module-map.md:46, :52, :86 | Round-1 High 1 is only half closed. `billing.handleProviderEvent` now makes its decision under the row lock. But the order is accepted later, by `orders`, when it handles `PaymentConfirmed` from the `billing.events` queue, and that happens outside the lock. A `close` can commit in between. The doc never says whether `orders` accepts or refuses a `PaymentConfirmed` while closing: line 60 refuses `accept` "(a per-book payment)", and line 67 exempts only "running work ending". Step 3 does not wait for it either: `orders.running` counts accepted orders only, and step 3 says "not a pending payment". | A user pays per book and the payment is pending. The provider confirms at 12:00:00.000. `billing` checks `isClosing`, gets false, records the payment and enqueues `PaymentConfirmed`. The user confirms deletion at 12:00:00.200, after the row lock is released. `closure.steps` runs steps 1-3; `orders.running` is false because the order is not accepted yet, so steps 4-6 erase the order. Then the `PaymentConfirmed` handler finds no order, or refuses because the account is closing. Either way the payment is kept and never refunded, and no book is made. This breaks f09 AC5/AC21 and f03 AC19/AC17 ("delivered or refunded"). If the handler runs after the step-3 check but before `orders.eraseUser`, an order is accepted and its generation is erased while running. Then attempt writes land after `eraseUser`, which breaks check (2). |

## Reproduction

```sh
Walk on paper against account-deletion.md and module-map.md:
1. A per-book payment is confirmed at 12:00:00.000; billing sees isClosing false and enqueues PaymentConfirmed.
2. The user confirms deletion at 12:00:00.200.
3. Steps 1-6 run before orders handles PaymentConfirmed; read whether the payment is refunded or delivered.
```

Observed 2026-12-24 at 7d4af63: the payment is neither refunded nor delivered, or an order is accepted after step 3 and writes after eraseUser.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing every confirmed payment ending delivered or refunded, never neither, whatever the order of close and PaymentConfirmed, with no write after its module's eraseUser.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Regression check

Save as `check_race.py`; run `python3 -I check_race.py projects/ebook-generator/architecture/account-deletion.md projects/ebook-generator/architecture/module-map.md`.
It reads the map's `billing`, `orders`, `ledger` and `account-closure` rows. Exits 1 on 7d4af63 (7 failures: no `claim`/`unclaimed`,
the `orders` handler does not re-check under the lock, closure and step 3 do not wait for unclaimed payments, the `ledger` sign-up
handler has the same gap, no handoff or same-transaction rule in the doc) and on 3a76dfd (12); exits 0 now. It keeps the
parent's checks (remakes, step 1, confirmation-time decision).

```python
# usage: python3 -I check_race.py account-deletion.md module-map.md
import re,sys
d=open(sys.argv[1]).read(); m=open(sys.argv[2]).read(); f=[]
st3=re.search(r'\n3\. Wait until.*?\n4\. ',d,re.S).group(0)
if re.search(r'remake',st3) and not re.search(r'not a\s+remake',st3): f.append('step 3 counts remakes')
if '`library`' in st3: f.append('step 3 waits on library')
if 'at once (AC23)' not in st3: f.append('no AC23 at-once case')
if re.search(r'pending, until it confirms',d): f.append('pending payment holds erasure')
st6=re.search(r'\n6\. `eraseUser`.*?\n7\. ',d,re.S).group(0).replace('\n   ',' ')
for w in ['remake','in flight','before `metering.eraseUser`',"author's choice"]:
    if w not in st6: f.append('step 6 lacks: '+w)
if 'counts in step 3' in d: f.append('a remake still counts in step 3')
# f2 round 1: payments decided when confirmed, in the doc and in the map
st1=re.search(r'\n1\. `billing\.closeAccount.*?\n2\. ',d,re.S).group(0)
if re.search(r'refund',st1): f.append('step 1 registers a refund that outlives a cancel')
if 'when it is confirmed' not in st1: f.append('step 1 does not defer to confirmation')
row=[l for l in m.splitlines() if l.startswith('| 4 | `billing` |')][0]
ca=re.search(r'`closeAccount\(userId\)` \(([^)]*)\)',row)
if not ca or 'refund' in ca.group(1): f.append('map closeAccount still refunds or is missing')
hp=re.search(r'`handleProviderEvent` \((.*?)\), `(?:claim|payments)',row)
if not hp or not all(w in hp.group(1) for w in ['isClosing','refunded','PaymentConfirmed']): f.append('map handleProviderEvent does not decide at confirmation')
sec=re.search(r'\*\*A payment confirmed while closing.*?\n\n',d,re.S)
if not sec or not all(w in sec.group(0) for w in ['locks','cancel',"author's choice"]): f.append('doc lacks the confirmation-time rule')
# f2.f1: the PaymentConfirmed handoff to orders is decided under the same lock; step 3 waits for unclaimed payments
if not all(w in row for w in ['`claim(paymentId)`','`unclaimed(userId)`']) or 'unclaimed' not in (hp.group(1) if hp else ''): f.append('map billing lacks claim/unclaimed')
orow=[l for l in m.splitlines() if l.startswith('| `orders` (7) |')][0].split('|')[3]
if not all(w in orow for w in ['isClosing','billing.claim','billing.refund']): f.append('map orders handler does not re-check under the lock')
crow=[l for l in m.splitlines() if l.startswith('| `account-closure` (10) |')][0]
if 'billing.unclaimed' not in crow: f.append('map closure does not wait for unclaimed payments')
lrow=[l for l in m.splitlines() if l.startswith('| `ledger` (3) |')][0]
if 'isClosing' not in lrow: f.append('map ledger sign-up handler has the same gap')
if 'billing.unclaimed' not in st3: f.append('step 3 does not wait for unclaimed payments')
ho=re.search(r'\*\*The handoff to `orders`\*\*.*?\n\n',d,re.S)
if not ho or not all(w in ho.group(0) for w in ['same row lock','never neither',"author's choice",'Beat']): f.append('doc lacks the handoff rule')
if '**Every refusal is in the write' not in d: f.append('doc lacks the same-transaction rule')
print('FAIL' if f else 'PASS',f); sys.exit(1 if f else 0)
```

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/account-deletion.md` | the defect |
| `projects/ebook-generator/architecture/module-map.md` | billing, orders, accounts rows |
| `factory/agents/architect.md` | role |
| `factory/agents/reviewer-architecture.md` | the module-map checklist |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC21-AC27 |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | AC5, AC21, AC29 |
| `projects/ebook-generator/specs/features/feature-03-ordering.md` | AC17, AC19 |
| `projects/ebook-generator/board/done/p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s module-map checklist (one kind: a module map; no ADR, schema, cost model or prototype) on 2026-12-24, 1 item fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 3 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned 805558b
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | account-deletion.md:112-118; module-map.md:86, :64-65 | the PaymentConfirmed handler never checks whether the payment was already claimed or refunded; at-least-once redelivery after a crash, with a close or cancel between runs, delivers and refunds (or claims a refunded payment) |
  | 2 | Medium | module-map.md:76; account-deletion.md:123 | ledger drops UserSignedUp while closing; a cancel leaves the user without sign-up credits (f01 AC3) |
  | 3 | Medium | account-deletion.md:103-110 | a per-book/pack payment refunded after erasure: no statement that no receipt or refund notice is sent; notifications would write after eraseUser |
  | 4 | Medium | account-deletion.md:79-81, :117-118 | the wait on billing.unclaimed is unbounded while refunds fail (provider outage) |
  | 5 | Low | module-map.md:46; account-deletion.md:50 | finalNoticeFacts read without the row lock can show a payment as unclaimed that was claimed |
  Reviewer's timeline and variant hold at 805558b, fail at 7d4af63; cancel during wait, after-close and after-erasure payments, second payment handled; option (a) marked, (b)/(c) rejected; AC3 check 7 failures at 7d4af63, passes here; structure clean; 146 and 262 lines, INDEX exact.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound round 2 (depth 2).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed with option (a), marked the author's choice with (b) and (c) beaten. `billing` records a per-book payment `unclaimed`; the `orders` `PaymentConfirmed` handler runs one `db.tx` that reads `accounts.isClosing` under the row lock, then `billing.claim` and accepts, or `billing.refund`; step 3 also waits for `billing.unclaimed(userId)` empty. AC1 walk: payment confirmed 12:00:00.000, close commits .200, step 3 waits on the unclaimed payment, the handler sees closing and refunds, then erasure: refunded, never neither. Variant (handler between step 3 and `orders.eraseUser`): cannot happen, since step 3 waited for it and no payment confirmed after the close is ever unclaimed (billing refunds it directly); a handler that ran before the close accepted the order, and `orders.running` holds step 3 (AC24). AC2 sweep: `ledger` on `UserSignedUp` had the same gap (credits for an erased user): now skipped if `isClosing`, same tx; pack credits and plan allowance are added inside billing's own tx (no handoff); `edits` and `fixes` take credits or record requests in the tx of their `isClosing` check; `generation.*` handlers end work that counts as running until handled; `PaymentFailed` writes nothing once erased. New rule: every refusal and every user-writing handler reads the flag in the write's own tx. Regression check inline (exit 1 on 7d4af63 and 3a76dfd, 0 now). check_map2.py clean (124 edges, no cycle, 49/49 fates). account-deletion.md 146, module-map.md 262, INDEX exact. Pre-flight: 1 item fixed (`finalNoticeFacts` now names an unclaimed payment, so the final message can say it is refunded).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Option (a), author's choice: billing records unclaimed + PaymentConfirmed; orders' handler checks isClosing under the row lock and claims+accepts or refunds; step 3 waits on billing.unclaimed; ledger UserSignedUp skips closing users; check_race inline (7 failures at 7d4af63, 12 at 3a76dfd, passes now); check_map2 clean.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
