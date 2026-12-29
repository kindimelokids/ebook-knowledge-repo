# Known issues — architecture (part 2)

> The continuation of [known-issues-architecture.md](known-issues-architecture.md), which reached 300 lines. Same rule:
> Medium and Low review findings and map rulings on architecture documents, kept here instead of as cards
> (`factory/standards/review-loop.md` §Follow-up cards). Read when the code for the named module is planned or built.

## INDEX
1. [p6-f02-map-sync-2: rulings, and what each card does](#p6-f02-map-sync-2-rulings-and-what-each-card-does) — `orders`, `content-policy`, `billing`, `jobs`, `db`, `book-model`, `ai-text`, `validator`, `library`, `generation`, `edits`, `app`: `contentPolicy` and `draft`'s check, `refundUnclaimed`'s builder, `listFor` moved to f02-11, `content-policy`'s refusals and `draftsInForce`, `jobs` → `db` and `db.raw`, the schema check in `book-model` and `createdAt`
2. [p6-f02-map-sync-2: open items](#p6-f02-map-sync-2-open-items) — `app`, `content-policy`, `db`, `jobs`, `library`, `book-model`, `ai-text`: no card yet for the start-up draft check; pool size UNVERIFIED; card texts to bring level

## p6-f02-map-sync-2: rulings, and what each card does

Source: card `p6-f02-map-sync-2` (AC1-AC7), 2026-12-29, the architect, from ebook-app master `ebe800b` and the branches
named in [module-map-choices.md](module-map-choices.md) A23-A26. Not review findings: the map's decision on each point,
the alternative it beat, and the card that builds it. **No ruling needs a change to `tests/f02-pay` or `tests/f02-quote`.**

Modules: `orders`, `content-policy`, `billing`, `jobs`, `db`, `book-model`, `ai-text`, `validator`, `library`, `generation`, `edits`, `app`.

| AC | Map decision (row) | Rejected, and why | Builds it | Suites |
|---|---|---|---|---|
| 1 | `createOrders({…, contentPolicy?})`, the `content-policy` instance; `draft` itself runs `checkTopic(topic, lang, {orderRef})` and keeps the outcome with the form, re-checking only on a changed topic or language or a kept `unavailable`; `accept` refuses an order with no clear outcome (`orders`; A26) | the route checks and hands the result to `draft` (a route can skip it; the 14 orders tests fail); `policy` (edits `support.ts:178`); `contentPolicy` required (breaks `tests/f02-quote/support.ts:109`, which passes none) | `p6-f02-05` (`draft`'s check), `p6-f02-10` (`accept` fail-closed) | unchanged: f02-pay passes `contentPolicy`; f02-quote passes none and never calls `accept` |
| 2 | `p6-f02-11`'s handler claims and accepts; a second payment for an accepted order stays `unclaimed`; `p6-f09-09` adds the `refundUnclaimed` call; the `isClosing` branch is the deletion plan's (`orders` Subscribes to; `billing` row names `claim` 07, `refundUnclaimed` 09-09) | keep the row as it was (11's implementer would build a refund its Out of scope excludes, or fail review against the map); have 07 build `refundUnclaimed` unused (dead code, its tests moved to `p6-f09-02` AC6) | `p6-f02-11`, `p6-f09-09` | unchanged: `orders-pay.test.ts:215` allows `unclaimed` or `refund-owed` |
| 3 | `listFor(userId)` moves to `p6-f02-11`, row 6's shape, a field not yet known `null`; `p6-f08-05` and `-06` read it (`orders` row; f08 plan §Library interface row 6, Risk 13) | leave it in `p6-f08-05` (11's AC1 fails: `orders-pay.test.ts:33`, `worker-kill.test.ts:64, :101` call it); rewrite those tests over `order(orderId)` (a test card for a suite already merged) | `p6-f02-11` | unchanged |
| 4 | `createContentPolicy({ai, now})`; `disclaimer` and `draftsInForce` answer `{error: 'invalid-input', field: 'at'}`, never throw; `setDisclaimer`'s refusals `{error: 'invalid-input', field}` and `{error: 'invalid-text', rule, field}`; `policy_disclaimers` append-only by row triggers (002) and a truncate statement trigger (003); start-up calls `draftsInForce` (A25; surface §Settings) | `disclaimer` throwing on a bad `at` (one module, two failure styles; a caller in `generation` would crash an attempt); the map's `{refused}` form (renames built, tested code for uniformity only; `{error: 'no-wording'}` is already the row's); for start-up see A25 | built: `p6-f04-01` and its `.m1-gathered` (merged at `721b23a`); start-up call: no card ([open items](#p6-f02-map-sync-2-open-items) 1) | none touched |
| 5 | `jobs` → `db`, the one same-rank edge; `db.raw(sql, args?) → [{command, rowCount, rows}]`, never in a `db.tx`; pg-boss built over `db.raw`, `send` in a tx over `db.query` (`db`, `jobs` rows; Allowed calls; A23). No ADR change: ADR 0002 Decision 3 already needs the edge | pg-boss's own pool (no URL reaches `createJobs` in the suite; a second pool outside `db`); renumber `db` (every rank shifts); the caller passes its transaction (a vendor type in `db`'s `index.ts`) | `p6-f02-07`, which adds `ebook-app/src/modules/db` to its `modules:` (done on its card by this card) | unchanged: `support.ts:57` checks `db`'s five members and allows more |
| 7 | `book-model` gains `schemaProblem`, `unsupportedKeyword`, `strictSchema`, type `JsonSchema`, and `versionTime(ms)`, the one place the `+05:30` offset is written; `ai-text` may call `book-model`; `validate(content, createdAt)`, the year at the offset written in `createdAt`; `freeChecks`' `ctx.createdAt`, `not-checked` without it; `addVersion(…, {originRef, createdAt})`, stored, never stamped (A24) | see A24: the check kept in `ai-text`; a third module; `library` stamping; UTC | the move: `p6-f03-01`'s round-1 fix (coordinator); `ctx.createdAt`: `p6-f03-06`; `addVersion`'s `createdAt`: `p6-f03-02`; the maker's stamp: `p6-f03-10`, passed to both calls by `p6-f03-11` | none on master; `p6-f03-01`'s own tests follow its fix |

AC6: `p6-f02-07` and `p6-f02-11` already name this card in `depends_on` (coordinator edits, 2026-12-29). The `book-model`
→ `ai-text` import found on `p6-f03-01` (rank 0 → 2) is removed by A24; no ruling here adds an upward edge.

## p6-f02-map-sync-2: open items

Source: card `p6-f02-map-sync-2`, 2026-12-29, the architect. For the coordinator, who cuts or edits the cards named.

Modules: `app`, `content-policy`, `db`, `jobs`, `library`, `book-model`, `ai-text`.

| # | Item | Carrier |
|---|---|---|
| 1 | No card calls `content-policy.draftsInForce` at start-up (A25, surface §Settings). It needs `ebook-app/src/instrumentation.ts` (a root config file, named in `modules:`) and the worker entry. It must land before the first sale (C6); `draftsInForce` is on master since `721b23a` | none: a new card, the coordinator's |
| 2 | `db.raw` shares the app's pool with every handler's `db.tx`. The worker's summed queue concurrency (ADR 0002 §Queues) plus pg-boss's own fetches may exceed `pg`'s default pool of 10, and a handler holding a client while pg-boss waits for one would stall. UNVERIFIED: the reviewer's throwaway ran the pay suite green, at test scale only | `p6-f02-07` measures it or sizes the pool from the queue table, and says which in its handoff |
| 3 | `p6-f03-02` AC2 writes the call `addVersion(…, disclaimerRev, {originRef})`; the map now has `{originRef, createdAt}`. `p6-f03-06` (`freeChecks`), `p6-f03-10` (the attempt) and `p6-f03-11` (its `freeChecks` and `addVersion` calls) do not mention `createdAt` | coordinator edit of those cards' ACs |
| 4 | A24 follows an unmerged branch, `p6-f03-01` (round 1 High 1 and Medium 2, its fix pending). If its fix changes an interface, the map is changed again (rule 7). `p6-f04-01…m1-gathered`'s interface is merged (`721b23a`); its `.m2-gathered` must keep it or change the map | `p6-f03-01`'s and `p6-f04-01…m2-gathered`'s reviewers |
| 5 | `p6-f08-05`'s Goal ("It adds `orders.listFor`") and `p6-f08-06`'s dependency line still say 05 builds `listFor`; this card left a dated note in each handoff log instead of editing their text | coordinator, when either is next edited |
