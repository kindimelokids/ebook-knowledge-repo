---
id: p6-f02-17-local-order-makes-the-book.m1-gathered
title: "Local order: owner check inside orders.order, web generation, translate=no rule, re-check under the lock, jobs stopped on reload"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/orders, ebook-app/src/app/composition.ts, ebook-app/src/app/orders, ebook-app/test/orders-local-make.test.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: []
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-30T14:31:49+0530
branch: card/p6-f02-17-local-order-makes-the-book.m1-gathered
created: 2026-12-30
---

# p6-f02-17-local-order-makes-the-book.m1-gathered — Local order: review leftovers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered follow-up (`review-loop.md` §Follow-up cards). Source: review of `p6-f02-17-local-order-makes-the-book`
round 1 (PASS), findings 1-5, verbatim on its done card. Nothing in milestone A waits for it.

`modules:` holds `src/app/orders/[orderId]/page.tsx` beside `orders` and `src/app/composition.ts` because it is the one
caller of `orders.order`: finding 1's fix changes that call.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium), verbatim: "`orders.order(orderId)` returns any user's accepted order. Only
  `src/app/orders/[orderId]/page.tsx:28` checks whose it is. `draftOf` takes `{userId}` and checks this inside
  `orders`." Concrete failure: "No failure on this branch: the one caller compares `view.userId`, and the AC4 test gets
  404 with no topic shown. A later route that calls `orders.order` without that comparison would show another user's
  topic and stage." (`src/modules/orders/orders.ts:931-950` (`order`))
- [ ] AC2 — Finding 2 (Low), verbatim: "The web builds `generation` with attempt functions that throw (`inTheWorker`),
  because `generation` has no interface that offers only `start` and `status`." Concrete failure: "No failure scenario
  identified. The jobs adapter (`jobs/adapters/pg-boss/index.ts:53,172,196`) calls `boss.work`, the give-up worker and
  the lost-entry sweep only when `role === 'worker'`, so the web never runs the handler. It would fail only if `jobs`
  later ran handlers or give-up for the `web` role: each attempt would end as `crash`." (`src/app/composition.ts:54-87`)
- [ ] AC3 — Finding 3 (Low), verbatim: "The rendered-words check now skips a `translate="no"` element that holds one
  token with no space and at least one character that is not a letter or digit." Concrete failure: "Words would get
  through only if someone deliberately marks one, for example `<code translate="no">e-book</code>`; it would then pass
  the "no English on the Hindi page" check. The self-test (`rendered-words.test.ts:255-267`) shows that phrases,
  plain words, nested elements and unmarked names are still read." (`test/helpers/rendered.ts:32-41`)
- [ ] AC4 — Finding 4 (Low), verbatim: "When the topic needs checking again, the check runs before the transaction and
  its row lock." Concrete failure: "Two "Make my book" requests at once, on an order whose topic was only checked by
  the stand-in, each call the live topic check: two paid calls, one book. The lock still means only one book and one
  job, as tested." (`src/modules/orders/orders.ts:897-905`)
- [ ] AC5 — Finding 5 (Low), verbatim: "`stop()` on the web's `jobs` instance is only ever called by tests."
  Concrete failure: "Under `npm run dev`, each hot reload of `composition.ts` starts another pg-boss instance with its
  own pool, and the old one is never stopped. Connections pile up until the dev server restarts."
  (`src/app/composition.ts:88`)

Each AC gets a test named after it that fails before the change (AC2: a test that no web attempt can run, or the
interface the module map gives, whichever the fix takes).

## Note for the architect (not this card's work)

`architecture/module-map.md`'s `orders` row is behind (`known-issues-architecture-part2.md` §11): it lacks
`makeLocally`, `order`, `OrderView`, `MakeAnswer`, `TextAi`, the deps `library`, `generation`, `textAi`, and the kept
outcome's `checked_by`; the `app` row lacks `composeFor`, `textAiOf` and the route `/orders/[orderId]`; `languages`'
`LangInfo` gains `script`. The shapes are in the handoff log of `done/p6-f02-17-local-order-makes-the-book.md`. A code
card cannot hold `module-map.md`, so the update belongs to the architect's next card that holds it.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-17-local-order-makes-the-book.md` §Review, §Handoff log | the five findings, verbatim; the shapes |
| `architecture/module-map.md` §Modules (rows `orders`, `generation`, `jobs`, `app`) | interfaces |
| `ebook-app/src/modules/orders/orders.ts`, `ebook-app/src/app/composition.ts` | the code the findings name |

## Out of scope

- A start-and-status-only facade in `generation` itself: that is `generation`'s module, not this card's. If AC2 needs
  it, record it in the handoff log and release to `todo/` for a re-cut.
- The module map's update (above).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (implementer of `p6-f02-17-local-order-makes-the-book`, coordinator's
  word): seeded from round 1's findings 1-5. Not claimed.
- 2026-12-30 coordinator: modules re-cut: `src/app/orders/[orderId]/page.tsx` -> `src/app/orders` (that folder holds only this route); `fm_list` in factory/scripts/lib.sh refuses `[` or `]` in an item, so a Next.js dynamic-route path cannot be listed. A factory fix for bracketed paths is left to the next p0f batch.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: claimed.
