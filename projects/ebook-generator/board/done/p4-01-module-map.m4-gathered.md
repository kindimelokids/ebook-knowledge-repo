---
id: p4-01-module-map.m4-gathered
title: "Module map and account deletion: gathered Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md]
depends_on: [p4-01-module-map.m3-deletion-hardening]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T20:39:17+0530
branch: 
created: 2026-12-24
review_round: 2
review_lines: 1
---

# p4-01-module-map.m4-gathered — Module map and account deletion: gathered Mediums and Lows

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

Gathered per speed-up (b): run near the Phase 4 gate. Sources: `p4-01-module-map.m3-deletion-hardening` round 1 (findings 2-12, quoted on its card) and later ADR follow-ons.

## Acceptance criteria

- [x] AC1 — Findings 2-7 and 9-12 of `p4-01-module-map.m3-deletion-hardening`'s round 1 are closed (finding 11's book-schema.md note goes to `p4-02-book-schema.m2-owner-answer-ripple`).
- [ ] (moved to `p4-01-module-map.m5-gathered`, waits on the owner) AC2 (open: the owner's answer is not in HANDOFF §Decisions yet; account-deletion.md OQ-D1 holds a provisional refund) — Finding 8 (a pack payment pending at confirmation) follows the owner's Phase 4 gate answer, recorded in HANDOFF §Decisions.
- [x] AC3 — From ADR 0006 (round-1 fixes): `blob-store.put` takes a cache-max-age option; `library/` files are uploaded at the 60 s minimum.
- [x] AC4 — From ADR 0008 (m1): the `messaging.signin` queue with its deletion row; `messaging.priceOf` matches Decision 7's return type.
- [x] AC5 — The check script still passes; every document ≤300 lines; INDEX exact.
- [x] AC6 — Finding 3 of `p4-17-adr-sign-in.f1-sms-budget-lockout`'s round 1: account-deletion.md's `accounts_rate_limits` row erases every row keyed by the user's number (L2, L3 new-number, L5) and keeps only user-free totals.
- [x] AC7 — Round-2 findings 3-4 of `p4-01-module-map.m3-deletion-hardening` (quoted on its done card): no remake or metering write lands after its module's eraseUser; the refusal list cites Q4 as well as AC25.
- [x] AC8 — From ADR 0007's fix (p4-17…f1): `accounts.markPaid(userId)`, called by `orders`, with the L6/L7 counts in `accounts_rate_limits`.
- [x] AC9 — Findings 1-4 of `p4-01-module-map.m3-deletion-hardening.f1-read-only-edits`'s round 1 (quoted on its done card): a paid image swap running at confirmation is either counted by step 3 or flagged as a spec gap (f07:31/:224 vs f01 AC24) for the owner; admin actions cannot write after their module's eraseUser; A9 counts five copies; the read-only check tests billing's refusals.
- [x] AC10 — From ADR 0007's final-text fix (p4-17…f1.f1): the pool argument from accounts to messaging, `messaging_pools` owned by messaging with an Account deletion row; priceOf no longer called by accounts.
- [x] AC11 — `book-model.sameShape` compares only the fixed counts of book-schema.md (owner D-Q2, D-Q4, author C19); paragraphs, bullet points and a case part's paragraph and list blocks are free (from p4-02…m2).
- [x] AC12 — Round-1 findings 3-4 of `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound` (quoted on its done card): the deletion screen and final text tell the user in advance what happens to a pending per-book payment (AC22a / X10 pattern); the safety table says one render per remake step.
- [x] AC13 — Round-2 finding 2 of `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound` (quoted on its done card): the plan and mandate are cancelled at confirmation itself (inside close's db.tx), so a cancel that wins before step 1 cannot leave them live (f01 AC21, AC27).
- [x] AC14 — messaging_pools keeps a dear (>₹5) and a cheap part per share (from p4-17…f1.f2); ADR 0008 follow-up carried on the next 0008 card.
- [x] AC15 — account-deletion.md matches ADR 0006's erasure records as they stand after `p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel` (write-once records per closure id: confirmed, cancelled, done, each with the closure row's `stateAt`, written after its commit, 8-day expiry; reconcile after a restore: the latest committed state wins over the restored row); the superseded `<closureId>.pending.json` design is not used.
- [x] AC16 — Round-1 findings 2-5 of `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race` (quoted on its done card): a sign-up credit skipped while closing is added on cancel; no receipt or notice for a payment refunded after erasure; the unclaimed wait is bounded during refund failures (or stated); close reads finalNoticeFacts under the row lock.
- [x] AC17 — From ADR 0008 (p4-18…m2): notifications.notify(…, {key?}); messaging.send(…, {key?, pool?}) → sent|refused|queued; messaging.events Sent(key)/Dropped(key) with billing subscribing and raising a renewal debit only after Sent; messaging_pools per day, pool, share, part, country.
- [x] AC18 — account-deletion.md carries ADR 0006s erasure records: per-user folder, confirmed/cancelled/done, write order, precedence on replay, cancel refused once erasure begins (from p4-16…m1).
- [x] AC19 — Round-2 findings 2-3 of `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race` (quoted on its done card): a second payment for an already-accepted order is refunded (f09 Q12, AC22); billing dedups provider events by event id or state transition, not payment id.

## Regression check

Save as `check_m4.py`; run `python3 -I check_m4.py projects/ebook-generator/architecture/account-deletion.md projects/ebook-generator/architecture/module-map.md`.
It carries the read-only check of `…f1-read-only-edits` with billing's refusals (`pay`, `subscribe`, `setBillingCountry`), and
tests each AC here against the map's rows, not only words in the doc. Exits 1 at cca0b31 (62 failures) and at af744b8
(15: the round-1 High, a replay that does not re-run the confirmation's effects), 0 now.

```python
# usage: python3 -I check_m4.py account-deletion.md module-map.md
import re,sys
d=open(sys.argv[1]).read(); dn=re.sub(r'\s+',' ',d); m=open(sys.argv[2]).read(); f=[]
def row(start): 
    r=[l for l in m.splitlines() if l.startswith(start)]; return r[0] if r else ''
# read-only (f1-read-only-edits finding 4: billing's refusals tested too)
if re.search(r'silent',d): f.append('calls something spec-silent')
t=re.search(r'\| Module \| Refused while waiting.*?\n\n',d,re.S); t=t.group(0) if t else ''
refused=' '.join(l.split('|')[2] for l in t.splitlines()[2:] if l.startswith('| `'))
for w in ['saveEdit','swapImage','rewrite','check','setAppLanguage','setBillingCountry','pay','subscribe','deleteBook','draft','preview','accept','request']:
    if f'`{w}`' not in refused: f.append('not refused: '+w)
brow=[l for l in t.splitlines() if l.startswith('| `billing`')]
if not brow or not all(w in brow[0] for w in ['`pay`','`subscribe`','`setBillingCountry`']): f.append('billing refusals not named')
# ADR 0008 / 0007 in the map
ms=row('| 1 | `messaging` |')
for w in ['{key?, pool?}','sent \\| refused \\| queued','`Sent(key, at)`','`Dropped(key)`','`messaging_pools`','`messaging.signin`','`messaging.events`']:
    if w not in ms: f.append('messaging lacks '+w)
if 'priceOf' in m: f.append('priceOf still in the map')
if 'markPaid(userId)' not in row('| 2 | `accounts` |'): f.append('accounts lacks markPaid')
if 'accounts.markPaid' not in row('| `orders` (7) |'): f.append('orders does not call markPaid')
if 'L2, L3 and L5' not in row('| 2 | `accounts` |'): f.append('rate limits not L2, L3, L5')
if 'messaging.events' not in row('| `billing` (4) |') or 'Sent(key, at)' not in row('| `billing` (4) |'): f.append('billing does not wait for Sent')
if '{key?}' not in row('| 3 | `notifications` |'): f.append('notify lacks key')
# ADR 0006 cache max age, sameShape
if 'cacheMaxAge?' not in row('| 0 | `blob-store` |'): f.append('put lacks cacheMaxAge')
if '60 s' not in row('| 5 | `library` |'): f.append('library/ not at 60 s')
bm=row('| 0 | `book-model` |')
if not all(w in bm for w in ['fixed count','D-Q4','C19','bullet points']): f.append('sameShape not fixed counts only')
if 'disclaimerRev' not in row('| 5 | `library` |'): f.append('addVersion lacks the revision')
if '9. **Transactions and side effects' not in m: f.append('no rule for calls that must not join a tx')
if not re.search(r'`list`, `remove`',m): f.append('ports lack list and remove')
if 'poolOf(userId)' not in row('| 2 | `accounts` |') or 'accounts.poolOf' not in row('| 3 | `notifications` |'): f.append('no poolOf for notifications')
if 'handleReport(request)' not in ms or 'only on a delivery report' not in ms: f.append('Sent not on a delivery report')
if 'markPaid' not in row('| `billing` (4) |'): f.append('billing does not call markPaid')
gaps=re.sub(r'\s+',' ',m.split('## Gaps')[-1])
if not re.search(r'`messaging.handleReport`[^.]*MSG91[^.]*`UNVERIFIED`',gaps): f.append('MSG91 report check not an open item')
# round-1 High: the replay re-runs the confirmation's effects through the function close uses
cf=re.search(r'\*\*Confirmation\.\*\*.*?\n\nAfter the commit',d,re.S); cf=re.sub(r'\s+',' ',cf.group(0)) if cf else ''
if '**`confirmClosure(userId, closureId, stateAt)`**' not in cf: f.append('close has no shared confirmation function')
for c,w in [('C1','`accounts.isClosing(userId)`'),('C2','`billing.finalNoticeFacts(userId)`'),('C3','`billing.closeAccount(userId)`'),('C3','`billing.mandates`'),('C5','`accounts.setClosing(userId, waiting)`'),('C6','`closure.steps` enqueued')]:
    if not re.search(r'\*\*'+c+r'\*\* [^*]*'+re.escape(w),cf): f.append(f'{c} lacks {w}')
st=re.search(r'\n4\. One `db.tx`, \*\*`beginErasure',d); cc=re.search(r'\*\*Cancel\*\* \(AC27\) is one `db.tx`, \*\*`cancelClosure',d)
if not st: f.append('step 4 not a named function')
if not cc: f.append('cancel not a named function')
rs=re.sub(r'\s+',' ',d.split('## After a database restore')[1].split('**No second final message')[0])
if 'cancels the plan again (an idempotent call)' in rs: f.append('replay relies on closure.steps to cancel the plan')
for w in ['- `confirmed`: `confirmClosure`','- `cancelled`: `confirmClosure`, then `cancelClosure`','- `done`: `confirmClosure`, then `beginErasure`','provider cancels enqueued (AC21)','job runner only after the replay']:
    if w not in rs: f.append('replay lacks: '+w)
# deletion doc
conf=re.search(r'\*\*Confirmation\.\*\*.*?(?:\n\nAfter the commit|\n\n\*\*)',d,re.S); conf=re.sub(r'\s+',' ',conf.group(0)) if conf else ''
if '`billing.closeAccount(userId)`' not in conf or 'cancel that wins before step 1' not in conf: f.append('plan not cancelled in close')
if not re.search(r'Under that lock,? (?:it reads )?`billing.finalNoticeFacts',conf): f.append('facts not read under the lock')
if 'unique index' not in conf: f.append('two live rows possible')
for w in ['closure/erasures/<userId>/<closureId>.<state>.json','`confirmed`','`cancelled`','`done`','`stateAt`','expiresInDays: 8','latest committed state wins']:
    if w not in d: f.append('records lack '+w)
if '.pending.json' in d: f.append('superseded pending record design')
ar=[l for l in d.splitlines() if l.startswith('| `accounts_rate_limits`')]
if not ar or not all(w in ar[0] for w in ['L2','L3','L5','number or address']): f.append('rate-limit row keeps numbers')
if 'messaging_pools' not in d or 'messaging.signin' not in d: f.append('no deletion row for pools or signin')
for w in ['OQ-D1','OQ-D2','pack payment','paid image swap']:
    if w not in d: f.append('open question missing: '+w)
for w in ['ledger.grantSignUp','no receipt or notice','by its event id','already accepted by another payment','one render per remake step','isErasing',"a row **of its own**",'before `messaging` has had','refunded in full and no order is made']:
    if w not in dn: f.append('doc lacks: '+w)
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
| `projects/ebook-generator/board/done/p4-01-module-map.m3-deletion-hardening.md` | the findings |
| `projects/ebook-generator/architecture/account-deletion.md` | the deletion doc |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | blob-store |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | messaging |

## Out of scope

- Accepting any ADR (the Phase 4 gate does).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-24, 3 items fixed: the pack answer's change named two modules (now `billing` and wording in `languages`); state names and option names in the Owns column parsed as owned items; "spec is silent" wording reworded.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 4 Medium), reviewer-architecture, 2026-12-25, pinned af744b8
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | account-deletion.md:216-218 (vs :54-66, :93-126); 0006:98-99 | closeAccount moved into close's tx, but the replay still relies on closure.steps "cancelling the plan again"; no step does, and a recreated row never calls it: restore from before the confirm leaves the plan and mandate live, a renewal debit is tried (f01 AC21) |
  | 2 | Medium | account-deletion.md:214-220 | replay order across one user's closures unset; an older cancelled can clear closing set by a newer confirmed (Q4/AC25, AC21) |
  | 3 | Medium | account-deletion.md:48, :126; module-map.md:56 | step 8 erases only the closure's own row; earlier cancelled rows keep userId, stateAt and final-notice facts (AC30) |
  | 4 | Medium | account-deletion.md:120-121, :161-174, :206; module-map.md:41, :46 | a provider event during step 6 can notify after notifications.eraseUser and before accounts.eraseUser: a notice row stays and an email goes out (f01 AC22a, f09 AC29, AC30) |
  | 5 | Medium | module-map.md:31, :232-234 | rule 9's three jobs requirements are not on p4-06's card |
  All quoted findings closed; interfaces match 0006/0007/0008 apart from finding 1; check_map2 clean; check_m4 fails at 3ac2352/cca0b31, passes here; 274/241 lines, INDEX exact; done = step 4's commit sound; rule 9 consistent with risk-001.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: the restore replay relied on closure.steps to cancel the plan again, which no step does since AC13 | close runs `confirmClosure(userId, closureId, stateAt)` (C1-C6, C7 record after commit); step 4 is `beginErasure`, cancel is `cancelClosure`; replay re-runs those same functions in one tx: confirmed -> confirmClosure; cancelled -> confirmClosure then cancelClosure; done -> confirmClosure then beginErasure, then steps 6 and 8; job runner held until the replay ends | yes: confirm 10:00, backup 00:00, restore 12:00 leaves the plan live at af744b8 | check_m4.py: 15 failures at af744b8, 0 now; check_map2.py clean |

- Round 2: PASS (0 Critical, 0 High, 4 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 31dcc3a
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | account-deletion.md:139-141, :225-228, :233-234 | replay order across one user's closures still unset; a cancelled replay after a newer done grants sign-up credits and recreates a row for an erased user (f01 AC30); state 0006's oldest-first order |
  | 2 | Medium | account-deletion.md:235-238 vs :111-116 | done replay skips step 4's re-check; a restored unclaimed payment survives step 6 and its replayed PaymentConfirmed refunds a delivered book (f01 AC19) |
  | 3 | Medium | account-deletion.md:104, :74-75, :235-236, :241 | unclear whether replay's steps 6 and 8 run inside the replay or as jobs; restored queue entries can run alongside step 6 and leave metering rows (AC30) |
  | 4 | Medium | account-deletion.md:230-231 | a recreated row re-reads notice facts from backup time; a renewal notice sent after the backup is missing from the final message (f01 AC28); not recorded as a limitation |
  | 5 | Low | account-deletion.md:118 vs :235-236, :136 | beginErasure's signature lacks book ids; where the skip-step-7 instruction is stored is unstated |
  Round-1 High closed: at af744b8 the plan stays live, at 31dcc3a confirmClosure cancels plan and mandates, runner held; cancelled replay sends nothing, charges nothing, never cancels a kept plan; check_map2 clean; check_m4 15 failures at af744b8, 0 here; 274/263 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m3-deletion-hardening`'s round-1 FAIL (its Mediums and Lows) and the ADR follow-ons.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): AC1, AC3-AC19 done, AC2 open (owner). Map: messaging `send(…, {key?, pool?}) → sent | refused | queued`, `handleReport`, `Sent(key, at)` on delivery only, `Dropped`, `messaging_pools`, `messaging.signin`, `messaging.events`, `priceOf` gone; `accounts.markPaid` (orders, billing on a plan's first payment), `poolOf`, `isErasing`; `ledger.grantSignUp`; `billing.mandates`; put `cacheMaxAge`; `sameShape` fixed counts only; rule 9 on transactions. Deletion: plan and mandates cancelled in close's tx, ADR 0006 records (confirmed/cancelled/done, per-user folder, latest state wins), step 4 re-check under the row lock, admin refused from step 4, OQ-D1 (pack) and OQ-D2 (swap, spec gap) for the owner. check_map2: 28 modules, 126 edges, none up or sideways, no cycle, 53/53 fates, 14 eraseUser called; check_m4 48 failures at cca0b31, 0 now. module-map.md 274, account-deletion.md 241, INDEX exact.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. 18/19 ACs; AC2 waits on the owner (OQ-D1). Map rule 9 (transactions); close in one tx with billing.closeAccount, billing.mandates queue; 0006 records (stateAt, latest committed wins); messaging send/notify/pools/signin/handleReport; poolOf, markPaid callers; sameShape fixed counts only; isErasing admin refusals; refund of second payment; dedup by event id; OQ-D2 swap spec gap. check_map2 clean, check_m4 48 failures at cca0b31, passes now.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; findings 2-4 and ADR alignment filed as `p4-01-module-map.m5-gathered`; finding 5 on p4-06.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed. `close` runs `confirmClosure(userId, closureId, stateAt)` (C1-C6: lock, facts, `billing.closeAccount` with `billing.mandates`, row `waiting`, `setClosing`, `closure.steps`; C7 the record after commit); step 4 is `beginErasure`, cancel is `cancelClosure`; the restore replay re-runs those same functions in one `db.tx` (`confirmed`: confirmClosure; `cancelled`: + cancelClosure; `done`: + beginErasure, then steps 6 and 8), the job runner held until it ends. check_m4: 15 failures at af744b8, 0 now; check_map2 clean (126 edges, 53/53 fates, 14 eraseUser). account-deletion.md 263, module-map.md 274, INDEX exact. Findings 2-5 left to m5 and p4-06.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings 1-5 and AC2 (owner) moved to `p4-01-module-map.m5-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2); AC2 moved to m5 (owner)
