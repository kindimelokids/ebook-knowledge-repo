---
id: p6-f02-map-sync
title: "Bring the module map and ADRs level with what f02 built and what its test cards assume"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/adr, projects/ebook-generator/architecture/known-issues-architecture.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T13:53:05+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 2
---

# p6-f02-map-sync — Bring the module map and ADRs level with what f02 built and what its test cards assume

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p6-f02-02-topic-check` built `db`, `metering`, `ai-text` and `content-policy` slightly differently from the map; `p6-f02-03` and
`p6-f02-04` assume interfaces the map lacks. Rule 7 makes each a map change, reviewed as one. Accepted ADRs are never edited:
the new settings go in a new ADR that amends ADR 0004 §Settings.

## Acceptance criteria

- [x] AC1 — (a) Finding 4 (Medium) of `p6-f02-02-topic-check` round 1, `module-map.md` rows `db`, `metering`, `ai-text`, `content-policy`; `db/index.ts:13,19; metering/index.ts:10; content-policy/index.ts:22,46-47`: "The public interfaces differ from the map, and rule 7 makes each difference a map change. Declared by the author: the ledger table `db_migrations`; the `{unavailable:true}` result; `category` on a refusal; the `costRef` argument; `record`'s `at` and null cost. Not declared: `connect`, `close`, `setup` (two modules), and the factories `createAiText`, `createContentPolicy`, `settingsFromEnv`, `fakeAdapter`. `db_migrations` also needs its row in account-deletion.md (rule 8)." Concrete failure: "p6-f02-03's tests were already written against a `db` contract the map does not state. The next card that reads the map row for `checkTopic` or `db` codes against shapes that do not exist." Done when: the map rows match what was built, and `db_migrations` has its row in `account-deletion.md`.
- [x] AC2 — (b) Finding 5 (Medium), `ai-text/settings.ts:14-15, 54, 81; ADR 0004 §Settings`: "`AI_SCHEMA_MODE` and `AI_USD_INR` are not in the accepted ADR's settings table. ADR 0004 is accepted, so adding them needs a new ADR or a known-issues entry." Concrete failure: "A later session that reads ADR 0004 §Settings cannot learn that strict mode exists, or how rupee costs are worked out." Done when: a new ADR records both settings (values, defaults, source of the 93.5 rate) and says it amends ADR 0004 §Settings.
- [x] AC3 — (c) The map rows `p6-f02-03` needs, from "Map additions needed" on `board/todo/p6-f02-03-quote-tests.md`, copied: 1. `catalog`: `quoteById(quoteId) -> Quote | null` (reads back a stored `catalog_quotes` row; Quote `{quoteId, userId, tierId, pageRange, price: {minor, currency}, at}`). 2. `catalog`: `createCatalog({db, now})` (the factory taking `db` and an injected clock, map rule 4) and `seedLocal()` (loads G5's seed data file into the tables). 3. `orders`: `priceHold({catalog, userId, currency, now}) -> {show(spec) -> Quote | {refused}, forPayment(spec) -> {quote, reshow}, leave()}` (the quote seen on the summary, held while the order is open and unchanged, f02 AC16-AC17). 4. `orders`: its `index.ts` loads under `node --test` (m1 AC(b)). Done when: each is in the map, or refused with a reason in `known-issues-architecture.md`.
- [x] AC4 — (d) The interfaces `p6-f02-04` assumes, the "Assumed" table in `tests/f02-pay/VERIFY.md` on branch `card/p6-f02-04-pay-tests` (ebook-app `21470bb`): `jobs` `createJobs(...)`, `billing` `createBilling(...)` and its `pay`/`payment`/`handleProviderEvent`/`subscribe`/`claim`/`refundUnclaimed` shapes, the fake provider's `createFakeProvider` and `webhook`, `catalog` and `orders` as in AC3 plus `createOrders`, `draft`, `summary`, `accept`. Done when: each the architect accepts is in the map, and each it rejects is recorded (card handoff log and `known-issues-architecture.md`) with the shape to use instead, so the test card can adapt.
- [x] AC5 — `p6-f02-06-catalog-quote` and `p6-f02-09-price-shown-and-held` depend on this card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/architecture/module-map.md` §Modules, §Rules every module keeps | AC1, AC3, AC4 |
| `projects/ebook-generator/architecture/account-deletion.md` | AC1 |
| `projects/ebook-generator/adr/0004-text-ai.md` §Settings | AC2 |
| `board/review/p6-f02-02-topic-check.md` or its `done/` copy §Review | AC1, AC2 |
| `board/todo/p6-f02-03-quote-tests.md` "Map additions needed" | AC3 |
| `ebook-app` branch `card/p6-f02-04-pay-tests` `tests/f02-pay/VERIFY.md` | AC4 |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | where a rejection is recorded |

