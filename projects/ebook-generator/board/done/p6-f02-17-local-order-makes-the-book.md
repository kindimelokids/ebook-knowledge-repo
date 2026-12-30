---
id: p6-f02-17-local-order-makes-the-book
title: "In local mode, make the book of a complete order with no payment, and follow it to ready or failed"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app, ebook-app/src/modules/orders, ebook-app/src/modules/languages, ebook-app/test/orders-local-make.test.ts, ebook-app/test/orders-topic-refusal.test.ts, ebook-app/test/orders-form-complete.test.ts, ebook-app/test/start-up-database.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f03-17-one-attempt-in-the-worker, p6-f08-12-download-the-pdf-locally, p6-f02-18-author-name-on-the-form]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-5f62ec3d
claimed_at: 2026-12-30T12:22:36+0530
branch: card/p6-f02-17-local-order-makes-the-book
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f02-17-local-order-makes-the-book — Local mode: order, book made, ready or failed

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

In local mode the owner fills the order form, chooses "Make my book", and the order goes straight to generation with
no price and no payment; the order's page shows the book being made, then a download link when it is ready or the
failure in plain words when it is not. Outside local mode the step does not exist and is refused if called, so
production can never skip payment. This is the last card of milestone A.

## Why these dependencies

`p6-f03-17-one-attempt-in-the-worker` gives `generation.start` and `status`. `p6-f08-12-download-the-pdf-locally` gives
the download this page links to, and is the card before this one on `src/app` and the shared screen test files (after
`p6-f02-16` on `orders` and `languages`). `p6-f02-18-author-name-on-the-form` keeps the author name this card passes,
and is the card before this one on `orders`. `library.createBook` and `catalog.tier` exist (done).

## Acceptance criteria

- [ ] AC1 — Given `APP_MODE=local` and a complete course-book order that passed the topic check (`p6-f02-08`,
  `p6-f02-16`), when the user chooses "Make my book" (shown where the price step will be), then in one `db.tx` `orders`
  accepts the order as made locally and not paid, `library.createBook(userId, profile)` makes its book, and
  `generation.start(jobSpec, {maxAttempts: 1, lateAt: +30 min, endAt: +24 h})` starts it, `imageCount` and
  `chapterCap` read from `catalog.tier(id)` and `author` the draft's author name (`p6-f02-18`; feature-02 D4); the user lands on the order's page. Asking again for the same order starts
  nothing more. On a draft `p6-f02-16` refused and kept (a ticked box, a sensitive kind, another type or language),
  "Make my book" starts nothing and shows that refusal; `orders` checks it, so a crafted request is refused too.
  "Make my book" runs `p6-f02-18`'s author check again before `start`: a blank author (a draft saved before
  `p6-f02-18` reads as one) names the author field and starts nothing, never an error thrown inside the `db.tx`; a
  test stores such a draft and shows it.
- [ ] AC2 — Given any `APP_MODE` but `local` (`production`, unset), then no page offers "Make my book", and the action
  called directly, or `orders`' accept-without-payment called by any route, is refused and records nothing: no order
  accepted, no book, no job. The check is in `orders`, not only in the page; a test shows each mode refused. Given
  local mode outside the test runner with the AI `makeAi(env)` gives the fake (`AI_LIVE` not `on`), then "Make my
  book" starts nothing and says to set `AI_LIVE=on` and the DeepSeek key in `.env.local`; a test passes such an env.
  And an outcome the fake AI computed is refused or re-checked before the book is started (`p6-f02-16` round 1, finding 1,
  Medium, verbatim on that card: a topic kept from the fake, `{refused: false}`, is reused after `AI_LIVE=on` with no new check).
- [ ] AC3 — Given an order being made, when its owner opens its page, then it shows the stage and counts
  `generation.status` returns ("chapters 3 of 8", "pictures 2 of 5"), refreshed while it runs; succeeded, "Your book is
  ready" and a link to the version's PDF (`p6-f08-12`); ended, "Your book could not be made" with the failure in plain
  words (the stage; the check and the part when a check failed), and no retry offered or started.
- [ ] AC4 — Given another user's order id, then its page answers as not found and shows nothing of it (SPEC §Users and
  roles); given an order still open, the form, as entered.
- [ ] AC5 — Given English or Hindi as the page's language and a 360 px window, then the page's words come from
  `languages` in both and its phone view has no sideways scroll, as `p6-f02-01` AC5; the web process enqueues through a
  `web` `jobs` instance built where `src/app`'s glue builds its instances, not in `src/instrumentation.ts`
  (`known-issues-f02.md` §p6-f02-recut-05 round 2, finding 6 (a)).

