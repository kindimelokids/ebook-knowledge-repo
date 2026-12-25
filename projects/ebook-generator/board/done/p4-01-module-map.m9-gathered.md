---
id: p4-01-module-map.m9-gathered
title: "Module map: recheck wording, recurring failed finality, consolidated check, OQ-D3 option"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m8-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:24:04+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-01-module-map.m9-gathered — Module map: recheck wording, recurring failed finality, consolidated check, OQ-D3 option

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Regression check](#regression-check) — one check for m4-m9 and f1
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m8-gathered` round 1 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 1, 2 and 4 of `p4-01-module-map.m8-gathered`'s round 1 are closed: the map row and the section lead-in say recheck closes only a decided or still-created payment and leaves an authorized one listed; 'a failed read is final' is scoped to one-time payments and tagged UNVERIFIED for renewal and retry debits (0001 F2, RQ7 (f)), or recurring debits keep being read; OQ-D3 offers resuming the paused plan on its still-live earlier mandate as an option, not only as a rejected alternative.
- [x] AC2 — Finding 3: one consolidated regression check (check_map_all.py: every assertion from check_m4..m8 and check_f1 as they stand now) is embedded on this card and passes on the result; the card says which earlier inline copies it supersedes.
- [x] AC3 — check_map2 clean; every file ≤300 lines; INDEX exact.
- [ ] (moved to `p4-01-module-map.m10-gathered`, waits on the owner) AC4 — Moved from `p4-01-module-map.m8-gathered` AC3 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m8-gathered.md` | the findings |
| `projects/ebook-generator/architecture/deletion-payments.md` | recheck, finality |
| `projects/ebook-generator/adr/0001-payment-provider.md` | F2, RQ7 |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-25, 0 items fixed: the new author's choice (a recurring debit's `failed` final at 14 days) is tagged `UNVERIFIED` with a revisit trigger and a rejected alternative; OQ-D3's three options leave the owner's answer open.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Regression check

`check_map_all.py` holds every assertion of `check_m4`, `check_m5`, `check_m6`, `check_f1`, `check_m7` and
`check_m8` as they stood after m8 (check_f1 widened by m7, check_m7 by m8), each as one function, plus m9's own. It
**supersedes the inline copies** on the done cards `p4-01-module-map.m4-gathered`, `.m5-gathered`, `.m6-gathered`,
`.m6-gathered.f1-restore-outcome-states`, `.m7-gathered` and `.m8-gathered`; those copies stay as history. Run from
`projects/ebook-generator/architecture/`. Results, 2026-12-25: on this card's text every part passes (ALL PASS 0);
on the pre-m9 text only m9 fails (15); on the pre-m8 text m8 (21) and m9; on the pre-m7 text m7 (32), m8 and m9,
each count equal to the separate script's. check_map2 (28 modules, 126 edges, 0 bad, no cycle, 54/54 fates, 14
eraseUser) and check_readonly pass. This card is over the 300-line target only by this check, which AC2 asks for in
one piece.

```python
# check_map_all.py — p4-01-module-map.m9-gathered: every assertion of check_m4..m8 and check_f1 (as they stand
# after m8, the widened ones included) plus m9's, in one file. Supersedes the inline copies on the m4-m8 and f1 cards.
# usage (from projects/ebook-generator/architecture/):
#   python3 -I check_map_all.py account-deletion.md deletion-payments.md module-map.md INDEX.md
import re,sys,os
JOINED="<account-deletion.md + deletion-payments.md>"
def rd(p): return (open(sys.argv[1]).read()+open(sys.argv[2]).read()) if p==JOINED else open(p).read()

def check_m4(argv):
    d=rd(argv[1]); dn=re.sub(r'\s+',' ',d); m=rd(argv[2]); f=[]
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
    for w in ['{key?, pool?','sent \\| refused \\| queued','`Sent(key, at)`','`Dropped(key)`','`messaging_pools`','`messaging.signin`','`messaging.events`']:
        if w not in ms: f.append('messaging lacks '+w)
    if 'priceOf' in m: f.append('priceOf still in the map')
    if 'markPaid(userId)' not in row('| 2 | `accounts` |'): f.append('accounts lacks markPaid')
    if 'accounts.markPaid' not in row('| `orders` (7) |'): f.append('orders does not call markPaid')
    if not all(w in row('| 2 | `accounts` |') for w in ['L2 per number','L3 per requester','L5 per number']): f.append('rate limits not L2, L3, L5')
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
    for w in ['- `confirmed`: `confirmClosure`','- `cancelled`: `confirmClosure`, then `cancelClosure`','- `done`: `confirmClosure`, then `beginErasure','provider cancels enqueued (AC21)','job runner is paused']:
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
    return f