## Out of scope

- Any code. Any edit of an accepted ADR.

## Pre-flight

Author's pre-flight, 2026-12-29 (s-Prashants-MacBook-Pro-29c28627). `map` = `architecture/module-map.md`, `choices` =
`architecture/module-map-choices.md` (new), `del` = `architecture/account-deletion.md`, `KI` =
`architecture/known-issues-architecture.md`, `0009` = `adr/0009-text-ai-schema-mode-and-rupee-rate.md` (new). Line
numbers are of this commit. Code read at ebook-app main `14e521c` with `git show`; tests at `0543cf7` (f02-quote) and
`21470bb` (f02-pay). No paid call, no key read.

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: ADR card for `0009`, module map
  card for the rest) on 2026-12-29, 3 items fixed: two "—" change-our-mind cells in `0009` given triggers; the boundary
  test had no row for the held price or the rupee rate (map:210-211 added); `metering`'s null cost no longer promises a
  `totalFor` shape the row does not have. ADR: one amendment of one table (the coupling stated under Consequences),
  six alternatives each with a reason and a trigger, strict mode's quality `UNVERIFIED` with a Revisit trigger, ADR 0004
  Decision 4's default changed openly (`0009` Decision 2), no prototype (nothing to measure locally without a paid call).
  Map: one responsibility each (`db`'s reworded, still one), no vendor SDK type in an interface (`Request`/`Response`
  are the web standard; `pgboss` is named only as the schema `jobs` owns), ADR 0002's map follow-up (`giveUp`, retry
  limit, capacity; `jobs_keys`, `jobs_steps`, `jobs_lost`, `jobs.giveup`) now present, no module added or removed.
  `factory/scripts/tests/known-issues-rule.sh`: ok.

