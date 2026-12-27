---
id: risk-001-provider-refund-outside-tx.f1-failed-refund-bound
title: Fix surviving finding — failed-refund-bound
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/provider-calls.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: risk-001-provider-refund-outside-tx
depth: 1
source: review of risk-001-provider-refund-outside-tx round 2, 2026-12-25
created: 2026-12-25
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-27T20:28:04+0530
branch: 
review_round: 2
review_lines: 1
---

# risk-001-provider-refund-outside-tx.f1-failed-refund-bound — fix surviving finding: failed-refund-bound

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

Paste the reviewer's row and its concrete failure from `risk-001-provider-refund-outside-tx`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | provider-calls.md:115, :120, :61-64, :122-124 | **New in the H2 fix: a failed refund always gets a new attempt, with no bound.** The 6-month stop fires only on the 400 message from errors.md. The design cites create-normal.md at :56, and that page (re-fetched today) puts the 6-month rule under the refund's `failed` status: "`failed`: A refund can attain the failed state in the following scenarios: Normal refund is not possible for a payment which is more than 6 months old." fetch-multiple-refund-payment.md says the same. Row :115 sends any `failed` refund to `owed`, next attempt, with an owner alert and the sweep. Nothing caps failed attempts, so a failure that will not clear ("it will not resolve itself") never reaches `stopped`. AC4's stop does not hold on the path the provider documents. | A refund is refused for low balance. It waits in `refused` past 6 months, which :124 allows ("never ended"). Then a capture nudges it, and Razorpay returns or later sends a `failed` refund. The row goes back to `owed` with attempt n+1 and the owner is alerted. Within 10 minutes the sweep sends attempt n+1, which fails the same way, and so on forever: about 144 failed refunds at Razorpay and 144 owner alerts a day. The row never goes to `stopped`, and the admin screen never shows it as the owner's call. An admin refund of an old payment does the same. |

## Reproduction

```sh
Paper walk at 8bbb7ae (pin-risk-001-provider-refund-outside-tx-r2), architecture/provider-calls.md:
1. A refund is refused for low balance and waits in `refused` past the payment's 6-month mark (:124).
2. A capture nudges it; Razorpay creates the refund and it turns `failed` (create-normal.md, `failed` status, 6-month scenario).
3. Follow row :115 and the sweep (:120) for the next attempts.
```