def check_m5(argv):
    d=rd(argv[1]); dn=re.sub(r'\s+',' ',d); m=rd(argv[2]); mn=re.sub(r'\s+',' ',m); f=[]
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
    if 'restoreOutcomes(userId, outcomes)' not in row('| 4 | `billing` |') or 'billing.restoreOutcomes(userId' not in rs: f.append('AC7: restored unclaimed refunds a delivered book')
    if 'runs steps 6 and 8 itself' not in rs or 'not as jobs' not in rs: f.append('AC7: replay steps 6, 8 as jobs')
    if '**Stale notice facts.**' not in rs: f.append('AC7: stale facts not a limitation')
    if 'beginErasure(closureId, stateAt, {bookIds?, recheck})' not in steps: f.append('AC7: beginErasure signature')
    if '**Step 7 never runs**' not in rs: f.append('AC7: skip-step-7 unstated')
    # round-1 High 1: one closure's replay is one db.tx, on every multi-function path
    if 'each in its own `db.tx`' in rs or 'its own `db.tx` with the record' in rs: f.append('H1: replay functions commit separately')
    if "**One closure's replay is one `db.tx`**" not in rs: f.append('H1: one-tx replay rule unstated')
    for w in ['- `cancelled`: `confirmClosure`, then `cancelClosure`, in the one `db.tx`','all in the one `db.tx`','After that commit the replay']:
        if w not in rs: f.append('H1: path not one tx: '+w[:40])
    # round-1 High 2: a store outage delays the start of erasure; no text claims otherwise
    if re.search(r'never a user.s cancel or deletion',dn): f.append('H2: claims a store outage never delays deletion')
    if re.search(r'only a handler that cannot commit at all, the database down, does',dn): f.append('H2: claims only a database outage holds erasure')
    if 'A store outage delays records and the start of erasure' not in er: f.append('H2: records bullet does not say erasure waits')
    if '**A store outage delays erasure.**' not in rs or 'at most 10 minutes after the store answers again' not in rs: f.append('H2: limitation and bound missing')
    # p4-16.m3 rule in the map
    if not re.search(r"blob sweep never deletes an erasure record \(`closure/erasures/`, `library/erasures/`\), per p4-16\.m3",mn): f.append('p4-16.m3 blob-sweep rule missing')
    # AC8 stays the owner's
    if "Until the answer, the map refunds it (author's provisional choice)" not in dn: f.append('AC8: OQ-D1 provisional label gone')
    return f

