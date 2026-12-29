# Known issues — feature 09, payments

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 16 open `p2-10-feature-09-payments.…` follow-up cards
> (`.f1-pending-payment-that-fails.m*` and `.f2-second-mandate.f1-payment-after-cancel.m*` included), under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word (a wrapped line joined). "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 09
2. [Medium](#medium) — 13 entries; mandates, retries, renewal day, pending payments, price hold
3. [Low](#low) — 3 entries; an assumption's wording, the empty state, a Given
4. [p5-05-plan-f09-payments round 1, findings 2-10](#p5-05-plan-f09-payments-round-1-findings-2-10) — `billing`, `catalog`, `orders`, `notifications`, `account-closure`: image count on the prices page, the e2e N4 count, a decline's reason, notices before `notifications`, a topic kept after deletion, a dashboard refund, a same-order duplicate; Lows: two stale lines (fixed)
5. [p5-05-plan-f09-payments round 2, findings 11-15](#p5-05-plan-f09-payments-round-2-findings-11-15) — `billing`, `languages`, `app`: the `billing` → messaging edge not yet in the map, an alert key that changes each attempt, `OWNER_ALERT_EMAIL` refused under test, `billing` cards not loading this list; Low: no close time in the alert

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 09, beside
  [feature-09-payments.md](feature-09-payments.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F07-F12.md](../ANSWERS-F07-F12.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### f1.m1-fatal-row-try-again
`p2-10-feature-09-payments.f1-pending-payment-that-fails.m1-fatal-row-try-again` · Medium · p2-10-feature-09-payments.f1-pending-payment-that-fails review round 2, 2026-12-22 (finding 1)
**Feature 9: the error (fatal) row offers "try again" to every failed payment**

The States table's "error (fatal)" row still says every failed payment may be tried again, while the "extra payment ended" row and AC20's second case offer no new try for a purchase already paid.

- [ ] AC1 — The States table's rows agree with AC20's two cases.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### f2.f1.m1-deletion-in-ac28-ac10
`p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel.m1-deletion-in-ac28-ac10` · Medium · p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel review round 1, 2026-12-22 (finding 1)
**Feature 9: AC28 and AC10 point to AC29 for a cancel but not for a deletion**

AC28's branch 2 hands a payment to AC29 only when the plan was cancelled meanwhile, not when the account was deleted; AC10's "the plan is active" has no pointer to AC29. AC29 itself names the deletion case.

- [ ] AC1 — AC28's condition and AC10 name account deletion as AC29 does, so no criterion read alone activates a plan whose account was deleted.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### f2.f1.m2-ac21-ac6-pointer-to-ac29
`p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel.m2-ac21-ac6-pointer-to-ac29` · Medium · p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel review round 1, 2026-12-22 (finding 2)
**Feature 9: AC21 and AC6 lack the pointer to AC29**

AC21's "first payment confirmed … credits or allowance added … with the receipt" and AC6 have no "(else AC29)" pointer, though AC25 and AC28 have one.

- [ ] AC1 — AC21 and AC6 point to AC29 for a plan payment confirmed after a cancel or deletion.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### f2.f1.m3-late-registration-after-end
`p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel.m3-late-registration-after-end` · Medium · p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel review round 1, 2026-12-22 (finding 3)
**Feature 9: an undo-cancel registration that completes after the plan ended**

AC18's re-registration can complete after the plan's end date or the account's deletion, and AC28 makes a mandate registered with no payment the kept one with no condition.

- [ ] AC1 — AC18 and AC28 say what happens to a registration that completes after the plan ended or the account was deleted (close to `p2-10-feature-09-payments.m2`; settle them together if both are open).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m1-retry-withdrawn-mandate
`p2-10-feature-09-payments.m1-retry-withdrawn-mandate` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 5)
**Feature 9: automatic retries after a mandate is withdrawn**

AC24 retries a failed renewal up to 3 times even when it failed because the mandate was withdrawn at the bank (AC23, A4), when there is no mandate to debit under.

- [ ] AC1 — AC24 says whether retries happen after a withdrawn mandate, and what the user is told instead.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m2-undo-cancel-registration-fails
`p2-10-feature-09-payments.m2-undo-cancel-registration-fails` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 6)
**Feature 9: undo cancel when the new registration fails**

AC18 registers the method again when a cancellation is undone, but has no outcome when that registration (its extra authentication) fails or is abandoned.

- [ ] AC1 — AC18 says whether the plan stays ending or what else happens when the registration fails, and what the user sees.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m3-short-month-renewal-day
`p2-10-feature-09-payments.m3-short-month-renewal-day` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 7)
**Feature 9: renewal day after a short month**

A1 and AC11 move a plan begun on the 31st to the 28th for good (31 Jan, 28 Feb, 28 Mar); keeping day 31 where the month has it, or 30-day cycles, are also real answers, so it must be the owner's.

- [ ] AC1 — AC11's renewal-day rule is traced to an owner answer (asked, or delegated and so marked), and A1 is removed or rewritten to match.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m4-balance-never-expire-wording
`p2-10-feature-09-payments.m4-balance-never-expire-wording` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 8)
**Feature 9: which credits never expire**

The glossary's "Balance" calls every non-allowance credit (sign-up, admin-granted) one that never expires, while R22 says it only of pack credits and expiry is out of scope; AC8 and AC15 speak of pack and returned credits only.

- [ ] AC1 — The glossary row says only what R22, R44 and owner answers say about expiry, and agrees with AC8, AC15 and Out of scope.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m5-renewal-notice-observable
`p2-10-feature-09-payments.m5-renewal-notice-observable` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 9)
**Feature 9: what a test observes before a renewal debit**

