# Known issues — feature 02, order

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 8 open `p2-03-feature-02-order.…` follow-up cards, under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word. "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 02
2. [Medium](#medium) — 5 entries; each can change a criterion of `feature-02-order.md`; Modules: `orders`, `images`
3. [Low](#low) — 4 entries; template order, an error path, a month boundary, a message
4. [p5-01-plan-f02-order round 1, findings 4-7](#p5-01-plan-f02-order-round-1-findings-4-7) — `orders`, `billing`, `generation`, `library`, `notifications`, `jobs`, `accounts`, `ui-kit`, `languages`, `app`: interim planning-card gates on cards 14 and 15, tests written ahead of their interfaces, card 14's review depth, two large cards; round 2 Low 1: card 01's stored language
5. [p6-f02-recut-05 round 2, findings 5-7](#p6-f02-recut-05-round-2-findings-5-7) — `app`, `orders`, `jobs`, `db`, `render`, `blob-store`: the `next build` route proof sits in 05, which holds no start-up file; 11's web `jobs` and the worker's Postgres; f03's worker adapters have no carrier
6. [p5-author-name-on-the-book round 1, findings 5 and 8](#p5-author-name-on-the-book-round-1-findings-5-and-8) — `orders`, `layout`: the author name's cover-fit cap is in no card; A1 and the AC3, AC29 trace rows do not name the author

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 02, beside
  [feature-02-order.md](feature-02-order.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F01-F06.md](../ANSWERS-F01-F06.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### m1-preview-failure-and-checks
`p2-03-feature-02-order.m1-preview-failure-and-checks` · Medium · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 3, Medium)
**Feature 02: what a failed preview is, its retries, and its checks**

AC21 ends a preview on any failure, but the file never says what a failed preview is, or whether a failed attempt is tried again ("like a rewrite": a rewrite gets up to 3 more attempts within 30 minutes). Out of scope sends "what the validator checks in a preview" to feature-04, but SPEC F4's trigger does not include previews. Example from the review: a first attempt crashing at minute 1, and a preview chapter 1 with an MCQ without an answer.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) what makes a preview fail, whether a failed attempt gets more attempts within the 30 minutes, and which checks a preview passes before it is shown; the feature file gets criteria for them, traced to the answers, and its Out of scope line no longer points to feature-04 for it unless feature-04 covers previews.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m2-part-credits-part-money
`p2-03-feature-02-order.m2-part-credits-part-money` · Medium · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 4, Medium)
**Feature 02: paying part in credits and part in money**

Assumption A4 ("wholly in credits or wholly by the per-book price") is a pricing choice, not a point with one real answer; SPEC lists the options offered on too few credits but does not rule out part-payment. Example from the review: 40 credits for a 50-credit book.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) whether a book may be paid part in credits and part in money; A4 becomes that answer, and AC25-AC27 follow it, traced to it.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m3-topic-check-unavailable
`p2-03-feature-02-order.m3-topic-check-unavailable` · Medium · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 5, Medium)
**Feature 02: the topic check cannot run**

Nothing says what happens when the topic check itself errors or times out, though it gates the price, the preview and payment (R16, N7).

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) what the user sees and may do when the topic check cannot run; the feature file gets an error-path criterion for it, traced to that answer.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m4-change-while-preview-runs
`p2-03-feature-02-order.m4-change-while-preview-runs` · Medium · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 6, Medium)
**Feature 02: the order changed while its preview is being made**

AC24 covers an order changed after its preview is shown, not one changed while the preview is still being made. Example from the review: the tier changed at minute 2 of a preview.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) whether such a preview is still shown, whether it counts toward the 3, and whether the paid book may keep it; the feature file gets a criterion for it, traced to that answer.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m9-preset-image-style-no-criterion
`p5-09-seeding.m9-preset-image-style-no-criterion` · Medium · plan `plans/feature-02-order.md` Risk 7, 2026-12-29 (owner-delegated 2026-12-28: recommended option: a spec criterion, not a card)
**Feature 02: SPEC F2 step 1's "an image style from the presets" has no criterion**

Modules: `orders`, `images` (`module-map.md`; the presets are `images`'s, row 4).

SPEC F2 step 1 has the user pick "an image style from the presets" (drawn on mockup A07 as F2.08), but `feature-02-order.md` has no acceptance criterion for it: no criterion says the form offers the presets, what the default is, or that the pick is recorded with the order. The plan (`plans/feature-02-order.md`, card p6-f02-01) does not carry it.

- [ ] AC1 — `feature-02-order.md` gets a criterion for the style pick (what the form offers from `images`'s presets, the default, and that the choice is stored with the order), traced to SPEC F2 step 1; or the plan of feature 06 (images) or p5-02 takes it and the entry is dropped there with a line why.
- [ ] AC2 — Any owner answer is recorded in ANSWERS-F01-F06.md.

## Low

### m5-template-order
`p2-03-feature-02-order.m5-template-order` · Low · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 7, Low)
**Feature 02: section order and headers as in the feature template**

The INDEX puts Acceptance criteria before User story and adds an "Assumptions" section, and the Open questions header says "owner" where the template says "Amit"; card AC1 says the file follows `factory/templates/feature.md`.

- [ ] AC1 — The feature file's sections and headers follow `factory/templates/feature.md`, or the departure is one the template allows and the file says so; the assumptions still have a place.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m6-page-count-not-a-number
`p2-03-feature-02-order.m6-page-count-not-a-number` · Low · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 8, Low)
**Feature 02: a page count that is not a whole number**