An `orders` migration this card adds (the accepted-locally state, the job and book ids) is the module's second, so
`test/start-up-database.test.ts`'s count of `orders` migrations (`:81`, exactly 1) is updated to 2 here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/milestones.md` §A My first book, locally | the demo this card completes |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | `start`'s `jobSpec` and policy, `status` |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `library`, `catalog`, `generation`, `jobs`, `app`), §Files no module owns | interfaces; test files |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Progress | what the page shows |
| `projects/ebook-generator/specs/SPEC.md` §Users and roles | AC4 |
| `projects/ebook-generator/board/done/p6-f02-08-form-complete-and-pages.md` §Acceptance criteria | the complete order |
| `projects/ebook-generator/board/todo/p6-f03-17-one-attempt-in-the-worker.md` §Acceptance criteria (in `done/` by claim time) | `status` and its failure record |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p6-f02-recut-05 round 2, findings 5-7 | AC5's web `jobs` instance |
| `projects/ebook-generator/architecture/known-issues-architecture-part2.md` §11, §14, §16, §17 | `orders`' map row is behind; this card's accept joins that map sync; test-file rules (c), (d) and their gaps |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | the feature's list; §5 finding 6 (a) is AC5; the rest is C's (`plans/milestones.md` §Decisions and accounting) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §2, §3 (m8, f1.m3) | how the owner reaches an ended order's page, and whether it keeps its stages: AC3 shows the last stage |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13 | finding 8: the ready notice is C's; AC3's "ready" is the page only |
| `ebook-app/src/app/ai.ts` | AC2's fake-AI refusal uses the same rule |

## Out of scope

