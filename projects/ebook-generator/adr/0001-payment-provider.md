---
id: 0001
title: Take every payment through one Razorpay account; rupees by Razorpay, US dollars by PayPal linked to it
status: accepted
date: 2026-12-23
deciders: s-Prashants-MacBook-Pro-fad310b9 (author), amit (accepts or rejects at the Phase 4 gate)
modules: [billing]   # the module map's name; its interface is the map's
supersedes:
---

# ADR-0001 — Take every payment through one Razorpay account; rupees by Razorpay, US dollars by PayPal linked to it

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [Findings for the owner](#findings-for-the-owner) — gaps between the spec and the provider; none is changed silently
3. [Open questions to send](#open-questions-to-send) — for Razorpay, PayPal, an accountant, a lawyer and the owner, ready to send
4. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
5. [Spec fit](#spec-fit) — feature-09 and feature-10, criterion by criterion
6. [Consequences](#consequences) — what this costs us, and what later cards may no longer do
7. [Context](#context) — the forces
8. [Evidence](#evidence) — every fee and rule, with its source and date
9. [Revisit when](#revisit-when) — the triggers that reopen this

Who chose what: the business type (an individual) and the launch order (core first) are the owner's, 2026-12-23
(`board/HANDOFF.md` §Decisions made since KICKOFF). **Every other choice here is the author's**, made by this
card's session, and is the owner's only if accepted at the Phase 4 gate. `E<n>` points to a row of [Evidence](#evidence).

**Why one ADR, not three.** The recurring mechanism (A5) and the refund kind (A6) are choices between products of the
one provider: neither exists apart from it, a new provider (OQ1, RQ1, PQ2) reopens both, each has its own rejected
row, and each is reversed inside `billing`'s adapter alone. The reserve balance is the owner's, not decided (F5).

## Decision

1. **One provider account.** The owner signs up to Razorpay as an individual (E1, E14), and the app takes every
   payment, refund and mandate through that one account's API and webhooks. A webhook may arrive more than once;
   `billing` acts on each once, by its `x-razorpay-event-id`, "unique per event" (E33), as the module map has it.
2. **Rupees (billing country India): Razorpay.** Per-book payments and credit packs are one-time payments: the server
   creates one Razorpay order per payment attempt, for the exact amount shown, and the user pays in Razorpay Standard
   Checkout by UPI, card or net banking (E2, E4). EMI and pay-later are not offered. The monthly plan uses Razorpay
   **Recurring Payments**, not Razorpay Subscriptions: the user registers a card or a UPI Autopay mandate with an
   authorisation transaction, the mandate's first payment (E21); that it may carry the first month's full price, so
   registration and first payment share one authentication (E10), is RQ7 (e). The app, not Razorpay, raises every
   renewal and retry, each only once its notice's delivery is reported 24 hours or more before the debit date it
   states (f09 AC14; ADR 0008 Decision 7: a later delivery moves the date, and a notice never delivered is 0008's F4,
   the owner's OQ7), and within Razorpay's rules: no debit raised on the last day of the mandate's frequency cycle,
   leaving a business day before the cycle resets; one UPI debit per frequency cycle; one debit per token until a
   terminal status; a failed card debit raised again no sooner than 36 hours after the last (E22, E32). Once raised, a
   UPI debit runs 25 hours later (E23, E32); a card debit below ₹15,000, 24 hours after the request or 36 hours after
   the bank's notice (E22); an eMandate debit is processed at once to 2 working days later, by bank (E34). A
   successful card debit takes 36 to 72 hours to reach authorized, perhaps a working day more (E22, E24); when a
   failed one is known is RQ7 (f). None was measured; test mode must not time them (E32). Razorpay's pages do not say
   whether a monthly cycle runs from registration or by calendar month, nor whether a failed UPI debit uses the
   cycle's one debit (RQ7). **So the day each renewal and retry is raised is not set here**: it waits on RQ7 and the
   owner's answers to F6 and F7, and no card may build the plan's renewals or retries before them.
3. **US dollars (any other billing country): PayPal, linked to the same Razorpay account.** Per-book payments and
   packs are Razorpay orders in USD at the admin's dollar price, paid through the PayPal option that Razorpay Standard
   Checkout shows for a non-INR amount (E15, E16). A foreign card is accepted only as PayPal's own flow accepts it.
   This is the route Razorpay names for an individual (E14). **No route for the US-dollar monthly plan exists under
   this decision**: that is [Finding F1](#findings-for-the-owner), for the owner, not a silent change to the spec.
4. **Refunds** are Razorpay normal refunds, issued through the API the moment a rule calls for one (E6), paid from
   the account balance, failing when it is short (E18). A reserve balance, and how much, is the owner's open choice
   ([F5](#findings-for-the-owner), OQ2). **Fallback** until OQ2 is answered, and if it is "none": a refund refused
   for a low balance is issued again once payments come in (E18), and the admin is alerted at once (author's choice);
   N4's 24 hours then hold only while the balance covers refunds. **What issues it again is not decided here**: the
   map's `billing` has no refund queue, and `risk-001-provider-refund-outside-tx` (an accepted limitation, to be
   closed before Phase 6) settles it, with the call's order against the deciding `db.tx`.
5. **Boundary.** Only `billing`'s adapters (`billing/adapters/razorpay/`, as the module map places adapters) import a
   Razorpay or PayPal library. Every other module sees the app's own types: a payment attempt, a confirmed or failed
   payment, a refund, a mandate, a saved method (`last4`, issuer name). Moving US dollars to another provider later
   adds an adapter inside `billing` and touches no other module.

## Findings for the owner

Gaps between what feature-09 and feature-10 require and what this provider offers; each needs the owner's answer, none changed here.

| # | Gap | Criteria hit | Options for the owner | Blocks |
|---|---|---|---|---|
| F1 | **No US-dollar plan.** An individual's foreign payments go through PayPal (E14); Razorpay documents PayPal for one-time checkout only and lists cards, UPI and e-mandate for its Subscriptions (E16, E17). Whether PayPal itself runs subscriptions for an Indian individual is unclear (E26, E27) | feature-09 AC9, AC10, AC14, AC24, AC25 for a USD user | (a) Register as a sole proprietorship (two of Udyam, GST, Shop & Establishment, IEC, postpaid mobile bill, E13) and apply for Razorpay international cards, whose products include Subscriptions (E14): a new ADR; (b) offer the plan only in rupees until then: a spec change; (c) test a second provider for the USD plan (alternatives A3, A4) | The USD plan only; the core launch has no plan |
| F2 | **A renewal still pending on its renewal date.** A UPI debit's result typically comes 24 to 36 hours after it is raised (E32); an eMandate's at once to 2 working days after (E34); a successful card debit takes 36 to 72 hours to reach authorized (E22), perhaps a working day more (E24): about 4 days at worst, longer over a weekend or bank holiday. That is the success path: when a failed card debit is known is open (RQ7 (f)), and is taken here as no later. It may not be raised on the cycle's last day (E32, F7). So a renewal can still be pending up to about 4 days after its renewal date, about 10 if its notice is delivered late and the debit moves to D′ (ADR 0008 Decision 7), and a failure, which pauses the plan (AC23), is known only then. Feature-09 adds the new month when the renewal is confirmed (AC13) and removes the old allowance at the month's end (AC23), and says nothing about the hours between | feature-09 AC13, AC23 | (a) keep the old month's allowance until the renewal is confirmed or fails; (b) start the new month, allowance included, the moment the debit is raised and take it back if the debit fails; (c) leave a gap with no allowance | The plan (INR) |
| F3 | **Registering a mandate costs ₹1, refunded.** Cards and UPI register with an authorisation payment of at least ₹1, auto-refunded (E21). Feature-09 AC18 ("undo cancel") says no payment is taken then | feature-09 AC18 | (a) accept a ₹1 authorisation, refunded, and say so on the screen; (b) register for AC18 with an e-mandate only (an order of ₹0, net banking or debit card, E21), though Razorpay's eMandate FAQ warns of "a ₹1 or ₹2 deduction" refunded in 3-5 bank working days (E34), so (b) may not meet AC18 either; nor AC14's issuer notice with a way to opt out, which eMandate's pages do not show (E34, RQ7 (g)); its debits can run at once (E34), and AC14's 24 hours still hold, because the app raises a debit only after its notice's delivery (Decision 2) | The plan (INR) |
| F4 | **A plan price above ₹15,000 breaks recurring.** UPI Autopay stops at ₹15,000 a debit, and a card debit above ₹15,000 needs the user's authentication each time (E9, E23) | feature-09 AC14, AC24; feature-11 (the admin sets the plan price) | (a) the admin screen refuses a rupee plan price above ₹15,000; (b) allow it, with card-only plans that ask the user each month | No launch: a plan near ₹15,000 is unlikely |
| F6 | **Retries cannot run once a day.** Razorpay does not retry; a failed card debit may be raised again on the same order only "every 36 hours" (E22), and no new debit may be raised on a token before the last one ends (E32). For UPI, only one debit is allowed per frequency cycle (E32): if a failed debit counts, no UPI retry is possible in that month (RQ7 (b)). A successful card debit's status takes 36 to 72 hours, perhaps a working day more (E22, E24); when a failed one's is known is open (RQ7 (f)) and is taken here as the same, so each retry waits 36 hours at best and about 96 hours at worst (longer over a weekend) for the last one's result. Each retry is also raised only 24 hours or more after its own notice is delivered (AC14, Decision 2): the notice, sent once the last result is known, states a debit 40 hours after its send call: 24 hours, plus 14 hours because SES tries an email for at most 14 hours (E35), counted from its accepting the message on our reading (`UNVERIFIED`), plus a 2-hour margin for the lags before SES accepts it: `notifications` handing it to `messaging.send`, and a refused or timed-out submission sent again (0008 Decision 6). A lag L between a result (or the pause) and the next notice's send call cannot make that notice late, as D counts from the call, but **the totals below leave L out**: each L moves its retry's result and every later one L later, so (a)'s three figures grow by L1, L1 + L2 and L1 + L2 + L3, and (b)'s one retry still falls within 3 days only while L1 is under 32 hours; L is neither bounded nor measured (`UNVERIFIED`). The 14 hours and the margin are the author's choice. A notice still takes the late path if those lags pass 2 hours, if SES stops trying and reports a `Transient` bounce that Decision 6 sends again (E35), or as a text to a phone-only account, which has no bound; how often is not measured (`UNVERIFIED`). 0008's "about 10 days" still holds: its T is the send + 3 days, D + 32 hours, and D′ at most D + 5.3 days. Delivered after D − 24 h, a notice voids D, and its replacement, sent up to 3 days after it, states D′ = that send + 4 days (ADR 0008 Decision 7): up to 7 days after the last result. Never delivered, it is 0008's F4 ([findings](0008-findings-and-evidence.md), OQ7). Counted from the pause | feature-09 AC24, AC14 | (a) three retries, each raised 40 hours after its notice's send call, on the date the notice states: results by about 3.2, 6.3 and 9.5 days at best (76, 152 and 228 hours); about 5.7, 11.3 and 17 days at worst with each notice on time (136, 272 and 408 hours); each late notice adds up to about 5.3 days (D′), so 11, 22 and 33 days at worst if all three are late; (b) at most the retries raised within 3 days of the pause: one (raised at 40 hours, result by about 3.2 days at best, 5.7 days at worst); no second fits, as its notice and the 36-hour rule put it at 80 hours or later, even if RQ7 (f) says a failure is known at once; none if the first notice is late, since D′ falls 4 days or more after the pause; (c) no automatic retry: the plan waits for the user (AC25). None meets AC24's spacing; for UPI, (c) unless RQ7 (b) allows a retry in the cycle | The plan (INR) |
| F7 | **The renewal day and the mandate's cycle.** A debit must not be raised on a cycle's last day, with a business day's buffer before the cycle resets (E32). Raised before day D, a renewal's request may fall on the previous cycle's last day; raised on day D, a UPI debit runs on D+1 or D+2 every month (E23) and its result is known from about D+1 (E32), a card's success up to about D+4 (F2). If the cycle is the calendar month, a renewal on a month's last day, which AC11 gives a plan started on the 29th to 31st, cannot be raised on that day at all (RQ7 (a)) | feature-09 AC11, AC13, AC14 | (a) if RQ7 says the cycle runs from registration: raise on day D and accept F2's gap; (b) if by calendar month: renew plans with a day D of 28 or later on an earlier day (a change to AC11), or by card only, if RQ7 (c) says cards have no such rule | The plan (INR) |
| F5 | **A refund can fail, and the reserve balance is the owner's.** Razorpay pays refunds from the account balance and a refund fails when it is short (E18); a reserve balance the owner adds becomes the account's negative limit (E19). PayPal refunds need a PayPal balance (E15), and an Indian PayPal balance is moved to the bank daily (E28, `UNVERIFIED`) | feature-10 AC20, AC32; feature-09 AC22, AC29; N4 | (a) keep a Razorpay reserve balance of an amount the owner picks (OQ2), such as a day's refunds; (b) none: Decision 4's fallback, a refused refund issued again as payments come in, so N4 can be missed while the balance is short; in both, the admin is alerted on any failed refund; (c) the same choice for PayPal once PQ2 is answered | Core launch: N4 is sure only under (a) |

## Open questions to send

Each can be pasted as it stands. The research row is the number in `research/INDEX.md` §What still needs a measurement.

**The owner (before signing up).**
- OQ1 — "Will you sign up to Razorpay as an unregistered individual (PAN, address proof, bank account), or as a
  sole proprietorship with two of: Udyam certificate, GST certificate, Shop & Establishment certificate, Import
  Export Code, postpaid mobile bill? The second makes foreign cards and a dollar plan possible (F1)." (row 31,
  answered 2026-12-23 as "individual / sole prop"; this asks which of the two Razorpay types, E1, E13)
- OQ2 — "Will you keep money in Razorpay's reserve balance so refunds never fail, and how much? With none, a
  refund the balance cannot cover waits for new payments to come in (F5)."

**Razorpay** (rows 36, 38, 40).
- RQ1 — "I am an unregistered individual in India selling AI-made ebooks on my website. Can my account use (a)
  Recurring Payments with cards and UPI Autopay, and (b) PayPal in Standard Checkout, with orders created in USD
  through the Orders API?"
- RQ2 and RQ6 are withdrawn: Razorpay's pages answer them (no fee of its own on PayPal, E15; the mandate webhooks
  and the token cancel and delete calls, E31, E33). Their numbers are not reused.
- RQ3 — "What is your fee for recurring UPI payments, and for a domestic Amex, Diners or corporate card?"
- RQ4 — "How long does a normal refund take to reach the customer? One page says 5–7 working days, another 3–5
  working days and then 5–7 at the bank (E6, E7). How long for a refund of a PayPal payment?"
- RQ5 — "Which purpose code fits an ebook sold online, and do I need one when foreign buyers pay only through PayPal?"
- RQ7 — "For Recurring Payments on a monthly mandate: (a) does the frequency cycle run from the registration date or
  by calendar month, and how for a registration on the 29th to 31st? (b) For UPI, does a failed debit use up the
  cycle's one debit, so no retry is possible in that cycle? (c) Do the last-day rule and the one-debit rule apply to
  cards? (d) Below ₹15,000, is a card debited 24 hours after the request or 36 hours after the notice? Your cards FAQ
  says both. (e) May the authorisation transaction be the first month's full price, kept, not ₹1 refunded?
  (f) When does a failed card debit reach its final status: within the 36 to 72 hours your FAQ gives for created to
  authorized, plus the working day your cards page allows, later, or sooner, as your integrate page's "For Cards and
  eMandate, it is typically faster" suggests? May we re-initiate on the same order 36 hours after the last attempt
  while its status is still created, or must we wait for `payment.failed`? (g) Does an eMandate debit get the bank's
  own pre-debit notice, with a way to opt out, as cards and UPI do?"

**PayPal** (row 33).
- PQ1 — "What does an Indian account pay today to receive a USD commercial payment from abroad, and to convert it
  to rupees? Your fee page is dated 28 March 2024 and lists 4.40% + 0.30 USD and a 3.0% spread (E25)."
- PQ2 — "My balance is moved to my bank account every day. When I refund a buyer and my balance is zero, where does
  the refund come from, can it fail, and how long does the buyer wait?"
- PQ3 — "Can a buyer outside India pay by card without a PayPal account, and in which countries?"
- PQ4 (only if the owner picks F1 (c)) — "Can an Indian individual's account take subscriptions, or charges started
  by the seller, from buyers outside India?"

**An accountant** (row 39, and `payments-india` §Open questions). This ADR gives no tax advice.
- AQ1 — "Selling ebooks online as an individual, in India in rupees and abroad in dollars through PayPal: must I
  register for GST, what rate applies, how are the foreign sales treated, and can I claim the GST on the gateway's fees?"
- AQ2 — "Do sales to consumers in other countries make me register for tax there, for example for VAT on digital
  services in the EU?" (an answer of yes is a trigger to reopen alternative A4)

**A lawyer** (row 41). LQ1 — "Are prepaid credits, usable only for my own ebooks, a closed-system prepaid
instrument, and may unused credits expire or be given up when an account is deleted?"

Research rows 31–38, where each ended: 31 answered by the owner (OQ1 narrows it); 32 and 35 not needed now (Stripe
rejected, A1); 33 answered from PayPal's page, dated 2024 (E25), still to confirm (PQ1); 34 needs one live foreign
payment after sign-up (follow-up below); 36 and 38 are RQ3; 37 is not needed: EMI is not offered.

## Alternatives rejected

| # | Alternative | Why rejected | What would change our mind |
|---|---|---|---|
| A1 | Stripe for cards, in India and abroad | Invite only in India (E11); individuals for domestic payments only (E12); no UPI or net banking for Indian sellers (E3), so a second provider is needed for UPI anyway | A Stripe invitation **and** a registered sole proprietorship or company |
| A2 | Razorpay international cards for foreign buyers | Razorpay lists foreign cards under registered businesses and tells individuals to use PayPal (E14). It would be the best route: 3% + GST + FX with no fixed fee (E8), one checkout, Subscriptions abroad included (E14) | The owner signs up as a sole proprietorship (OQ1) and the banks approve international cards: a new ADR, which also closes F1 |
| A3 | PayPal integrated directly (its own checkout and subscriptions), not through Razorpay | A second integration, webhook and refund path for the same money; recurring billing for Indian merchants is unclear: PayPal's India page includes subscriptions without naming who may use them (E26), and Chargebee names only Razorpay and Stripe for recurring in India (E27) | PayPal answers PQ4 yes, in writing, and the owner wants the dollar plan before registering (F1 (c)) |
| A4 | A merchant of record for foreign sales (Dodo Payments, Paddle) | Not in Phase 1 research, so no claim about it was checked by a second party. A second integration. Costs no less on small sales: Dodo lists 4% + 40¢, +1.5% for cards outside the US, +0.5% for subscriptions, $1 per refund and $30 per dispute (E29); Paddle lists 5% + 50¢ and custom pricing under $10 (E30). Its gain is real: it is the seller of record and handles foreign sales tax (E29, E30) | The accountant answers AQ2 yes; or the PayPal route fails PQ2 or RQ1; or the owner picks F1 (c) and PayPal cannot do it |
| A5 | Razorpay Subscriptions for the rupee plan, instead of Recurring Payments | Razorpay schedules the debits and its own retries, once a day for three days (E9). The app could not put its own 24-hour notice before each retry (feature-09 AC14, AC24) or restart the month on the day a paused plan is paid (AC25). Not a reason: card debits start 36 hours before the debit date (E17), as they do under Recurring Payments (E22), and neither documents month-end dates (AC11, RQ7 (a)) | Razorpay lets the merchant set each charge date and turn its retries off |
| A6 | Instant refunds for every refund | ₹7.99 to ₹14.99 each (E7). The spec asks that a refund be issued at once and that the user be told the bank's time (R40), which a normal refund meets at no cost (E6) | The owner wants money back within minutes, or users complain about the wait |

No other Indian gateway is weighed: none was researched in Phase 1, and the author would not choose an unread one.

## Spec fit

Every criterion of feature-09, and the refund criteria of feature-10, against Decision 2 (INR) and 3 (USD). "App" means
the provider plays no part. A gap is a [finding](#findings-for-the-owner); a risk is a fact not yet read or tried.

| Criteria | What the provider must do | INR (Razorpay) | USD (PayPal via Razorpay) |
|---|---|---|---|
| 09 AC1, AC8, AC12, AC15, AC16 | Nothing: prices on display, the ledger, the plan page | App | App |
| 09 AC2, AC3 | Charge in rupees or in dollars by the billing country | Meets (E2) | Meets if an individual may create USD orders: risk, RQ1 (E16) |
| 09 AC4 | Charge exactly the amount shown | Meets: the server sets the order's amount (E4) | Meets, same; the buyer's own conversion in PayPal is the buyer's (E16) |
| 09 AC5, AC7 | Say when a one-time payment is confirmed | Meets: one successful payment per order, webhooks (E4) | Meets, same orders; risk RQ1 |
| 09 AC6 | A receipt | App: the app sends its own | App |
| 09 AC9 | One plan in the user's currency | Meets | **Gap F1** |
| 09 AC10 | Register a mandate with authentication before the first payment | Meets if the authorisation may carry the first price and be kept (E10, E21): risk RQ7 (e) | **Gap F1** |
| 09 AC11 | Renew on day D, or the month's last day | **Gap F7**: no debit raised on a cycle's last day (E32); how the cycle is counted is RQ7 (a) | Gap F1 |
| 09 AC13 | Confirm the renewal | Meets; **gap F2** for the hours it is pending | Gap F1 |
| 09 AC14 | 24-hour notices; debit no earlier; the issuer's notice with a way to opt out | The app's 24 hours hold for every method: a debit is raised only once its notice's delivery is reported 24 hours or more before the date it states (Decision 2, ADR 0008 Decision 7), and none runs before it is raised, so an eMandate's at-once debit (E34) or a card's 24 hours after the request (E22) cannot break it. The issuer's notice: cards **meet** it, the bank's notice sent "immediately", the debit 36 hours after, unless the customer pauses or cancels (E22); UPI **meets** it, 24 hours before, "allowing them the option to pause or cancel" (E23); eMandate, used only under F3 (b), is a **gap**: its own pages show no issuer notice (E34), though the integrate page's paragraph, naming no method, says "Razorpay first sends a Pre-Debit Notification (PDN) to the customer through the issuing bank", "RBI-mandated", and gives 24 hours "For UPI" only (E32, E34), so it may cover eMandate: RQ7 (g) asks. An undelivered app notice is 0008's F4 | Gap F1 |
| 09 AC17, AC26, AC28 | Cancel a mandate at once | Meets in the app's own tables at once (the module map's `closeAccount` and `cancelPlan`); at the provider a card token is deleted and a UPI token cancelled by API, the UPI one through `cancellation_initiated`, "not a final state" (E31, E33) | Gap F1 |
| 09 AC18 | Register again with no payment | Partly: ₹1, refunded (**gap F3**) | Gap F1 |
| 09 AC19 | Charge each subscriber their own price | Meets: the app sets each debit's amount (E20), which "must not exceed the `max_amount` set at mandate registration" (E32), so each mandate is registered with a `max_amount` of at least that subscriber's price | Gap F1 |
| 09 AC20 | Say a payment failed, with the reason | Meets: failed-payment webhooks carry `error_code` and `error_reason` (E32) | Same; PayPal's reason, risk |
| 09 AC21 | Pending payments; pay again meanwhile | Meets: each attempt is its own order (E4), so the app maps one purchase to many orders | Same |
| 09 AC22, AC29 | Refund a later payment at once | Meets, from the balance (E18, F5); the fee is not returned (E6). A second payment on an order already paid is never captured: Razorpay auto-refunds it, triggered "Immediately", "always processed at normal speed", no fee kept (E18), so it reaches the user no sooner than `billing`'s own normal refund; `billing` must not refund it again (its `captured` is `false`) and still tells the user (AC22). One on another order `billing` refunds | Risk: PayPal balance (F5, PQ2) |
| 09 AC23 | Learn of a failed debit or a mandate withdrawn | Meets, but the pause starts only when a failure is known (F2): a card debit's success takes 36 to 72 hours, perhaps a working day more (E22, E24); when a failure is known is open, RQ7 (f). A mandate cancelled or paused by the user sends `token.cancelled` or `token.paused`; a UPI mandate cancelled after the bank's notice also sends `payment.failed` (UPI tokens page, E33; not stated for cards or eMandate) | Gap F1 |
| 09 AC24 | Retry once a day, up to 3, each after a notice | **Gap F6**: a card retry no sooner than 36 hours after the last (E22), nor before its own notice is delivered 24 hours ahead (Decision 2); UPI one debit per cycle (E32) | Gap F1 |
| 09 AC25 | A new mandate on paying a paused plan | Meets: a new authorisation transaction, new token (E21); its amount is risk RQ7 (e). A retry still pending when the user pays (up to about 4 days on a card's success path, F6) may succeed later: AC22 refunds it | Gap F1 |
| 09 AC27 | Show only last four digits and issuer | Meets: the token holds `last4` and `issuer` (E31); one-time payments save no card (author's choice) | Nothing saved |
| 10 AC20, AC32 | Issue a per-book refund at once, within 24 hours | Meets under F5 (a), a reserve balance (E19); under (b), only while the balance covers it | Risk F5, PQ2 |
| 10 AC22 | Tell the bank's time for a refund | Up to 12 working days (E6); RQ4 asks why another page says 5–7 | Unknown: RQ4, PQ2 |
| 10 AC21, AC23, AC24, AC29, AC31 | Nothing beyond the refund above: credits that never expire, rewrite credits kept, the refunded book, a failed order, a fix during deletion | App | App |

## Consequences

**Accepted costs** (published prices, not measured; arithmetic in E5 and E25)
- Rupees: 2% + 18% GST on the fee, ₹0.47 of a ₹20 book; new accounts may get 0% for 90 days, GST still due (E5).
- Dollars: PayPal keeps about **36% of a $1 book**, 13% of a $5 pack and 10% of a $10 one, because of its 0.30 USD
  fixed fee (E25); Razorpay adds none (E15). The admin's dollar prices (F11) and `p4-11` must allow for it.
- A refund keeps the original fee (E6). Any reserve balance is the owner's money, set aside (F5, OQ2).
- Foreign money settles in rupees into a PayPal wallet, not with Razorpay's own settlements (E15).

**Constraints this imposes**
- No module but `billing`'s adapters imports a provider library or sees a provider type (`factory/standards/design-principles.md`).
- One provider order per payment attempt; the app's purchase, not the provider's order, is the unit of AC21 and AC22.
- The app owns the plan's calendar, notices and retries; no card may turn on Razorpay Subscriptions or its retries.
- No card may build the plan's renewals or retries until RQ7, F6 and F7 are answered; then within Decision 2's rules.
- No card may plan the US-dollar monthly plan until F1 is answered. The core launch (per book, packs) does not need it.
- PayPal shows only in live mode (E15): no PayPal payment can be tried in Razorpay's test mode.

**Follow-ups** (not yet carded; the coordinator files them)
- Module map, carded on `p4-01-module-map.m6-gathered`: the stale `payments` Gaps line; UPI `cancellation_initiated`
  not done (E33); `handleProviderEvent` leaves a same-order duplicate to Razorpay's auto-refund (09 AC22 row).
- `risk-001-provider-refund-outside-tx`: what issues a refused refund again (Decision 4).
- `p4-11` cost model: the fees above, per tier and per currency.
- A test card once the owner has an account, in Razorpay test mode for the flows only, as its test credentials allow:
  one rupee payment, a card mandate, a renewal, a retry, a refund, a token cancel. It times nothing, and UPI Autopay
  needs a live account (E32); debit times come from the first live renewals. Then one live dollar payment and its
  refund (row 34, PQ2).
- The owner sends OQ1–LQ1; the answers to OQ1, RQ1 and PQ2 can supersede this ADR.

**Open risks** (risky assumptions with no prototype: this card may open no account)
- An unregistered individual may use Recurring Payments and create USD orders paid by PayPal (RQ1).
- A PayPal refund can be issued at once though the balance is moved to the bank daily (PQ2, E28).
- PayPal's fees are still those of its page dated 28 March 2024 (PQ1).
- Debits run and report as Decision 2 quotes (E22-E24, E32, E34), and a failed card debit is known no later than a
  successful one (RQ7 (f)); only the first live renewals can time them, not test mode (E32).

## Context

- **The seller is an individual** (owner, 2026-12-23). Razorpay accepts unregistered individuals (E1, E13) and tells
  them to take foreign payments through PayPal (E14). Stripe serves individuals in India for domestic payments only,
  and only by invitation (E11, E12).
- **The spec needs:** rupees in India and dollars elsewhere, the exact price shown (R8, feature-09 AC1–AC4); one-time
  per-book and pack payments; a monthly plan under RBI's e-mandate rules, with the app's own 24-hour notice before
  every debit and retry (C7, AC14, AC24); refunds issued at once, within 24 hours (N4, R40); card numbers never
  stored, last four digits only (AC27, E31).
- **RBI:** a recurring payment needs a mandate registered with extra authentication, a notice 24 hours before each
  debit, and authentication of each debit above ₹15,000 (E9). Razorpay says these apply to domestic cards only (E17);
  feature-09 Q13 applies the app's notice to every plan anyway.
- **Core first** (owner, 2026-12-23): the first launch is order, pay, download. The plan is not in it, so F1 does not
  hold up the launch; F5 does.
- **Later ADRs and the map (proposed; re-read 2026-12-25) are followed:** a debit waits for its notice's delivery
  report, a late one moving it to D′ (0008 Decision 7, F4, OQ7); `billing.closeAccount` cancels plan and mandates in
  the deletion's confirmation; a later payment for a paid purchase is refunded; events are de-duplicated by event id;
  a refund call outside the deciding `db.tx` is `risk-001`. 0001 follows them in Decisions 1, 2, 4, 5, F6 and AC14.
- **Nothing was measured.** No account may be opened by this card (its Out of scope), so every fee below is a published
  term, and every behaviour a vendor's statement. The prototype is the test card in Follow-ups; debit times are read live only (E32).

## Evidence

Rows E1–E13 are Phase 1 claims (`research/payments-india.md`, sources read 2026-12-19 or 2026-12-20; verdicts in
`research/verification-payments-india.md`). Rows from E14 were read by this card on 2026-12-23 to 2026-12-25 and have **not** been
checked by a second party; a row marked `UNVERIFIED` was not read on its own page. **No fee, limit or time below
was measured**: each is a published term, `UNVERIFIED` as a measurement until the test card in Follow-ups or the
first live payment reads it (see [Revisit when](#revisit-when)).

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Razorpay accepts unregistered individuals; papers: PAN, address proof, bank account | `payments-india` C1.2, C3.1 (CONFIRMED): https://razorpay.com/docs/payments/business-types-kyc-documents.md | 2026-12-19 |
| E2 | Razorpay domestic: 2% + GST, UPI included; no set-up or yearly fee | C2.1 (CONFIRMED): https://razorpay.com/pricing/ | 2026-12-19 |
| E3 | Stripe offers no UPI or net banking to Indian sellers | C1.5 (CONFIRMED): https://support.stripe.com/questions/supported-payment-methods-currencies-and-businesses-for-stripe-accounts-in-india | 2026-12-19 |
| E4 | Razorpay binds one successful payment to an order | C8.2 (CONFIRMED): https://razorpay.com/docs/payments/orders.md | 2026-12-19 |
| E5 | 2% of ₹20 = ₹0.40; GST 18% of that = ₹0.072; total ₹0.47. Promotion: 0% for 90 days or ₹5 lakh, GST on the standard fee still due | Calc from C2.1, C2.7 (CONFIRMED); promotion C2.2 (CONFIRMED): https://razorpay.com/blog/razorpay-payment-gateway-pricing-explained/ | 2026-12-20 |
| E6 | Normal refund: no charge, fee and GST kept; 3–5 working days, then 5–7 at the bank; not after 6 months | C6.1 (CONFIRMED): https://razorpay.com/docs/payments/refunds/normal.md | 2026-12-19 |
| E7 | Instant refunds ₹7.99 / ₹11.99 / ₹14.99. Razorpay's refunds page now says normal refunds take 5–7 working days | C6.2 (CONFIRMED): https://razorpay.com/pricing/ · https://razorpay.com/docs/payments/refunds.md (read 2026-12-23) | 2026-12-23 |
| E8 | Razorpay international cards: 3% + GST, plus FX charges with no stated rate | C2.3 (CONFIRMED): https://razorpay.com/blog/razorpay-payment-gateway-pricing-explained/ | 2026-12-20 |
| E9 | RBI: mandate with AFA; 24-hour notice; AFA above ₹15,000. Razorpay Subscriptions retries T+1 to T+3; recurring UPI to ₹15,000 | C4.1–C4.3, C5.1 (CONFIRMED), C5.5 (PARTIAL; the ₹15,000 limit holds): https://www.rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=13374 · https://razorpay.com/docs/payments/subscriptions/payment-retries.md | 2026-12-19 |
| E10 | The first payment's AFA may be combined with registration | C4.3 (CONFIRMED): RBI page above | 2026-12-19 |
| E11 | Stripe is invite only in India | C1.1 (CONFIRMED): https://docs.stripe.com/india-accept-international-payments.md | 2026-12-19 |
| E12 | Stripe: individuals for domestic payments only | C3.7 (CONFIRMED): https://support.stripe.com/questions/how-can-i-open-a-stripe-account-in-india | 2026-12-19 |
| E13 | Razorpay sole proprietorship: two of Udyam, GST, Shop & Establishment, IEC, postpaid mobile bill | C3.2 (CONFIRMED): https://razorpay.com/docs/payments/business-types-kyc-documents.md | 2026-12-19 |
| E14 | "If you are an individual, such as a freelancer, you must integrate PayPal"; cards from foreign banks are listed for "an eligible registered business"; Subscriptions supports international payments | C1.3 (PARTIAL, safe form) and https://razorpay.com/docs/payments/international-payments.md | 2026-12-23 |
| E15 | PayPal via Razorpay: paid into the PayPal wallet, settled in INR; "Ensure you have sufficient balance in your PayPal account before you initiate a refund"; Standard Checkout only; visible only in live mode; "No additional charges: PayPal defines the rates for transactions" (re-read 2026-12-25) | https://razorpay.com/docs/payments/payment-methods/wallets/paypal.md | 2026-12-25 |
| E16 | PayPal "will be shown on your checkout only if the purchasing currency is other than Indian Rupee (INR)"; no mention of recurring; whether USD orders can be created is not stated | same page | 2026-12-23 |
| E17 | Subscriptions methods: cards, UPI, e-mandate; ₹5 auto-refunded authorisation; card debit started 36 hours before the debit date; RBI rules "apply only to domestic cards" | https://razorpay.com/docs/payments/subscriptions/faqs.md | 2026-12-23 |
| E18 | Refunds come from the balance; with too little, "The refund fails since you do not have a sufficient available balance"; then "initiate the refund once you receive further payments" or add funds; Razorpay auto-refunds "duplicate payments on an already paid order"; auto-refunds page: "Duplicate payment on an order that is already in the `paid` state": "Immediately"; "Auto-refunds are always processed at normal speed"; "An auto-refunded payment was never captured"; "no processing fee is deducted" | https://razorpay.com/docs/payments/dashboard/account-settings/balances.md · https://razorpay.com/docs/payments/refunds/faqs.md · https://razorpay.com/docs/payments/refunds/auto-refunds.md | 2026-12-25 |
| E19 | "The amount you add as the reserve balance becomes the maximum negative limit for your account" | balances page above | 2026-12-25 |
| E20 | Recurring Payments: "You decide when to charge each payment"; cards, UPI Autopay, e-mandate, Paper NACH | https://razorpay.com/docs/payments/recurring-payments.md | 2026-12-23 |
| E21 | "The amount field is the first payment charge: ₹1 (100 paise) for UPI and Cards, ₹0 for eMandate"; "The minimum amount is ₹1 for UPI and Cards"; "auto-refunded … after the auto-capture window" unless capture is set to manual; `token.confirmed` webhook | https://razorpay.com/docs/payments/recurring-payments/overview/integrate.md | 2026-12-23 |
| E22 | Cards: "Raise the debit request 36 hours in advance"; "The amount will be debited 36 hours after the notification"; below ₹15,000 "the TAT is 24 hours after raising the debit request, subject to the customer not pausing or cancelling the mandate", the bank's notice sent "immediately"; "Payment re-tries are not automated"; re-initiate "for the same order id, repeatedly, every 36 hours"; created to authorized: "In the case of cards, the status update takes 36 to 72 hours" (a charge that succeeds; no time is given for one that fails) | https://razorpay.com/docs/payments/recurring-payments/cards/faqs.md | 2026-12-25 |
| E23 | UPI: notice 24 hours before, "allowing them the option to pause or cancel the e-mandate"; "subsequent charges are initiated **25 hours after the Pre Debit notification**"; ₹15,000 maximum; "do not create subsequent payments on the last day of the cycle"; customers can cancel a mandate in their UPI app; merchants cancel then delete it | https://razorpay.com/docs/payments/recurring-payments/upi/faqs.md | 2026-12-25 |
| E24 | A card's subsequent payment "may take 1 working day for confirmation" | https://razorpay.com/docs/payments/recurring-payments/cards.md | 2026-12-25 |
| E25 | PayPal India: 4.40% + 0.30 USD per USD payment from abroad; 3.0% conversion spread; fees not returned on refund; page "Last Updated: 28, March 2024". Calc, our reading that the spread applies when it settles in INR: $1 → 0.044 + 0.30 = 0.344, 3% of 0.656 = 0.020, kept 0.636 (36% lost); $5 → 0.52 + 0.134, kept 4.346 (13%); $10 → 0.74 + 0.278, kept 8.982 (10%). `UNVERIFIED` as today's price: PQ1 | https://pep.paypal.com/in/webapps/mpp/merchant-fees (www.paypal.com refused an automated read) | 2026-12-23 |
| E26 | PayPal India: "Subscription payments are included with PayPal Checkout"; no eligibility stated | https://pep.paypal.com/in/business/accept-payments/checkout/recurring | 2026-12-23 |
| E27 | Chargebee: "The gateways that are supported for recurring businesses in India are Razorpay and Stripe", put down to RBI | https://www.chargebee.com/docs/payments/2.0/kb/billing/how-to-set-up-paypal-as-an-indian-business | 2026-12-23 |
| E28 | `UNVERIFIED`: PayPal moves an Indian account's balance to the bank every day. Seen in a search result quoting PayPal's help page; the page refused an automated read | https://paypal.com/in/cshelp/article/HELP394 | 2026-12-23 |
| E29 | Dodo Payments: 4% + 40¢; +1.5% outside the US; +0.5% subscriptions; $1 per refund; $30 per dispute; handles VAT, GST and sales tax; "you don't need a Registered Company" | https://dodopayments.com/pricing · https://dodopayments.com/blogs/merchant-of-record-for-individuals | 2026-12-23 |
| E30 | Paddle: 5% + 50¢; under $10, contact Paddle; files sales tax as merchant of record | https://www.paddle.com/pricing | 2026-12-23 |
| E31 | Razorpay card token: `last4`, "Last 4 digits of the card"; `issuer`, "Name of the card-issuing bank"; "Delete Tokens": `DELETE /customers/:customer_id/tokens/:token_id` (2026-12-25). RBI: only issuers and networks store card numbers | https://razorpay.com/docs/api/payments/recurring-payments/cards/tokens.md · C4.4 (CONFIRMED) | 2026-12-25 |
| E32 | "Avoid creating a debit on the last day of the mandate's frequency cycle"; "at least one business day of buffer before the cycle resets"; example "last day of the month for a monthly mandate"; "For UPI, NPCI enforces this strictly. Only one debit per frequency cycle is allowed"; UPI debit "typically arrives 24 to 36 hours after you trigger the payment", and "For Cards and eMandate, it is typically faster", which the cards FAQ's 36 to 72 hours does not bear out (RQ7 (f)); "Avoid creating another debit for the same token until you have received a terminal status"; failed payments carry `error_code` and `error_reason`; a debit's amount "must not exceed the `max_amount` set at mandate registration"; UPI "T + 25h: Debit executed"; "Test mode does not enforce the 24-hour Pre-Debit Notification window for UPI", "Do not benchmark your end-to-end debit timing using test mode", and "UPI Autopay end-to-end testing requires a live merchant account". How the cycle is counted is not stated | https://razorpay.com/docs/payments/recurring-payments/overview/integrate.md | 2026-12-25 |
| E33 | Webhooks: "the same webhook event multiple times" is "expected"; `x-razorpay-event-id` "is unique per event"; `token.cancelled` (eMandate, UPI, card), `token.paused` "by your customer" (UPI, card). UPI tokens: `PUT /customers/:customer_id/tokens/:token_id/cancel`; "Do not treat `cancellation_initiated` as a final state"; a user who cancels after the bank's notice sends "both the `token.cancelled` and the `payment.failed` webhooks" | https://razorpay.com/docs/api/payments/recurring-payments/webhooks.md · https://razorpay.com/docs/api/payments/recurring-payments/upi/tokens.md | 2026-12-25 |
| E34 | eMandate: "a ₹1 or ₹2 deduction during the authorisation transaction", "refunded to your customer in 3-5 bank working days"; a later debit "can take up to 2 working days" to authorize: ICICI "Real-time", NPCI eNACH, Axis, HDFC and SBI "T+2 working days"; no issuer pre-debit notice is mentioned on the FAQ or the eMandate integration page. The integrate page (E32), naming no method: "When you trigger a debit, Razorpay first sends a **Pre-Debit Notification (PDN)** to the customer through the issuing bank. This is an RBI-mandated notification"; "For UPI, this must be sent at least 24 hours before the actual debit": it may cover eMandate (RQ7 (g)) | https://razorpay.com/docs/payments/recurring-payments/emandate/faqs.md · https://razorpay.com/docs/payments/recurring-payments/emandate/integrate.md | 2026-12-25 |
| E35 | SES "Maximum delivery duration": "a time limit for SES to attempt email delivery", "in seconds ranging from 300 and up to 50,400"; "shorter than the SES default of 14 hours". API: `MaxDeliverySeconds`, "The maximum amount of time, in seconds, that Amazon SES API v2 will attempt delivery of email", "less than or equal to 50400 seconds (840 minutes)"; when it is counted from is not stated. On a soft bounce SES "attempts to redeliver the email for a certain period of time. At the end of that period of time, if SES still can't deliver the email, it stops trying", and notifies "soft bounces that it stopped trying to deliver", bounce type `Transient` | https://docs.aws.amazon.com/ses/latest/dg/creating-configuration-sets.md · https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_DeliveryOptions.html · https://docs.aws.amazon.com/ses/latest/dg/notification-contents.html | 2026-12-25 |

## Revisit when

- The owner registers a sole proprietorship or company (OQ1): a new ADR moves foreign cards and the dollar plan to A2.
- Razorpay answers RQ1 no for either part, or PayPal answers PQ2 that a refund can fail or wait on the balance: reopen A3, A4.
- The accountant answers AQ2 yes: reopen A4.
- Stripe sends an invitation while the seller is registered: reopen A1.
- In any month, provider fees exceed 15% of dollar revenue, read from settled amounts: reopen A2 and A4.
- The first live dollar payment settles (row 34), or PayPal's fee page shows a date after 28 March 2024: recompute E25.
- A refund fails in production for a low balance: put OQ2 to the owner again, or reopen A6.
- The test card shows a fee or refund time other than E2, E5 or E6, or the first live renewals and retries a debit
  or status time other than E22-E24 or E34 (never test mode: E32): supersede this ADR if the decision no longer
  holds, else correct the numbers in a new one, with F2, F6 and F7 recomputed.
- Razorpay answers RQ7, or the owner F6 or F7: set the renewal and retry days here while proposed, else in a new ADR.
- Live notices often take F6's late path (a text, an email past its margin or sent again), or E35 changes: reset F6's slack.
