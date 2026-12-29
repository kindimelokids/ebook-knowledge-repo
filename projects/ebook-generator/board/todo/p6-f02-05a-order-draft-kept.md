---
id: p6-f02-05a-order-draft-kept
title: "Keep an order's draft with its topic-check outcome, on a database the app connects at start-up"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/orders, ebook-app/src/instrumentation.ts, ebook-app/test]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t, p6-f02-02-topic-check]
repo: ebook-app
claimed_by:
claimed_at:
branch: card/p6-f02-05a-order-draft-kept
created: 2026-12-29
---

# p6-f02-05a-order-draft-kept — Keep an order's draft with its topic-check outcome

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

The orders base, cut out of `p6-f02-05` by `p6-f02-recut-05` (plan `plans/feature-02-order.md` Risk 15). `orders`
gets its data and its first behaviour: `setup()`, `createOrders`, the `orders_orders` table with its account-deletion
row honoured by `eraseUser`, and `draft`, which keeps the form as the user's open order and runs the topic check itself,
keeping the outcome (map row `orders`, A26). The web process connects its database and runs every module's `setup()`
at start-up, so a route and `p6-f04-01-dated-disclaimer-wording.m2-gathered`'s start-up check have a database. No
screen and no route: `p6-f02-05` puts `draft` behind the form. Every later f02 card reaches this one through `05`.

## Why these dependencies

`p6-f02-01-order-form.f1-no-word-outside-t` (the `orders` module and its form model; the chain's open card),
`p6-f02-02-topic-check` (`db`, and `content-policy`'s `checkTopic` that `draft` calls). `catalog` is on master
(`631e716`) and is only passed in. It shares no module with `p6-f02-07` (in progress), so the two may run at once.

## Acceptance criteria

- [ ] AC1 — Given the module, then `orders/index.ts` exports `setup()` (runs `db.migrate('orders', …)` over its own
  `migrations/` folder, creating `orders_orders`) and `createOrders({now, catalog, accounts, billing?, contentPolicy?})`
  as map row `orders` has it; `billing` is accepted and unused here (`p6-f02-11`'s); built with `{now, catalog,
  accounts}` only (as `tests/f02-quote/support.ts` builds it), `draft` keeps the form with no outcome and answers
  `{orderId}` (A26).
- [ ] AC2 — Given a signed-in user's form and `contentPolicy`, when `draft(form, {userId})` runs, then the form is kept
  as entered as that user's open order in `orders_orders`, `contentPolicy.checkTopic(topic, lang, {orderRef: orderId})`
  runs once, outside any `db.tx` (map rule 9, `provider-calls.md` §The rule: a test counts open transactions on a
  separate connection when the fake check is called, as `tests/f02-pay` invariant 5 does), its outcome is kept with
  the form, and the answer is: clear or sensitive → `{orderId}`; refused → `{refused: 'topic', category, reason,
  orderId}` (`reason` in the form's language); could not run → `{refused: 'check-unavailable', orderId}`.
- [ ] AC3 — Given an open order, when `draft(form, {userId, orderId})` runs again, then the same row is updated, and the
  check runs again only when the topic or the language changed or the kept outcome is `unavailable`; otherwise the kept
  outcome is reused and `checkTopic` is not called (shown by a counting fake). An `orderId` that is another user's, or
  that no open order has, changes nothing and answers `{refused: 'not-found'}`.
- [ ] AC4 — Given a user with open orders, when `eraseUser(userId, bookIds)` runs, then every `orders_orders` row of that
  user is erased and another user's rows stay (`architecture/account-deletion.md`: `orders_orders` → erased, rule 8).
- [ ] AC5 — Given the web process starting (`src/instrumentation.ts` `register`), then after the stand-in refusal it
  already makes it calls `db.connect` with `DATABASE_URL`, then `setup()` of every module on master that exports one,
  in rank order (`metering`, `catalog`, `content-policy`, `orders`); without `DATABASE_URL` it refuses to start with a
  message naming the variable (owner-delegated 2026-12-29: recommended option, plan Risk 15); a second `register` in
  one process connects nothing twice. `npm test` stays green: `test/helpers/server.ts` `startApp` gives the app a
  throwaway Postgres (`test/helpers/pg.ts`) unless the caller passes `DATABASE_URL`, and `test/instrumentation.test.ts`
  is amended only for the database.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks row 15 | where this card sits |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC10, AC10a) | the behaviour `draft` serves |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `db`, `content-policy`, `orders`), §Files no module owns, §Rules every module keeps (2, 4, 8, 9) | boundaries |
| `projects/ebook-generator/architecture/account-deletion.md` §What every owned item becomes (the `orders_` row) | rule 8 |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule | no model call inside a `db.tx` |
| `projects/ebook-generator/architecture/known-issues-architecture-part2.md` §p6-f02-map-sync-2: rulings (AC1 row) | why `draft` runs the check |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Any screen or route, the form's refusal messages, composing `createOrders` and `createContentPolicy` in `app` →
  `p6-f02-05`. Missing fields and page ranges → `p6-f02-08`. `summary`, `held`, `reopen` → `p6-f02-09`.
  `accept`, the handlers, `listFor`, the worker entry, `billing.setup()` at start-up → `p6-f02-11`.
- The start-up's disclaimer-draft check → `p6-f04-01-dated-disclaimer-wording.m2-gathered` (after this card).
- Any new dependency (`package.json` is not this card's: if one is needed, stop and release), and any edit under
  `src/app`, `content-policy`, `catalog`, `db`, `tests/f02-pay` or `tests/f02-quote`. `modules:` lists `ebook-app/test`,
  never one file under it (known-issues-architecture.md §p6-f02-tooling-adr-and-map-rows round 1, finding 1).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: written by `p6-f02-recut-05` (plan `plans/feature-02-order.md` Risk 15), from `p6-f02-05`'s stop report. Not claimed. If it will not finish in one session, split start-up (AC5) from `draft` (AC1-AC4) by the drift protocol.