- The price, the sensitive tick, payment, the order record of a paid order → `p6-f02-09` to `-12` (C).
- Deadlines, the delay notice, retries, refunds, emails → `p6-f02-13` to `-15`, `p6-f03-09` to `-14` (C).
- The map's `orders` row gains the local accept → the next card that holds `architecture/module-map.md`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 3 items fixed:
  the rendered check read every route after a visitor read as a visitor (one Chrome shares cookies, so the order's
  page showed sign-in and its words were never seen: a signed-in read now sets `local_visitor=0`); its "seen in
  Hindi" regex backtracked without end on an unseen key starting with `{name}` (now a one-pass part-by-part search);
  the order page's no-controls checks were scoped to the order's section (the shell's nav links `/new`).

Branch `card/p6-f02-17-local-order-makes-the-book`, head `1159e4a`, on `origin/master` `b75b469`. Tests first:
`934b478`, `85fbfaf` (failing), then `af9a60b` (code), `1159e4a` (rendered check). `npm test`: 866 tests, 763 pass,
0 fail, 103 skipped (`tests/PENDING`'s three directories). `npx tsc --noEmit -p .` clean. `next build` exit 0,
`/orders/[orderId]` listed, only the four existing `instrumentation.ts` Edge warnings. No live AI, Razorpay or
Typst in any test: fake fetch, fake topic AI, a stub `typst`.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `src/modules/orders/orders.ts:236-272` `makeLocally` (one `tx`, row `for update`, `library.createBook`, `generation.start` with `LOCAL_POLICY` 1 / +30 min / +24 h, T and K from `catalog.tier`, `author`); `profile.ts` `profileOf`; migration `orders/migrations/002-accepted-locally.sql`. Tests `test/orders-local-make.test.ts:133` (accept, book, job, policy, profile), `:175` (Premium T/K), `:187` (again starts nothing), `:200` (two at once), `:210` (all or nothing), `:225` (kept refusal), `:248` (crafted), `:261` (blank author, no throw), `:275`, `:288`; `:534` (composition to a kept book in a worker, on fakes); `:657` (button where the price will be, lands on `/orders/<id>`) | Yes |
| AC2 | `orders.ts:237-238` (`APP_MODE !== 'local'` → `not-local`; `textAi !== 'live'` → `stand-in-ai`), `:208` (only a `live` outcome is reused, else re-checked); `src/app/ai.ts:8` `textAiOf`, used by `makeAi` (`:16`) and `composition.ts`; `src/app/new/page.tsx` passes `makeBook` only in local mode; `order-form.tsx:338`. Tests `:299` (production, empty, unset: nothing recorded), `:318`, `:327`, `:334`, `:360`, `:377`, `:389`, `:403`, `:517`, `:657` (stand-in notice names `AI_LIVE=on`, DeepSeek, `.env.local`; nothing recorded) | Yes |
| AC3 | `orders.ts:275-293` `order`; `src/modules/orders/order-screen.tsx`, `order-words.ts`; `src/app/orders/[orderId]/page.tsx:34` and `refresh.tsx` (`router.refresh` every 3 s while running). Tests `:415`, `:454`, `:468`, `:474`, `:484`, `:500`, `:687` (changes without a reload), `:703` (PDF link; stage, check, part; no retry) | Yes |
| AC4 | `src/app/orders/[orderId]/page.tsx:24-29` (visitor → sign-in; open own order → `/new?order=<id>`, the form as entered; anyone else's or unknown → `notFound()`). Test `:715` | Yes |
| AC5 | `src/app/composition.ts:60` `createJobs({role: 'web'})` in `src/app`'s glue; none in `src/instrumentation.ts`. Tests `:525`, `:735` (en and hi, 360 px, every state); `test/rendered-words.test.ts` reads the order's page in each state (samples `:36`), no English word in Hindi, every new conditional's words seen | Yes |

pre-review.sh output (`factory/scripts/pre-review.sh p6-f02-17-local-order-makes-the-book <worktree>`):

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f02-17-local-order-makes-the-book: all checks passed
```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (AC2 guards the payment: a hole sells books unpaid). Author:
  `implementer`, Sonnet 5.5 at `high`.
- Round 1: PASS, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 at `xhigh`)

  ````
  VERDICT: PASS

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | Medium | src/modules/orders/orders.ts:931-950 (`order`) | `orders.order(orderId)` returns any user's accepted order. Only `src/app/orders/[orderId]/page.tsx:28` checks whose it is. `draftOf` takes `{userId}` and checks this inside `orders`. | No failure on this branch: the one caller compares `view.userId`, and the AC4 test gets 404 with no topic shown. A later route that calls `orders.order` without that comparison would show another user's topic and stage. |
  | 2 | Low | src/app/composition.ts:54-87 | The web builds `generation` with attempt functions that throw (`inTheWorker`), because `generation` has no interface that offers only `start` and `status`. | No failure scenario identified. The jobs adapter (`jobs/adapters/pg-boss/index.ts:53,172,196`) calls `boss.work`, the give-up worker and the lost-entry sweep only when `role === 'worker'`, so the web never runs the handler. It would fail only if `jobs` later ran handlers or give-up for the `web` role: each attempt would end as `crash`. |
  | 3 | Low | test/helpers/rendered.ts:32-41 | The rendered-words check now skips a `translate="no"` element that holds one token with no space and at least one character that is not a letter or digit. | Words would get through only if someone deliberately marks one, for example `<code translate="no">e-book</code>`; it would then pass the "no English on the Hindi page" check. The self-test (`rendered-words.test.ts:255-267`) shows that phrases, plain words, nested elements and unmarked names are still read. |
  | 4 | Low | src/modules/orders/orders.ts:897-905 | When the topic needs checking again, the check runs before the transaction and its row lock. | Two "Make my book" requests at once, on an order whose topic was only checked by the stand-in, each call the live topic check: two paid calls, one book. The lock still means only one book and one job, as tested. |
  | 5 | Low | src/app/composition.ts:88 | `stop()` on the web's `jobs` instance is only ever called by tests. | Under `npm run dev`, each hot reload of `composition.ts` starts another pg-boss instance with its own pool, and the old one is never stopped. Connections pile up until the dev server restarts. |

  Notes:
  - Tests on the trial merge of 1159e4a with origin/master 91c8f4d: `npm test` gave 887 tests, 783 pass, 0 fail, 104 skipped. The skips are the real-Typst tests, plus a book-schema copy check that skipped only because the scratch path has no knowledge repo next to it; the three `tests/PENDING` directories are not run at all. `tsc --noEmit` is clean. I did not run `next build` on the merge, and nothing used real Typst or a live AI.
  - Test-first: 934b478 and 85fbfaf change only tests, and come before af9a60b, the first commit that touches `src/`. The test edits in af9a60b narrow the "no control" checks to the order's section and tighten them (`href=`); they do not weaken any assertion. Every changed file is under a module the card declares. The card is not a chain card (`chain.sh` exit 3).
  - Local-only gate: on a scratch copy I removed the `APP_MODE` refusal and the row lock (`for update`) in `orders.ts`. The tests "AC2: in any mode but local" and "AC1: two asks at once" then both failed, so they really guard those lines. The stand-in AI refusal is in `orders` (an `orders` instance built without naming its text AI is treated as on the stand-in), and an outcome the stand-in computed is checked again. The order is accepted, its book made and its job started and enqueued in one transaction (the enqueue goes through the caller's db), and the all-or-nothing test confirms it. Asking again for the same order starts nothing more.
  - Migration 002 only adds columns. I found no removed DB constraint in the card's diff or in the merge, and orders migration 001 never had a constraint on `state`. AC4 behaves as required: another user's order or an unknown id gives 404, a visitor is sent to sign in, and the user's own open order goes to `/new?order=<id>`.
  ````
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` as `c969741` on the app's master (suite 887: 783 pass, 104 skip, 0 fail). Findings 1-5 → `todo/p6-f02-17-local-order-makes-the-book.m1-gathered.md`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): seeded for milestone A (owner
  decision 2026-12-30: in local mode the order goes straight to generation, with no payment step). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (`p5-replan-milestones-a-f` round 1, findings 1, 4, 6; coordinator decision, owner-delegated: recommended option): AC2 refuses to make a book on the fake AI outside tests (the simpler of the two options); `modules:` adds `orders-topic-refusal.test.ts`, `orders-form-complete.test.ts` (rule (c)) and `start-up-database.test.ts` (rule (d): this card's `orders` migration, whose count assertion it updates). Files to load add `known-issues-f02.md` whole, f03 §2-§3, f04 §4, arch-part2 §16-§17. `p6-f03-17` now depends on `p6-f03-17a`; `p6-f03-17b` runs beside this card.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f2-english-only-in-a`; coordinator decision, owner-delegated: recommended option): AC1 refuses "Make my book" on a draft `p6-f02-16` refused and kept (round 2, Low 6).
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3 (coordinator decision, owner-delegated): AC2 gains "an outcome the fake AI computed is refused or re-checked before the book is started", from `p6-f02-16-form-refuses-what-a-cannot-make` round 1, Medium 1 (routed here by its reviewer). Merged into AC2, as the card already has 5 ACs.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): AC1's `jobSpec` carries `author`, the draft's author name; depends on `p6-f02-18-author-name-on-the-form` (the field, beside the path). Merged into AC1, as the card already has 5 ACs.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book` round 1, coordinator decision 2026-12-30: fixed in the loop, a recorded exception to rule 6): finding 2: AC1 re-runs the author check before `start`; a blank author names the field and starts nothing; a test for a draft saved before `p6-f02-18`.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec (implementer of `p6-f03-17-one-attempt-in-the-worker`, coordinator's word): the local stand-in text AI (`src/app/local-ai.ts`, `localAdapter`) answers topic checks only, so a job run on it fails at the writing stage (`contents`, kind `writer`). This card's local run either needs `AI_LIVE=on` with the owner's DeepSeek key, or its tests use fakes: `test/worker-entry.test.ts`'s `fakeProvider` (a `fetch` answering the writer and the judge, passed to `startWorker` with `AI_LIVE=on`) is one. `startWorker` now returns `generation` (`start`, `status`), and `generation.start` takes `{…, author}` and `{maxAttempts, lateAt, endAt}` (`Date`s) inside the caller's `db.tx`.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (implementer): built on `card/p6-f02-17-local-order-makes-the-book`
  (head `1159e4a`); released to review. For the map sync (`known-issues-architecture-part2.md` §11, out of scope here):
  `orders` gains `makeLocally(orderId, {userId}) → MakeAnswer` (`{orderId}` | the draft's refusals | `{refused:
  'not-local'}` | `{refused: 'stand-in-ai'}`), `order(orderId) → OrderView | null`, deps `library`, `generation`
  (`start`, `status`), `textAi: 'live' | 'stand-in'`, the screen `OrderScreen` and type `MakeBook`; a kept topic outcome
  now records which AI computed it (`checked_by`), and only a `live` one is reused by `makeLocally`; `languages`'
  `LangInfo` gains `script` (the book schema's pair); `src/app` gains `composeFor(env)`, `textAiOf(env)` and the route
  `/orders/[orderId]`. Test helpers: the rendered check skips the text of a `translate="no"` element that is one token
  with no space and a non-letter (a setting name such as `AI_LIVE=on`, `.env.local`); the drive presses a button that
  appears after a press once (`pressAppeared`). The web's `generation` is built with `start`/`status` only used:
  its attempt deps throw (`inTheWorker`), as `generation` has no start-and-status-only facade. Residual: no real
  DeepSeek or Typst run was made (the owner's end-to-end run).
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (implementer): round 1 PASS; findings 1-5 seeded as `p6-f02-17-local-order-makes-the-book.m1-gathered` (with the note that the map's `orders` row is the architect's); merged as `c969741` (887 tests, 783 pass, 0 fail, 104 skipped); closed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to done/. Passed (round 1 VERDICT: PASS); merged as c969741
