---
id: p6-f02-17-local-order-makes-the-book.m1-gathered
title: "Local order: owner check inside orders.order, web generation, translate=no rule, re-check under the lock, jobs stopped on reload"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/orders, ebook-app/src/app/composition.ts, ebook-app/src/app/orders, ebook-app/test/orders-local-make.test.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: []
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-30T14:31:49+0530
branch: card/p6-f02-17-local-order-makes-the-book.m1-gathered
created: 2026-12-30
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 1 (Medium), verbatim: "`orders.order(orderId)` returns any user's accepted order. Only
  `src/app/orders/[orderId]/page.tsx:28` checks whose it is. `draftOf` takes `{userId}` and checks this inside
  `orders`." Concrete failure: "No failure on this branch: the one caller compares `view.userId`, and the AC4 test gets
  404 with no topic shown. A later route that calls `orders.order` without that comparison would show another user's
  topic and stage." (`src/modules/orders/orders.ts:931-950` (`order`))
- [x] AC2 — Finding 2 (Low), verbatim: "The web builds `generation` with attempt functions that throw (`inTheWorker`),
  because `generation` has no interface that offers only `start` and `status`." Concrete failure: "No failure scenario
  identified. The jobs adapter (`jobs/adapters/pg-boss/index.ts:53,172,196`) calls `boss.work`, the give-up worker and
  the lost-entry sweep only when `role === 'worker'`, so the web never runs the handler. It would fail only if `jobs`
  later ran handlers or give-up for the `web` role: each attempt would end as `crash`." (`src/app/composition.ts:54-87`)
- [x] AC3 — Finding 3 (Low), verbatim: "The rendered-words check now skips a `translate="no"` element that holds one
  token with no space and at least one character that is not a letter or digit." Concrete failure: "Words would get
  through only if someone deliberately marks one, for example `<code translate="no">e-book</code>`; it would then pass
  the "no English on the Hindi page" check. The self-test (`rendered-words.test.ts:255-267`) shows that phrases,
  plain words, nested elements and unmarked names are still read." (`test/helpers/rendered.ts:32-41`)
- [x] AC4 — Finding 4 (Low), verbatim: "When the topic needs checking again, the check runs before the transaction and
  its row lock." Concrete failure: "Two "Make my book" requests at once, on an order whose topic was only checked by
  the stand-in, each call the live topic check: two paid calls, one book. The lock still means only one book and one
  job, as tested." (`src/modules/orders/orders.ts:897-905`)
- [x] AC5 — Finding 5 (Low), verbatim: "`stop()` on the web's `jobs` instance is only ever called by tests."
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 0 items fixed.

Branch `card/p6-f02-17-local-order-makes-the-book.m1-gathered`, head `0b091c1` (tests `6442415` first, then the code). `npm test`: 893 tests, 790 pass, 0 fail,
103 skipped (the real-Typst tests). `tsc --noEmit` clean. `npm run build` passes (the one warning, `node:url` in the edge runtime of
`instrumentation.ts`, is the file's own known one). `pre-review.sh`: all five checks PASS. Each new test failed on the code before the change.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `orders.order(orderId, {userId})` selects `and user_id = $2` (`src/modules/orders/orders.ts`, `order`); the page asks `orders.order(orderId, { userId: user.userId })` and compares nothing (`src/app/orders/[orderId]/page.tsx`). Tests `m1 AC1` (two): another user's order, an empty user and an unknown id give null; the page source asks as the user and has no `view.userId`. The existing AC3/AC4 page tests still pass (404 for another user's, redirect for an open order). | Yes |
| AC2 | `composeFor` builds orders on `{start, status}` only and returns that as `generation` (`src/app/composition.ts`); the web's attempt functions stay `inTheWorker`. Test `m1 AC2`: `Object.keys(web.generation)` is `['start','status']`, and a job started on the web with no worker stays `running` with no attempt recorded after 1.5 s. A facade in `generation` itself is out of scope, as the card says (see the handoff log). | Yes, within `app` |
| AC3 | `COLLECT_SEEN` skips a `translate="no"` single token only if it holds `=`, `_` or `/`, or is a dotfile (`.env.local`) (`test/helpers/rendered.ts`). Self-test in `test/rendered-words.test.ts` ("the check collects ..."): `e-book`, `cover-page`, `e.book`, `book.` are read; `/sign-in`, `AI_LIVE=on`, `.env.local` are skipped; phrases, plain words, nested elements and unmarked names are still read. The full "no English word on any page" test still passes on the real pages. | Yes |
| AC4 | `recheckOnce` in `orders.ts`: a live re-check for an order, topic and language runs once at a time in the process, a second ask joins it (after reading the row again), and the model call stays outside any `db.tx` (module map rule 9). Tests `m1 AC4` (two): two asks at once, the stand-in having cleared the topic, give one `checkTopic` call, one book, one job; the same with a refusing check: both refused, nothing made. The row lock still decides the one book (existing "two asks at once" test). | Yes, in one process; see the handoff log |
| AC5 | `composition.ts` keeps the last composition on `globalThis`; a copy of the file that loads while one is kept stops its `jobs` first. `connectDatabase` accepts a `db` the earlier copy already connected. Test `m1 AC5`: three copies of the file loaded one after the other (a query on the address), then the session count of the database is no more than after the first, polled for 30 s. | Yes, as a unit test; see the handoff log |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (implementer of `p6-f02-17-local-order-makes-the-book`, coordinator's
  word): seeded from round 1's findings 1-5. Not claimed.
- 2026-12-30 coordinator: modules re-cut: `src/app/orders/[orderId]/page.tsx` -> `src/app/orders` (that folder holds only this route); `fm_list` in factory/scripts/lib.sh refuses `[` or `]` in an item, so a Next.js dynamic-route path cannot be listed. A factory fix for bracketed paths is left to the next p0f batch.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (implementer), decisions and residue:
  - AC4: "re-check under the lock" cannot hold the lock across the model call: module map rule 9 forbids a `checkTopic` call inside a `db.tx`, and a
    column to claim the re-check would be a third `orders` migration, which `test/start-up-database.test.ts` (outside this card's modules) counts at 2.
    So the re-check is made once at a time in the process (`recheckOnce`), which is the whole of milestone A (one web process, local mode only). Two
    processes at once would still each pay for one check. If that ever matters: a `rechecking_since` column, in a card that holds the start-up test.
  - AC2: only `app`'s side is done. `generation` still builds its queue handler and attempt from the throwing deps; a start-and-status-only facade
    there is `generation`'s, per Out of scope, and not filed as a card by me.
  - AC5: one copy of `composition.ts` is assumed live at a time. If a bundler kept two live copies (two route bundles each with their own), the later
    would stop the earlier's jobs; I could not run `next dev` here to see which it is. The old copy's `db` pool, if the reload also made a new `db`
    module, is not closed by this (`db` is not this card's); only `jobs` is stopped.
  - Module map (architect's, with the sync noted in the card): `orders.order(orderId)` is now `order(orderId, {userId})`; the web's `app` composition
    returns `generation: {start, status}`.
  - AC3 rule: a `translate="no"` token passes only with `=`, `_` or `/`, or as a dotfile; a name with only a `-` or a `.` inside (`e-book`) is read.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). ready for review round 1