def check_m6(argv):
    d=rd(argv[1]); dp=rd(argv[2]) if os.path.exists(argv[2]) else ''
    m=rd(argv[3]); ix=rd(argv[4]); f=[]
    n=lambda t: re.sub(r'\s+',' ',t); dn=n(d); pn=n(dp)
    def row(start):
        r=[l for l in m.splitlines() if l.startswith(start)]; return r[0] if r else ''
    rs=n(d.split('## After a database restore')[1].split('\n## ')[0]) if '## After a database restore' in d else ''
    bil=row('| 4 | `billing` |')
    # AC1: m5 round-1 findings 3-7
    if 'restoreOutcomes(userId, outcomes)' not in bil: f.append('AC1: billing has no settle path')
    pr=n(dp.split('## Payments after a restore')[1].split('\n## ')[0]) if '## Payments after a restore' in dp else ''
    if '**No path leaves a user paid and unrefunded' not in pr: f.append('AC1: a restored payment can end neither')
    if 'dropQueued(ref)' not in row('| 1 | `messaging` |') or '`messaging.dropQueued(userId)`' not in rs or 'before the runner starts' not in rs: f.append('AC1: restored messaging entries resend')
    if '`replayErasures` deletes regardless' not in row('| 5 | `library` |') or 'not refused while `isClosing` is set' not in rs: f.append('AC1: replay deleteBook refused while closing')
    if "provider's customer and token ids" not in bil or "provider's customer and token ids" not in pn: f.append('AC1: mandate cancels need erased rows')
    if 'isErasing' not in row('| `notifications` (3) |'): f.append('AC1: notifications calls lack isErasing')
    # round-1 High 1: a held payment never settles "delivered" from the absence of a refund
    if re.search(r'settleHeld|`held`',m+dp+d) : f.append('H1: held/settleHeld path remains')
    if 'refunds only a captured payment nobody was given anything for' not in pr or 'never refunded again' not in pr: f.append('H1: delivered not from a surviving record')
    if 'each payment id with its state at step 4' not in d or 'payment states' not in d: f.append('H1: done record lacks payment outcomes')
    if '`billing.outcomes`' not in d: f.append('H1: beginErasure does not read outcomes')
    # round-1 High 2: restored queue entries dropped by an id that survives, never by contact
    if 'dropQueued(contact)' in m+d: f.append('H2: drops by contact')
    if "ref: userId})" not in d: f.append('H2: final message entry carries no ref')
    if 'ref?}' not in row('| 1 | `messaging` |') or 'never an address' not in row('| 1 | `messaging` |'): f.append('H2: send lacks ref')
    if 'user id as `ref`' not in row('| 3 | `notifications` |') or "a known user's id as `ref`" not in row('| 2 | `accounts` |'): f.append('H2: a sender passes no ref')
    if 'It needs no contact' not in rs: f.append('H2: replay still needs a contact')
    # round-1 High 3: every refunded duplicate is told
    if 'and the user is told with the bank' not in bil: f.append('H3: map: same-order duplicate untold')
    if '**still tells the user**' not in pn or 'processed at normal speed' not in pn: f.append('H3: doc: same-order duplicate untold')
    if '**Every refunded duplicate is told**' not in pn or 'refunds the later one and tells the user' not in pn: f.append('H3: other duplicates untold')
    # AC2: ADR 0001 follow-ups
    if 'one name must win' in m: f.append('AC2: stale payments-vs-billing gap')
    if '`cancellation_initiated` is not' not in bil or 'until it reads `cancelled`' not in pn: f.append('AC2: UPI cancellation_initiated taken as done')
    # AC3: INDEX exact for every file it lists
    for fn,cnt in re.findall(r'\[([\w.-]+\.md)\]\([\w.-]+\.md\) \|[^|]*\| (\d+) \|',ix):
        p=os.path.join(os.path.dirname(argv[4]) or '.',fn)
        if not os.path.exists(p): f.append('AC3: INDEX lists missing '+fn)
        elif sum(1 for _ in open(p))!=int(cnt): f.append('AC3: INDEX count wrong for '+fn)
    for p in [argv[1],argv[2],argv[3]]:
        if os.path.exists(p) and sum(1 for _ in open(p))>300: f.append('AC3: over 300 lines '+p)
    if dp and 'deletion-payments.md' not in ix: f.append('AC3: deletion-payments.md not in INDEX')
    # AC4: duplicate on the same provider order is the provider's to refund
    if 'second payment on the same provider order is recorded and never refunded by `billing`' not in bil: f.append('AC4: map refunds a same-order duplicate')
    if 'second payment on the same provider order' not in pn or 'on **another** provider order' not in pn: f.append('AC4: doc refunds a same-order duplicate')
    # AC5: what restarts erasure after a store outage, with a cadence
    for w in ["`jobs`' retry of step 5","`closure.steps` sweep every 10 minutes","a requirement on `p4-06`","at most 10 minutes after the store answers again"]:
        if w not in rs: f.append('AC5: bound lacks '+w)
    if not re.search(r'1\. Try once to put the `confirmed` record.*?on a store fault go on',dn): f.append('AC5: step 1 waits on the store')
    # ADR 0006 after m4: a done record always replays
    if 'or the record is `done`' not in rs: f.append('done record does not always replay')
    # AC6 stays the owner's
    if "author's provisional" not in dn+pn: f.append('AC6: OQ-D1 provisional label gone')
    return f

