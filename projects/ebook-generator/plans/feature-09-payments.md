# Plan — feature-09-payments (core-first slice: pay per book, receipt, refund)

## INDEX
1. [Phase table](#phase-table) — the plan: which card, when, on which modules
2. [Billing interface](#billing-interface) — the calls, states and notices these cards and `p6-f02-13`, `-15` build to
3. [Module exclusivity map](#module-exclusivity-map) — the collision check, against every open card
4. [Feature criteria covered](#feature-criteria-covered) — every AC of the feature file: a card, or later with its carrier
5. [Known-issues accounting](#known-issues-accounting) — every list found, and every entry loaded
6. [Cards produced](#cards-produced)
7. [Risks and open questions](#risks-and-open-questions) — owner-delegated choices, the f02 swap, edits for the coordinator

Source spec: `specs/features/feature-09-payments.md` (D1, G6's sign-up-credit line and four in-place fixes added by this card)
Planned: 2026-12-29 by s-Prashants-MacBook-Pro-a20c58c3 (card `p5-05-plan-f09-payments`)
Slice: core first (HANDOFF §Decisions 2026-12-23): the per-book payment in ₹ or $ by billing country, its receipt and its
refund; local stand-ins only (2026-12-28): the fake payment provider (`billing/adapters/fake/`, from `p6-f02-07`), email
to the local log. No key is read or needed by any card. Module keys as `plans/feature-02-order.md`: `m/<name>` =
`ebook-app/src/modules/<name>`; `src/app` = route files; `src/worker` = the worker entry, subscriptions and schedules (`p5-generation-interface-decisions` D1);
`ebook-app/tests/<suite>`. Ids written short: `01` = `p6-f09-01-…`, `f02-14` = `p6-f02-14-…`.

## Phase table

Cards in one phase are parallel-safe. All are `repo: ebook-app`, `phase: 6`. Review depth by risk (HANDOFF §Decisions
2026-12-28): payment and refund code and its test-first suites reviewed by `reviewer-code` at Opus 5.5 `xhigh`, authored
at Sonnet 5.5 `high`; the prices page and the end-to-end run at Opus 5.5 `high` (Sonnet `medium`).

| Phase | Card id | Behaviour (one line) | Agent (author effort) | Reviewer | Modules touched | Depends on | Files to load (beyond the agent file) |
|---|---|---|---|---|---|---|---|
| — | *f02-07, f02-11* (feature 02's plan) | *the per-book payment on the fake provider, confirmed once; the order accepted on it* | | | *m/billing, m/jobs; src/app, m/orders* | | *01 after f02-07, 02 after f02-11; not cut again* |
| 1 | p6-f09-01-refund-tests | Failing tests: a refund decided in the caller's transaction is issued once, outside it, and ends refunded or with the owner | test-writer (high) | xhigh | tests/f09-refund | f02-07 | cards 03-05; provider-calls whole; §Billing interface; arch KI §1, §2, §8; adr KI §3 |
| 1 | p6-f09-02-duplicate-and-pending-tests | Failing tests: the first confirmed payment applies, a later one is refunded, a pending one ends by the provider's answer | test-writer (high) | xhigh | tests/f09-duplicates | f02-11 | cards 09, 10; f09 AC20-AC22, D1; deletion-payments §The handoff to orders |
| 2 | p6-f09-03-refund-decided-and-issued | A refund decided inside the caller's transaction is sent after the commit, once, and recorded refunded when processed | implementer (high) | xhigh | src/app, m/billing, m/languages | 01, f02-14 | provider-calls §The rule, §Refunds, §Keys, §What each provider answer does; ADR 0001 D4; ADR 0002 §Queues; ADR 0008; arch KI §1, §2, §8; f02 KI §4; f03 KI §4; KI f12 |
| — | *f02-15* (feature 02's plan) | *a failed order is refunded at once* | | | | *03 after the swap (Risk 1)* | |
| 3 | p6-f09-04-refund-sweep-and-stop | An owed or refused refund is sent again until processed; one that will not clear stops once, with the owner | implementer (high) | xhigh | src/app, m/jobs, m/billing | 03, f01-07 | provider-calls §Keys, §What each provider answer does, §The stop; ADR 0002 §Queues; adr KI §3, §5; arch KI §1, §2, §8 |
| 4 | p6-f09-05-owner-resolves-refund | The owner issues a stopped refund again, or closes it as paid outside, never paying twice | implementer (high) | xhigh | m/billing | 04 | provider-calls §The stop and the failure bound; arch KI §1, §2, §8 |
| 4 | p6-f09-06-public-prices | A visitor sees every per-book price in ₹ and $, as the admin set it | implementer (medium) | high | src/app, m/catalog, m/languages | 04 | f09 AC1; B01; map `catalog`; adr KI §4; arch KI §3, §4; f03 KI §5; KI f12 |
| 5 | p6-f09-07-receipt | Get a receipt on screen, in the app and by email for a confirmed per-book payment | implementer (high) | xhigh | src/app, m/billing, m/orders, m/languages | 05, 06 | f09 AC5, AC6; B06; ADR 0008 §Consequences; KI f02, f12 |
| 6 | p6-f09-08-billing-country | Pick the billing country once before the first price; pay in ₹ (India) or $ (elsewhere) | implementer (high) | xhigh | src/app, m/billing, m/orders, m/languages | 07 | f09 AC2-AC4; B02, B01; ADR 0001 D2, D3; KI f02, f12 |
| 7 | p6-f09-09-duplicate-payment-refunded | A second payment confirmed for a paid order is refunded in full at once, the user told | implementer (high) | xhigh | m/billing, m/orders, m/languages | 02, 08 | f09 AC21, AC22; deletion-payments §The handoff to orders; KI f02, f12 |
| 8 | p6-f09-10-pending-and-extra-payment-failed | See "pending"; pay again; told when a pending or extra payment fails | implementer (high) | xhigh | src/app, m/billing, m/orders, m/languages | 09 | f09 AC20, AC21, D1, Q12, Q14; B05; KI f09 m6, f1.m1; KI f02, f12 |
| 9 | p6-f09-11-pay-and-refund-e2e | End to end on the fake provider: paid, receipted, refunded; every captured payment delivered or refunded | e2e-tester (medium) | high | tests/f09-e2e | 10 | f09 §AC; SPEC N4; provider-calls §The stop |

Test-first pairs: 01 → 03, 04, 05 (refund invariants); 02 → 09, 10 (first confirmed wins). Every other implementer card
writes its own failing tests first. Phases 3-9 follow `p6-f01-07` (after `p6-f03-15`) because they edit `src/app`,
`languages` or `orders`, which every f02, f03 and f01 screen card holds (Risk 9); 05 and 06 share no module and run side by side.

## Billing interface

The shapes below are this plan's (the map's names; Risk 10 asks the coordinator to copy them in). Money is `{minor,
currency: 'INR' | 'USD'}`; every time is an ISO 8601 UTC string (f03 KI §4 finding 9). `f02-13` and `f02-15` build to it.

| Call, state or notice | Shape and rule |
|---|---|
| `billing.refund(paymentId) → 'decided' \| 'already' \| 'not-captured'` | Inside the caller's `db.tx`. `decided`: compare-and-set `captured`, `unclaimed` or `delivered` → `refund-owed`, a `billing_refunds` row `owed`, attempt 1, the whole amount, an entry on `billing.refunds` keyed `rf-<paymentId>-1:decided`. `already`: the payment is `refund-owed` or past it. No provider call |
| `billing.payment(paymentId)` | `{paymentId, userId, purpose, ref, amount, state, capturedAt?, refund?: {state, attempt, updatedAt}}`; payment states as the map's `outcomes`; row states `owed`, `pending`, `processed`, `refused`, `owner-fix`, `stopped`, `closing`, `closed-by-owner` (provider-calls §Refunds). `f02-15` AC4 shows it |
| `billing.refundUnclaimed(paymentId) → bool` | The map's: compare-and-set out of `unclaimed` under the payment's row lock, then decided as `refund` (09) |
| `billing.pay(purpose, ref, quote, {item})` | `item` `{topic, tierId}`, kept with the payment for its receipt; `orders` passes it (07) |
| `billing.currencyFor(userId) → 'INR' \| 'USD' \| null`; `setBillingCountry(userId, country, {by})` | `by: 'user'` only while none is set; `by: 'admin'` at any time, for `p5-09`'s screen (08) |
| `billing.resolveRefund(paymentId, {reissue} \| {closedOutside: note}, ownerId)` | Only on a `stopped` or `owner-fix` row (05); the admin's screen is `p5-09`'s |
| `billing.payments({refundRows: 'owner'})` | Every row `stopped`, `owner-fix` or `closing`, with the payment, provider id, row state and first alert time (04, 05) |
| `jobs.schedule(name, cron, handler)` | Cron in UTC; each occurrence calls `handler(slot)` once across workers, which enqueues with a key naming the slot (ADR 0002 §Queues, E5); added by 04 unless `f02-07` built one |
| Owner alert | Built by 03, raised by 03-05 (Risk 8): `billing` calls `messaging.send(ownerAddress, 'en', 'owner-alert', {reason, paymentId, providerPaymentId, rowState}, {key: 'alert:<provider key>:<reason>'})`, one email per key, written to the local log by `messaging`'s stand-in (ADR 0008). `ownerAddress` is the setting `OWNER_ALERT_EMAIL`, read by `billing` from its injected config (a local stand-in: no `p6-f01` card is upstream of 03, so no owner account exists to address). The `owner-alert` words, one per reason, are `languages`' and all added by 03; 04 and 05 add none. The row is also listed by `payments({refundRows: 'owner'})` |
| User notices | `notifications.notify(userId, kind, params, {key})`: `payment-receipt` (`receipt:<paymentId>`, 07), `payment-extra-refunded` (`extra-refund:<paymentId>`, 09), `payment-failed` (`failed:<paymentId>`), `payment-extra-failed` (`extra-failed:<paymentId>`, 10). Words from `languages` |

## Module exclusivity map

| Module key | Cards that touch it | Phases | Collision? |
|---|---|---|---|
| tests/f09-refund | 01 | 1 | No — single card |
| tests/f09-duplicates | 02 | 1 | No — single card |
| m/billing | f02-07, 03, 04, 05, 07, 08, 09, 10 | —, 2-8 | No — chain 10 → 09 → 08 → 07 → 05 → 04 → 03 → f02-14 → … → f02-07 |
| src/app | f02-01 … f02-14, 03, f02-15, f03-09 … f03-15, f01-06, f01-07, 04, 06, 07, 08, 10 | —, 2, —, 3-8 | No — 03 after f02-14, f02-15 after 03 (swap), 04 after f01-07, then one per phase |
| m/jobs | f02-07, 04 | —, 3 | No — 04 reaches f02-07 through 03 |
| m/catalog | f02-06, 06 | —, 4 | No — 06 reaches f02-06 through 04 → 03 → f02-14 |
| m/languages | f02-01 … f02-14, 03, f02-15, f03-04, f03-13 … f03-15, f01-04, f01-06, f01-07, 06, 07, 08, 09, 10 | —, 2, —, 4-8 | No — 03 after f02-14, f02-15 after 03 (swap); 06 after f01-07 (through 04); 07 after 06; one per phase; 04 and 05 edit no `languages` |
| m/orders | f02-01 … f02-15, f03-13 … f03-15, f01-06, 07, 08, 09, 10 | —, 5-8 | No — 07 after 06 after 04 after f01-07; one per phase |
| tests/f09-e2e | 11 | 9 | No — single card |

Checked by script over every card in `todo/`, `in-progress/` and `review/` (79, after the round-1 fix, 2026-12-29), a pair
sharing a module key, a parent and child path counted as shared (f03 KI §4 finding 8), must reach each other through
`depends_on`. The coordinator has made Risk 1's swap (`p6-f02-15` depends on 03), so **no pair among app cards**: 03's
`languages` (the owner alert's words) is ordered as its `src/app` is, after `f02-14` and before `f02-15`; 04 and 05 edit
no `languages`, so 05 shares nothing with 06. It also reports 13 pairs among planning and factory cards, none of this
plan's cards (Risk 13).

## Feature criteria covered

| AC | Card | Notes |
|---|---|---|
| AC1 | 06 | per-book prices; packs and the plan: the credits and plan slices below |
| AC2 | 08 | the order screen; the pack and plan pages ask it with their slice |
| AC3 | 08 | the admin's change: `p5-09` (F11) calls `setBillingCountry(…, {by: 'admin'})` |
| AC4 | f02-11 AC3 (₹), 08 AC2 ($) | the hold is feature-02's AC16, AC17 (`f02-09`; spec edit for known-issues m7) |
| AC5 | f02-11 (accepted), f02-14 (making starts), 07 (receipt) | |
| AC6 | 07 | per-book receipts; a pack's, a plan month's and a renewal's come with those slices |
| AC7, AC8, AC15, AC16 | later | credits: feature 09's credits slice (`ledger`, `catalog` packs; map §Core-first: `ledger` not in the core) |
| AC9-AC14, AC17-AC19, AC23-AC26, AC28, AC29 | later | the monthly plan and mandates: feature 09's plan slice, which ADR 0001 Decision 2 holds until RQ7 and the owner's F6, F7 are answered, and Decision 3's F1 (no US-dollar plan route) |
| AC20 | f02-11 AC4 (the pay screen), 10 (pending, extra) | |
| AC21 | 10 (pending, pay again, late failure), f02-11 (first confirmed accepts), 07 (receipt), 09 (later refunded) | D1 added by this card |
| AC22 | 09 | per-book orders; a pack's and a plan month's duplicates with their slices |
| AC27 | later | saved payment methods: the Razorpay switch-in card (Risk 2) and the B07 billing page with the plan slice; the fake checkout saves no method |
| card AC1: refund outside the transaction | 03, 04, 05 | provider-calls.md, `risk-001` |
| card AC6: G6 | spec edit (Out of scope) | other places stating the default: Risk 10 |

## Known-issues accounting

`find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` re-run 2026-12-29: 18 lists, as seeded;
`known-issues-rule.sh` passes. Modules scheduled: `billing`, `jobs`, `catalog`, `orders`, `languages`, `app`. Step 3
applied literally: any list whose name or header names one of them, or the feature, is loaded whole.

| List | Loaded (step 4) |
|---|---|
| specs/features/known-issues-f09.md | whole (the feature planned) |
| specs/known-issues-spec.md | whole (header: read at every Phase 5 planning card) |
| specs/features/known-issues-f02.md | whole (header: feature 02, order: `orders`; §4 also tagged `billing`, `jobs`, `languages`, `app`) |
| specs/features/known-issues-f12.md | whole (header: feature 12, languages: `languages`) |
| adr/known-issues-adr.md | §3, §5 (`jobs`), §4 (`catalog`); §1, §2, §6 skipped: names only features and modules this plan does not touch (`images`, `validator`, `edits`, `generation`, `render`, `layout`) |
| architecture/known-issues-architecture.md | §1, §2, §8 (`billing`); §3, §4 (`catalog`, its INDEX line); §5, §7 (tagged none, loaded so nothing is ruled out); §6 skipped: names only features and modules this plan does not touch (`layout`) |
| specs/features/known-issues-f03.md | §4 (tagged `app`), §5 (`orders`, `catalog`); §1-§3 skipped: names only features and modules this plan does not touch (header: feature 03, generation) |
| specs/features/known-issues-f01, f04-f08, f10, f11 | skipped: names only features and modules this plan does not touch (headers: accounts, validator, book types, images, editor, library, fixes and refunds, admin; no section tagged) |
| prototypes/ai-cost/…, print-files/…, renderer-bench/… | skipped: names only features and modules this plan does not touch (headers: the generation module; the renderer; `render`) |

| Entry | Becomes |
|---|---|
| f09 m6 pending without end | spec edit: AC21 and D1 (owner-delegated, Risk 3); criterion: 10 AC3, 02 AC2 |
| f09 m7 price hold handover | spec edit: AC4 points to feature-02's AC16, AC17 |
| f09 f1.m1 fatal row "try again" | spec edit: the States table's error (fatal) row agrees with AC20's two cases; criterion: 10 AC4 |
| f09 f1.m2 A7 wording | spec edit: A7 names AC20's first case |
| f09 m8 empty state, split balance | spec edit, first half: with G6 the sign-up credits are 0, so "a balance of 0" matches a new account (Out of scope line); the split balance display is the credits slice's (`ledger`), dropped here |
| f09 m1, m2, m3, m5, m9, m10, m11; f2.f1.m1, m2, m3 | dropped: mandates, renewals, retries, the renewal day, the plan's notices and AC29 pointers; the plan slice, which they stay in the list for |
| f09 m4 which credits never expire | dropped: credits wording; the credits slice |
| spec p2-20.m7 (GLOSSARY Mandate row) | dropped: GLOSSARY is outside this card's modules, and mandates are the plan slice's; Risk 10 |
| spec p2-15.m1, m2, m3, m5, m6; p2-20.m1-m6, m8, m10-m12; owner-answers.m1 | dropped: SPEC.md, SIGN-OFF, ANSWERS, done cards or features 02-08, 10-12; none names feature 09 or a payment rule this plan cuts (m12's admin free books are feature 11's) |
| spec p2-20.m9 | dropped: resolved 2026-12-29 (marked in the list) |
| arch §1 f2 (a refund in flight when the owner closes) | criterion: 05 AC4 |
| arch §1 f3 (tail: an account closed for good) | criterion: 05 AC3 (24 hours `closing` alerts once) |
| arch §1 f4 / f5 | dropped: settled / a module-map Gaps line (the notes write and read), Risk 10 |
| arch §2 f1 (the close's first read fails) | criterion: 05 AC3 |
| arch §2 f2 (`closing` rows and `:close:` keys in the runner) | criterion: 04 AC2 |
| arch §8 f2 (the 6-month 400) | criterion: 04 AC3 |
| arch §8 f3 (a failed read of a `pending` row) | criteria: 04 AC4 (stays `pending`); 05 AC4 (no close without a read) |
| arch §8 f4 (the runner's list) | criterion: 04 AC2 (`owner-fix` in the sweep, the daily `pending` read); the `:restored:` key is the restore's, with account deletion (later) |
| arch §8 f5 (age mark against a renewal captured on day 16) | dropped: only renewal debits are captured that late; the plan slice |
| arch §3 f2-f7, §4 f1-f3 | dropped: cost-model wording, addressed in its round-1 fix or `UNVERIFIED`; prices are catalog data seeded by `f02-06` (G5) |
| arch §5 f2-f9, §7 f1-f2 | dropped: gate-packet wording the owner answered (f3 honoured: every list found); a check on a done card |
| adr §3 f3 (a job retried while its first run goes on) | criterion: 03 AC5 (two entries for one row send one refund); 01 AC2 |
| adr §3 f5 / f8 | carried by `f02-11` AC5 / criterion: 03 AC5 (`billing.refunds`' settings read back) |
| adr §3 f4, f6, f7, f9; r2 f2 | dropped: `account-closure` (later); demo and render-cost wording; sweep-key growth harmless at this scale (the finding says so); a backoff sum |
| adr §5 f1, f2, f4, f6 | carried by `f02-07` AC3, AC4; 04 adds no delete path |
| adr §5 f3, f5 | dropped: contacts in `messaging` queues (`p5-07`); a blank line |
| adr §4 r1 f8 (catalog cannot check the bar) | dropped: no tier takes real money in the local slice; the launch gate's (`f02` plan Risk 3) |
| adr §4 r1 f2-f7, f9-f11; r2 f2-f6; fix-card f1 | dropped: ADR 0004 structure, the bar's evidence and cost, metering's prices; nothing this plan cuts |
| f02 m1, m4, m7, m8 / m2 / m5 | dropped: previews / credits / feature 02's template |
| f02 m3, m6 / m9 | dropped: done by `p5-01` / carried by `p6-f03-03` AC1 (presets) |
| f02 §4 f4 (interim planning-card gates) | addressed: Risk 1 names 03 for the swap |
| f02 §4 f5 (tests before their payloads) | addressed: §Billing interface; Risk 10 asks for it in `f02-13`'s Files to load |
| f02 §4 f6 / f7 / r2 f1 | dropped: settled on `p5-01` / applied here: the refund is three cards (Risk 6) / card 01's language |
| f03 §4 f8 (parent and child paths) | applied: the script above counts them |
| f03 §4 f9 (time type) | applied: §Billing interface's times |
| f03 §4 f4-f7 | dropped: render, blob-store, images and validator wiring; f03's cards |
| f03 §5 f5 (fixtures and the database clock) | criterion: 01 AC4 (timed duties driven by calling their handlers with an injected clock) |
| f03 §5 f3, f4, f6, f7 | dropped: library's fence and files, f02-13's Goal, f02-14's catalog load; f03's and f02's cards |
| f12 m7 | carried by `p6-f02-01` AC4 (the browser's language list) |
| f12 m4, m5, m6, m8-m13 | dropped: digits typed or written by the AI, book characters, shaping, Marathi, Urdu, set-apart English, wording: features 02, 04, 12 (`p5-08`); amounts here follow f12 AC9's 0-9 (06 AC4, 07 AC3) |
| f09 §p5-05-plan-f09-payments round 1, findings 2-10 | this plan's own round-1 Mediums and Lows, filed in `known-issues-f09.md` after the plan; not reworked, except Lows 9 and 10 (Risk 12's id, the feature file's Open questions line), fixed with High 1 |

## Cards produced

- `board/todo/p6-f09-01-refund-tests.md` · `p6-f09-02-duplicate-and-pending-tests.md` · `p6-f09-03-refund-decided-and-issued.md`
- `board/todo/p6-f09-04-refund-sweep-and-stop.md` · `p6-f09-05-owner-resolves-refund.md` · `p6-f09-06-public-prices.md`
- `board/todo/p6-f09-07-receipt.md` · `p6-f09-08-billing-country.md` · `p6-f09-09-duplicate-payment-refunded.md`
- `board/todo/p6-f09-10-pending-and-extra-payment-failed.md` · `p6-f09-11-pay-and-refund-e2e.md`

## Risks and open questions

Each choice is owner-delegated 2026-12-28: recommended option (the owner's standing instruction, for the next bulk
review), options weighed.

| # | Risk or choice | Affects | Mitigation / who decides |
|---|---|---|---|
| 1 | **The f02 swap.** `f02-15` holds `p5-05` as an interim gate for `billing.refund`. (a) 03 depends on `f02-14` (both edit `src/app`) and `f02-15` on 03 — **recommended**: one swap, no cycle, and 03 is the card that creates `refund`; (b) 03 after `f02-15` — a cycle; (c) 03 with no `src/app` — the worker would not run `billing.refunds` | 03, f02-15 | **Coordinator:** in `p6-f02-15` replace `p5-05-plan-f09-payments` with `p6-f09-03-refund-decided-and-issued` (`f02-14`'s own swap to `p6-f03-12` is already made). **Made** by the coordinator before round 1 |
| 2 | **The provider in the core.** (a) the fake only, as `f02-07` built it; Razorpay test mode is a later switch-in card with `p4-07`, once the owner gives test keys and a public webhook address exists (a Mac has none) — **recommended**: local first, no key; (b) a Razorpay test-mode adapter now — needs keys and a tunnel, and blocks a card on the owner | all | owner-delegated: (a). **Coordinator:** seed the switch-in card (adapter, webhook signature by `x-razorpay-event-id`, AC27's checkout tick) before launch |
| 3 | **When a pending payment ends** (known-issues-f09 m6). (a) by the provider's own answer: Razorpay marks a payment with no bank answer `failed` after 10 minutes and decides it within 3 days (deletion-payments.md, citing late-authorization.md); a capture after that still applies (G10) — **recommended**: no number invented, nothing hidden; (b) an app timer, e.g. 30 minutes — a number nobody chose, and a capture after it contradicts the message; (c) pending until the 14-day window ends — a user waits two weeks | 10; f09 AC21 | owner-delegated: (a), as D1 in the feature file |
| 4 | **Which payments get a receipt.** (a) every captured payment, at capture, as AC6 reads ("any confirmed payment") and the map's `billing` row sends it; a refunded duplicate then gets its refund notice too (09) — **recommended**: the spec as written, and a receipt for money taken; (b) only the payment that applies — two messages fewer, but a spec change | 07, 09 | owner-delegated: (a) |
| 5 | **What the receipt names.** (a) `pay` takes `item` (topic, tier) and `billing` keeps it — **recommended**: billing sends its own receipts with no upward call; (b) `orders` sends the receipt on acceptance — a pack's and plan's receipts would live elsewhere; (c) no topic — breaks AC6 | 07 | owner-delegated: (a); a map change (Risk 10) |
| 6 | **Card size** (f02 KI §4 finding 7). The refund is three cards: deciding and issuing (03), the sweep and the stop (04), the owner's call (05). 04 is at the edge of a day; if it will not finish, split by the drift protocol (schedules and the sweep, then the stop) | 03-05 | implementer |
| 7 | **`jobs` has no schedule call** in the map, though ADR 0002 runs every timed duty as a pg-boss schedule. 04 adds `jobs.schedule` behind the port unless `f02-07` exposed one | 04 | map change (Risk 10) |
| 8 | **The owner alert's route** (round 1, High 1). (a) `billing` calls `messaging.send` directly: a new downward edge (rank 4 → 1, no cycle), the address from `billing`'s config setting `OWNER_ALERT_EMAIL`, the `owner-alert` words in `languages`, all added by 03, which declares `languages` — **recommended**: one map edge, an email at once as ADR 0001 Decision 4 asks, and no card waits on feature 01; (b) `billing` publishes `OwnerAlert` and a subscriber sends it — only `account-closure` above `billing` may call `messaging`, and `app` has no behaviour, so it needs a new map row as well as the event; (c) `notifications.notify` to an owner user — no owner account exists before `p6-f01-03`, which is not upstream of 03; (d) a log line and a `billing_alerts` row only — no module may write `messaging`'s local log, and the owner learns of a stopped refund only by opening the admin screen | 03-05 | owner-delegated 2026-12-28: recommended option (a). When feature 01 gives the owner an account (`p6-f01-03`), the coordinator may move the address there; `p5-09` shows the listed rows |
| 9 | **One long tail.** Phases 3-8 edit `src/app`, `languages` or `orders`, so they follow every open card on them, one per phase. `p5-07`'s plan landed during this card with `p6-f01-04` to `-07` after `p6-f03-15` on the same modules. (a) 04 depends on `p6-f01-07`, so 04-10 follow sign-in — **recommended**: edits only this plan's cards, no cycle; (b) `p6-f01-04` and `-06` depend on this plan's 10 — sign-in waits for payments and edits `p5-07`'s cards; (c) interleave — two plans' cards edited | 04, 06-10 | owner-delegated: (a). **Coordinator:** may move to (b) if refunds should come before sign-in; order `p5-08`'s and `p5-09`'s cards against 04-10 when they land |
| 10 | **Edits outside this card's modules, for the coordinator**: `f02-15`'s swap (Risk 1); `f02-13`'s Files to load gains this plan's §Billing interface (f02 KI §4 f5; `f02-13` is also edited by `p5-02…f2`); module-map rows: `billing` (`payment`, `pay`'s `item`, `resolveRefund`'s arguments, `payments({refundRows})`, screens for the receipt and the country; the owner alert and its config setting `OWNER_ALERT_EMAIL`, Risk 8), §Allowed calls: `messaging` added to `billing`'s row (send only, the owner alert), `languages`: the `owner-alert` kind (English) in its catalogue, `jobs.schedule`, `catalog.prices()` (06), Gaps: the notes `PATCH` and read (arch §1 f5); G6's default also in SPEC F1 step 3 and F11, feature-01 AC3, AC4 and §States, feature-11 AC11 (`p5-07`, `p5-09`); GLOSSARY's Mandate row (spec p2-20.m7, plan slice); `specs/INDEX.md` row 09's line count (297 → 300); SIGN-OFF's delegated list gets f09 D1 and Risks 2-5, 8; `projects/ebook-generator/INDEX.md` row 9's status ("feature-02 planned") | — | coordinator |
| 11 | **The plan and credits slices** are not cut: ADR 0001 Decision 2 forbids building renewals or retries before RQ7 and F6, F7; Decision 3 has no US-dollar plan route (F1); `ledger` is outside the core. G6's guard (cost-model OQ1 (b) or (c)) is decided with the credits slice | later | **Coordinator:** seed `feature-09` credits and plan planning cards after the core launch |
| 12 | `p5-02…f1` and `…f2` are editing `plans/feature-03-generation.md`, `feature-03-generation.md` and some `p6-f02`/`p6-f03` cards; this card edits none of them. 03 depends on `f02-14` and 04 on `p6-f01-07` by id only | 03, 04 | none |
| 13 | The script reports 13 pairs outside this plan: 5 among factory cards (`p0f-53`/`-56`/`-57`, `p0f-54`/`-55`, `p0f-54`/`-56`) and 8 of `p0f-55-lean-review.m1-gathered` (module `projects/ebook-generator/specs`) against the planning cards, this one included | — | coordinator |
| 14 | 11 runs on the fake provider only; no real money and no key. The refund's provider answers are scripted on the fake (01 AC3) | 01, 11 | none |