**Round-1 fix** (2026-12-29, same session; line numbers of this commit). **High 1:** event registration is `on(eventName,
handler(event))` for every publisher (map:71, `billing` row map:52, "not `subscribe`, which starts the plan"); `billing.subscribe`
stays the plan's start (account-deletion.md:101 unchanged). **High 2:** one wiring owner, `app`: the subscriber exports its
handlers (`orders.onPaymentConfirmed`, `onPaymentFailed`, map:58) and the worker entry calls `billing.on(...)` once, before
`jobs.start()` (map:71, `app` row map:100 restored to "wires all subscriptions"); A19 rewritten (choices:33), so the `app` row,
map:69, p6-f02-11's Goal and p6-f02-14 stand as written; tests wire the same two lines. **High 3:** `createOrders({now, catalog,
accounts, billing?})`, `billing` needed only by `accept` and the handlers (map:58), so p6-f02-09 builds `draft`/`reopen`/
`summary`/`held` without it; KI row 4 (`known-issues-architecture.md`:190) states the f02-quote suite connects a real `db`
(embedded Postgres) and `seedLocal()` runs `catalog.setup()`. KI rows 1-14 (:187-200) now tell p6-f02-03, p6-f02-04, p6-f02-11 and
p6-f02-14 what to change; coordinator-edit notes on the todo cards 03, 09, 11 and 14 (04 is in review/: its row stands in KI).
Also fixed: **4** `setup()` on the `billing` and `orders` rows (KI row 7 tells p6-f02-04); **8** the four cards' Files to load
now name `module-map-choices.md` (coordinator edit, noted on each); **9** `architecture/INDEX.md` counts. Findings 5, 6 (rest),
7, 10, 11, 12 copied to `known-issues-architecture.md` §p6-f02-map-sync round 1 (:202). `known-issues-rule.sh`: ok.

**Coordinator addition, p6-f02-04 items 9f-9j** (ruled in the same fix): 9f `webhook(..., {eventId, amount?, currency?})`
accepted, and the `billing` row now states HANDOFF's 2026-12-29 decision (a mismatched capture held `captured`, no
`PaymentConfirmed`, owner alert `capture-mismatch`); 9g `createBilling({now, jobs, catalog, provider, messaging, config:
{OWNER_ALERT_EMAIL}})` accepted; 9h the sweep's queue and schedule named `jobs.lost` (keys `jobs:lost:<slot>`, ADR 0002), added
to `jobs`' Owns and to account-deletion.md; 9i the fake's header `x-fake-event-id`; 9j `billing` optional in `createOrders`
(High 3). KI rows 15-19; note on `board/todo/p6-f02-04-pay-tests.md`.

**Map split.** The new choices would have taken the map past 300 lines, so its §Choices (A1-A15) moved to `choices`
with A16-A21, and a pointer section with the same heading stays (`index-first.md` §Size limits; the `p5-10` precedent).
Map 293 → 275 lines. `architecture/INDEX.md` gains the row (not in `modules:`, an index line only).

| AC | Evidence |
|---|---|
| AC1 | map:36 `db` (`connect`, `close`, `query → Row[]`, `migrate`'s ledger; owns `db_migrations`), map:42 `metering` (`setup`, `record(..., costMinor \| null, at?)`, `CostRef`), map:46 `ai-text` (`createAiText`, `settingsFromEnv`, `fakeAdapter`, `AiTextError`), map:49 `content-policy` (`setup`, `createContentPolicy({ai})`, `checkTopic(topic, lang, costRef)` with `category` and `{unavailable: true}`); `setup()` and factories as rules 2 and 4 (A16, A17); `del`:37 `db_migrations` (no user data: deletion never touches it, `db` has no `eraseUser`); `del`:38-39 the `jobs` tables the `jobs` row now owns |
| AC2 | `0009` amends ADR 0004 §Settings and Decision 4's default: `AI_SCHEMA_MODE` (`json` default, `strict`, per row), `AI_USD_INR` (93.5, more than zero); 93.5 sourced as ADR 0004 E9 and cost-model I16 (`0009` E5), re-read 2026-12-29; `adr/INDEX.md` row |
| AC3 | 1 `quoteById` and the Quote shape: map:43, accepted. 2 `createCatalog({now})` and `seedLocal()`: map:43, accepted with `db` removed (A16; `KI` §p6-f02-map-sync row 4). 3 `priceHold`: **rejected** (A18), replaced by `draft`/`reopen`/`summary`/`held`/`accept` on map:58; shape to use in `KI` rows 1-3. 4 index loads under `node --test`: map:261 rule 10 (how: `p6-f02-01-order-form.m1-gathered` AC20) |
| AC4 | Accepted into the map: `createJobs` and its queue options, `start`, `stop`, `sweepLost` (map:37); `createBilling`, `pay`'s refusals, `payment → … \| null`, `handleProviderEvent(request) → Response`, `claim`, `refundUnclaimed`, `subscribe`, event payloads (map:52); `createFakeProvider` with `orders()`, `webhook`, `onCall` (map:52, A20); `createOrders`, `draft`, `summary`, `accept`, `order → null` until accepted (map:58). Changed or rejected, with the shape to use: `KI` §p6-f02-map-sync rows 5-10 and the handoff log below |
| AC5 | `board/todo/p6-f02-06-catalog-quote.md` and `p6-f02-09-price-shown-and-held.md` `depends_on` both name `p6-f02-map-sync` (already so at claim) |

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-29 (fresh `reviewer-architecture`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | architecture/module-map.md:52 (`billing` row: "`subscribe`, `cancelPlan`" and later "`subscribe(eventName, handler(event))` (A19)"); architecture/account-deletion.md:101 ("`subscribe` (the plan)"); module-map.md:71; module-map-choices.md:33 | Conflict (a) is not settled. It is now built into the map. The `billing` row declares two different public members with the same name. One is the existing monthly-plan `subscribe`, which account-deletion.md:101 refuses while a deletion waits. The other is A19's event registration. One JS module object cannot export both. | p6-f02-04's tests call `billing.subscribe('PaymentConfirmed', fn)` (support.ts, billing-events.test.ts:77, orders-pay.test.ts:150). The f09 card that builds the plan reads the same row and account-deletion.md:101 and implements `subscribe` as "start the plan", refused while closing. One of them must be renamed after code exists. Either the f02 tests and `orders` get reworked, or the deletion refusal ends up wrapped around event registration. |
| 2 | High | module-map.md:63 (`app`: "Wires everything: … event subscriptions"), :69 ("the higher one subscribes (`app` wires it)") vs :71, :99, choices A19 (:33-36); board/todo/p6-f02-11-pay-accepts-order.md Goal; board/todo/p6-f02-14-deadlines-and-delay-notice.md:34-35, :61; plans/feature-09-payments.md:17 | Conflict (b) is not settled. A19 says the subscriber's own factory registers its handlers. The map's `app` row and the rule sentence at :69 still say `app` wires subscriptions. p6-f02-11's Goal and p6-f02-14 also say `app` wires them, and p6-f02-14 quotes :69. The KI table (§p6-f02-map-sync) lists only p6-f02-03 and p6-f02-04, so nothing tells these cards to change. | p6-f02-11 follows its Goal and the `app` row and registers `orders`' PaymentConfirmed handler in the worker entry. p6-f02-04's orders-pay tests build `createOrders` without `app` and expect the order accepted, so they fail; that breaks p6-f02-11 AC1 ("each passes, unchanged"). If the implementer registers in both places, every confirmation runs `orders`' handler twice. |
| 3 | High | known-issues-architecture.md:187 (row 1), :190 (row 4); module-map.md:58 (`createOrders({now, catalog, billing, accounts, ...})`, "it registers its own `billing` handlers"; `held`: "the rule `p6-f02-09` builds before `billing` exists"); board/todo/p6-f02-09-price-shown-and-held.md:9 | The replacement for the rejected `priceHold` cannot be built in time for the card that needs it. Row 1 tells p6-f02-03 to construct `createOrders({now, catalog, billing, accounts})`. A19 makes that factory register handlers on `billing`. But p6-f02-09, which must pass those tests unchanged (its AC1), does not depend on p6-f02-07, so `billing` may not exist. The map itself says `held` is built "before `billing` exists". Row 4 says `createCatalog({now})` works "as the tests already call it". Under A16 the f02-quote suite has no database at all: it never calls `db.connect` on a real Postgres, which was Critical 1 of p6-f02-03 round 1. Neither row says so. | The rewritten f02-quote suite cannot build `orders` without a `billing` instance. p6-f02-09 can only meet AC1 by inventing a stub `billing` the map does not define, or by waiting on p6-f02-07, which its `depends_on` does not name. A test-writer who follows row 4 literally again gets "The database is not connected" on every catalog call. |
| 4 | Medium | module-map.md:52 (`billing`), :58 (`orders`), :37 (`jobs` uses `start()`); rule 2 at :225-226; choices A17 (:24) | Rule 2 and A17 say every module with tables exports `setup()`, and start-up calls it. The rewritten `billing` and `orders` rows own tables but list no `setup()`. p6-f02-04's support.ts never calls one, and the KI table does not tell it to. | p6-f02-07 adds `billing.setup()` as rule 2 says. The unchanged f02-pay tests never call it, so `billing_payments` does not exist and every billing test fails. The alternative is migrating inside `createBilling`, against A17. |
| 5 | Medium | module-map.md:52 (`createBilling({…, provider})`, "Razorpay's adapter or the fake"); :160-162 (adapters "never exported", only the fake); choices A20 (:37-39); :63 ("adapters chosen by configuration") | The real payment adapter must be injected, but by A20 and rule 1 nothing outside `billing` can reach it. `ai-text` chooses its real adapter internally with an optional override, so there are now two patterns for the same thing. | The card that wires production payments cannot pass Razorpay's adapter from `app`. That needs a rule 1 breach (importing `billing/adapters/razorpay/`) or another map change. |
| 6 | Medium | module-map.md:71 (general rule), rows `accounts` :45, `messaging` :44, `generation` :57; `createBilling` signature :52 | A19 is stated as the rule for every event, but only `billing` gains `subscribe`. `accounts` (UserSignedUp → `ledger`), `messaging` (Sent/Dropped → `billing`) and `generation` (Job* → `orders`, `edits`, `fixes`) have none. `createBilling` does not take `messaging`. | p6-f02-14 registers `orders`' handlers for `generation.JobLate`/`JobEnded`. Under A19 it needs `generation.subscribe` and a `createGeneration` instance, neither of which is in the map, so rule 7 forces an unscheduled map change. |
| 7 | Medium | module-map.md:42 (`record(…, at?)`, "`at` from the caller's injected clock"); rule 4 :230 (`now: () => number`); ebook-app 14e521c metering/index.ts (`at: Date = new Date()`) | The map gives `at` no type, and rule 4 makes the injected clock return milliseconds as a number. The built code takes a `Date`. | A caller that follows rule 4 passes `at: now()`, a number. It is bound into a `timestamptz` column and the insert fails. |
| 8 | Medium | board/todo/p6-f08-08-rules-across-versions.md:53; p6-f03-12-attempts-to-the-callers-policy.md:56; p6-f03-08-attempt-policy-tests.md:55; p6-f08-03-version-rules-tests.md:53 | These cards' Files to load name "module-map.md §Choices this map makes (A4 / A10-A12 …)". That text has moved to module-map-choices.md, which none of the cards lists. No anchor link broke: the only cross-file anchor into the map, `#account-deletion`, resolves, and the `#choices-this-map-makes` pointer section remains. | Under rule 3 an implementer loads only the pointer paragraph and does not have A4's or A10-A12's text. They must break the load budget or work without the rationale. |
| 9 | Low | architecture/INDEX.md row 11 | known-issues-architecture.md's line count still reads 172. The file is now 195 lines. | A reader budgeting context from the INDEX gets the size wrong. |
| 10 | Low | module-map.md:46 (`ai-text` types list) | The built index also exports the types `AiText`, `AiSettings`, `Env`, `AdapterRequest` and `FailureKind`. `AiText` is the type of `content-policy`'s `{ai}` argument, yet the map does not list it. | A later card typing a `createContentPolicy` caller has no declared name for the instance type. |
| 11 | Low | module-map.md:262 (rule 10); known-issues-architecture.md row 10 | Rule 10 still offers "a loader or screens kept out of `index.ts`". In-progress m1-gathered AC20 (board :133) already chose the loader: its branch has `node --import ./test/helpers/tsx-register.ts --test` (package.json:12, 930dbfe). Nothing in the map contradicts AC20. Row 10 does not tell p6-f02-04 that its documented command (`node --test … tests/f02-pay/*.test.ts`, without `--import`) is not "the project's command". | The f02-pay orders tests, run by their own handoff command, still fail with the `.tsx` import error once AC20 lands. |
| 12 | Low | module-map.md:46 | The row cites "ADR 0004 §Settings as amended by ADR 0009", but ADR 0009 is still `proposed`. | A reader takes a default change (Decision 4: `json` instead of `strict`) as accepted before the owner has ruled on it. |