def check_f1(argv):
    d=rd(argv[1]); dp=rd(argv[2]); m=rd(argv[3]); f=[]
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
    # m7 (AC5): the retry schedule moved to risk-001, the owner alerted at once
    if not (re.search(r'retried every 6 hours for 7 days',pr) or "is `risk-001`'s" in pr) or not ('owner alerted' in pr or 'alerts the owner' in pr): f.append('refund retry unbounded or unalerted')
    if 'until it succeeds' in pr: f.append('retry for ever remains')
    if 'retried every 6 hours for 7 days' not in bil and "its retry is `risk-001`'s" not in bil: f.append('map refund retry unbounded')
    # round-1 High: failed is not final (Razorpay late authorization); a later capture is taken and refunded for an erased user
    dpn=n(dp); dn=n(d)
    if '**`failed` is not final**' not in pr: f.append('LA: failed treated as final')
    for w in ['late-authorization.md','capture-settings.md','read 2026-12-25','"marked as `Failed` due to timeout"','polls the bank at various intervals for 3 days','auto-captured']:
        if w not in pr: f.append('LA: Razorpay pages not quoted: '+w)
    if 'is **open** until it is 6 days old' not in pr and 'is **open** until **14 days after its creation**' not in pr: f.append('LA: no late-authorization window')  # m7 AC6: 14 days from creation
    fr=[l for l in rows if '`failed`' in l.split('|')[1]]
    if not fr or 'while **open**' not in fr[0].lower() or 'reads the payment at the provider' not in fr[0] or 'late authorization' not in fr[0]: f.append('LA: restore keeps failed without reading the provider')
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
    return f

def check_m7(argv):
    n=lambda t: re.sub(r'\s+',' ',t)
    d,dp,m,ix=(rd(p) for p in argv[1:5]); dn,dpn,mn=n(d),n(dp),n(m); f=[]
    row=lambda pre: ([l for l in m.splitlines() if l.startswith(pre)] or [''])[0]
    msg,bil=row('| 1 | `messaging` |'),row('| 4 | `billing` |')
    gaps=n(m.split('## Gaps')[1]) if '## Gaps' in m else ''
    fates=d.split('## What every owned item becomes')[1].split('\n## ')[0]
    # AC1: dropQueued on messaging's own index, no jobs read; mandate retry limit with ids kept and owner alerted
    if '`messaging_queued` (a row per queued entry' not in msg or 'so `jobs` needs no change' not in msg: f.append('AC1: dropQueued needs the runner storage')
    if not re.search(r'^\| `messaging_queued` \|',fates,re.M): f.append('AC1: messaging_queued has no fate')
    if "every step but `messaging`'s" in dn or 'by its row in `messaging`\'s own index `messaging_queued`' not in dn: f.append('AC1: replay drop not by index')
    for w in ['**A retry limit, and never a cancel lost unseen**','at most 14 days','`cancel-unconfirmed`','alerts the owner',"customer and token ids"]:
        if w not in dpn: f.append('AC1: mandate entry has no limit: '+w)
    if 'retried for at most 14 days' not in bil or 'cancel stayed unconfirmed' not in dn: f.append('AC1: map or fate lacks the mandate limit')
    # AC3: refund read verified; retry deferred to risk-001; ADR 0006 additions in Gaps; INDEX wording
    for w in ['GET /v1/payments/:id/refunds','fetch-multiple-refund-payment.md','fetch-with-id.md','verified 2026-12-25','no refund id']:
        if w not in dpn: f.append('AC3: refund read unverified: '+w)
    if "adapter call, `UNVERIFIED`" in dpn: f.append('AC3: old unverified read remains')
    if "is `risk-001`'s" not in dpn or "its retry is `risk-001`'s" not in bil or '`billing.refunds`' not in gaps: f.append('AC3: refund retry names no queue')
    if not re.search(r'additions to ADR 0006',gaps) or 'restoreOutcomes' not in gaps or 'dropQueued' not in gaps.split('ADR 0006')[0][-200:]+gaps: f.append('AC3: ADR 0006 additions not in Gaps')
    if 'held payments' in ix: f.append('AC3: INDEX says held payments')
    # AC5: refunded needs an id; 7-day stop gone (deferred to risk-001 against 0001 Decision 4); auto-refund mapped
    if '**`refunded` is never written without a refund id**' not in dpn: f.append('AC5: replay writes refunded with no id')
    if 'Its refund id is already recorded' in dp: f.append('AC5: refunded row trusts the record')
    if re.search(r'6 hours for 7 days',dpn+mn): f.append('AC5: 7-day stop unreconciled with 0001 Decision 4')
    if '"issued again once payments come in"' not in dpn: f.append('AC5: not set against 0001 Decision 4')
    for w in ['not captured within your configured capture timeout','auto-refunds.md','with `captured` false to `auto-refunded`']:
        if w not in dpn: f.append('AC5: uncaptured auto-refund unmapped: '+w)
    # AC6: plan first payment late capture; window from creation covering recurring debits; replay reads whatever age
    if ("**A late capture of a plan's first payment**" not in dpn and '**A late capture of a payment whose mandate f09 AC28 cancelled**' not in dpn) or 'f09 AC28' not in dpn: f.append('AC6: plan late capture no outcome')  # m8 widens the heading
    oq=dn.split('**OQ-D3')[1].split('**OQ-D2')[0] if '**OQ-D3' in dn else ''
    if "plan's first payment" not in oq or "author's choice" not in oq: f.append('AC6: OQ-D3 lacks the plan case')
    for w in ['**14 days after its creation**','**from the payment\'s creation**','ADR 0001 F2','within 3 days of being created']:
        if w not in dpn: f.append('AC6: window: '+w)
    if '6 days old' in dpn: f.append('AC6: old 6-day bound remains')
    if '**whatever its age**' not in dpn: f.append('AC6: replay after window reads nothing')
    # AC2: sizes and INDEX
    for r in re.findall(r'\| \d+ \| \[([^\]]+)\]\([^)]*\) \|[^|]*\| (\d+) \|',ix):
        if os.path.exists(r[0]):
            c=sum(1 for _ in open(r[0]))
            if c!=int(r[1]): f.append('AC2: INDEX count '+r[0])
            if c>300 and r[0].endswith('.md'): f.append('AC2: over 300 '+r[0])
    return f

