---
id: risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent
title: Fix surviving finding — close-note-intent
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/architecture/provider-calls.md, projects/ebook-generator/architecture/provider-calls-alternatives.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/known-issues-architecture.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: risk-001-provider-refund-outside-tx.m1-gathered
depth: 1
source: review of risk-001-provider-refund-outside-tx.m1-gathered round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T00:03:07+0530
branch: 
review_round: 1
review_lines: 1
---

# risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent — fix surviving finding: close-note-intent

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Fix record and check](#fix-record-and-check) — what changed, the class, the regression check
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `risk-001-provider-refund-outside-tx.m1-gathered`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | provider-calls.md:187-196, :55-58, :183-186, :243; against :19-23 and deletion-payments.md:167 | New in the fix. The close's first `db.tx` writes only `stopped`, and `stopped` does not record that a close note is being written. That breaks the rule at :19-23 ("an intent row whose state says what is still to do"). If the PATCH lands but the close never commits, the row looks like any other stopped row: :195-196 and :243 treat every failure as "nothing more commits". Yet Issuing step 2 treats any note it finds as a completed close. So a later "Issue it again" on that row gets turned into a close silently. Every later refund step reads the same note, so no path in the design can ever refund that payment through Razorpay again. | Row R is `owner-fix` ("Refunds cannot be created on your account for upi payments."); payment P is `refund-owed`. During a Razorpay slowdown the owner clicks Close. R goes to `stopped`. The PATCH lands at Razorpay, but its response times out and the read-back gets a 5xx (or the request dies before the last `db.tx`). Nothing more commits and the screen says the close failed, so, as the screen asks, the owner has not paid outside. Next day support enables UPI refunds and the owner clicks "Issue it again". R goes to `owed`. Step 1 reads `rf_closed_by_owner`, and step 2 writes R `closed-by-owner`, P `refunded-by-owner`, sends nothing and alerts nobody. The user is never refunded. P is recorded in a final state that never happened (against the doc's purpose at :3-4, "recorded and never moved"). The note blocks any later refund. |

## Reproduction

```sh
# Walk the design text (provider-calls.md §Closing a row :187-196, Issuing step 1-2 :54-58) with this sequence:
# 1. R owner-fix, P refund-owed. Owner clicks Close: db.tx R -> stopped.
# 2. PATCH /v1/payments/:id notes {rf_closed_by_owner} lands at Razorpay; response times out, read-back 5xx.
# 3. Nothing more commits (:195-196); the screen says the close failed; the owner pays nothing outside.
# 4. Next day the owner clicks "Issue it again": R -> owed.
# 5. Issuing step 1 reads the note; step 2 writes R closed-by-owner, P refunded-by-owner, sends nothing, alerts nobody.
# Check: the card's check suite (copy in the parent card's fences) gets a block asserting this walk ends with a refund issued or the owner alerted.
```

Observed 2026-12-29 (round 2, reading the text at 6b3af8f): step 5 happens: the user is never refunded, P is recorded in a final state that never happened, and the note blocks every later refund.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now ending with the refund issued (or the owner alerted that a half-done close exists), never a silent close.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/provider-calls.md` | §Closing a row, Issuing steps 1-2, the intent-row rule :19-23 |
| `projects/ebook-generator/architecture/deletion-payments.md` | :139, :167 (restore replay) |
| `projects/ebook-generator/board/done/risk-001-provider-refund-outside-tx.m1-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Fix record and check

**Reproduced** on the text at 63a832f (architecture/ as reviewed at 6b3af8f): walking the card's five steps through
provider-calls.md :187-196 and Issuing step 2 :55-58 ends at step 5 exactly as the finding says: the close's first
`db.tx` writes only `stopped`, a failure after a landed PATCH commits nothing more, and step 2 reads any note as a
completed close.