Notes: Reviewed knowledge-repo 294ce25 (author b955a56) against ebook-app 14e521c, f02-pay 21470bb, f02-quote 0543cf7, m1-gathered 930dbfe. ADR 0009 sound: no accepted ADR edited; six rejected alternatives with triggers; E3 recounted (29/16/1/84/5/3); E2 re-fetched (DeepSeek strict mode Beta at /beta, no minItems/maxItems); E5 re-fetched (Frankfurter 93.5, 2026-12-28); strict-mode quality correctly UNVERIFIED. AC1, AC2, AC5 met; db, ai-text, metering rows match built code apart from 7 and 10; content-policy costRef difference deliberate and recorded. Conflicts (d) and (e) settled. (c): A18's rejection of priceHold holds and every f02 AC16/AC17 case is expressible with draft/summary/held/reopen; only construction fails (finding 3). Map split: every file has a priority-sorted INDEX and is ≤ 300 lines; known-issues-rule.sh passes. Not verified: p6-f02-04 round 1 review not committed (conflicts taken from the brief); no tests or prototype run.
````

- Round 2: pending

VERDICT: BLOCKED

Not graded: taken back before round 2: coordinator added p6-f02-04 items 9f-9j to rule on
A verdict that comes later is no round. Paste it below this line as input for the next one.