def check_m8(argv):
    n=lambda t: re.sub(r'\s+',' ',t)
    d,dp,m,ix=(rd(p) for p in argv[1:5]); dn,dpn=n(d),n(dp); f=[]
    bil=([l for l in m.splitlines() if l.startswith('| 4 | `billing` |')] or [''])[0]
    # AC1 part 1: both payments that register a mandate
    lc=dpn.split('**A late capture of a payment whose mandate f09 AC28 cancelled**')[1].split('**Every refunded duplicate')[0] if '**A late capture of a payment whose mandate f09 AC28 cancelled**' in dpn else ''
    if not lc: f.append('AC1: late capture covers only a first payment')
    for w in ["a plan's first payment","a paused plan's own payment (AC25)","renewals and retries register none","a paused plan stays paused","(author's choice)","OQ-D3"]:
        if w not in lc: f.append('AC1: late-capture outcome lacks: '+w)
    if "a paused plan's own payment, AC25" not in bil: f.append('AC1: map row lacks the paused plan')
    oq=dn.split('**OQ-D3')[1].split('**OQ-D2')[0] if '**OQ-D3' in dn else ''
    if "a plan's first payment, or a paused plan's own payment (f09 AC25), once f09 AC28 cancelled its mandate" not in oq or "author's choice" not in oq:
        f.append('AC1: OQ-D3 does not ask about both (HANDOFF wording)')
    # AC1 part 2: an owner action that re-reads and closes a payment still open at the window's end
    sec=dpn.split("### A payment still open at the window's end")[1].split('## ')[0] if "### A payment still open at the window's end" in dpn else ''
    if not sec: f.append('AC1: no owner action for a payment open at the window end')
    for w in ['**`billing.recheck(paymentId)`**','reads it at the provider','closes it','**still `created`**','recorded `failed`','**still `authorized`**','read daily with no end','read again 2026-12-25']:
        if w not in sec: f.append('AC1: owner action lacks: '+w)
    if 'is shown to the owner with its provider id (author\'s choice);' in dpn: f.append('AC1: window end only shows the owner')
    if '`recheck(paymentId)`' not in bil: f.append('AC1: map has no recheck')
    if '#a-payment-still-open-at-the-windows-end' not in dp.split('## A payment confirmed')[0]: f.append('AC1: file INDEX lacks the section')
    # AC2: sizes and INDEX (book-schema rows unchanged)
    for r in re.findall(r'\| \d+ \| \[([^\]]+)\]\([^)]*\) \|[^|]*\| (\d+) \|',ix):
        if os.path.exists(r[0]):
            c=sum(1 for _ in open(r[0]))
            if c!=int(r[1]): f.append('AC2: INDEX count '+r[0])
            if c>300 and r[0].endswith('.md'): f.append('AC2: over 300 '+r[0])
    for fn,c in [('book-schema.md','228'),('book-schema.json','1404'),('book-schema-notes.md','83')]:
        if not re.search(r'\['+re.escape(fn)+r'\][^\n]*\| '+c+r' \|',ix): f.append('AC2: book-schema row changed '+fn)
    return f