Observed 2026-12-25 (round-2 reviewer): each failed attempt returns the row to owed with a new attempt and an alert; the sweep resends within 10 minutes; the row never reaches stopped.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing: the row reaching `stopped` (shown on the admin screen as the owner's call, one alert) when a refund fails for a reason that will not clear, the 6-month case included whether it arrives as a 400 or as a failed refund, and a stated bound on consecutive failed attempts for any other failure.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.
- [x] AC4 — Moved from `risk-001-provider-refund-outside-tx` AC3: `board/HANDOFF.md` no longer lists risk-001 under Known gaps (the bullet beginning '**Accepted limitation `risk-001-provider-refund-outside-tx` (High, 2026-12-24):**'), once this card passes.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/provider-calls.md` | the defect |
| `projects/ebook-generator/architecture/deletion-payments.md` | the refund step |
| `projects/ebook-generator/adr/0001-payment-provider.md` | Decision 4, E6 |
| `projects/ebook-generator/board/done/risk-001-provider-refund-outside-tx.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-27, 1 item fixed (a dead link in `deletion-payments.md` to `#a-refused-refund-retry-and-stop`).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `architecture/provider-calls.md:54` age check before any attempt; `:119` `failed` row → stop on age or bound; `:126` §The stop and the failure bound (one alert, admin screen, owner's call); `:138` bound of 3 | yes |
| AC2 | `architecture/provider-calls.md:173` the class row: refund, mandate cancel, debit, timeout/5xx; `deletion-payments.md:135`, `:146` aligned | yes |
| AC3 | `architecture/provider-calls.md:150` regression walk, fails on 8bbb7ae, passes here | yes |
| AC4 | HANDOFF Known gaps bullet removed after round 2 PASS | yes |

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (reviewer-architecture, xhigh, scoped follow-up review, 2026-12-27) — **not** a reviewer who graded either round of `risk-001-provider-refund-outside-tx`

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | provider-calls.md:115-124, :141, :173 | AC1/AC2 only partly met: a non-clearing 400 refusal has no stop and no count bound. The answer table maps only 4 of create-normal.md's 400s (low balance, fully refunded, not captured, 6-month); new :141 says "Refusals (400s) ... never count: a refusal waits in `refused`", and `refused` is the low-balance wait (:42, :121). The class row (:173) says "Found no other unbounded path" without examining the 400 list of the page it cites. | The refund call returns "Refunds cannot be created on your account for {payment method} payments." or "Refund is currently not supported for this payment method." (both 400, create-normal.md, re-fetched today). No table row matches; per :141 it goes to `refused`. Every capture (any user) and the daily retry send a new attempt, refused again, never counted toward the bound; the row reaches `stopped` only at the 6-month age check, when a normal refund is no longer possible, leaving the owner Instant Refund (fee, ADR 0001 A6) or by hand. The user waits up to 6 months for a refund that never clears; N4's 24 hours missed in a case F5 does not accept. |
| 2 | Medium | provider-calls.md:136-137 | The `UNVERIFIED` fallback reasons backwards: if Razorpay counts from capture, capture is after `created_at`, so our check stops first and the provider is never reached to fail it. | Payment created 1 Jan, captured late 3 Jan; on 2 Jul step 3 stops a refund Razorpay would still accept; the owner's "issue it again" re-enters step 3 and stops again; the owner must pay an Instant Refund fee or refund by hand. |
| 3 | Medium | provider-calls.md:130 vs :121 | New ":130 the sweep and the daily retry take only `owed` rows" contradicts :121, where a daily retry also re-sends `refused` rows. | An implementer following :130 drops the daily retry for `refused`; a low-balance refund whose balance rises with no capture we see waits for the next capture, on a quiet shop possibly until the age check stops it. |
| 4 | Medium | provider-calls.md:146-148 | New "marks it done" has no resulting row/payment state; "by hand" conflicts with :44 (`refunded` only when the provider shows `processed`). | Owner repays by bank transfer and marks it done: either the payment stays `refund-owed` and listed, or it is written `refunded` with no refund id, which deletion-payments.md:123 forbids; after a restore it returns as `refund-owed`, step 3 stops it again, and the owner is alerted about a refund already paid. |
| 5 | Medium | provider-calls.md:173 | Class row says a 5xx "clears when the provider recovers"; create-normal.md lists a 500 "Merchant id not found in authentication", caused by merchant setup, which will not clear on its own. | After an auth/config error every refund row is re-sent every 10 minutes (~144 calls a day) until the 6-month age check; one alert at 24 h; the row never reaches `stopped` as the owner's call. |
| 6 | Low | provider-calls.md:75, :169 | Two stale statements: :75 "that the sweep keeps issuing" (a `stopped` row is not issued again); :169 "a refund's provider-set 6 months" omits the new failure bound. | A reader of :75 believes a failed refund is retried forever, the old behaviour this card removed. |

Notes: Scope: card, diff 564b42f..7cf1dd5, all 193 lines of provider-calls.md (the diff adds a ### section), deletion-payments.md INDEX and :115-160, ADR 0001 Decision 4/F5/E6/A6, feature-11 AC24; re-fetched create-normal.md, errors.md, normal.md. Baseline 8bbb7ae = 564b42f text for both files. Pre-flight line refs accurate. The original High is gone for `failed` refunds: 6-month stops via 400 (:124), failed refund (:119) or the pre-attempt age check (:54-56); other failures stop at 3 (at most 3 calls), step 3 re-checks the bound even if the event handler misses it; one alert; admin screen; a restore can only lower the floor, never reset the bound. No double alerts, no wrongful stop apart from #2. AC3 met (variants 3 and 4 fail on the old text; step 2 fails only if Razorpay answers with a failed refund rather than the 400). AC4 not graded. INDEX/300-line checks pass (193, 206, card 103); new anchors resolve. Not checked: creation vs capture for the 6 months (no source; normal.md no longer states the limit). Not raised: feature-11 AC24 credits as an owner option (outside the diff); F5 "on any failed refund" alert vs first-failure-only (no concrete failure found).
````
- Round 2: PASS (fresh reviewer-architecture, xhigh, scoped, 2026-12-27)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | provider-calls.md:125, :145-146, :178 | The round-1 fix's default row ("Any other 400 … An answer this table does not name is treated the same way") stops at once on answers that do clear by themselves; its reason "only the low-balance 400 is one that payments can clear" ignores answers that clear with time or a config fix, e.g. create-normal.md's 400 "Request failed because another payment operation is in progress." (solution "Wait and retry"), the 4xx "The API {key/secret} provided is invalid.", the 400 "Refund has already been processed." The class row's "every 400 checked" repeats the gap. Overlaps `m1-gathered` AC1. | The owner regenerates Razorpay keys before the app's secret is updated: every refund step in that window gets the invalid-key 4xx, each row goes `stopped` with one alert, listed as the owner's call and re-issued by hand; refunds wait past N4's 24 hours though the next sweep after the key update would have sent them. A "Refund has already been processed." answer stops a row whose refund went through; the owner's "by hand" option can then pay it twice. |
| 2 | Low | provider-calls.md:131, :178; deletion-payments.md:146 | Stale/wrong after the round-1 fix: :131 "Four ways in" lists three plus "Why 3"; :178 "stop at once on every 400 but low balance" then says fully refunded and not captured are read, and places the 6-month 400 in create-normal.md's list (it is from errors.md; create-normal.md has it only under `failed`); deletion-payments.md:146 names only the 6-month limit and 3 failed refunds. | A reader of deletion-payments.md:146 believes a refusal for the payment method is retried; a reader of :131 looks for a fourth way in. |
| 3 | Low | provider-calls.md:155-163; card Pre-flight table | The in-file regression walk has no step for round-1 High 1; the card's pre-flight line refs are off by 1-5 lines after the fix. | A later edit narrows or drops the :125 row and the walk still passes; round-1 High 1 returns unnoticed. |

Notes: Scope: card, round-1 verdict, fix record, full diff 564b42f..HEAD (a6adbae, d0d78a1), all 198 lines of provider-calls.md, deletion-payments.md INDEX and :118-152, ADR 0001 Decision 4/F5/E6/A6, SPEC N4, m1-gathered. (a) Original finding gone, walked against the file: the 6-month refusal stops as the 400 (:124), a failed refund (:119) or the pre-attempt age check (:54-56), which also ends a `refused` row past the limit; any other failure stops at 3 failed refunds (:139-141), re-checked in step 3; one alert, admin screen, not issued again; AC2 class row and AC3 walk present. (b) Round-1 High 1 fixed in the file: both quoted 400s hit :125 and stop at once; only low balance goes to `refused` (:121, :142). (c) No new Critical/High: finding 1 is a wrongful stop the owner can undo by issuing again, mostly filed on m1 AC1. Checked: re-fetched create-normal.md, errors.md, how-to-integrate.md; quotes match; INDEX/300-line pass (198, 206, card 127); anchors resolve. Not raised: errors.md "Most banks do not support refunds for payments older than six months" (age check may stop some refunds a bank would accept). Could not check: which answer a same-key retry gets while the first is in flight (409 or 400).
````

## Handoff log

- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from risk-001-provider-refund-outside-tx round 2 (depth 1).
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-27 s-bench-deepseek: claimed and fixed. A refund stops (`stopped`, one alert, admin screen) at the 6-month
  limit however it arrives (400, `failed` refund, or an age check before every attempt, which also ends a `refused`
  row past the limit), and after 3 failed refunds counted from the provider's own list (author's bound). The class:
  every retried provider failure has a stop; timeouts/5xx retry on purpose (no money moves, alert at 24 h). AC4 waits
  for the PASS.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). 
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL: fixing High 1
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: round 1 FAIL, fixed High 1 only. **Before:** a 400 not in the
  answer table (e.g. "Refund is currently not supported for this payment method.") went to `refused` per :141 and was
  retried on every capture and daily, uncounted, until the 6-month age check. **Change** (a6adbae, d0d78a1):
  `provider-calls.md:125` a row "Any other 400" → the stop at once (an answer the table does not name too); §The stop
  "Four ways in", `:144` the new way; `:141` only the low-balance refusal waits in `refused`; the class row cites the
  400 list. **After:** walk the same answer: no row sends it to `refused`; it stops at the first answer, one alert,
  admin screen. Findings 2-6 (4 Medium, 1 Low) gathered as AC4 on `risk-001…m1-gathered`.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). 
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: round 2 PASS. AC4 done (HANDOFF Known gaps bullet removed). Findings 1-3 gathered as AC5 on `risk-001…m1-gathered`.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: released to done/. 
