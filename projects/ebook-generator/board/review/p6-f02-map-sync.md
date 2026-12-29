---
id: p6-f02-map-sync
title: "Bring the module map and ADRs level with what f02 built and what its test cards assume"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/adr, projects/ebook-generator/architecture/known-issues-architecture.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T13:53:05+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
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
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written from `p6-f02-02-topic-check` round 1 PASS (findings 4-5) and the open map needs of `p6-f02-03` and `p6-f02-04`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: work complete. Map rows `db`, `jobs`, `metering`, `catalog`, `ai-text`, `content-policy`, `billing`, `orders` now match ebook-app `14e521c` and the accepted test-card interfaces; rules 2, 4 and a new rule 10; §Allowed calls gains `subscribe` and type-only imports (this also settles `p6-f02-02-topic-check` finding 8, carried by its `.m1-gathered`: no code change needed); Choices split to `module-map-choices.md` (A16-A21 new). ADR 0009 (proposed) amends ADR 0004 §Settings. `account-deletion.md` gains `db_migrations` and the `jobs` tables. **For the test cards** (full table in `known-issues-architecture.md` §p6-f02-map-sync): **p6-f02-03** — `orders.priceHold` rejected: use `createOrders({now, catalog, billing, accounts})`, `draft(form, {userId, orderId?})` + `summary(orderId)` for `show`, `draft` + `held(orderId)` for `forPayment` (`null` = reshow), `reopen(orderId)` for `leave`; no `currency` argument (₹ until f09's `billing.currencyFor`); Standard is `{refused: 'not-for-sale'}` from `summary`/`accept`, not a reshow; `createCatalog({now})` as already written. **p6-f02-04** — `createOrders` without `jobs`; call `summary(orderId)` before `accept`, which answers `{paymentId, quote}` (or `{reshow}` with no quote shown); import `createFakeProvider` from `billing/index.ts`, not `billing/adapters/fake/index.ts`; a tampered quote is refused `{refused: 'quote'}`; `await` every `catalog` call (`support.ts` `quoteFor` does not); the "no `.tsx` re-export" wording follows m1 AC20's choice. Left for code: `content-policy`'s built `costRef` default `{}` (the map now has it required: `p6-f02-02-topic-check.m1-gathered` finding 10) and `AI_USD_INR=0` (finding 7; ADR 0009 says more than zero). Noted, not in scope: `accounts` exports `refuseStandInUnlessLocal`, which the map's row does not list.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). map level with f02 as built; ADR 0009; priceHold rejected