AC5 covers counts outside 24 to the tier's maximum, but not an entry that is not a whole number ("30.5", "abc"), though "Data in" says whole number.

- [ ] AC1 — The feature file has an error-path criterion for a page count that is not a whole number, traced to SPEC F2 step 1 and R11.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m7-give-back-across-months
`p2-03-feature-02-order.m7-give-back-across-months` · Low · review of p2-03-feature-02-order round 2, 2026-12-23 (finding 1, Low)
**Feature 02: a failed preview given back across a month boundary**

Since D2 a preview counts from when it is asked for and is given back if it fails (AC21). Nothing says which calendar month (India time) gets it back when the request and the failure fall in different months. Example from the review: asked at 23:58 IST on 31 January, failed at 00:28 on 1 February.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) which month a failed preview is given back to when its request and its end fall in different months; the feature file gets a criterion for it, traced to that answer.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m8-reset-message-and-ac20-trace
`p2-03-feature-02-order.m8-reset-message-and-ac20-trace` · Low · review of p2-03-feature-02-order round 2, 2026-12-23 (finding 2, Low)
**Feature 02: AC19's reset message with a preview still running; AC20's trace**

AC19 tells a user with 3 previews counted that previews reset on the 1st of next month, but under D2 a counted preview still being made that fails is given back sooner (AC21). AC20's traceability row cites N2 and Q3 only, while its "stays counted" rests on D2.

- [ ] AC1 — AC19's message is correct when one of the 3 counted previews is still being made (the owner chooses the wording's promise if it is a choice), and AC20's traceability row cites D2.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

## p5-01-plan-f02-order round 1, findings 4-7

