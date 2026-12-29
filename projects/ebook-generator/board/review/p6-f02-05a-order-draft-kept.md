---
id: p6-f02-05a-order-draft-kept
title: "Keep an order's draft with its topic-check outcome, on a database the app connects at start-up"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/orders, ebook-app/src/instrumentation.ts, ebook-app/next.config.ts, ebook-app/test]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t, p6-f02-02-topic-check]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T18:36:11+0530
branch: card/p6-f02-05a-order-draft-kept
created: 2026-12-29
review_round: 1
review_lines: 1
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
keeping the outcome (map row `orders`, A26). The web process gets its database at start-up as ADR 0002 Decisions 1
and 6 have it (locally `embedded-postgres`, started by the same command), and runs the named modules' `setup()`, so
`p6-f04-01-dated-disclaimer-wording.m2-gathered`'s start-up check and `p6-f02-05`'s first route have a database. No
screen and no route: `p6-f02-05` puts `draft` behind the form. Every later f02 card reaches this one through `05`.

## Why these dependencies

`p6-f02-01-order-form.f1-no-word-outside-t` (the `orders` module and its form model; the chain's open card),
`p6-f02-02-topic-check` (`db`, and `content-policy`'s `checkTopic` that `draft` calls). `catalog` is on master
(`631e716`) and is only passed in. It shares no module with `p6-f02-07` (in progress), so the two may run at once.

## Acceptance criteria

- [x] AC1 — Given the module, then `orders/index.ts` exports `setup()` (runs `db.migrate('orders', …)` over its own
  `migrations/` folder, creating `orders_orders`), `eraseUser(userId, bookIds)` (erases every `orders_orders` row of
  that user, another user's stay: `account-deletion.md`, rule 8) and `createOrders({now, catalog, accounts, billing?,
  contentPolicy?})` as map row `orders` has it. `createOrders` is **synchronous**: it returns the functions, never a
  Promise (`tests/f02-quote/support.ts` `newOrders` reads `o.draft` without `await`). `billing` is accepted and unused
  here (`p6-f02-11`'s); built without `contentPolicy`, `draft` keeps the form with no outcome and answers `{orderId}` (A26).
- [x] AC2 — Given a signed-in user's form and `contentPolicy`, when `draft(form, {userId})` runs, then the form is kept
  as entered as that user's open order in `orders_orders`, `contentPolicy.checkTopic(topic, lang, {orderRef: orderId})`
  runs once, outside any `db.tx` (map rule 9, `provider-calls.md` §The rule: a test counts open transactions on a
  separate connection when the fake check is called, as `tests/f02-pay` invariant 5 does), its outcome is kept with
  the form, and the answer is: clear or sensitive → `{orderId}`; refused → `{refused: 'topic', category, reason,
  orderId}` (`reason` in the form's language); could not run → `{refused: 'check-unavailable', orderId}`. The topic
  check is `draft`'s **last** step: a refusal decided without a model call (a missing field, `p6-f02-08`; a type off
  sale, `p6-f05-11`) answers before it and spends no `ai-text` call (known-issues-f05 §p5-04 round 2, finding 5;
  map row `orders`); here, with neither built yet, a test shows the check is reached only after the form is stored.
- [x] AC3 — Given an open order, when `draft(form, {userId, orderId})` runs again, then the same row is updated, and the
  check runs again only when the topic or the language changed, the kept outcome is `unavailable`, or no outcome is
  kept (a draft an earlier refusal stopped before the check: a missing field, 08; a type off sale, `p6-f05-11`; a test
  stores such a draft and shows the next `draft` with the same topic runs the check); otherwise the kept outcome is reused and `checkTopic` is not called (shown by a counting fake). An `orderId` that is another user's, or
  that no open order has, changes nothing and answers `{refused: 'not-found'}`.
- [x] AC4 — Given the web process starting (`src/instrumentation.ts` `register`, after the stand-in refusal it already
  makes), then its database is, by ADR 0002 Decisions 1 and 6: `DATABASE_URL` when set, in any mode; else, under
  `APP_MODE=local`, an `embedded-postgres` it starts (the package and calls `test/helpers/pg.ts` uses, imported only on
  this path, as it is a devDependency) with its data in `LOCAL_PG_DIR` (default `.tmp/postgres`, git-ignored by the
  existing `.tmp/` line, kept between runs) on `LOCAL_PG_PORT` (default 54329), and `process.env.DATABASE_URL` set to
  it. A server already answering on that port is reused only when its `data_directory` is this checkout's resolved
  `LOCAL_PG_DIR`; otherwise start-up refuses, naming `LOCAL_PG_PORT`, and never uses another checkout's Postgres (a
  test starts a server on another folder at the port and sees the refusal; plan Risk 15). An empty `DATABASE_URL`
  counts as unset; in any other mode, a refusal naming `DATABASE_URL`. Then it calls
  `db.connect`, then `setup()` of exactly `metering`, `catalog`, `content-policy`, `orders`, in that order (not
  `billing`'s, even once `p6-f02-07` merges: that is `p6-f02-11`'s), then `db.close()`: the pool is released, the
  Postgres stays. No route relies on `register`'s module state (whether Next shares it with route code is UNVERIFIED):
  a test runs `register`, then imports a second instance of `db` (a query-string import, as a separately compiled
  bundle would be), connects it to `process.env.DATABASE_URL` and reads `orders_orders`. The route proof under
  `next dev` and `next build` + `next start` is `p6-f02-05` AC3. `next.config.ts` may change only to list
  `embedded-postgres` in `serverExternalPackages`, if Next will not load it otherwise.
- [x] AC5 — Given `npm test`, then every suite stays green, `test/server-helper.test.ts` unchanged: `startApp` passes the
  app a fresh temporary `LOCAL_PG_DIR` and a free `LOCAL_PG_PORT`, and sets `DATABASE_URL` to an empty string in the
  child's environment, so a `DATABASE_URL` in the developer's shell or `.env.local` is never reached (that Next's env
  loading leaves a set variable alone is UNVERIFIED: a test with `DATABASE_URL` pointing at a second throwaway Postgres
  shows the app wrote nothing there); `stop()` removes that temporary folder, and an exit hook in the test process
  removes any a caller never stopped (the leak probe's); so the Postgres is the app's child, inside its process
  group, ended by `stop()` and covered by the leak probe's group check, and the test process holds no Postgres that could
  keep its loop alive; `test/instrumentation.test.ts` is amended only for the database. **Risk named:** if
  `embedded-postgres` starts its child outside the server's process group, `leak-probe.ts` (which never calls `stop()`)
  leaves it running and `server-helper.test.ts` fails or times out. Run that test first, before AC1-AC3; if it fails,
  never weaken it: finish AC1-AC3, then stop and report to the coordinator with what the probe showed, before releasing
  to review. The coordinator cuts AC4-AC5 into a new card and adds it to the `depends_on` of `p6-f02-05` and
  `p6-f04-01…m2` before this card closes (plan Risk 15).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks row 15 | where this card sits, and the start-up choice |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC10, AC10a) | the behaviour `draft` serves |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `db`, `content-policy`, `orders`), §Files no module owns, §Rules every module keeps (2, 4, 8, 9) | boundaries |
| `projects/ebook-generator/architecture/module-map-surface.md` §Settings (rows `DATABASE_URL`, `LOCAL_PG_DIR`, `LOCAL_PG_PORT`) | the start-up's settings |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (1, 6) | the local database comes with the command |
| `projects/ebook-generator/architecture/account-deletion.md` §What every owned item becomes (the `orders_` row) | rule 8 |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule | no model call inside a `db.tx` |
| `projects/ebook-generator/architecture/known-issues-architecture-part2.md` §p6-f02-map-sync-2: rulings (AC1 row) | why `draft` runs the check |
| `ebook-app/tests/f02-quote/support.ts` (`newOrders`) | builds `createOrders({now, catalog, accounts})` without `await` (AC1) |
| `ebook-app/tests/f02-pay/support.ts` (`makeOrders`, `clearTopicCheck`) and `ebook-app/tests/f02-pay/VERIFY.md` §Invariants (5) | how the pay suite builds `orders`; the open-transaction count (AC2) |
| `ebook-app/test/helpers/server.ts`, `ebook-app/test/helpers/pg.ts`, `ebook-app/test/helpers/leak-probe.ts`, `ebook-app/test/server-helper.test.ts` | AC4-AC5 |
| `ebook-app/src/instrumentation.ts`, `ebook-app/test/instrumentation.test.ts`, `ebook-app/test/startup-refusal.test.ts`, `ebook-app/src/modules/db/index.ts` (`connect`, `close`) | AC4: the stand-in refusal stays first; the pool `register` opens and closes |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Any screen or route, the form's refusal messages, composing `createOrders` and `createContentPolicy` in `app` →
  `p6-f02-05`. Missing fields and page ranges → `p6-f02-08`. `summary`, `held`, `reopen` → `p6-f02-09`.
  `accept`, the handlers, `listFor`, the worker entry, `billing.setup()` at start-up → `p6-f02-11`.
- The start-up's disclaimer-draft check → `p6-f04-01-dated-disclaimer-wording.m2-gathered` (after this card).
- Any new dependency (`package.json` is not this card's: if one is needed, stop and release), and any edit under
  `src/app`, `content-policy`, `catalog`, `db`, `tests/f02-pay` or `tests/f02-quote`; `next.config.ts` beyond AC4's line. `modules:` lists `ebook-app/test`,
  never one file under it (known-issues-architecture.md §p6-f02-tooling-adr-and-map-rows round 1, finding 1).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 3 items fixed (a leaked shared-memory segment per stopped app: `startApp` now waits for the Postgres to shut down; the bundler's `new URL('./migrations')` failure: `orders.ts` uses `dirname`, the start-up loads the modules natively; `next.config.ts` change dropped as unneeded).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: written by `p6-f02-recut-05` (plan `plans/feature-02-order.md` Risk 15), from `p6-f02-05`'s stop report. Not claimed. If it will not finish in one session, stop after AC1-AC3 and report to the coordinator (AC5's split path; reworded at `p6-f02-recut-05`'s closure).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` round 1 fixes): AC4 follows ADR 0002 D1, D6 (local `embedded-postgres`, refusal only outside local; coordinator decision, owner-delegated 2026-12-29: recommended option), names exactly four `setup()` calls, closes `register`'s pool and proves a second `db` instance reaches the database; AC1 `createOrders` synchronous, `eraseUser` folded in; AC2 the topic check last (f05 §p5-04 r2 f5); AC5 the leak-probe risk and the split path; `ebook-app/next.config.ts` added to `modules:`; both `support.ts` files and the test helpers added to Files to load.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` closure, coordinator-sanctioned, owner-delegated 2026-12-29: recommended options): round 2 findings 1-4, 9, 10 fixed here. AC4: a Postgres on the port is reused only if its `data_directory` is this checkout's `LOCAL_PG_DIR`, else refusal naming `LOCAL_PG_PORT`, with a test (f1); an empty `DATABASE_URL` counts as unset. AC5: `startApp` clears `DATABASE_URL` in the child, with a test (f2); `stop()` and an exit hook remove the temporary folder (f10); the split path is now stop-and-report to the coordinator, who cuts the card and wires `depends_on` before this card closes (f4). AC3: the check also runs when no outcome is kept (f3). Files to load: `src/instrumentation.ts`, the two start-up tests, `db/index.ts` (f9).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (implementer): AC1-AC5 done on `card/p6-f02-05a-order-draft-kept` (app repo, head 3904289, base 7e3901b), tests first (f7d4602). Leak probe passed: the Postgres is the app's child inside its process group; `startApp` gives a temp `LOCAL_PG_DIR`, a free `LOCAL_PG_PORT`, `DATABASE_URL=''`; `stop()` and an exit hook end the group gracefully and remove the folder. No split needed. Found and not fixed (outside `modules:`): (1) `metering`, `catalog`, `content-policy` find their migrations by `new URL('./migrations', import.meta.url)`, which Turbopack cannot resolve (a folder), so any bundle that imports them (`p6-f02-05`'s routes) fails with "Can't resolve './migrations'"; `register` therefore loads `db`, those three and `orders/orders.ts` natively with `import(/* turbopackIgnore */ file URL)`; `orders.ts` uses `dirname(fileURLToPath(import.meta.url))` and bundles. (2) `next build` and `next dev` warn 4 times that `instrumentation.ts` uses Node modules in the edge build; Next's remedy is a second file imported only on the Node runtime, outside `modules:`. (3) macOS allows 32 SysV shared-memory segments; a Postgres killed with SIGKILL leaves one, and 31 orphans (nattch 0) from this session's runs and others' had to be removed with `ipcrm` before any Postgres would start. Hand runs (ADR 0010): `tests/f02-quote` 31 tests, 18 pass, 13 red (all `orders.summary/held/reopen` not implemented, `p6-f02-09`); `tests/f02-pay` 68 tests, 0 pass (billing and jobs modules missing, `p6-f02-07`).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). AC1-AC5 done, full suite green; leak probe passed, no split