AC14's observable was the issuer's notification, which the app cannot see. The round-1 fix (delegated Q13) added the app's own 24-hour notice; check that AC14 now names only what a test can observe, and that the issuer's notice is stated as C7's, not as the app's outcome.

- [ ] AC1 — Every outcome in AC14 is one a test can check in the app, by email or in the debit's timing.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m6-pending-without-end
`p2-10-feature-09-payments.m6-pending-without-end` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 10)
**Feature 9: a payment that stays pending**

AC21 has no end for a pending payment that never resolves ("when it finally fails").

- [ ] AC1 — AC21 says when, or on what event, a pending payment is treated as failed and the user told, traced to an owner answer or to the payment's own result.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m7-price-hold-handover
`p2-10-feature-09-payments.m7-price-hold-handover` · Medium · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 11)
**Feature 9: how long a shown price holds**

AC4 hands how long a shown price holds to F2 step 3, which says nothing about it, and the card's hand-off to p2-15 does not list the gap.

- [ ] AC1 — AC4 points to where the hold is decided (feature-02's owner answer, once given), or the gap is on the hand-off for p2-15.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m9-paid-pause-stops-retries
`p2-10-feature-09-payments.m9-paid-pause-stops-retries` · Medium · p2-10-feature-09-payments review round 2, 2026-12-22 (finding 3)
**Feature 9: paying a paused plan and its pending retries**

AC25 registers a new method when a paused plan is paid, without saying the old mandate is replaced or that AC24's remaining retries stop; AC24 stops them only when a retry succeeds.

- [ ] AC1 — AC24 and AC25 say that paying a paused plan stops its remaining retries and what becomes of the old mandate (if `.f2-second-mandate` has not already settled it).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m10-c46-trace-on-ac10
`p2-10-feature-09-payments.m10-c46-trace-on-ac10` · Medium · p2-10-feature-09-payments review round 2, 2026-12-22 (finding 4)
**Feature 9: C4.6 cited as a source for AC10**

AC10's trace cites `payments-india` C4.6 (a vendor: the rules apply only to domestic cards) as a source, though it argues against AC10's all-methods rule; the rule rests on delegated Q13 and C4.1.

- [ ] AC1 — AC10's trace names only what supports it, and C4.6 appears where it belongs: as the reason Q13 was a choice.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Low

### f1.m2-a7-wording
`p2-10-feature-09-payments.f1-pending-payment-that-fails.m2-a7-wording` · Low · p2-10-feature-09-payments.f1-pending-payment-that-fails review round 2, 2026-12-22 (finding 2)
**Feature 9: assumption A7 names only AC20's first case**

Assumption A7 ("a failed or cancelled payment keeps the order or purchase for another try") now matches only AC20's first case.

- [ ] AC1 — A7 says it applies to a purchase with no confirmed payment, or names AC20's second case.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m8-empty-state-and-balance-display
`p2-10-feature-09-payments.m8-empty-state-and-balance-display` · Low · p2-10-feature-09-payments review round 1, 2026-12-22 (finding 12)
**Feature 9: the empty state and the split balance**

The "empty" state shows a balance of 0 though F1 gives sign-up credits (R15), and the split display of allowance and other credits in "Out" has no criterion.

- [ ] AC1 — The empty state matches a new user's account, and the split balance display has an acceptance criterion or is removed from "Out".
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m11-retry-notice-given
`p2-10-feature-09-payments.m11-retry-notice-given` · Low · p2-10-feature-09-payments review round 2, 2026-12-22 (finding 5)
**Feature 9: AC14's Given and the retries**

AC14's Given is "an active plan", but the retries it now covers (AC24) run on a paused plan.

- [ ] AC1 — AC14's Given covers a paused plan's retries, or AC24 states the notice itself.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## p5-05-plan-f09-payments round 1, findings 2-10

Source: `board/*/p5-05-plan-f09-payments.md` §Review, round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high,
FAIL on High 1, fixed on the card), on `plans/feature-09-payments.md` and the cards `p6-f09-01` to `-11`. Copied word
for word; not fixed by that card, except Lows 9 and 10, the card's own text (fixed in the round-1 fix).
Modules: `billing`, `catalog`, `orders`, `notifications`, `account-closure`
(`module-map.md`; finding 2 `catalog`, 4 `orders`, 5 `notifications`, 6 `billing` and `account-closure` (deletion), the rest `billing`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | plans/feature-09-payments.md:117; board/todo/p6-f09-06-public-prices.md:44, Files to load | `specs/features/known-issues-f03.md` §6 (`p5-02…f1-image-count-per-chapter` round 1, tagged `catalog`, a module this plan schedules) is not in the accounting: it is neither loaded nor skipped. It landed at 06:59, 3 minutes before ecd082d. Its finding 3 applies to card 06: a book holds max(T, 1 + chapters) images, not T. | Card 06 AC1 shows "image count" from `catalog.tier`, which is T = 5 for Basic. A visitor reads "5 images", and a 7-chapter Basic book gets 8 (`p6-f02-06` AC2). This is the stale "holds T" claim the finding warns about, now on a public page. |
| 3 | Medium | board/todo/p6-f09-11-pay-and-refund-e2e.md:53 | AC5's N4 count accepts `delivered`. In `billing`, `delivered` means claimed (deletion-payments.md:89), not that the book arrived. | A failed order whose refund was never decided keeps its payment `delivered` and passes AC5. For example, f02-15 mishandles `JobEnded.reason: 'deadline'` while AC3 only forces `attempts-failed`. The run then "shows" N4 while money is kept for an undelivered book. |
| 4 | Medium | plans/feature-09-payments.md:96 (AC20 row); p6-f02-11 AC4; p6-f09-10 AC3 | AC20's clause "with the reason where the payment's answer gives one" is carried only for a pending payment that fails (10 AC3). A payment declined or failed straight on the pay screen goes to f02-11 AC4 and f02 AC28, which do not mention a reason. | A card declined by the bank on B05 shows a generic failure. Every card's reviewer passes it, and f09 AC20 is unmet at launch. |
| 5 | Medium | board/todo/p6-f09-02-duplicate-and-pending-tests.md:9, :51 (AC4), :46 (AC1) | 02 can be claimed once f02-11 is done, but `notifications` (`notices`, `p6-f03-09`) is not upstream of it. AC4 reads notices "from … the in-app list by key". | The test-writer's import of `notifications` fails, which contradicts AC1 ("not an import error"). Otherwise they guess its shape, and 09 and 10 then cannot pass the tests unchanged. This is the same class as f02 KI §4 finding 5. |
| 6 | Medium | board/todo/p6-f09-07-receipt.md:43 (AC1), Files to load | 07 stores the book's `topic` in `billing_payments` (`pay`'s `item`). account-deletion.md:40 keeps that table after erasure, with only "the link to orders and books and the user's contact removed". 07 does not load that row or map rule 8. | When account deletion is built from that row, the topic is neither a link nor a contact, so it is kept. A deleted user's book topic, perhaps a sensitive one, stays in the payments table indefinitely. |
| 7 | Medium | board/todo/p6-f09-03-refund-decided-and-issued.md:50 (AC3); p6-f09-04 AC3/AC4 | Issuing step 2's "so does a full refund by any other refund" (for example the owner's full refund in the dashboard) is in no card's criterion. 03 sends only on a `captured` payment, and 04 stops only on a part refund. | The owner fully refunds P in the dashboard. Each entry reads P as `refunded`, sends nothing and records nothing. The row stays `owed`, the sweep re-enqueues it every 10 minutes, and it alerts at 24 hours. P never ends `refunded`, and 11 AC5 would count it `refund-owed` with no `stopped` row. |
| 8 | Medium | module-map.md:46 (`billing` row: a second payment on the same provider order is recorded, never refunded by `billing`, user told with the bank's time, f09 AC22); plans/feature-09-payments.md:98 | The case of a duplicate on the same provider order (Razorpay `auto-refunded`) is carried by no card. It is also not listed as later with the switch-in card (Risk 2). 09 covers only other provider orders. | Once Razorpay is switched in, such a capture goes through the normal `PaymentConfirmed`, then `refundUnclaimed`, then `refund` path. The read-first design stops a double payout, but the user gets no AC22 notice from the provider's own refund, and the row sits `owed` (finding 7). |
| 9 | Low | plans/feature-09-payments.md:189 (Risk 12) | The text still says "04 on `f03-15` by id only". Since 690bfe1, 04 depends on `p6-f01-07`. | A reader re-checking the order follows the wrong id. |
| 10 | Low | specs/features/feature-09-payments.md:243 | "All asked of the owner on 2026-12-22 by this card's session; all answered" now sits above D1, which was delegated, not asked. The next line does say so. | A reader at sign-off takes D1 for an answer the owner gave. |

## p5-05-plan-f09-payments round 2, findings 11-15

Source: `board/*/p5-05-plan-f09-payments.md` §Review, round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high,
PASS), on `plans/feature-09-payments.md` and the cards `p6-f09-01` to `-11`. Copied word for word; not fixed by that
card. Since round 2, the `billing` cards `p6-f09-03` to `-10` load this list (finding 14's loading, not a fix).
Modules: `billing`, `languages`, `app`
(`module-map.md`; findings 11, 12 and 14 `billing`, 15 `billing` and `languages`, 13 `app` (start-up settings) and
the earlier suites under `ebook-app/tests/`, which are no module).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 11 | Medium | plans/feature-09-payments.md:189 (Risk 10), :187 (Risk 8); board/todo/p6-f09-03-refund-decided-and-issued.md:62 (AC5), Files to load (module-map row "with Risk 10's `messaging`") | The new `billing` → `messaging` edge exists only as a coordinator request in Risk 10. No card or `depends_on` stops 03 from being claimed before `module-map.md` §Allowed calls lists it. 03 becomes claimable as soon as `p6-f09-01` and `p6-f02-14` are done. `reviewer-code` loads `module-map.md` and the card, not the plan (reviewer-code.md "What you load"). | If the map is not yet edited when 03 is reviewed, an xhigh `reviewer-code` sees `billing` importing `messaging`, which module-map.md:80 does not allow, and fails DoD "interfaces match the module map". That spends a round on the first refund card, the same failure round-1 High 1 named. Recoverable: the coordinator applies the row. f03's Risk 12 edge (`generation` → `layout`) relies on the same ungated mechanism. |
| 12 | Medium | p6-f09-03…md:62-65 (AC5 key `alert:<provider key>:<reason>`); plans/feature-09-payments.md:61; provider-calls.md:93, :152-153; p6-f09-04…md:53-54 (AC4) | The alert key is built from the provider key `rf-<paymentId>-<attempt>`, which changes with every attempt. So "one email per key" does not give the once-per-row the cards require ("a row `owed` for 24 hours alerts once", "alerted at once" for `owner-fix`). | An `owner-fix` row is resent every 10 minutes for 7 days, each time with the next attempt (provider-calls.md:152). If the alert relies on the key, as AC5's wording "so the local log holds one email per key" invites, the owner gets an email at each resend, up to about 1,000. A row `owed` past 24 hours whose refund then fails moves to the next attempt and sends the 24-hour alert again. The key's prefix is unchanged from round 1 (only kind became reason), but AC5 now writes it into a card criterion. |
| 13 | Medium | p6-f09-03…md:63 (AC5 "refused at start-up when unset"); contrast p6-f01-03-owner-is-admin.md:48 (AC3 "in any mode but local") | `OWNER_ALERT_EMAIL` is refused at start-up in every mode, local and the test runner included. No local or test value is named, and 03 declares neither `package.json` nor any `tests/` path. Earlier suites start the worker entry: `p6-f02-07` AC5, `p6-f03-09` AC3, `p6-f03-12` AC5. Before 03 they are unaffected, because nothing reads the setting yet. | In 03's own full-suite run, those worker-entry suites fail on the new refusal. The only ways to fix them are to edit other cards' test files (outside 03's modules, a DoD failure), to quietly skip the refusal under test (against AC5), or to set a default in a file 03 does not own. Later, `p6-f03-16`'s e2e start-up from `.env.local` refuses until someone adds the setting. The IMAGE_PROVIDER refusal (`p6-f03-03` AC4) set the precedent, so this costs a round at most. |
| 14 | Medium | board/todo/p6-f09-03…md, -04…, -05… Files to load; specs/features/known-issues-f09.md:171-189 (new section, tagged `billing`) | The fix filed findings 2-10 as a section tagged `billing`. The `billing` cards 03, 04 and 05 do not load `known-issues-f09.md` at all. Finding 7 is about 03's AC3. | 03's implementer and reviewer never see finding 7. A full refund the owner makes in the dashboard leaves the row `owed`, re-swept every 10 minutes and alerted at 24 hours, and nobody on the card knows this is a recorded issue. |
| 15 | Low | plans/feature-09-payments.md:61 (params `{reason, paymentId, providerPaymentId, rowState}`); provider-calls.md:61; p6-f09-04…md:55-56 | The "close note found" alert must carry "the note's close time" (provider-calls.md:61). The fixed params have no time. 03 writes the words, and 04 may not edit `languages`. | If 03 copies the plan's params, 04's alert cannot show the close time without editing `languages`, which its Out of scope forbids. |

Notes: Round-1 High 1 fixed. billing (rank 4) → messaging (rank 1) points down; messaging calls only languages, jobs, db (rank 0): no cycle. Address owned by billing's config. 03 declares languages and adds every reason's words; 04/05 add none; 05 no longer collides with 06. Exclusivity at HEAD c257ff2 over 81 open cards (parent/child shared, incl. .f2 and p5-07's fix cards): 0 app pairs, no cycle, no missing dep; 18 planning/factory pairs. On languages, 03 is ordered against every other open card; 03 reaches p6-f03-09 (creates messaging). known-issues-rule.sh exit 0; find 18 lists; any-tool.sh exit 0. Plan 193 lines, feature 300, 03 has 5 criteria. Risk 8 weighs (a)-(d), owner-delegated. Not verified: when the coordinator applies Risk 10's map rows (no gate; finding 11); whether p5-07's fix cards change p6-f01-* dependencies.
