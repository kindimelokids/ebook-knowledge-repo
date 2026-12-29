---
id: p6-f02-map-sync
title: "Bring the module map and ADRs level with what f02 built and what its test cards assume"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/adr, projects/ebook-generator/architecture/known-issues-architecture.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T13:53:05+0530
branch: 
created: 2026-12-29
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

- [ ] AC1 — (a) Finding 4 (Medium) of `p6-f02-02-topic-check` round 1, `module-map.md` rows `db`, `metering`, `ai-text`, `content-policy`; `db/index.ts:13,19; metering/index.ts:10; content-policy/index.ts:22,46-47`: "The public interfaces differ from the map, and rule 7 makes each difference a map change. Declared by the author: the ledger table `db_migrations`; the `{unavailable:true}` result; `category` on a refusal; the `costRef` argument; `record`'s `at` and null cost. Not declared: `connect`, `close`, `setup` (two modules), and the factories `createAiText`, `createContentPolicy`, `settingsFromEnv`, `fakeAdapter`. `db_migrations` also needs its row in account-deletion.md (rule 8)." Concrete failure: "p6-f02-03's tests were already written against a `db` contract the map does not state. The next card that reads the map row for `checkTopic` or `db` codes against shapes that do not exist." Done when: the map rows match what was built, and `db_migrations` has its row in `account-deletion.md`.
- [ ] AC2 — (b) Finding 5 (Medium), `ai-text/settings.ts:14-15, 54, 81; ADR 0004 §Settings`: "`AI_SCHEMA_MODE` and `AI_USD_INR` are not in the accepted ADR's settings table. ADR 0004 is accepted, so adding them needs a new ADR or a known-issues entry." Concrete failure: "A later session that reads ADR 0004 §Settings cannot learn that strict mode exists, or how rupee costs are worked out." Done when: a new ADR records both settings (values, defaults, source of the 93.5 rate) and says it amends ADR 0004 §Settings.
- [ ] AC3 — (c) The map rows `p6-f02-03` needs, from "Map additions needed" on `board/todo/p6-f02-03-quote-tests.md`, copied: 1. `catalog`: `quoteById(quoteId) -> Quote | null` (reads back a stored `catalog_quotes` row; Quote `{quoteId, userId, tierId, pageRange, price: {minor, currency}, at}`). 2. `catalog`: `createCatalog({db, now})` (the factory taking `db` and an injected clock, map rule 4) and `seedLocal()` (loads G5's seed data file into the tables). 3. `orders`: `priceHold({catalog, userId, currency, now}) -> {show(spec) -> Quote | {refused}, forPayment(spec) -> {quote, reshow}, leave()}` (the quote seen on the summary, held while the order is open and unchanged, f02 AC16-AC17). 4. `orders`: its `index.ts` loads under `node --test` (m1 AC(b)). Done when: each is in the map, or refused with a reason in `known-issues-architecture.md`.
- [ ] AC4 — (d) The interfaces `p6-f02-04` assumes, the "Assumed" table in `tests/f02-pay/VERIFY.md` on branch `card/p6-f02-04-pay-tests` (ebook-app `21470bb`): `jobs` `createJobs(...)`, `billing` `createBilling(...)` and its `pay`/`payment`/`handleProviderEvent`/`subscribe`/`claim`/`refundUnclaimed` shapes, the fake provider's `createFakeProvider` and `webhook`, `catalog` and `orders` as in AC3 plus `createOrders`, `draft`, `summary`, `accept`. Done when: each the architect accepts is in the map, and each it rejects is recorded (card handoff log and `known-issues-architecture.md`) with the shape to use instead, so the test card can adapt.
- [ ] AC5 — `p6-f02-06-catalog-quote` and `p6-f02-09-price-shown-and-held` depend on this card.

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

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written from `p6-f02-02-topic-check` round 1 PASS (findings 4-5) and the open map needs of `p6-f02-03` and `p6-f02-04`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