**The fix (author's design).** The close is decided as an intent row: `resolveRefund`'s `db.tx` moves the row by
compare-and-set to a new state **`closing`** ("the close note is still to write") and enqueues `billing.refunds`
under `<provider key>:close:<close time>`; the PATCH runs only from that entry, after the commit, read first and read
back, and `closed-by-owner` / `refunded-by-owner` are recorded by compare-and-set from `closing` once a read shows
the note. A refused or lost PATCH leaves `closing`, which the sweep reruns every 10 minutes (24-hour alert); `closing`
only moves on to `closed-by-owner`, nothing refunds it, and "Issue it again" is not offered on it. So **no note can
exist without a committed close**; a note step 2 finds on a row not `closing` is a committed close lost in a restore,
closed with an alert to the owner, never silently. The payment stays `refund-owed` while `closing`.

| Where | Change |
|---|---|
| provider-calls.md:42-50 | `closing` state; payment `refund-owed` while `closing` |
| provider-calls.md:56-61 | Issuing step 2: a `closing` row runs the close step; a note on any other row closes it **and alerts the owner once** |
| provider-calls.md:108, :117, :159 | job key `:close:<close time>`; the sweep (and the `p4-06` scheduler requirement) takes `closing` rows |
| provider-calls.md:191-212 | the close as an intent row; the accepted window restated (paid outside while `closing`, then a restore from before it) |
| provider-calls.md:214, :236-241, :242 | walk step 8 (this finding; fails on 6b3af8f) and heading/tail; also settles known-issue 4 |
| provider-calls.md:259, :263-269 | the class row for the note; **the class** paragraph (AC2) |
| provider-calls-alternatives.md:42-48 | three alternatives rejected (the section moved there unchanged to stay ≤300 lines; INDEX row 5) |
| deletion-payments.md:149-153, :156 | a restored `closing` row is finished by the sweep; the refund step never refunds one; a note-only close alerts |
| module-map.md:46 | `resolveRefund`: `closing` in its `db.tx`, `billing.refunds` writes the note, then the close commits |
| known-issues-architecture.md:24-33 | status: 2 not settled, 3 settled but for one tail, 4 settled, 5 open |

**AC2, the class**: "a provider write that a later step reads as a decision, made before that decision commits".
Checked in provider-calls.md, deletion-payments.md, account-deletion.md and module-map.md (provider-calls.md:263-269):
the refund (`owed` first; a refund found is money moved, recorded as such), the mandate cancel (cancelled in the
deciding `db.tx`, then the call), the `done` record (`recordDue` commits before the put, account-deletion.md:127-129)
and the close note (now `closing`) keep it. Debit and checkout orders are created before their record, but nothing
reads an unrecorded order and no money moves on it; a file `put` before its row, messages and AI calls are read by no
step as a decision. Found no other instance.

**Check** (`check_cn1.py`, added to the parent's suite as its last check; from `architecture/`). FAIL 17 on 63a832f
(every line above), PASS 0 here. The whole suite on this text: check_map_all ALL PASS 0, check_m10 PASS 0 (m10.f1
PASS 0), check_m11 PASS 0, check_r1 PASS 0 (its `## Alternatives rejected` heading stays, pointing to the moved
section), check_map2 clean (no missing `eraseUser`, no missing edge), readonly PASS, check_rm1 PASS 0, check_cn1 PASS 0,
lines-ok; on 63a832f identical except check_cn1 FAIL 17. Files 274, 48, 227, 282, 33 lines; INDEX counts exact.

```python
# risk-001…m1…f1-close-note-intent: the owner's close is decided as `closing` before its note is written at the
# provider; a note never closes a row silently; the class of provider writes read as decisions is mapped
# usage (from architecture/): python3 -I check_cn1.py deletion-payments.md module-map.md provider-calls.md known-issues-architecture.md [provider-calls-alternatives.md]
import re,sys,os
def check_cn1(argv):
    n=lambda t: re.sub(r'\s+',' ',t); f=[]
    dp,m,pc,ki=(n(open(p).read()) for p in argv[1:5])
    al=n(open(argv[5]).read()) if len(argv)>5 and os.path.exists(argv[5]) else ''
    sec=lambda t,a,b: t.split(a,1)[1].split(b,1)[0] if a in t and b in t.split(a,1)[1] else ''
    close=sec(pc,'- **Close it as refunded outside Razorpay**','- **A restore cannot undo a close**')
    step2=sec(pc,'2. **A payment the owner closed is never refunded.**','3. **The age check.**')
    walk=sec(pc,'**Regression check**','**However long')
    states=sec(pc,"**The row's states**",'**Issuing**')
    row=([l for l in open(argv[3]).read().splitlines() if l.startswith('| The owner') and 'close note' in l] or [''])[0]
    bil=([l for l in open(argv[2]).read().splitlines() if l.startswith('| 4 | `billing` |')] or [''])[0]
    rr=n(bil.split('`resolveRefund(',1)[1].split('`finalNoticeFacts',1)[0]) if '`resolveRefund(' in bil else ''
    # AC1: an intent state that says the note is still to write, decided before the PATCH, finished by the queue
    if '`closing`' not in states or 'stopped` or `closing`' not in states: f.append('AC1: no `closing` state, or its payment not refund-owed')
    if not close: f.append('AC1: close paragraph missing')
    if 'First the row goes to `stopped`' in close or 'the row stays `stopped`' in close: f.append('AC1: close still writes only `stopped` before the PATCH')
    if 'goes to **`closing`**' not in close or ':close:' not in close or '`billing.refunds`' not in close: f.append('AC1: close not decided as `closing` with an entry')
    if 'only ever moves on to `closed-by-owner`' not in close: f.append('AC1: `closing` not one-way')
    if 'compare-and-set from `closing`' not in close or 'leaves the row `closing`' not in close: f.append('AC1: PATCH failure not left to the sweep')
    if '`owner-fix` and `closing` rows' not in pc: f.append('AC1: sweep does not take `closing` rows')
    if 'closing` row the entry runs the close step' not in step2: f.append('AC1: step 2 refunds or closes a `closing` row')
    if 'alerted once' not in step2 or 'lost in a restore' not in step2: f.append('AC1: a note with no committed close closes silently')
    if '`closing`' not in row or 'nothing more commits and the row stays `stopped`' in pc: f.append('AC1: class row still says a refusal leaves `stopped`')
    if '`closing`' not in rr: f.append('AC1: map resolveRefund lacks `closing`')
    if 'a `closing` row' not in dp: f.append('AC1: restore text silent on a restored `closing` row')
    if '8. `risk-001…m1` round-2 High 1' not in walk or 'Before (6b3af8f)' not in walk: f.append('AC1/AC3: no walk step 8')
    if 'steps 5-8 on the texts named' not in walk or 'steps 5-7 added by `risk-001…m1`' not in walk: f.append('AC3: walk heading/tail stale')
    # AC2: the class
    if '**The class: a provider write that a later step reads as a decision**' not in pc: f.append('AC2: class not stated')
    # alternatives and the known-issues status
    for w in ['**Keep `stopped` and treat a note as a half-done close**','**Remove the note when the close fails.**']:
        if w not in pc+al: f.append('alt: '+w[:40])
    if 'Status after `risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent`' not in ki: f.append('known-issues: no status')
    return f
if __name__=='__main__':
    r=check_cn1(sys.argv); print('cn1','FAIL' if r else 'PASS',len(r),r); sys.exit(1 if r else 0)
```

Suite line added after check_rm1: `python3 -I $R/check_cn1.py deletion-payments.md module-map.md provider-calls.md
known-issues-architecture.md provider-calls-alternatives.md | cut -c1-600`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-29, 1 item fixed
  (deletion-payments.md:156, the refund step's "never on one the owner closed", did not name a `closing` row).
  One responsibility per module and one interface: unchanged (`billing`'s `resolveRefund` signature unchanged).
  Boundary test: the close's behaviour touches `billing` only. No vendor SDK type in the interface. ADR modules: unchanged.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | walk step 8, provider-calls.md:236-241 (the card's reproduction: R `closing` committed before the PATCH, finished by the sweep; restore variant alerts); :191-205 close; :56-61 step 2 | yes |
| AC2 | provider-calls.md:263-269 (the class, found no other); :259 class row | yes |
| AC3 | `check_cn1.py` above: FAIL 17 on 63a832f, PASS 0 here; full suite PASS | yes |

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: `reviewer-architecture`, fresh agent (graded neither round of the parent), effort high, 2026-12-29

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | provider-calls.md:196, :201-203, :195; against :152, :141, :153; known-issues-architecture.md:28 | New in the fix. The close step "reads the payment (Issuing step 1)". The answer table maps a failure of that read: :152 sends "the same answer to step 1's read" (invalid key or secret, "Merchant id not found") to `owner-fix` with the next attempt, :141 says a timeout or unnamed 5xx "stays `owed`", and :153 sends any unnamed answer to `owner-fix`. The close paragraph's list of failures that leave `closing` (:201-203) names only the PATCH and the read-back, not the first read. So two parts of the text disagree, and only the invariant at :195 ("only ever moves on to `closed-by-owner`") settles it. The status line saying known-issue 3 is "settled" depends on this exact path: revoked keys refuse the GET before any PATCH is sent. | The owner's keys are revoked. Row R is `owner-fix` ("The API key provided is invalid") and payment P is `refund-owed`. The owner closes R, so R goes to `closing`, the screen says to pay outside, and the owner pays by bank transfer. The `:close:` entry's first read gets the same 4xx. A build that follows the table moves R to `owner-fix` with the next attempt (a compare-and-set from the state it read). The sweep then resends the refund every 10 minutes, and "Issue it again" and "Close" are offered again. The next day the keys are fixed, Razorpay accepts the refund, and the user is paid twice. |
| 2 | Low | provider-calls.md:108, :115-118; board/in-progress/p4-06-hosting-jobs.md:42 | provider-calls.md now also lists the job key `:close:<close time>` and `closing` rows in the 10-minute sweep, and still calls these "its AC9 … as listed". p4-06 AC9 has neither. This widens m1 round 1 Low 4 (filed on `…m2-gathered`): AC9 already lacked `:restored:`, `owner-fix` in the sweep and the daily `pending` read. | Whoever builds p4-06 (now in progress) checks the runner against AC9 alone. Nothing in AC9 says the sweep must pick up `closing` rows, which are the only retry path for a close whose PATCH was refused or lost. |

Notes: Scoped follow-up review: the card, `git show 2ee21a6`, all of provider-calls.md, deletion-payments.md :100-175, module-map.md :46, the alternatives file (moved entries match 63a832f word for word, only re-wrapped), known-issues-architecture.md, INDEX.md, account-deletion.md :127-129, p4-06 AC9, the parent's round-2 verdict. AC1: walked the reproduction on the new text; no silent close remains; the restore variant closes the row and alerts the owner. AC2: the class paragraph (:263-269) matches; no other provider write found that a later step reads as a decision. AC3: suite on git-archive exports: at 63a832f all pass except cn1 FAIL 17; at 2ee21a6 all pass (cn1 PASS 0); the card's check_cn1 is byte-identical to the scratch copy; line counts 274/48/227/282/33 match the INDEX. Not raised (stated and accepted at :211-212): a close lost to a restore before its note is written. Known-issue 2 is not made worse. Not verified: Razorpay's notes PATCH/GET on a closed account or a USD payment.
```

Closure: Passed. Findings 1-2 to `architecture/known-issues-architecture.md` (paper card rule, p0f-55); finding 2 also sent to the `p4-06` author, which is in progress.
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: created by split.sh from risk-001-provider-refund-outside-tx.m1-gathered round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: fixed: the owner's close is an intent row (`closing`, committed before the PATCH, finished by `billing.refunds`/the sweep); a note on a row not `closing` closes with an owner alert; class stated (no other instance); alternatives moved to provider-calls-alternatives.md (≤300); known-issues 2-5 status; check_cn1 FAIL 17 → PASS 0. For review.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). close is an intent row (`closing`) before the notes PATCH; note without a committed close impossible, restore-lost close alerts; class mapped; check_cn1 FAIL 17 -> PASS 0. For round 1 (fresh reviewer).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73 (coordinator, closing from this checkout): round 1 PASS; findings 1-2 to `architecture/known-issues-architecture.md`. Done.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to done/. Passed: round 1 VERDICT: PASS