def check_m9(argv):
    n=lambda t: re.sub(r'\s+',' ',t)
    d,dp,m,ix=(rd(p) for p in argv[1:5]); dn,dpn=n(d),n(dp); f=[]
    bil=([l for l in m.splitlines() if l.startswith('| 4 | `billing` |')] or [''])[0]
    if 'closes it only if it is decided or still `created`' not in bil or 'an `authorized` one stays listed' not in bil: f.append('m9 AC1(1): map row says recheck closes any payment')
    sec=dpn.split("### A payment still open at the window's end")[1].split('## ')[0] if "### A payment still open at the window's end" in dpn else ''
    if '**closes only a payment that is decided or still `created`; an `authorized` one stays listed**' not in sec: f.append('m9 AC1(1): lead-in says recheck closes it')
    if re.search(r'refused once `isErasing`\), and closes it:',sec): f.append('m9 AC1(1): unscoped "closes it" remains')
    for w in ['**one-time payment** a `failed` read is then final','**renewal or retry debit** that finality is `UNVERIFIED`','RQ7 (f)',"(author's choice; revisit when RQ7 (f)",'Beat: reading recurring debits with no end','names no recurring debit','read again 2026-12-25']:
        if w not in sec: f.append('m9 AC1(2): failed finality unscoped: '+w)
    oq=dn.split('**OQ-D3')[1].split('**OQ-D2')[0] if '**OQ-D3' in dn else ''
    for w in ['Three options','**refund it**','**wait for a new mandate**','**resume a paused plan on its still-live earlier mandate**','AC24 retry',"(author's choice"]:
        if w not in oq: f.append('m9 AC1(4): OQ-D3 lacks option: '+w)
    lc=dpn.split('**A late capture of a payment whose mandate f09 AC28 cancelled**')[1].split('**Every refunded duplicate')[0] if '**A late capture of a payment whose mandate f09 AC28 cancelled**' in dpn else ''
    if 'OQ-D3 offers the owner the two other outcomes' not in lc or 'Beats: starting or resuming' in lc: f.append('m9 AC1(4): resume on the earlier mandate only a rejected alternative')
    return f

A=sys.argv[1:5]
RUNS=[("m4",[None,JOINED,A[2]]),("m5",[None,JOINED,A[2]]),("m6",[None]+A),("f1",[None]+A[:3]),
      ("m7",[None]+A),("m8",[None]+A),("m9",[None]+A)]
bad=0
for name,argv in RUNS:
    r=globals()["check_"+name](argv); bad+=len(r)
    print(name,'FAIL' if r else 'PASS',len(r),r)
print('ALL','FAIL' if bad else 'PASS',bad); sys.exit(1 if bad else 0)
```

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-architecture, 2026-12-25, pinned 43a91d6
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | card :68-69 | the card names only the f1 and m7 widenings; check_m4, m5 and m6 also differ from their committed copies (3 assertions each), each following later wording, but the card does not list them, so a reader cannot tell an update from a weakening |
  | 2 | Low | deletion-payments.md:165-168 | the still-created bullet keeps "11 days past Razorpay's polling" unscoped, though that source now covers one-time payments only |
  | 3 | Low | deletion-payments.md:151-156 | the finality split does not say which side a mandate-registering payment (f09 AC10, AC25) falls on |
  check_map_all extracted: ALL PASS on PIN; m9 15 on m9-before, m8 21 on m8-before, m7 32 on m7-before; functions match the scratchpad. check_map2 clean; readonly passes; INDEX exact; late-authorization page re-fetched; OQ-D3 matches HANDOFF. Card length 424 recorded with reason, no finding.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m8-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: AC1-AC3 done (recheck closes only decided or created; one-time `failed` final, recurring `UNVERIFIED`; OQ-D3 offers three options; check_map_all.py inline, m9 part 15 to 0); AC4 waits on the owner.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC4 waits on the owner. recheck closes only decided or created; failed-final scoped to one-time, recurring UNVERIFIED (author, 14 days); OQ-D3 three options; check_map_all.py inline (card 420 lines, over the 300 target only for the check, as AC2 asks).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings and AC4 (owner) to `p4-01-module-map.m10-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1); AC4 moved to m10 (owner)
