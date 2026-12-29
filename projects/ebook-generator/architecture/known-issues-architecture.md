# Known issues — architecture

> Medium and Low review findings on architecture documents, kept here instead of as cards
> (`factory/standards/review-loop.md` §Follow-up cards, rule of `p0f-55`). Read when the code for
> the named module is planned (Phase 5) or built (Phase 6). Each entry keeps its source and is
> copied unchanged from the verdict. At 293 lines, too full for the next record: new entries go to
> [known-issues-architecture-part2.md](known-issues-architecture-part2.md) (from `p6-f02-map-sync-2`, 2026-12-29).

## INDEX
1. [risk-001…m1 round 2, findings 2-5](#risk-001m1-round-2-findings-2-5) — `billing`: refund close: race, refused PATCH, two stale pointers
2. [risk-001…f1-close-note-intent round 1, findings 1-2](#risk-001f1-close-note-intent-round-1-findings-1-2) — `billing`: close's first read failure; p4-06 AC9 job list
3. [p4-11-cost-model round 1, findings 2-7](#p4-11-cost-model-round-1-findings-2-7) — `metering`, `catalog`: cost model: a false loss sentence, off-peak share, render count, rounding, PayPal share, loop texts (all addressed in the round-1 fix)
4. [p4-11-cost-model round 2, findings 1-3](#p4-11-cost-model-round-2-findings-1-3) — `metering`, `catalog`: cost model: "+25% floor" unsupported (I5 not monotonic), render ×2.33 at +25%, stale pre-flight rows
5. [p4-12-architecture-gate round 1, findings 2-9](#p4-12-architecture-gate-round-1-findings-2-9) — none (gate packet; read by the owner and Phase 5 seeding): G12 and G8 understated, the lists Phase 5 loads, stale HANDOFF lines, counts and card lists
6. [p4-12-architecture-gate round 2, findings 1-2](#p4-12-architecture-gate-round-2-findings-1-2) — `layout` (gate packet): page fit beyond ±25% bias untested; a stale list count
7. [p4-01-module-map.m11-gathered round 2, findings 1-2](#p4-01-module-mapm11-gathered-round-2-findings-1-2) — none (a check on a done card): check_m11's header comment and AC1/AC4 overclaim
8. [risk-001…m1 round 1, findings 2-5](#risk-001m1-round-1-findings-2-5) — `billing`: errors.md's 6-month 400 row lost; `owner-fix` on a `pending` read; p4-06 AC9 list; the age mark's 14 days
9. [p5-10-pre-build-coordinator-edits round 1, findings 2-9](#p5-10-pre-build-coordinator-edits-round-1-findings-2-9) — `billing`, `orders`, `admin`, `catalog`, `generation`, `layout`, `book-model`, `validator`, `writer`, `languages`, `metering`, `messaging`, `accounts`, `notifications`, `images`, `library`, `app`, `blob-store`, `jobs`: surface takes sides on two open entries; the surface file loaded by no card; not-applied items with no carrier; f05-11 AC5's earlier groups; R's owning modules; Lows: a wrong pointer, small omissions, an elided section name
10. [p5-10-pre-build-coordinator-edits round 2, findings 1-4](#p5-10-pre-build-coordinator-edits-round-2-findings-1-4) — `images`, `generation`, `validator`, `jobs`, `render`, `writer`, `catalog`, `metering`, `book-model`, `layout`, `messaging`, `account-closure`, `accounts`, `notifications`, `billing`, `library`, `orders`, `admin`, `app`, `blob-store`, `languages`: the ADR and ai-cost lists missing from the card's record; titles and topics in queued `messaging.send` entries after erasure; §9's tags narrower than the surface; Low: a non-plan row in SIGN-OFF §6
11. [p6-f02-map-sync: interfaces the test cards assumed that the map changes](#p6-f02-map-sync-interfaces-the-test-cards-assumed-that-the-map-changes) — `orders`, `catalog`, `billing`, `jobs`, `generation`: what `p6-f02-03`, `p6-f02-04`, `p6-f02-11` and `p6-f02-14` change, and the shape to use instead
12. [p6-f02-map-sync round 1, findings 5-7, 10-12](#p6-f02-map-sync-round-1-findings-5-7-10-12) — `billing`, `accounts`, `messaging`, `generation`, `metering`, `ai-text`, `orders`: the real payment adapter's injection, `on` and factories for the other publishers, `record`'s `at` type, `AiText` type, rule 10's loader, ADR 0009 still proposed
13. [p6-f02-map-sync round 2, findings 1-4](#p6-f02-map-sync-round-2-findings-1-4) — `billing`, `messaging`, `account-closure`, `jobs`: the capture-mismatch alert has no words, key or `messaging`; a held capture has no way out on closure; `jobs.lost` has no ADR 0002 row; two stale notes
14. [p6-f02-tooling-adr-and-map-rows round 1, findings 1-4](#p6-f02-tooling-adr-and-map-rows-round-1-findings-1-4) — `app`: ADR 0010 and the map name different `modules:` strings for `test/helpers/`; route glue's definition misses that `page-context.ts` reads the session; stale index counts; `chrome.ts` size and `--headless=new`
15. [p6-f02-adr-0010-pending-runner round 1, findings 3 and 5](#p6-f02-adr-0010-pending-runner-round-1-findings-3-and-5) — `app`: `tsc` does not check `tests/` suites; two bad `tests/PENDING` lines that crash before every bad line is named

## risk-001…m1 round 2, findings 2-5

Source: `board/done/risk-001-provider-refund-outside-tx.m1-gathered.md` §Review, round 2 (2026-12-28,
`reviewer-architecture`, xhigh). Module: `billing` (`provider-calls.md`, `module-map.md`). Its High 1 is
`risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent`; whoever fixes that may settle 2 and 3 too.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | provider-calls.md:188-189, :55-59 | The sentence "First the row goes to `stopped` in its own `db.tx`, so nothing issues it meanwhile" is false for an entry already past its step-2 read. The close reads the payment before and after the PATCH, and that read shows `refund_status`/`amount_refunded`, but the close does not check it. Step 2 now also lets the note win over a refund of ours that is `pending` or `processed`. The window existed before the fix in another form; the fix now says it is closed. | An owner-fix fault clears seconds before the owner's close. A 10-minute sweep entry did its read before the `stopped` commit, and at step 4 its refund is accepted. Its compare-and-set from `owner-fix` then fails because R is now `stopped`. The close commits `refunded-by-owner`, and the owner pays by bank transfer as the screen asks. The user is refunded twice, and the Razorpay refund is recorded nowhere. |
| 3 | Medium | provider-calls.md:187-189, :195-196, :148 | New in the fix: closing a refund now needs the provider to accept the PATCH. Some `owner-fix` answers (an invalid key or secret, "Merchant id not found in authentication") also refuse that PATCH. A refused close leaves the row in `stopped`, which nothing resends, where before it sat in `owner-fix`, which is resent every 10 minutes. The text says "the owner tries again". It does not say the retry is lost, or what happens while the account is unusable. | The owner's keys are revoked. The owner chooses to pay by bank transfer and clicks Close, and the PATCH is refused. R has moved from `owner-fix` (a key fix would be picked up within 10 minutes) to `stopped` (never resent), and no close can commit while the fault lasts. The screen asks for the close before paying, so the user waits until the owner overrides it. If Razorpay closes the account for good, P stays `refund-owed` and listed forever. |
| 4 | Low | provider-calls.md:205 | The heading still says "steps 5-6 added by `risk-001…m1`". Step 7 (:220-225) is also m1's. | A reader tracing step 7 to its card is sent to the wrong range. |
| 5 | Low | module-map.md:273-275 | Gaps records the payment and refund reads as this map's additions to ADR 0001's adapter. It does not record the new `PATCH /v1/payments/:id` notes write, or the `notes` read that every refund step now depends on. | The next ADR 0001 card supersedes the adapter's call list without the notes write. |

**Status after `risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent`** (2026-12-29; the close is now
decided as `closing`, its note written by `billing.refunds` after the commit, provider-calls.md §The owner's call):
- **2 — not settled.** The race is a refund entry whose read precedes the close's commit and whose POST lands after
  it; `closing` stops every later entry but not one already past its read. Still open for Phase 5.
- **3 — settled, but for one tail.** A refused PATCH now leaves the row `closing`, which the sweep reruns every 10
  minutes, so a key fix completes the close with no owner retry; the close itself commits at once, and nothing is
  sent from `closing`, so the owner may pay outside without waiting. Left: an account Razorpay closes for good keeps
  the row `closing` and P `refund-owed`, listed and alerted once at 24 hours (no refund can go through it either).
- **4 — settled.** The walk's heading now reads "steps 5-7 added by `risk-001…m1`, step 8 by …".
- **5 — open**, untouched.

## risk-001…f1-close-note-intent round 1, findings 1-2

Source: `board/done/risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent.md` §Review, round 1 (2026-12-29,
`reviewer-architecture`, high). Module: `billing` (`provider-calls.md`); finding 2 also `p4-06`'s runner.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | provider-calls.md:196, :201-203, :195; against :152, :141, :153; known-issues-architecture.md:28 | New in the fix. The close step "reads the payment (Issuing step 1)". The answer table maps a failure of that read: :152 sends "the same answer to step 1's read" (invalid key or secret, "Merchant id not found") to `owner-fix` with the next attempt, :141 says a timeout or unnamed 5xx "stays `owed`", and :153 sends any unnamed answer to `owner-fix`. The close paragraph's list of failures that leave `closing` (:201-203) names only the PATCH and the read-back, not the first read. So two parts of the text disagree, and only the invariant at :195 ("only ever moves on to `closed-by-owner`") settles it. The status line saying known-issue 3 is "settled" depends on this exact path: revoked keys refuse the GET before any PATCH is sent. | The owner's keys are revoked. Row R is `owner-fix` ("The API key provided is invalid") and payment P is `refund-owed`. The owner closes R, so R goes to `closing`, the screen says to pay outside, and the owner pays by bank transfer. The `:close:` entry's first read gets the same 4xx. A build that follows the table moves R to `owner-fix` with the next attempt (a compare-and-set from the state it read). The sweep then resends the refund every 10 minutes, and "Issue it again" and "Close" are offered again. The next day the keys are fixed, Razorpay accepts the refund, and the user is paid twice. |
| 2 | Low | provider-calls.md:108, :115-118; board/in-progress/p4-06-hosting-jobs.md:42 | provider-calls.md now also lists the job key `:close:<close time>` and `closing` rows in the 10-minute sweep, and still calls these "its AC9 … as listed". p4-06 AC9 has neither. This widens m1 round 1 Low 4 (filed on `…m2-gathered`): AC9 already lacked `:restored:`, `owner-fix` in the sweep and the daily `pending` read. | Whoever builds p4-06 (now in progress) checks the runner against AC9 alone. Nothing in AC9 says the sweep must pick up `closing` rows, which are the only retry path for a close whose PATCH was refused or lost. |

## p4-11-cost-model round 1, findings 2-7

Source: `board/review/p4-11-cost-model.md` §Review, round 1 (2026-12-29, `reviewer-architecture`, high, FAIL on
High 1). Module: none (`cost-model.md`, read by `metering`, `catalog`, admin F11). Line numbers are of the round-1
text. The High 1 fix recomputed every figure, so each of these was addressed in the same commit; they are kept here
as the record.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | cost-model.md:182-183 | "A Hindi course book at ₹21 loses money at peak" is false on the document's own figures: 21 − 0.0236×21 − 18.00 = +₹2.50; at ₹20 still +₹1.53; it loses only hosted (18.00 + 5.74 = ₹23.74). | The sentence motivates OQ3 (b)/(c); an owner could move off one price per tier for a local loss that does not exist. |
| 3 | Low | cost-model.md:93-94, :203 | "Off-peak, which N2 does not allow" overstates: DeepSeek peak is 01:00–04:00 and 06:00–10:00 UTC weekdays only, ~35 of 168 h a week; no time-weighted figure. | A reader takes off-peak as a rare floor; it covers most hours (arrival pattern unmeasured). |
| 4 | Low | cost-model.md:49, :104 | I8's "5/3 = ×1.67" treats ADR 0002's 3 runs as fit renders only; they are 2 fit + 1 contents, so worst case is 6 (×2); 200-page bench understates 300 pages (≈ ₹0.74 vs ₹0.42). | Hosted render line understated up to ~1.8× for Premium; small next to C. |
| 5 | Low | cost-model.md:50, :56, :178, :195-196 | Slips: I9 ₹26.29 not ₹26.27; email ₹0.018 and US code ₹1.77 not restated from ₹92.31; Premium 60% $ is $2.93 by the stated formula; §9 budgets ₹6.28 and ₹3.00 at ₹0.66. | ₹0.01–0.02 or one-cent mismatches against the stated formulas; no conclusion changes. |
| 6 | Low | cost-model.md:184 | The fixed fee alone (32% of $0.93) is set beside ADR 0001's 36%, which is PayPal's whole take. | A reader concludes the fee share fell. |
| 7 | Low | cost-model.md:151 | The phone-route turn omits the book-ready and deletion final texts (L6 notices, ₹0.885, capped ₹325 a day). | Worst day understated by up to ~₹325 (1.3%). |

## p4-11-cost-model round 2, findings 1-3

Source: `board/done/p4-11-cost-model.md` §Review, round 2 (2026-12-29, a fresh `reviewer-architecture`, high, PASS) on
`d6040fb`. Module: none (`cost-model.md`, read by `metering`, `catalog`, admin F11). Read before quoting §3's C column
or §9's budget.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | cost-model.md:46, :66, :71 (and the "→ +25% floor" cells :77-91, :96) | "I5 at +25% is a floor" for b of +34% to +76%, so "reasons 1-2 point up", is as unsupported as the "upper bound" it replaced: the document itself (:99-100) and the CSVs show I5 is not monotonic in b (how-to 120 pages 2.145 at +15%, 2.021 at +25%; workbook-en 60 pages 1.267 at 0%, 1.076 at +25%). Nothing tested shows the value at +76% is at least the value at +25%. | The owner or the p4-12 gate reads §3 as C most likely understating cost and prices on that; the direction for 8 of 16 books is unknown until §10's fit_bias runs. Contained: C is `UNVERIFIED` everywhere and §8 calls each margin "a target". |
| 2 | Low | cost-model.md:49, :115, :206 | I8 says "up to 5 (6 at +25%), plus the contents render" but uses 6 / 3 = ×2 (5 fit + 1). With 9 books costed at +25%, page-fit allows 6 fit + 1 = 7, ×2.33. | Basic hosted render ₹0.58 not ₹0.50; §9's n = 5 budget ₹6.13 not ₹6.21; no §9 count changes; the line is `UNVERIFIED` (M3). |
| 3 | Low | board/review/p4-11-cost-model.md:65-66 | Two pre-flight evidence rows still describe the round-1 document: AC4 "≈ ₹24,147 a day" (now ≈ ₹27,086), AC5 "item 2" (now item 4 via the CSVs). | Someone at the p4-12 gate checks AC5 against the card and finds it does not match cost-model.md §2 I5. |

## p4-12-architecture-gate round 1, findings 2-9

Source: `board/in-progress/p4-12-architecture-gate.md` §Review, round 1 (2026-12-29, a fresh `reviewer-architecture`,
Opus 5.5 xhigh, FAIL on High 1 only) on `218d79d6`. Module: none (`architecture/phase-4-gate.md`, read by the owner at
the gate and by whoever seeds Phase 5). **Read before answering G8 or G12, or seeding Phase 5's `Files to load`.**

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | phase-4-gate.md:38 | G12 omits that Decision 3 leaves f08 AC24/AC28 "Not met as it stands" (ADR 0006:73), the passed-on expired link (OQ3 :142, f08 AC10-11), and streaming's $10.00-22.50/month; "accept" needs a spec change | Owner accepts the window from a one-line summary; the spec amendment is never filed |
| 3 | Medium | phase-4-gate.md:135-136, :139-147 | §7 says a Phase 5 planning card loads three lists; orchestrator.md:55-58 and review-loop.md §Finding every list say every list `find` returns, INDEX first; "Read by" narrows adr/ai-cost/print-files lists further | A Phase 5 seeder leaves `adr/known-issues-adr.md` and the prototype lists out of Files to load |
| 4 | Medium | phase-4-gate.md:34 (with :22) | G8's bold (a) has no source arguing for it; both cited places leave it to the owner | "accept = recommended" turns every small accent heading black on screen too, unweighed against (b) |
| 5 | Low | phase-4-gate.md:40, :58, :59 | HANDOFF lines moved by 2 after this card's own HANDOFF edit: D10 :234 → :236, D9 :64-87 → :66-89, :125 → :127; OQ-D2 is at :139 | Owner checking D10 reads another row |
| 6 | Low | phase-4-gate.md:174 | "25 parent-to-fix links" is 15 by the split tables (all in done/) | A recount gets 15 |
| 7 | Low | phase-4-gate.md:154 | `p0f-55-lean-review.f1-load-every-list` already done (a3757a9d); its fix card `.f1-tag-check-selftest` in todo/ is missing | Open-card list misses one card |
| 8 | Low | phase-4-gate.md:79 | p4-08 row drops Premium Hindi picture book ₹6.01 (ai-cost README:27) | Reads as Hindi measured at ₹62 only |
| 9 | Low | phase-4-gate.md:45-46 | The named grep also finds `p0f-55…f1-load-every-list`'s owner-delegated choices; not in D1-D10 though D10 (factory) is | "Accept all" leaves them unreviewed |

## p4-12-architecture-gate round 2, findings 1-2

Source: `board/review/p4-12-architecture-gate.md` §Review, round 2 (2026-12-29, a fresh `reviewer-architecture`,
Opus 5.5 xhigh, PASS) on `0a1b99da`. Module: none (`architecture/phase-4-gate.md`; finding 1 matters to `layout`'s fit loop).
**Read before planning `layout`'s fit loop or answering G3.**

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | phase-4-gate.md:93-94 (with :126) | The fixed sentence gives `p4-08`'s real bias, −29% to +76%, next to the tested ±25%, but omits `prototypes/page-fit/README.md:66-67`: a writer biased beyond ±25% is not tested, and 6 renders at +25% is the stop rule's limit; §6 :126 says the beyond-+25% run settles only I5 and C, not whether the loop still never misses | The owner counts page fit as passed for the real model; six measured biases (+34% to +76%) fall where the loop was at its render cap at +25%. Medium: the numbers are on the page and the README states the limit |
| 2 | Low | phase-4-gate.md:143 | `known-issues-architecture.md` listed with 15 entries; d1d7bfca added round 1's 8 rows, so it now has 23 | A recount gets 23 |

## p4-01-module-map.m11-gathered round 2, findings 1-2

Source: `board/done/p4-01-module-map.m11-gathered.md` §Review, round 2 (2026-12-25, `reviewer-architecture`, PASS, pinned
`8c3af13`), carried by `p4-01-module-map.m12-gathered`, folded here by the owner's Phase 4 gate answer (D9, 2026-12-29).
Module: none (check_m11 lives on that done card, not in `module-map.md`). **Read before merging check_m11 anywhere.**

| # | Severity | Where | Finding |
|---|---|---|---|
| 1 | Medium | card :115 (check_m11 header comment) | the comment still says "any write of an owed record caught; contradictions caught", round 1's overclaim, contradicting AC5 :99-105; it would travel with the check if merged |
| 2 | Low | card :40 (AC4), :37 (AC1) | AC4's "catches any write" and AC1's "of billing's own, committed after fails" read broader than the checks (a synonym outside W; the phrase after the anchor); AC5 records both |

## risk-001…m1 round 1, findings 2-5

Source: `board/done/risk-001-provider-refund-outside-tx.m1-gathered.md` §Review, round 1 (2026-12-27, `reviewer-architecture`,
xhigh, FAIL on High 1, fixed there), carried by `risk-001-provider-refund-outside-tx.m2-gathered`, folded here by the
owner's Phase 4 gate answer (D9, 2026-12-29). Module: `billing` (`provider-calls.md`, `deletion-payments.md`).
**Read before planning `billing`'s refunds (f09/f10); finding 3 touches money.**

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | provider-calls.md:126-145, :161-162, :219 | Regression: the answer table lost errors.md's 400 "Refund is not supported by the bank because the payment is more than 6 months old" (5092693 mapped it to the stop); it falls to the default `owner-fix` row while :153 and :162 say "the stop at once". | Refunds sent between creation+6 months and +6 months+14 days get this 400 if Razorpay counts from creation; built from the table they go to `owner-fix`, alert "a fault in the owner's account or keys", resent every 10 minutes for up to 7 days (~1,000 refused calls) instead of stopping with errors.md's Instant Refund route. |
| 3 | Medium | provider-calls.md:144, :46, :75, :177-183 | The `owner-fix` row also covers "the same answer to step 1's read": the daily read of a `pending` row moves it to `owner-fix` and its payment back to `refund-owed` while Razorpay holds an accepted refund; "Close it as refunded outside Razorpay" does no provider read first. | Owner regenerates API keys while a normal refund is `pending`; the daily read gets the invalid-key 4xx; the screen shows `refund-owed` with an account fault; the owner pays by bank transfer and closes it; the pending refund processes: the user is paid twice, and `refund.processed` arrives for a `closed-by-owner` row. |
| 4 | Low | provider-calls.md:107-110; board/todo/p4-06-hosting-jobs.md:42 | The doc calls the runner requirements "its AC9 … as listed"; AC9 lacks the new `:restored:<done record id>` key, `owner-fix` rows in the sweep, and the daily read of `pending` rows. | A runner checked against p4-06 AC9 alone never sees the restore's entry or the daily pending read. |
| 5 | Low | provider-calls.md:158-161 vs deletion-payments.md:177-178 | The age mark's premise "a payment is captured, if ever, within its 14-day open window" contradicts deletion-payments.md:177-178, which accepts a later capture of a renewal debit (RQ7 (f), `UNVERIFIED`); labelled the author's choice. | A renewal debit captured on day 16, Razorpay counting from capture: step 3 stops a refund Razorpay would accept, and "Issue it again" stops it again at step 3. |

## p5-10-pre-build-coordinator-edits round 1, findings 2-9

Source: `board/*/p5-10-pre-build-coordinator-edits.md` §Review, round 1 (2026-12-29, a fresh `reviewer-architecture`,
Opus 5.5 high, FAIL on High 1, fixed on the card), on `module-map.md`, `module-map-surface.md`, `account-deletion.md`,
`cost-model.md` §10 and the edited `p6-` cards. Copied word for word; not fixed by that card. Finding 4's items are carried
into `board/HANDOFF.md` by the coordinator.

Modules: `billing`, `orders`, `admin`, `catalog`, `generation`, `layout`, `book-model`, `validator`, `writer`, `languages`, `metering`, `messaging`, `accounts`, `notifications`, `images`, `library`, `app`, `blob-store`, `jobs`
(finding 2 `billing`, `orders`, `admin`; 3 the surface file, every module it covers: `catalog`, `messaging`, `accounts`, `notifications`, `billing`, `images`, `validator`, `library`, `generation`, `orders`, `admin`, `app`, `blob-store`, `languages`, `jobs`; 4 none (carriers); 5 `catalog`, `orders`;
6 `generation`, `layout`, `book-model`; 7 `validator`; 8 `billing`, `writer`, `languages`; 9 `metering`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | architecture/module-map-surface.md:74 (`OWNER_ALERT_EMAIL`: "Without it: — (a local stand-in address)"), :69-70 (the section's rule); :26 (`admin-refund` "sent by `orders`, after `adminRefund` commits") | The surface takes a side on two open known-issues entries without marking the choice owner-delegated or citing the entries. First: `board/todo/p6-f09-03…md:63` (AC5) says `OWNER_ALERT_EMAIL` is "refused at start-up when unset" (known-issues-f09 finding 13), and the surface says a stand-in serves. Second: known-issues-f11 §"p5-09 round 1" finding 1 says `orders` cannot know when `admin.act`'s transaction commits, and the surface says `orders` sends after the commit. | `p6-f09-03` is built to its AC5 and refuses at start-up. The surface's own header says code review checks a card against this file, so the reviewer finds the opposite stated there. One of the two is wrong, and a review round goes on deciding which. |
| 3 | Medium | architecture/module-map-surface.md:6 ("Code review checks a card against this file as against the map (DoD §Code)"); factory/agents/reviewer-code.md:41, implementer.md:30 (load `module-map.md` only); 0 of 103 `p6-` cards load the surface file | The split makes the surface part of "the module map" only by its own claim. The agents that DoD §Code relies on, and every build card's Files to load, name only `module-map.md`. Nothing was lost by moving it: before this card the map held no routes or shapes, and the Gaps that moved are not checked. The build cards also load the plan interface sections that the surface copies (sampled: f01-04, f08-04, f09-03, f11-01, f12-05, f12-08). | Two copies of every route answer, notice key and table shape. A later edit to a plan's interface or to the surface is not mirrored in the other. A builder and a reviewer each read the copy their load list gives them and disagree, as in finding 2. |
| 4 | Medium | board/review/p5-10-pre-build-coordinator-edits.md §Out of scope ("those are listed in HANDOFF §Known gaps"); Pre-flight rows 3, 17, 19, 48, 62, 73 and the f05-11 note ("→ HANDOFF"); rows 4, 14, 27, 31, 45, 55, 67, 80 | `board/HANDOFF.md` is not touched by this card and holds none of these: the f05 admin per-type switch card, the f02 off-sale criterion, the f02 R7 preset-style criterion, feature 06's planning card, the Razorpay switch-in, credits and plan planning cards, the f11 R11 later cards, the f04 R4 / f12 R13 production-font item, the f12 R14 Phase 7 checklist step, and the f05-11 ordering defect. The ten spec edits that are not applied (SPEC F1/F2/F5/N2/N4/N5, GLOSSARY, ANSWERS, feature-03/-06/-09/-01/-11) have no carrier at all: no open card, no list. | Once this card is in `done/`, nobody reads its Pre-flight table. The next coordinator works from HANDOFF and seeds none of these. SPEC N2/N4 never gain the remake-time NFRs f08 R16 asked for. |
| 5 | Medium | board/todo/p6-f05-11-case-and-picture-off-sale.md:64 (AC5) vs its `depends_on` `[p6-f04-12]` | AC5 runs "every earlier group", including `p6-f04-13`, `p6-f09-11` and `p6-f11-10`. None of the three is in its closure; each ends a sibling chain. The author found only `p6-f04-13` because it is an edited card. This was there before this card, which neither caused nor widened it, so it is a follow-up card, not a High against AC2 or AC5. | `p6-f05-11` is claimed and finished before those e2e cards run. AC5 names three groups that do not exist yet. Its reviewer either fails the card or waves the criterion through. |
| 6 | Medium | architecture/module-map.md:198 (Boundary row "How many pictures a type needs beyond T (R…) → `generation`") | R counts the required places. Those are fixed by `book-model`'s schema (`openerImage` required) and by `layout`'s templates (required frames, `imagePlaces`). The row, which is this card's own wording (the plan asked only for the K row), names one module. No failure scenario until R is changed. | The owner picks f05 Risk 4 option (d), one picture a spread, which is on the bulk-review list. Going by this row, the implementer changes R in `generation` only. `layout` still draws a required frame on every page, and the books fail `image-missing` or show empty frames. |
| 7 | Low | board/todo/p6-f03-07-ai-judge.md:58, p6-f03-11-save-only-a-passing-book.md:57 | The new Files to load row says f04's §Validator interface gives "`judge`'s `marks`". That section has no `judge` row; `marks` is in f03's §Generation interface and in the map, which both cards also load. | The implementer opens f04's section looking for `marks` and does not find it. |
| 8 | Low | module-map.md:48, :50; module-map-surface.md:85 | Small omissions from the plans' interface rows: `refundUnclaimed` "then decided as `refund`" (f09); `writePart` "titled anew", and the writer's "or in a table" (f05, f12); `strings:export`'s `used_in` definition (f12). Each row cites its plan section. | A reader of the map alone misses a clause. Builders, who load the plans, do not. |
| 9 | Low | architecture/cost-model.md:234 | The source is cited as "known-issues-f03 §…f1 round 2 finding 1", with the section name elided. | A reader cannot find the source section by searching for it. |

## p5-10-pre-build-coordinator-edits round 2, findings 1-4

Source: `board/done/p5-10-pre-build-coordinator-edits.md` §Review, round 2 (2026-12-29, a fresh `reviewer-architecture`,
Opus 5.5 high, PASS), on `account-deletion.md`, `module-map.md`, `known-issues-architecture.md` §9, `SIGN-OFF.md` §6 and
the card's known-issues record. Copied word for word; not fixed by that card.

Modules: `images`, `generation`, `validator`, `jobs`, `render`, `writer`, `catalog`, `metering`, `book-model`, `layout`, `messaging`, `account-closure`, `accounts`, `notifications`, `billing`, `library`, `orders`, `admin`, `app`, `blob-store`, `languages`
(finding 1 the modules of the `known-issues-adr.md` and `known-issues-ai-cost.md` sections it names; 2 `messaging`,
`account-closure`, `jobs`; 3 every module the surface file covers: `catalog`, `messaging`, `accounts`, `notifications`, `billing`, `images`, `validator`, `library`, `generation`, `orders`, `admin`, `app`, `blob-store`, `languages`, `jobs`; 4 none (`SIGN-OFF.md` §6)).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/review/p5-10-pre-build-coordinator-edits.md:229 ("Skipped, no section tags a module above: adr, ai-cost, …"); adr/known-issues-adr.md:9-14, :19, :32, :43, :66-67, :104, :120; prototypes/ai-cost/known-issues-ai-cost.md:3-5 | The round-1 fix says step 3 was re-run for all 20 edited module rows, but the record is still incomplete. Every one of known-issues-adr's six sections is tagged with modules this card edits: §1 `images`/`generation`/`validator`, §2 `images`/`validator`, §3 `jobs`/`generation`/`render`, §4 `writer`/`validator`/`catalog`/`metering`/`book-model`, §5 `jobs`/`generation`, §6 `render`/`layout`/`validator`. The ai-cost header names "the generation module" and quotes figures for the cost model, so step 3 loads that list whole. I spot-checked the entries that bear on the card's rows. Each is met by the map or carried by a card: §1 f3 by map:89 `generation`→`layout`; §2 f2 by map:51 `images.read`; §6 f3 by map:53 `overflows`; §6 r2 f1 by `p6-f03-04` AC2. So no map defect follows, and this is Medium. | A coordinator or reviewer who relies on the record thinks no entry in the ADR list bears on these rows, so §5 f3 goes unaccounted for (finding 2). This is the same kind of record gap as the second half of round 1's High, but here it hides no defect in the map. |
| 2 | Medium | architecture/account-deletion.md:38 (queues `messaging.send`: "an entry holds a contact until sent or dropped"); architecture/module-map-surface.md:22, :25-27 (`book-ready {title}`, `disclaimer-added {title, kinds}`, `admin-refund {topic}`, `payment-receipt` the `item` with its topic); adr/known-issues-adr.md:112 (§5 f3) | The new notice kinds put a book's title or topic into `messaging.send` payloads. The deletion row still says an entry holds only a contact. Notices queued before step 4 (AC26) can wait in the text pool for up to 3 days after erasure finishes. Under ADR 0002's 10-year retention they can wait longer while the worker is down (§5 f3), and they are also in any backup taken in that window. The kept-table rows that the High was about are now clean (see Notes). | A deleted user's book topic ("admin-refund {topic}") sits in `pgboss.job`, and in a backup, for days after erasure. The deletion plan is built from row :38, sees only "a contact", and adds nothing to drop or minimise it. |
| 3 | Medium | architecture/known-issues-architecture.md:141-143 (§9 `Modules:` paragraph; its INDEX line at :17 matches it) | The format is correct: there is a Source line, a tag paragraph and an INDEX line, and the eight rows are word for word the same as round 1's (I diffed them). But the paragraph says finding 3 concerns "the surface file, every module", and the tag names only 11 modules. Under review-loop §Finding every list, whoever adds a section must tag "every module it is about". The surface file also holds routes and shapes for `accounts`, `library`, `notifications` and `messaging` (surface :35-48, :50-65). | A later planner of an `accounts` or `library` slice selects by tag, skips §9, and never learns that the surface is a second copy that no build card loads. That planner edits the plan's interface and the surface drifts, which is round 1 finding 3's failure. |
| 4 | Low | specs/SIGN-OFF.md:154 | The new row puts `p5-10` in the "Plan" column, between the f01 and f11 rows. §6's intro says "each plan of Phase 5 took these". | A reader sorting the bulk review by plan finds a row that belongs to no plan. |

## p6-f02-map-sync: interfaces the test cards assumed that the map changes

Source: card `p6-f02-map-sync` (AC3, AC4), 2026-12-29, the architect, from `tests/f02-quote` (`0543cf7`,
`p6-f02-03`) and `tests/f02-pay/VERIFY.md` (`21470bb`, `p6-f02-04`); revised after its round 1 (Highs 1-3). Not a
review finding: the map's decision on each assumed interface, with what each card changes. Accepted ones are in the
map's rows and need no change. Reasons: [module-map-choices.md](module-map-choices.md) A16-A21.

Modules: `orders`, `catalog`, `billing`, `jobs`, `generation`.

| # | Card | Assumed | Map decision | Use instead |
|---|---|---|---|---|
| 1 | p6-f02-03 | `orders.priceHold({catalog, userId, currency, now}) → {show(spec), forPayment(spec) → {quote, reshow}, leave()}` | **rejected** (A18): state in the web process's memory does not survive from the summary request to the pay request, and it duplicates `draft`/`accept` | `orders.setup()`, then `createOrders({now, catalog, accounts})`, **no `billing`** (it is needed only by `accept`, so `p6-f02-09` passes these tests before `p6-f02-07`); `show(spec)` → `draft(form, {userId, orderId?})` then `summary(orderId)` (`{form, quote}` or `{refused}`); `forPayment(spec)` → `draft(form, {userId, orderId})` then `held(orderId)`: `null` is `reshow: true` (then `summary` shows the current quote), a quote is `reshow: false` and is the one charged; `leave()` → `reopen(orderId)` |
| 2 | p6-f02-03 | `priceHold`'s `currency` argument (a USD user) | **rejected**: the currency is the user's, `billing.currencyFor`, ₹ until feature 09 (f02 plan Risk 10) | `catalog.quote(userId, spec, 'USD')` for the price; the held-price USD test waits for f09's billing country |
| 3 | p6-f02-03 | `forPayment(standard).reshow === true` | **changed**: a tier not for sale is refused, not re-shown | `summary` answers `{refused: 'not-for-sale'}` (and `accept`, once built) |
| 4 | p6-f02-03 | `createCatalog({db, now})` (the card's list); a catalog with no database | **renamed** (A16): `db` is shared, never passed; but `db` must be connected | the suite starts a real Postgres 17 (`embedded-postgres`, as `tests/f02-pay/support.ts` `startTestPg` does), calls `db.connect(url)` once, then `createCatalog({now})` and `seedLocal()` (which runs `catalog.setup()`); `db.close()` at the end |
| 5 | p6-f02-04 | `createOrders({now, catalog, billing, jobs, accounts})`, which "registers orders' handlers" itself | **changed** (A19): `orders` may not call `jobs`, and registration is `app`'s | `createOrders({now, catalog, accounts, billing})`; then, in `support.ts`, the two lines `app` runs: `billing.on('PaymentConfirmed', orders.onPaymentConfirmed)`, `billing.on('PaymentFailed', orders.onPaymentFailed)`, before `jobs.start()` |
| 6 | p6-f02-04 | `billing.subscribe(eventName, handler)` (support.ts, billing-events.test.ts:77, orders-pay.test.ts:150) | **renamed** (A19): `billing.subscribe` is the plan's start (f09; refused while a deletion waits) | `billing.on(eventName, handler)` |
| 7 | p6-f02-04 | no `setup()` for `billing` or `orders` | **added** (rule 2, A17): each module with tables exports `setup()` | after `db.connect`: `billing.setup()`, and `orders.setup()` where `orders` is built; `jobs.start()` keeps its own migration |
| 8 | p6-f02-04 | `draft` then `accept(orderId, 'money')` starts the payment | **changed** (A18, f02 AC17): with no quote shown since the last change, `accept` answers `{reshow: Quote}` and starts nothing | call `summary(orderId)` before `accept`; `accept` answers `{paymentId, quote}` |
| 9 | p6-f02-04 | `createFakeProvider` imported from `billing/adapters/fake/index.ts` | **moved** (A20): a port's fake is exported through `index.ts` (rule 1; `app` runs it locally) | import `createFakeProvider` from `billing/index.ts` |
| 10 | p6-f02-04 | "a tampered quote is refused or charged as stored" | **one of the two** (A21) | `pay` answers `{refused: 'quote'}` for a quote differing from its stored row, `{refused: 'amount'}` for a stored amount not whole and positive in INR or USD |
| 11 | p6-f02-04 | `catalog` calls "may be sync or async"; `support.ts` `quoteFor` does not await `catalog.quote` | **async**: `catalog` reads through the async `db` | `await` every `catalog` call |
| 12 | p6-f02-03, p6-f02-04 | `orders/index.ts` loads under plain Node, "no `.tsx` re-export" | **reworded** as map rule 10: it loads under the project's `node --test` command; loader or no re-export is `p6-f02-01-order-form.m1-gathered` AC20's choice | keep the load check; run with the project's command (see round 1 finding 11 below) |
| 13 | p6-f02-11 | Goal: "wires … `orders`' subscription to `billing.PaymentConfirmed` / `PaymentFailed`" in `app` | **kept** (A19): `app` wires it, once, in the worker entry | `billing.on('PaymentConfirmed', orders.onPaymentConfirmed)` and `billing.on('PaymentFailed', orders.onPaymentFailed)` there; `orders` registers nothing itself, so the f02-pay tests (row 5) and the worker never both register |
| 14 | p6-f02-14 | `orders`' subscriptions to `generation`'s events, in the worker entry ("`app` wires it") | **kept** (A19) | `generation.on('JobLate' \| 'JobSucceeded' \| 'JobEnded', orders.on<Event>)` in the worker entry; `orders` exports one handler per event (round 1 finding 6 below: `generation`'s factory is not yet in the map) |
| 15 | p6-f02-04 (9f) | the fake's `webhook(..., {eventId, amount?, currency?})` | **accepted**: a capture of another amount or currency is held `captured`, no `PaymentConfirmed`, owner alerted `capture-mismatch` (HANDOFF §Decisions 2026-12-29) | as assumed; `amount` and `currency` default to the payment's |
| 16 | p6-f02-04 (9g) | `createBilling({..., messaging: {send}, config: {OWNER_ALERT_EMAIL}})` | **accepted** (A14, rule 4) | as assumed: `createBilling({now, jobs, catalog, provider, messaging, config: {OWNER_ALERT_EMAIL}})`; a test passes a `send` that records |
| 17 | p6-f02-04 (9h) | the sweep's schedule is a row named `jobs.*`, cron `*/10 * * * *` | **named**: queue and schedule `jobs.lost`, keys `jobs:lost:<slot>` (ADR 0002's key) | assert the schedule `jobs.lost` |
| 18 | p6-f02-04 (9i) | the fake's event-id header contains `event-id` | **named**: `x-fake-event-id`, the fake's own (Razorpay's is `x-razorpay-event-id`) | build the malformed requests by removing or emptying `x-fake-event-id` |
| 19 | p6-f02-04 (9a, 9b, 9j) | `onBillingEvent`, `makeOrders` helpers | **settled**: rows 5, 6 | `onBillingEvent` calls `billing.on`; `makeOrders` calls `createOrders({now, catalog, accounts, billing})` then the two `billing.on` lines |

## p6-f02-map-sync round 1, findings 5-7, 10-12

Source: `board/in-progress/p6-f02-map-sync.md` §Review, round 1 (2026-12-29, `reviewer-architecture`, Opus 5.5 high,
FAIL). Copied word for word. Highs 1-3 and findings 4, 8, 9 were fixed by the card's round-1 fix; finding 6 in part (the
rule now names `on` for every publisher, and `createBilling` takes `messaging`; `accounts`', `messaging`'s and `generation`'s rows and factories are still open).

Modules: `billing`, `accounts`, `messaging`, `generation`, `metering`, `ai-text`, `orders`
(finding 5 `billing`; 6 `accounts`, `messaging`, `generation`, `billing`; 7 `metering`; 10 and 12 `ai-text`; 11 `orders`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | module-map.md:52 (`createBilling({…, provider})`, "Razorpay's adapter or the fake"); :160-162 (adapters "never exported", only the fake); choices A20 (:37-39); :63 ("adapters chosen by configuration") | The real payment adapter must be injected, but by A20 and rule 1 nothing outside `billing` can reach it. `ai-text` chooses its real adapter internally with an optional override, so there are now two patterns for the same thing. | The card that wires production payments cannot pass Razorpay's adapter from `app`. That needs a rule 1 breach (importing `billing/adapters/razorpay/`) or another map change. |
| 6 | Medium | module-map.md:71 (general rule), rows `accounts` :45, `messaging` :44, `generation` :57; `createBilling` signature :52 | A19 is stated as the rule for every event, but only `billing` gains `subscribe`. `accounts` (UserSignedUp → `ledger`), `messaging` (Sent/Dropped → `billing`) and `generation` (Job* → `orders`, `edits`, `fixes`) have none. `createBilling` does not take `messaging`. | p6-f02-14 registers `orders`' handlers for `generation.JobLate`/`JobEnded`. Under A19 it needs `generation.subscribe` and a `createGeneration` instance, neither of which is in the map, so rule 7 forces an unscheduled map change. |
| 7 | Medium | module-map.md:42 (`record(…, at?)`, "`at` from the caller's injected clock"); rule 4 :230 (`now: () => number`); ebook-app 14e521c metering/index.ts (`at: Date = new Date()`) | The map gives `at` no type, and rule 4 makes the injected clock return milliseconds as a number. The built code takes a `Date`. | A caller that follows rule 4 passes `at: now()`, a number. It is bound into a `timestamptz` column and the insert fails. |
| 10 | Low | module-map.md:46 (`ai-text` types list) | The built index also exports the types `AiText`, `AiSettings`, `Env`, `AdapterRequest` and `FailureKind`. `AiText` is the type of `content-policy`'s `{ai}` argument, yet the map does not list it. | A later card typing a `createContentPolicy` caller has no declared name for the instance type. |
| 11 | Low | module-map.md:262 (rule 10); known-issues-architecture.md row 10 | Rule 10 still offers "a loader or screens kept out of `index.ts`". In-progress m1-gathered AC20 (board :133) already chose the loader: its branch has `node --import ./test/helpers/tsx-register.ts --test` (package.json:12, 930dbfe). Nothing in the map contradicts AC20. Row 10 does not tell p6-f02-04 that its documented command (`node --test … tests/f02-pay/*.test.ts`, without `--import`) is not "the project's command". | The f02-pay orders tests, run by their own handoff command, still fail with the `.tsx` import error once AC20 lands. |
| 12 | Low | module-map.md:46 | The row cites "ADR 0004 §Settings as amended by ADR 0009", but ADR 0009 is still `proposed`. | A reader takes a default change (Decision 4: `json` instead of `strict`) as accepted before the owner has ruled on it. |

## p6-f02-map-sync round 2, findings 1-4

Source: `board/done/p6-f02-map-sync.md` §Review, round 2 (2026-12-29, a fresh `reviewer-architecture`, Opus 5.5 high,
PASS). Copied word for word; not fixed by that card.

Modules: `billing`, `messaging`, `account-closure`, `jobs`
(finding 1 `billing`, `messaging`; 2 `billing`, `account-closure`; 3 `billing`, `jobs`; 4 none, a test card's notes).

Carriers: finding 1 — `p6-f09-03` (add the `capture-mismatch` reason's words and a key for a held capture, which has no
refund attempt) and `p6-f02-07` (it needs `messaging` for the alert). Finding 2 — an architect card before f09 closure
work; the HANDOFF decision of 2026-12-29 stands as written.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | architecture/module-map.md:52 (`billing` row, `handleProviderEvent`: "sends the owner alert with reason `capture-mismatch`"); module-map-surface.md:31 (`owner-alert`: "one wording per `reason`, all added by `p6-f09-03`"); board/todo/p6-f09-03-refund-decided-and-issued.md:62-66 (AC5 lists the reasons 03-05 raise); provider-calls.md:93 (provider key = `rf-<paymentId>-<attempt>`); known-issues-architecture.md:201 (row 15) | The capture-mismatch alert follows the HANDOFF decision on paper, but nothing carries it through to a working alert. (a) No card adds the words for reason `capture-mismatch`: the surface hands every reason to p6-f09-03, and that card's AC5 list does not include this one. (b) The key `alert:<provider key>:<reason>` is defined only for refund attempts, and a held capture has no refund attempt. (c) `messaging` is not built at ebook-app 14e521c, and neither p6-f02-07 nor p6-f02-11 depends on a card that builds it. The f02-pay tests pass a `send` that only records, so none of this shows up in them. | In the running app a mismatched capture is held as `captured`, as decided. The alert then either fails, because there are no words for the reason or no `messaging` to send through, or it is collapsed onto one malformed key, so after the first mismatch no further alert is sent. The owner never hears about money held with no order. That defeats the "alert" half of the owner-delegated decision. |
| 2 | Medium | module-map.md:52 (mismatch clause: "never auto-confirmed or auto-refunded"; the same row later says "refunded in full if `accounts.isClosing`"); architecture/deletion-payments.md:30-31 ("Closing or erased: the payment is refunded in full at once"), :73-76 ("every captured payment ends delivered or with its refund decided … never neither"); module-map.md:62 (`account-closure` waits only on `running` and `billing.unclaimed`) | The new hold leaves a payment `captured` with no in-app way out. It also contradicts deletion-payments.md without saying so. For a closing or erased user, deletion-payments refunds at once; the map now never auto-refunds. Closure does not wait for a held payment, because the payment is not `unclaimed`. `admin.act` refuses once `isErasing`. `orders.adminRefund` finds no accepted order. No other admin call reaches `billing.refund` for it. This does not conflict with ADR 0001, which says nothing on mismatches; Decision 2's "exact amount shown" agrees with the hold. | A user closes their account while a mismatched capture lands. The payment is held, closure goes ahead, and erasure begins. The owner's only option is a refund from the Razorpay dashboard, and the app never records it (it has no refund row to settle). So the payment stays `captured` for ever, against the "never neither" rule. This needs a mismatch, which Razorpay's fixed-amount orders almost never produce, plus a close at the same moment. Hence Medium. |
| 3 | Low | board/todo/p6-f02-07-per-book-payment.md:46-49 (AC2), :56-58 (AC5), handoff log; adr/0002-hosting-and-jobs.md:105-113 (queue table) | p6-f02-07 builds most of rulings 9f-9i and the `on`/`setup()` changes (the `billing` and `jobs` rows), but it got no coordinator note. Its AC5 requires every queue it defines to read back ADR 0002's settings, and the newly named queue `jobs.lost` has no row in ADR 0002's queue table. No AC was changed. | p6-f02-07's implementer learns of the mismatch hold, `createBilling`'s `messaging`/`config` and `jobs.lost` only from the map rows. For `jobs.lost` they invent the retry limit, delay and retention, and AC5's read-back test has no ADR values to compare against. |
| 4 | Low | board/todo/p6-f02-04-pay-tests.md:222 (note: "rows 5-11 and 15-19"); :149-150, :157 (9a, 9b, 9j still "open") | The note on p6-f02-04 leaves out KI row 12, the project's `node --test` command with the loader, which names p6-f02-04. The card's own 9a-9j table still marks 9a, 9b and 9j as open. | The test-writer reruns the documented command without `--import` and gets the `.tsx` import error again. This is round 1 Low 11, already in KI, so it is not raised again here. Separately, a reader of the table sees open items that are already ruled. |

Note added 2026-12-29 by the coordinator (from `p6-f02-01-order-form.m1-gathered` round 1, finding 3), for the next map pass:
`src/app/error-screen.tsx` (a screen, the words and layout of the failure page) and `src/app/client-lang.ts` (the choice of
language in the browser, where no request is at hand) are not route files, and the `app` row of the module map says
`src/app/` holds "route files only; no behaviour of its own". `page-context.ts` and `sign-in/page.tsx` are the same kind of
precedent. Either the `app` row says that `src/app` may hold route glue (the screen of a failure page, a helper that
chooses the language where the request cannot be read), or those two files move into `languages` or `ui-kit` and
`error.tsx` and `global-error.tsx` import them there. The card left both files in place, as the coordinator decided.

Settled 2026-12-29 by `p6-f02-tooling-adr-and-map-rows` (AC5): the `app` row now says `src/app` holds route glue
(module-map.md row `app`, §Files no module owns; module-map-choices.md A22); the files stay. Finding 4's command and the
spawned-child rule are now in [ADR 0010](../adr/0010-test-tooling.md) Decisions 4-5.

## p6-f02-tooling-adr-and-map-rows round 1, findings 1-4

Source: review of p6-f02-tooling-adr-and-map-rows round 1 (`board/done/p6-f02-tooling-adr-and-map-rows.md` §Review,
2026-12-29, a fresh `reviewer-architecture`, Opus 5.5 high, PASS). Copied word for word; not fixed by that card.

Modules: `app` (findings 1, 2 and 4; finding 3 none).

Carriers: finding 1 — settled (below): a card names each test or `test/helpers/` file as a path, and the `test` script as
`ebook-app/package.json` (module-map.md §Files no module owns). The move of `test/helpers/tsx-hooks.ts` to
`module.registerHooks` (ADR 0010 Follow-ups) goes on `p6-f02-01-order-form.m2-gathered`, beside its Low 6 (coordinator,
2026-12-29).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | adr/0010-test-tooling.md:57-58 (Decision 9); architecture/module-map.md:116 (§Files no module owns) | The two documents give different `modules:` entries for a card that edits `test/helpers/`. ADR 0010 says such a card "names the file … in `modules:`", which means a file path such as `ebook-app/test/helpers/server.ts`. The map says to list `ebook-app/test`, and the in-review card `p6-f02-01-order-form.m1-gathered` uses that form. The map sentence also puts the `test` script of `package.json` under the same `(ebook-app/test)` example, so it can be read as listing the script as `ebook-app/test` instead of `ebook-app/package.json`. | `claim.sh` (`module_holder`, lib.sh:250-265) only stops a card when two entries are the same string. Card A follows ADR 0010 and lists `ebook-app/test/helpers/tsx-hooks.ts` (for example the `registerHooks` follow-up). Card B follows the map and lists `ebook-app/test`. Both are claimed and both edit the same file, which the new section exists to prevent. The same happens with a `test`-script edit listed as `ebook-app/test` next to another card that holds `ebook-app/package.json`. |
| 2 | Medium | architecture/module-map.md:64 (`app` row); architecture/module-map-choices.md:55-57 (A22) | The row and A22 define route glue as a file that "draws on `languages` and `ui-kit`". That does not match the code. `src/app/page-context.ts`, which the row names as glue, imports `accounts.session` and `next/headers` (ebook-app `6e01f17` and master `2e769b0`). The word "glue" is also used in two senses. The row uses it for three helpers. §Files no module owns (map line 117) uses it for `layout.tsx`, `not-found.tsx`, `error.tsx` and `global-error.tsx`, which are Next.js route files. | Say a reviewer of the card that replaces the sign-in stand-in (`p6-f01-06`) applies A22 as written. `page-context.ts` calls `accounts`, so it does not meet the definition, and the reviewer flags it or asks for it to move. Or an implementer adding a glue helper that reads the session concludes that A22 forbids it. Neither is true, because `app` (rank 11) may call anything. |
| 3 | Medium | architecture/INDEX.md:8, :11; architecture/module-map.md:23 (INDEX item 10) | The line counts in the architecture index are now wrong. The map row says 276 but the file has 287 lines. The choices row says 82 but the file has 101. The map's own INDEX item 10 still says "A1-A21", although §Choices now says A1-A22. The `known-issues-architecture.md` row says 243. It was already 251 before this card and is now 255. | `index-first.md` requires counts to be exact, or written `~N` when within 10%. `cleanup.sh` reports these as wrong counts, and a session budgeting its context from the index reads counts that are 4-23% too low. |
| 4 | Low | adr/0010-test-tooling.md:91 (puppeteer row), :109 (E9) | "`chrome.ts` is ~100 lines", but the file has 136 lines at `6e01f17`. E9 names the `--headless` flag, but the code passes `--headless=new` (chrome.ts:47). | A reader weighing the puppeteer row underrates the size of the hand-written driver by about a third. Wording only; no failure beyond that. |

Settled 2026-12-30 by `p6-f02-map-test-file-rows`: finding 1. The map now says what ADR 0010 Decision 9 says: each test file
and `test/helpers/` file by its path, the `test` script as `ebook-app/package.json`, never `ebook-app/test` whole.

Settled 2026-12-29 (coordinator, 98882edb): finding 3. The INDEX counts were set to 287/101/275, and the map INDEX item 10 now says A1-A22. `cleanup.sh` does not check these counts (see p0f-53-index-counts-leftovers).

## p6-f02-adr-0010-pending-runner round 1, findings 3 and 5

Source: `board/*/p6-f02-adr-0010-pending-runner.md` §Review, round 1 (2026-12-29, a fresh `reviewer-architecture`, Opus 5.5
high, FAIL), on `adr/0010-test-tooling.md`. Copied word for word. Module: `app` (the `test` script, `tsconfig.json`).
Fixed on that card, in the ADR: High 1 and Lows 4, 6, 7; Medium 2 (one definition of "runner", a move to a file classified).

Carriers: finding 3 — card `p6-f02-tsconfig-tests` (ADR 0010 Follow-ups). Finding 5 — routed: `p6-f02-pending-test-suites.m1-gathered`
AC4 (added by the coordinator, 2026-12-29); ADR 0010 Decision 2's known gaps cite it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | adr/0010-test-tooling.md:104-105, :111 | The `tsconfig` gap is real and has no card. At `8e07e63`, `tsconfig.json` `include` has `test/**/*.ts` but not `tests/**`. `tests/f02-quote` is on master, and `tests/f02-pay` comes with the next merge. Before this amendment, the ADR gave the fix to "the card that lands the first `tests/` suite", and that card did not do it (it was also round 1 finding 18 of `p6-f02-04-pay-tests`, left open as "not this card's module"). It now waits on an uncarded Follow-up in a `proposed` ADR. The fix is small: `tsc --noEmit` with `include` set to `tests/**/*.ts`, on ebook-app `8e07e63` (scratch tsconfig, no build info written), exits 0. **It needs a card now:** a code card in ebook-app (`tsconfig.json`, plus a test that `include` covers `tests/**`). | `p6-f02-06-catalog-quote` is in progress against `tests/f02-quote`. A type error in that suite, or in the pay suite when it merges, gets past `tsc` and `next build`. Nobody is assigned to catch it, because the one owner the ADR named has already closed. |
| 5 | Low | adr/0010-test-tooling.md:42-44 | "It prints every bad line" is false in two cases. The first is a path through a file (`tests/live/z.test.ts/sub  p6-x`): `readdirSync` throws ENOTDIR. The second is a dangling symlink under `tests/`: `statSync` throws ENOENT. In both, the script dies with a stack trace on that line and never reports the other bad lines. It still exits 1 before any test runs. This is not among `m1-gathered`'s gaps. | Measured: with a second bad line `tests/nope  p6-x`, that line is never named. The person fixing `tests/PENDING` sees a Node stack trace instead of `tests/PENDING line <n> (…)`. |
