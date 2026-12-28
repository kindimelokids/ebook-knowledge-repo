---
id: risk-001-provider-refund-outside-tx.m1-gathered
title: "Refunds: state lists, restored pending, links, default answer row"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/provider-calls.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [risk-001-provider-refund-outside-tx.f1-failed-refund-bound]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-27T20:46:53+0530
branch: 
created: 2026-12-24
review_round: 2
review_lines: 1
---

# risk-001-provider-refund-outside-tx.m1-gathered — Refunds: state lists, restored pending, links, default answer row

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Fix record and suite](#fix-record-and-suite) — what changed, the suite, check_rm1
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Sources: `risk-001-provider-refund-outside-tx` round 1 findings 4-5 and round 2 findings 2-5 (quoted on its done card). Run after `risk-001-provider-refund-outside-tx.f1-failed-refund-bound`.

## Acceptance criteria

- [x] AC1 — Round-1 finding 4: the answer table has a default row and outcomes for a dispute, an operation in progress, a duplicate receipt, a method not supported, an amount over the remainder (a dashboard partial refund) and a PayPal-balance refusal on USD. Round-1 finding 5: the map's Gaps lists ADR 0001 Decision 4's stale 'no refund queue' sentence for the next 0001 card.
- [x] AC2 — Round-2 findings 2-5: refund-pending is in every 'already past it' list (deletion-payments.md:22-23, :74); a replayed refund-pending with no pending row gets a row or a read that settles it; the link to the removed section is fixed; provider-calls.md states the refund sweeps' scheduler as a requirement on p4-06.
- [ ] AC4 (broken by round 2 High 1: `risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent`) — From `risk-001…f1` round 1 (verbatim on its card): finding 2, the `UNVERIFIED` creation-vs-capture fallback reasons backwards (a capture-dated limit is later, so our age check stops a refund Razorpay would accept); finding 3, provider-calls.md "the sweep and the daily retry take only `owed` rows" contradicts the daily retry of `refused` rows; finding 4, "marks it done" has no resulting row/payment state and "by hand" conflicts with `refunded` only on `processed`; finding 5, the 500 "Merchant id not found in authentication" will not clear, yet the class row says a 5xx clears; finding 6 (Low), stale :75 "the sweep keeps issuing" and :169 "provider-set 6 months". Note: f1's round-1 fix added a default row (any 400 not named stops at once), which answers part of AC1 (method not supported, default row); check the rest.
- [x] AC5 — From `risk-001…f1` round 2 (verbatim on its card): finding 1 (Medium), the default "any other 400 stops at once" row stops answers that clear with time or a config fix (operation in progress, invalid API key/secret 4xx, "Refund has already been processed." which can lead to a double refund by hand); finding 2 (Low), "Four ways in" lists three, :178 wording and the 6-month 400's source, deletion-payments.md:146 omits the stop on other 400s; finding 3 (Low), the in-file regression walk has no step for f1 round-1 High 1.
- [x] AC3 — The suite passes (check_map_all re-anchored, check_m10, check_puts, check_m11, check_r1, check_map2, readonly); every file ≤300 lines; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/risk-001-provider-refund-outside-tx.md` | the findings |
| `projects/ebook-generator/architecture/provider-calls.md` | the refund design |

## Out of scope

- Owner answers.

## Fix record and suite

Razorpay re-read 2026-12-27: create-normal.md (every error it lists now has a row), errors.md, paypal.md.

| AC | Change |
|---|---|
| AC1 | provider-calls.md:126-145 answer table: a row per create-normal.md answer, a default (`owner-fix`, :145); dispute :140, operation in progress :134, duplicate receipt :135, method not supported :142, over the remainder :141 (and step 2's part refund :57), PayPal balance on USD :139 (text `UNVERIFIED`, fallback stated); module-map.md:276 Gaps names ADR 0001 Decision 4's stale "no refund queue" |
| AC2 | deletion-payments.md:23 and :74 list `refund-pending`; :141 every restored `refund-owed`/`refund-pending` payment gets a row (job key provider-calls.md:101); link fixed by f1, checked by check_rm1; provider-calls.md:107 scheduler as a `p4-06` AC9 requirement |
| AC4 | f2: age mark (created_at + 6 months + 14 days) provider-calls.md:60, :153-162; f3: :151; f4: :177-186, `closed-by-owner`/`refunded-by-owner` (:43-47, deletion-payments.md:91, :139, module-map.md:46 `resolveRefund`); f5: :144, :219; f6: :81, :215 |
| AC5 | f1: rows :134-136, :144-145, alternative :240; f2: "Five ways in" :152-171, :219 (6-month 400 is errors.md's), deletion-payments.md:157-161; f3: walk steps 5-6 :196-202 |
| AC3 | suite below |

**Suite** (from `architecture/`, scripts as on the m9, m10, m10.f1, m11 and risk-001 done cards): check_map_all ALL PASS 0
(re-anchoring not needed; it failed 3 on master only for stale INDEX counts, now fixed), check_m10 PASS 0, check_puts
PASS 0, check_m11 PASS 0, check_r1 PASS 0, check_map2 (28 modules, 126 edges, 0 bad, no cycle, 55 fates, 14
eraseUser), readonly PASS, check_rm1 PASS 0; files 246, 221, 282 lines; INDEX counts exact.
check_r1 re-anchored, same conditions: `**The stop**:` → `**The stop**, at once`; `Two states wait` → `Three states
wait`; the `failed` row split into its row head and `Otherwise \`owed\`, next attempt`; the outcomes list now ends
`` `refunded-by-owner`, for the `done` record``. The first and third failed on master already (f1's rewording).
**check_rm1** (new): FAIL 25 on master (840aa65), PASS 0 here.

```python
# risk-001…m1: every refund answer mapped with a default; restored refund rows; stale lines gone; links resolve
# usage (from architecture/): python3 -I check_rm1.py deletion-payments.md module-map.md provider-calls.md
import re,sys,glob
def check_rm1(argv):
    n=lambda t: re.sub(r'\s+',' ',t); f=[]
    dp,m,pc=(n(open(p).read()) for p in argv[1:4])
    rows=[l for l in open(argv[3]).read().splitlines() if l.startswith('| ')]
    def row(w): r=[l for l in rows if w in l]; return r[0] if r else ''
    # AC1 + AC5.1: a row per answer, a default, nothing that clears is stopped at once
    for w,want in [('ongoing dispute investigation','**The stop**'),('another payment operation is in progress','Stays `owed`'),
                   ('"Duplicate receipt found for this refund request."','Never the stop'),('"Refund has already been processed."','record the one found'),
                   ('"Refund is currently not supported for this payment method."','**The stop**'),('greater than amount captured','**The stop**'),
                   ('PayPal balance','`refused`'),('The API {key/secret} provided is invalid.','**`owner-fix`**'),
                   ('Merchant id not found in authentication','**`owner-fix`**'),('Refunds cannot be created on your account for','**`owner-fix`**'),
                   ('**Any answer not named above**','**`owner-fix`**')]:
        if want not in row(w).split('|')[-2] if row(w) else True: f.append('AC1/5 row: '+w[:40])
    if 'paypal.md' not in pc: f.append('AC1: PayPal unsourced')
    if '**Any other 400**' in pc or 'stop at once on every 400 but low balance (' in pc: f.append('AC5.1: stop-at-once default remains')
    if 'no refund queue' not in m or 'next 0001 card to' not in m: f.append('AC1: map Gaps lacks ADR 0001 D4 stale sentence')
    # AC2
    if '(`delivered`, `refund-owed`, `refund-pending`, `refunded`' not in dp: f.append('AC2: refund-pending not past a capture')
    if '`refund-owed`, then `refund-pending`' not in dp: f.append('AC2: :74 list lacks refund-pending')
    if 'has a refund row.**' not in dp or ':restored:<done record id>' not in pc: f.append('AC2: restored refund-pending has no row')
    if '**A requirement on `p4-06`**' not in pc or 'the scheduler runs' not in pc: f.append('AC2: scheduler not a p4-06 requirement')
    # AC4
    if 'capture-dated count only makes the provider fail' in pc or '**age mark**' not in pc: f.append('AC4.2: age fallback backwards')
    if 'the sweep and the daily retry take only `owed` rows' in pc: f.append('AC4.3: owed-only sentence remains')
    if 'then marks it done' in pc or '`refunded-by-owner`' not in pc+dp or '| `refunded-by-owner` |' not in dp: f.append('AC4.4: by-hand state undefined')
    if 'clears when the provider recovers' in pc and 'which does not clear by itself, is `owner-fix`' not in pc: f.append('AC4.5: 500 merchant id said to clear')
    if 'that the sweep keeps issuing' in pc or "provider-set 6 months" in pc: f.append('AC4.6: stale lines remain')
    # AC5.2-3
    w=re.search(r'(\w+) ways in:(.*?)\*\*Why 3',pc); words={'Four':4,'Five':5,'Six':6}
    if not w or words.get(w.group(1),0)!=w.group(2).count(' - **'): f.append('AC5.2: ways-in count wrong')
    if 'at once on a dispute' not in dp: f.append('AC5.2: deletion-payments omits the stops at once')
    walk=pc.split('**Regression check**')[1].split('**However long')[0] if '**Regression check**' in pc else ''
    if '5. `risk-001…f1` round-1 High 1' not in walk or 'Refund is currently not supported' not in walk: f.append('AC5.3: no walk step for f1 H1')
    # m1 round-1 High 1: a payment the owner closed is never refunded again after a restore, erased user or not
    rb=[l for l in open(argv[1]).read().splitlines() if l.startswith('| `refunded-by-owner` |')]
    if not rb or 'goes to `closed-by-owner`' not in rb[0]: f.append('H1: replay leaves a closed payment row open')
    if '**A payment the owner closed is never refunded.**' not in pc or 'rf_closed_by_owner' not in pc or 'api/payments/update.md' not in pc: f.append('H1: issuing ignores the close')
    if 'finds no refund at Razorpay and stops it again' in pc or 'never a second refund' in pc: f.append('H1: false no-second-refund claim')
    if 'has its open refund rows set `closed-by-owner`' not in m: f.append('H1: map restoreOutcomes lacks the close')
    if '7. `risk-001…m1` round-1 High 1' not in walk: f.append('H1: no walk step')
    # links resolve (all architecture/*.md)
    slug=lambda h: re.sub(r'[^\w\- ]','',h.strip().lower()).replace(' ','-')
    heads={p:{slug(h) for h in re.findall(r'^#+ (.*)$',open(p).read(),re.M)} for p in glob.glob('*.md')}
    for p in heads:
        for t,a in re.findall(r'\]\(([\w\-]*\.md|)#([^)]+)\)',open(p).read()):
            if a not in heads.get(t or p,set()): f.append(f'link: {p} -> {t}#{a}')
    return f
if __name__=='__main__':
    r=check_rm1(sys.argv); print('rm1','FAIL' if r else 'PASS',len(r),r); sys.exit(1 if r else 0)
```

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-27, 2 items fixed
  (the owner's close of a refund had no interface: `billing.resolveRefund` added, module-map.md:46; architecture/INDEX.md line counts were stale).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `architecture/provider-calls.md:126-145` (default :145), `:57`; `module-map.md:276`; check_rm1 rows | yes; PayPal answer text `UNVERIFIED`, whether USD payments refill it is the owner's open F5/PQ2 |
| AC2 | `deletion-payments.md:23`, `:74`, `:137`, `:141-148`; `provider-calls.md:101`, `:107`; check_rm1 link check | yes |
| AC4 | `provider-calls.md:60`, `:151`, `:153-162`, `:177-186`, `:144`, `:219`, `:81`, `:215` | yes |
| AC5 | `provider-calls.md:134-136`, `:144-145`, `:152-171`, `:196-202`, `:240`; `deletion-payments.md:157-161` | yes |
| AC3 | suite in [Fix record and suite](#fix-record-and-suite): all PASS; 246/221/282 lines | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (reviewer-architecture, xhigh, scoped follow-up review, 2026-12-27)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | provider-calls.md:182-186, :151, :63; deletion-payments.md:139, :141-145 | New in the AC4 f4 fix. The text says an owner's close lost in a restore only causes a repeat alert ("never a second refund") because "its next step finds no refund at Razorpay and stops it again". That holds only for stops the provider's state brings back (the age mark, a part refund, the failure bound), not for an `owner-fix` row, which :177 lets the owner close directly and whose fault is fixed by definition. `restoreOutcomes` adds missing rows only for `refund-owed`/`refund-pending`; nothing lines up a restored `owed`/`owner-fix` row with a payment the done record says is `refunded-by-owner`. The issuing step checks only the provider's state, which a bank transfer does not change. | 02:00 backup: payment P `refund-owed`, row `owner-fix` ("Refunds cannot be created on your account for upi payments."). 09:00: owner pays by bank transfer and closes it (`closed-by-owner`, P `refunded-by-owner`). 11:00: the user's erasure reaches step 4; the done record stores P `refunded-by-owner`. 14:00: Razorpay support enables UPI refunds. 20:00: restore from 02:00. P stays `refunded-by-owner` (":139 Kept … nothing is issued") but its row returns as `owner-fix`. The next 10-minute sweep reads no refund, calls the refund API, accepted: the user is refunded twice, and P moves back from a final state to `refund-pending`. Same for a user not erased. |
| 2 | Medium | provider-calls.md:126-145, :161-162, :219 | Regression: the answer table lost errors.md's 400 "Refund is not supported by the bank because the payment is more than 6 months old" (5092693 mapped it to the stop); it falls to the default `owner-fix` row while :153 and :162 say "the stop at once". | Refunds sent between creation+6 months and +6 months+14 days get this 400 if Razorpay counts from creation; built from the table they go to `owner-fix`, alert "a fault in the owner's account or keys", resent every 10 minutes for up to 7 days (~1,000 refused calls) instead of stopping with errors.md's Instant Refund route. |
| 3 | Medium | provider-calls.md:144, :46, :75, :177-183 | The `owner-fix` row also covers "the same answer to step 1's read": the daily read of a `pending` row moves it to `owner-fix` and its payment back to `refund-owed` while Razorpay holds an accepted refund; "Close it as refunded outside Razorpay" does no provider read first. | Owner regenerates API keys while a normal refund is `pending`; the daily read gets the invalid-key 4xx; the screen shows `refund-owed` with an account fault; the owner pays by bank transfer and closes it; the pending refund processes: the user is paid twice, and `refund.processed` arrives for a `closed-by-owner` row. |
| 4 | Low | provider-calls.md:107-110; board/todo/p4-06-hosting-jobs.md:42 | The doc calls the runner requirements "its AC9 … as listed"; AC9 lacks the new `:restored:<done record id>` key, `owner-fix` rows in the sweep, and the daily read of `pending` rows. | A runner checked against p4-06 AC9 alone never sees the restore's entry or the daily pending read. |
| 5 | Low | provider-calls.md:158-161 vs deletion-payments.md:177-178 | The age mark's premise "a payment is captured, if ever, within its 14-day open window" contradicts deletion-payments.md:177-178, which accepts a later capture of a renewal debit (RQ7 (f), `UNVERIFIED`); labelled the author's choice. | A renewal debit captured on day 16, Razorpay counting from capture: step 3 stops a refund Razorpay would accept, and "Issue it again" stops it again at step 3. |

Notes: ACs: AC1 met (all 25 create-normal.md answers have a row plus a default; Gaps entry on ADR 0001 Decision 4 present, 0001:64-66); AC2 met; AC4 met as worded (f2-f6) but the f4 fix adds finding 1; AC5 met; AC3 met. Read the card, `git diff 5092693 8db9209`, all of provider-calls.md and deletion-payments.md, module-map.md :46, :273-278, both done-card fences, ADR 0001 Decision 4 and F5, p4-06 AC9; quoted error texts re-fetched (create-normal.md, errors.md, paypal.md). Ran the suite on exports of 8db9209 and 5092693: 8db9209 check_map_all ALL PASS 0, m10/puts/m11/r1 PASS 0, check_map2 clean (55 fates, 14 eraseUser), readonly PASS, rm1 PASS 0; 5092693 rm1 FAIL 25. Files 246, 221, 282 (card 157); INDEXes exact; pre-flight refs accurate. check_r1's re-anchored version is prose on the card, and its third re-anchor no longer requires `owed`, next attempt in the `failed` row. Not checked: creation vs capture for the 6 months; the PayPal refusal text.
````
**Round 1 fix (High 1 only; findings 2-5 are on `risk-001…m2-gathered`).**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes, on the round-1 text (8db9209; architecture/ unchanged at a852f71): the finding's walk (02:00 backup P `refund-owed`/row `owner-fix`; 09:00 bank transfer and close; 11:00 `done` stores P `refunded-by-owner`; 14:00 UPI refunds enabled; 20:00 restore) reaches Issuing step 4, since steps 1-3 check only Razorpay's state and `restoreOutcomes` touches no row of a `refunded-by-owner` payment; provider-calls.md:182-186 claimed "never a second refund". The new check_rm1 block gives FAIL 5 (H1 lines) on that text | The close writes the owner's close note on the payment at Razorpay first (`PATCH /v1/payments/:id`, notes only, update.md read 2026-12-28; row `stopped` meanwhile; a refused note commits nothing more), provider-calls.md:187-196. Issuing step 2 refuses any payment `refunded-by-owner` in our database or carrying the note and lines the row up as `closed-by-owner`, :54-58, :67; the stop paragraph :156-157. The false claim replaced by "A restore cannot undo a close", :197-203, with the window left stated (a refused close, never retried, after paying outside). deletion-payments.md:139 (replay closes a `refunded-by-owner` payment's open rows), :149-152 (user not erased: the note), :154-155. module-map.md:46 `restoreOutcomes`, `resolveRefund`. Class row for the note :243; three alternatives :271-278; walk step 7 :220-226; INDEX counts 226/278 | check_rm1 PASS 0 (FAIL 5 on a852f71); the rest of the suite unchanged, below |

Suite after the fix (from `architecture/`): check_map_all ALL PASS 0, check_m10 PASS 0, check_puts PASS 0, check_m11
PASS 0, check_r1 PASS 0, check_map2 (28 modules, 126 edges, 0 bad, no cycle, 55 fates, 14 eraseUser), readonly
PASS, check_rm1 PASS 0; files 282, 226, 278 lines; INDEX counts exact.

- Round 2: `reviewer-architecture`, fresh agent, effort xhigh, 2026-12-28

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | provider-calls.md:187-196, :55-58, :183-186, :243; against :19-23 and deletion-payments.md:167 | New in the fix. The close's first `db.tx` writes only `stopped`, and `stopped` does not record that a close note is being written. That breaks the rule at :19-23 ("an intent row whose state says what is still to do"). If the PATCH lands but the close never commits, the row looks like any other stopped row: :195-196 and :243 treat every failure as "nothing more commits". Yet Issuing step 2 treats any note it finds as a completed close. So a later "Issue it again" on that row gets turned into a close silently. Every later refund step reads the same note, so no path in the design can ever refund that payment through Razorpay again. | Row R is `owner-fix` ("Refunds cannot be created on your account for upi payments."); payment P is `refund-owed`. During a Razorpay slowdown the owner clicks Close. R goes to `stopped`. The PATCH lands at Razorpay, but its response times out and the read-back gets a 5xx (or the request dies before the last `db.tx`). Nothing more commits and the screen says the close failed, so, as the screen asks, the owner has not paid outside. Next day support enables UPI refunds and the owner clicks "Issue it again". R goes to `owed`. Step 1 reads `rf_closed_by_owner`, and step 2 writes R `closed-by-owner`, P `refunded-by-owner`, sends nothing and alerts nobody. The user is never refunded. P is recorded in a final state that never happened (against the doc's purpose at :3-4, "recorded and never moved"). The note blocks any later refund. |
| 2 | Medium | provider-calls.md:188-189, :55-59 | The sentence "First the row goes to `stopped` in its own `db.tx`, so nothing issues it meanwhile" is false for an entry already past its step-2 read. The close reads the payment before and after the PATCH, and that read shows `refund_status`/`amount_refunded`, but the close does not check it. Step 2 now also lets the note win over a refund of ours that is `pending` or `processed`. The window existed before the fix in another form; the fix now says it is closed. | An owner-fix fault clears seconds before the owner's close. A 10-minute sweep entry did its read before the `stopped` commit, and at step 4 its refund is accepted. Its compare-and-set from `owner-fix` then fails because R is now `stopped`. The close commits `refunded-by-owner`, and the owner pays by bank transfer as the screen asks. The user is refunded twice, and the Razorpay refund is recorded nowhere. |
| 3 | Medium | provider-calls.md:187-189, :195-196, :148 | New in the fix: closing a refund now needs the provider to accept the PATCH. Some `owner-fix` answers (an invalid key or secret, "Merchant id not found in authentication") also refuse that PATCH. A refused close leaves the row in `stopped`, which nothing resends, where before it sat in `owner-fix`, which is resent every 10 minutes. The text says "the owner tries again". It does not say the retry is lost, or what happens while the account is unusable. | The owner's keys are revoked. The owner chooses to pay by bank transfer and clicks Close, and the PATCH is refused. R has moved from `owner-fix` (a key fix would be picked up within 10 minutes) to `stopped` (never resent), and no close can commit while the fault lasts. The screen asks for the close before paying, so the user waits until the owner overrides it. If Razorpay closes the account for good, P stays `refund-owed` and listed forever. |
| 4 | Low | provider-calls.md:205 | The heading still says "steps 5-6 added by `risk-001…m1`". Step 7 (:220-225) is also m1's. | A reader tracing step 7 to its card is sent to the wrong range. |
| 5 | Low | module-map.md:273-275 | Gaps records the payment and refund reads as this map's additions to ADR 0001's adapter. It does not record the new `PATCH /v1/payments/:id` notes write, or the `notes` read that every refund step now depends on. | The next ADR 0001 card supersedes the adapter's call list without the notes write. |

Notes: Scoped follow-up review: the card, `git show 6b3af8f`, all of provider-calls.md and deletion-payments.md, module-map.md :46, :145-162, :263-280, and ADR 0001 Decision 4-5. Round-1 High 1 is fixed as reported: I walked its 02:00-20:00 scenario through the fix for an erased user (the replay closes the row, deletion-payments.md:139) and a user not erased (step 2 reads the note, provider-calls.md:55-58). Neither path makes a call. Finding 1 is new and comes from the fix's own mechanism.

I ran the suite on `git archive` exports. At 6b3af8f every check passes: check_map_all ALL PASS 0, check_m10, check_puts, check_m11, check_r1 and check_rm1 each PASS 0, check_map2 shows 28 modules, 126 edges, 0 bad, no cycle, 55 fates, 14 eraseUser, readonly PASS. At a852f71 check_rm1 gives FAIL 5, as the card says. The card's check_rm1 is identical to the scratch copy. Line counts are 282/226/278, INDEX counts are exact, and no heading changed.

I re-fetched update.md (PATCH changes notes only; whether notes merge or are replaced is not stated, as the doc tags; at most 15 keys) and fetch-with-id.md (the GET returns `notes`). Not checked: a notes PATCH on a USD (PayPal) or an already-refunded payment.

Related to m2's finding 3, not raised again: step 2 now closes a noted payment even when Razorpay shows a refund of ours `pending` or `processed`, with no alert.
````

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `risk-001-provider-refund-outside-tx`'s round-2 split.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: added AC4, the Mediums and Low of `risk-001…f1` round 1 (speed-up (b): one gathered card per module).
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: added AC5, `risk-001…f1` round 2's Medium and Lows.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: AC1-AC5 done: every create-normal.md answer mapped with an `owner-fix` default (alert at once, sweep, 7 days); dispute, over-remainder, unsupported method stop; restored refund rows; age mark; `refunded-by-owner`; check_r1 re-anchored (4), check_rm1 new (25 on master, 0 now); suite all PASS. For review.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). 
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: round 1 FAIL recorded (1 High). Findings 2-5 filed on `risk-001…m2-gathered`. Stopped at the owner's 97% weekly line before fixing: next session fixes High 1 only, then round 2 (fresh reviewer, xhigh).
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL: fix High 1 next session
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: round-1 High 1 fixed: the owner's close is written on the payment at Razorpay (notes) before it commits; Issuing step 2 refuses a payment `refunded-by-owner` or noted and closes the row; the `done` replay closes a `refunded-by-owner` payment's open rows; false "never a second refund" replaced; check_rm1 gains the H1 block (FAIL 5 on a852f71, PASS 0 now); suite all PASS. For round 2 (fresh reviewer).
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). High 1 fixed (6b3af8f): owner close leaves a note at Razorpay; issuing step and restore replay honour it. Next: round 2, fresh reviewer, xhigh.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: round 2 FAIL recorded (new High 1 from the fix: a close whose note lands but never commits turns a later re-issue into a silent close). Splitting High 1 into its own card (`split.sh`); findings 2-5 go to `architecture/known-issues-architecture.md` (p0f-55 rule: paper Mediums/Lows).

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| close-note-intent | `risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: split: round 2 High 1 on `…m1-gathered.f1-close-note-intent` (todo, fresh loop); AC4 unticked beside it. Findings 2-5 in `architecture/known-issues-architecture.md`. Closed on the split.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 split into 1 fix card(s)