Source: `board/*/p5-01-plan-f02-order.md` §Review, round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, FAIL
on Highs 1-3, fixed on the card), on `plans/feature-02-order.md` and the cards `p6-f02-01` to `-15` at `af9be30`.
Modules: `orders`, `billing`, `generation`, `library`, `notifications`, `jobs`, `accounts`, `ui-kit`, `languages`, `app`
(`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | `p6-f02-14-…md:9`, `p6-f02-15-…md` depends_on; plan Risk 4 | The temporary `depends_on` entries are planning cards. `claim.sh` frees a card once its dependency is in `done/`, which happens when p5-02 or p5-05 finishes planning, long before `generation.start`, `notifications.notify` or `billing.refund` exist. `library.createBook` may be cut by p5-06 (Risk 4), and card 14 does not depend on p5-06 at all. Only a manual swap by the coordinator closes the gap, and no card tracks that swap. | Cards 14 and 15 become claimable with their interfaces missing. Every session that picks one claims it, reads the guard and has to release it, and that repeats until somebody remembers the swap. |
| 5 | Medium | `p6-f02-13-deadline-tests.md:9`; `p6-f02-14…md:45`, `p6-f02-15…md:45` (AC1 "passes, unchanged") | Card 13 can be claimed as soon as card 11 is done. It writes tests against payloads for `JobEnded`, `JobLate` and `billing.refund` that p5-02 and p5-05 have not planned yet. Cards 14 and 15 must then pass those tests unchanged. | p5-02 defines `JobEnded` with a different field for "every attempt failed" versus "ended at 24 h". Card 14 or 15 then cannot meet AC1 without editing the tests, so it fails review or splits. |
| 6 | Medium | `p6-f02-14-…md:46, :84` | Card 14 AC2 extends the transaction of the `PaymentConfirmed` handler (`billing.claim` plus accept) with `library.createBook` and `generation.start`. That makes it payment-path code, yet its reviewer is set at `high`, not `xhigh`, and its author at `medium`, against the review-depth rule (card AC5). | A `createBook` or `start` that throws inside that transaction rolls back the claim on every redelivery. The payment is left captured and `unclaimed` with no refund path in the core, and that code is reviewed at the lower depth. |
| 7 | Medium | `p6-f02-01-order-form.md` (6 modules), `p6-f02-07-per-book-payment.md` (Risk 12) | Card 01 creates the app, its test runner, `ui-kit`, `languages`, the `accounts` stand-in and the whole form with extras and phone views. Card 07 creates `jobs` from the prototype plus `billing`'s pay and events, and its 5 criteria carry about 10 checks. Both are at the edge of one day; for card 07 the plan only says to split it if needed. | No failure scenario identified beyond the drift protocol firing mid-card. |

**Status after the round-1 fix** (2026-12-29): finding 6 — settled under `p5-01` AC5 (the review-depth rule): card 14
is reviewed at Opus 5.5 `xhigh`, authored at Sonnet 5.5 `high`. Findings 4, 5, 7 — open, for the coordinator and the
build sessions.

Round 2, finding 1 (same card, round 2, 2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, PASS), on `792446f`:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | `board/todo/p6-f02-01-order-form.md:39` (Goal: "Nothing is stored yet") vs `:57-61` (AC4) | The round-1 fix added AC4, which says the local user's account language is "the language the page was shown in" (f01 m7). The Goal still says the card stores nothing, and the local user is a fixed stand-in. The card does not say whether that language is kept on the stand-in user or worked out again on every request. | Whoever builds card 01 has to guess. If they store the language on the stand-in user, the code goes against the Goal and `reviewer-code` can flag it. If they work it out per request, AC4's "account language" test ends up checking a value that never lasts beyond one request. Either way the work is redone, but no other session is affected. |

## p6-f02-recut-05 round 2, findings 5-7

Source: `board/*/p6-f02-recut-05.md` §Review, round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, PASS), on
`plans/feature-02-order.md` and the re-cut cards at `3077e34e`. Copied word for word; not fixed by that card (findings
1-4, 8-10 were fixed at its closure). Notes left on `p6-f02-05` (finding 5) and `p6-f02-11` (findings 6, 7).
Modules: `app`, `orders`, `jobs`, `db`, `render`, `blob-store`
(`module-map.md`; finding 5 `app`, `orders`; 6 `app`, `jobs`, `db`; 7 `app`, `render`, `blob-store`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | board/todo/p6-f02-05-topic-refusal-on-form.md:54-61 (AC3 `next build` + `next start` proof); `modules:` :8 | The route proof that remains from round 1 finding 4 sits in a card that holds neither `src/instrumentation.ts` nor `next.config.ts`. 05a's own tests run only `next dev` (through `startApp`) and in-process, so the build and start path is first exercised in 05. | If `next build` needs `embedded-postgres` in `serverExternalPackages`, or `register` misbehaves under build or start, 05's implementer must stop and release (implementer.md §Scope discipline). The work is re-cut one card late. The environment-variable path itself holds: see Notes. |
| 6 | Medium | board/todo/p6-f02-11-pay-accepts-order.md:55-58 (AC5); plans/feature-02-order.md:239 (Risk 15, start-up options) | (a) 11 AC5 has `register` "start a `web` `jobs` instance for the event route's enqueue". That is the dependence on module state shared between instrumentation and routes that Risk 15 avoided for `db`, and 05a's `register` closes its pool. (b) The worker reaches "the `embedded-postgres` the web process started". ADR 0002 D1(c) lists Postgres as its own process, but Risk 15 does not weigh starting Postgres outside the web process. | The event route's enqueue may find no started `jobs` instance. Separately, when the web dev server restarts, the worker loses its database, and a worker that starts before the web process has no database. 11 holds both files, so this is found and fixable inside 11, at the cost of rework there. |
| 7 | Medium | plans/feature-02-order.md:200 (f03 §p5-02 round 1, "finding 4 (worker wiring) is 11's and f03-16's") | The reason for dropping this entry names carriers that do not carry it. The finding is about wiring `render`'s Typst adapter and `blob-store`'s local-folder adapter into the worker. `p6-f03-16` never mentions the worker, and 11 AC5 names only `billing`, `jobs`, the `setup()` calls and the guard. | A reader trusts the accounting and believes 11 wires those adapters. 11's implementer, following AC5, does not. The gap stays unowned until f03's end-to-end test fails. |

## p5-author-name-on-the-book round 1, findings 5 and 8

Source: `board/*/p5-author-name-on-the-book.md` §Review, round 1 (2026-12-30, a fresh `reviewer-plan`, Opus 5.5
medium, PASS). Copied word for word; not fixed by that card (findings 1-3, 7, 9 and 11 were fixed in the loop by
coordinator decision, a recorded exception to rule 6). For the next card that edits
`feature-02-order.md` or plans the form's cap. Modules: `orders`, `layout` (finding 5 `orders`, `layout`; 8 `orders`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | plans/milestones.md (What A leaves out row); specs/features/feature-02-order.md D4; board/todo/p6-f02-18…md §Out of scope | The left-open cover-fit cap on the author name is recorded only in prose. It is in no known-issues list and no card. `layout.fieldLimits` does not exist yet (plans/feature-05-book-types.md:106 leaves it to feature-07's plan), and nothing gives the form side of the cap to an `orders` card. | No planner's find will select it, so C or F ships the form with no cap. On the course cover the author block is full width (book.typ:170), so a long name wraps and pushes the page. That risks spill or failed fit and check runs after the AI money is spent, or a cut-off name. This was not carded: it should at least be an entry in a known-issues list tagged `orders` and `layout`. Not High: A's one user types their own name. |
| 8 | Low | specs/features/feature-02-order.md §Assumptions A1; trace rows AC3, AC29 | A1 still lists "topic, type, language, tier and pages" as the required fields, without the author name. The AC3 and AC29 trace rows do not cite D4. | A spec reader checking AC3 against A1 finds the author requirement has no source. |