- Round 2: PASS, 2026-12-29 (fresh `reviewer-architecture`, Opus 5.5 at `high`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | architecture/module-map.md:52 (`billing` row, `handleProviderEvent`: "sends the owner alert with reason `capture-mismatch`"); module-map-surface.md:31 (`owner-alert`: "one wording per `reason`, all added by `p6-f09-03`"); board/todo/p6-f09-03-refund-decided-and-issued.md:62-66 (AC5 lists the reasons 03-05 raise); provider-calls.md:93 (provider key = `rf-<paymentId>-<attempt>`); known-issues-architecture.md:201 (row 15) | The capture-mismatch alert follows the HANDOFF decision on paper, but nothing carries it through to a working alert. (a) No card adds the words for reason `capture-mismatch`: the surface hands every reason to p6-f09-03, and that card's AC5 list does not include this one. (b) The key `alert:<provider key>:<reason>` is defined only for refund attempts, and a held capture has no refund attempt. (c) `messaging` is not built at ebook-app 14e521c, and neither p6-f02-07 nor p6-f02-11 depends on a card that builds it. The f02-pay tests pass a `send` that only records, so none of this shows up in them. | In the running app a mismatched capture is held as `captured`, as decided. The alert then either fails, because there are no words for the reason or no `messaging` to send through, or it is collapsed onto one malformed key, so after the first mismatch no further alert is sent. The owner never hears about money held with no order. That defeats the "alert" half of the owner-delegated decision. |
| 2 | Medium | module-map.md:52 (mismatch clause: "never auto-confirmed or auto-refunded"; the same row later says "refunded in full if `accounts.isClosing`"); architecture/deletion-payments.md:30-31 ("Closing or erased: the payment is refunded in full at once"), :73-76 ("every captured payment ends delivered or with its refund decided … never neither"); module-map.md:62 (`account-closure` waits only on `running` and `billing.unclaimed`) | The new hold leaves a payment `captured` with no in-app way out. It also contradicts deletion-payments.md without saying so. For a closing or erased user, deletion-payments refunds at once; the map now never auto-refunds. Closure does not wait for a held payment, because the payment is not `unclaimed`. `admin.act` refuses once `isErasing`. `orders.adminRefund` finds no accepted order. No other admin call reaches `billing.refund` for it. This does not conflict with ADR 0001, which says nothing on mismatches; Decision 2's "exact amount shown" agrees with the hold. | A user closes their account while a mismatched capture lands. The payment is held, closure goes ahead, and erasure begins. The owner's only option is a refund from the Razorpay dashboard, and the app never records it (it has no refund row to settle). So the payment stays `captured` for ever, against the "never neither" rule. This needs a mismatch, which Razorpay's fixed-amount orders almost never produce, plus a close at the same moment. Hence Medium. |
| 3 | Low | board/todo/p6-f02-07-per-book-payment.md:46-49 (AC2), :56-58 (AC5), handoff log; adr/0002-hosting-and-jobs.md:105-113 (queue table) | p6-f02-07 builds most of rulings 9f-9i and the `on`/`setup()` changes (the `billing` and `jobs` rows), but it got no coordinator note. Its AC5 requires every queue it defines to read back ADR 0002's settings, and the newly named queue `jobs.lost` has no row in ADR 0002's queue table. No AC was changed. | p6-f02-07's implementer learns of the mismatch hold, `createBilling`'s `messaging`/`config` and `jobs.lost` only from the map rows. For `jobs.lost` they invent the retry limit, delay and retention, and AC5's read-back test has no ADR values to compare against. |
| 4 | Low | board/todo/p6-f02-04-pay-tests.md:222 (note: "rows 5-11 and 15-19"); :149-150, :157 (9a, 9b, 9j still "open") | The note on p6-f02-04 leaves out KI row 12, the project's `node --test` command with the loader, which names p6-f02-04. The card's own 9a-9j table still marks 9a, 9b and 9j as open. | The test-writer reruns the documented command without `--import` and gets the `.tsx` import error again. This is round 1 Low 11, already in KI, so it is not raised again here. Separately, a reader of the table sees open items that are already ruled. |

Notes: Reviewed knowledge-repo 0379213 (fixes ef44eb7, 5efaab3 vs 294ce25) and ebook-app 14e521c, plus f02-pay 21470bb support.ts. Round 1 Highs closed: High 1 (billing.on for events; subscribe = plan, account-deletion.md:101 unchanged; no event `subscribe(` left in map, choices, account-deletion.md, plans/, todo/ except p6-f02-04's historical review text); High 2 (app alone wires handlers, map:69-74, :100; A19 choices:33-39); High 3 (createOrders({now, catalog, accounts, billing?}) at map:58; KI row 4 names embedded Postgres, db.connect, seedLocal()→setup()). Coordinator notes on 03, 04, 09, 11, 14; Files-to-load edits change only load rows. Mediums 4, 8 and Low 9 fixed. Capture-mismatch text matches HANDOFF decision and does not conflict with ADR 0001. Line budgets ≤ 285; INDEX first; INDEX counts match; known-issues-rule.sh passes. No prototype; docs only.
````

Closure: Passed. Findings 1-4 to known-issues-architecture.md §p6-f02-map-sync round 2

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written from `p6-f02-02-topic-check` round 1 PASS (findings 4-5) and the open map needs of `p6-f02-03` and `p6-f02-04`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: work complete. Map rows `db`, `jobs`, `metering`, `catalog`, `ai-text`, `content-policy`, `billing`, `orders` now match ebook-app `14e521c` and the accepted test-card interfaces; rules 2, 4 and a new rule 10; §Allowed calls gains `subscribe` and type-only imports (this also settles `p6-f02-02-topic-check` finding 8, carried by its `.m1-gathered`: no code change needed); Choices split to `module-map-choices.md` (A16-A21 new). ADR 0009 (proposed) amends ADR 0004 §Settings. `account-deletion.md` gains `db_migrations` and the `jobs` tables. **For the test cards** (full table in `known-issues-architecture.md` §p6-f02-map-sync): **p6-f02-03** — `orders.priceHold` rejected: use `createOrders({now, catalog, billing, accounts})`, `draft(form, {userId, orderId?})` + `summary(orderId)` for `show`, `draft` + `held(orderId)` for `forPayment` (`null` = reshow), `reopen(orderId)` for `leave`; no `currency` argument (₹ until f09's `billing.currencyFor`); Standard is `{refused: 'not-for-sale'}` from `summary`/`accept`, not a reshow; `createCatalog({now})` as already written. **p6-f02-04** — `createOrders` without `jobs`; call `summary(orderId)` before `accept`, which answers `{paymentId, quote}` (or `{reshow}` with no quote shown); import `createFakeProvider` from `billing/index.ts`, not `billing/adapters/fake/index.ts`; a tampered quote is refused `{refused: 'quote'}`; `await` every `catalog` call (`support.ts` `quoteFor` does not); the "no `.tsx` re-export" wording follows m1 AC20's choice. Left for code: `content-policy`'s built `costRef` default `{}` (the map now has it required: `p6-f02-02-topic-check.m1-gathered` finding 10) and `AI_USD_INR=0` (finding 7; ADR 0009 says more than zero). Noted, not in scope: `accounts` exports `refuseStandInUnlessLocal`, which the map's row does not list.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). map level with f02 as built; ADR 0009; priceHold rejected
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to in-progress/. round 1 FAIL: fixing Highs 1-3
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 1 fixes: Highs 1-3 (`on` for event registration, `app` wires every subscription, `billing` optional in `createOrders`; KI rows for 03, 04, 11, 14), Mediums 4 and 8 and Low 9 fixed; 5, 6 (rest), 7, 10-12 to `known-issues-architecture.md`. Ready for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 2). round 1 fixes: on(), app wiring, billing optional
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to in-progress/. taken back before round 2: coordinator added p6-f02-04 items 9f-9j to rule on
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: taken back from review before round 2 to rule on p6-f02-04 items 9f-9j (coordinator); ruled in the map, account-deletion.md and KI rows 15-19. Ready for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 2). round 1 fixes and p6-f02-04 items 9f-9j
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 2 VERDICT: PASS
