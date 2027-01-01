---
id: p6-f03-15-library-being-made
title: "See a book being made in My Library"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app/library, ebook-app/src/modules/library, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f03, ebook-app/src/modules/ui-kit, ebook-app/test/library-being-made.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/ui-kit.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page, p6-languages-catalogue-per-feature]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T09:30:05+0530
branch: card/p6-f03-15-library-being-made
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f03-15-library-being-made — See a book being made in My Library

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

My Library (A11) lists the user's books: one being made links to its order's page; a made one shows its title as ready. That an order which ends unmade leaves no book there is `p6-f02-15`'s (C): in its `db.tx` that marks the order failed, `orders` calls `library.dropUnmade(bookId)` (`p6-f03-02`, done; plan Risk 9). Until C, a B order that ends unmade still shows here as being made, linking to its order's page (`plans/milestones.md` §B).

## Why these dependencies

`p6-f05-04-lay-out-case-book` stays upstream as a direct edge, as it was through `p6-f05-07` (this text names it, so the re-module pass keeps it: README §Rules, reliance); through it `p6-f02-17` (A, done), the card before this one on `orders` and `ui-kit`. `p6-f05-07` no longer comes first (README §Edge list, ADR 0013): it was here only as the card before this one on `languages`, and B's type cards now hold `catalogue/f05`, this card `catalogue/f03`. `library` was last edited by `p6-f03-02`. B's library cards and then C's chain (from `p6-f02-09`) follow this card (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E). No criterion needs a C card: the drop on a failed order, which needs `p6-f02-15`'s handler, is `p6-f02-15` AC2 (`p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order`).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/library`; `languages` is now `catalogue/f03`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f05-04-lay-out-case-book` (no shared entry: the need above); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — (`p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts`: `listFor`'s times, `entryOf`) Given a signed-in user with a book being made and a made book, when they open My Library, then the first shows "being made" with a link to its order's page and the second its title, ready (feature-03 AC3; A11 `#s-progress`, `#s-success`).
- [ ] AC2 — (`p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts`: the `returnTo` assertion) Given a running order, when the user signs out and in again, then My Library still lists it as being made and its link shows the stage reached (AC3).
- AC3, AC4 — moved to `p6-f02-15` AC2 (C), which reaches this card: the drop of an ended order's unmade book in the refund `db.tx`, and that nothing else changes (2026-12-30, handoff log).
- [x] AC5 — Given English or Hindi and a 360 px window, then the words come from `languages` and the phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Risks row 9 | why an ended order's book goes, in `p6-f02-15` (C), not here |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC3) | the behaviour |
| `projects/ebook-generator/design/app/direction-2/a11-my-library.html` | A11: being made, success |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `orders`), §Rules every module keeps (2, 9) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (its header names `order`, so `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule (its header names `library`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); accounted in the plan |

Known-issues lists by the rule for `library`, `orders`, `languages`, `ui-kit`, `app` (re-run 2026-12-29): the three above, whole.

## Out of scope

- The book page, versions list, downloads, file remake, deleting a book → `p5-06`. The credit balance on the screen → feature 09.
- Dropping an ended order's unmade book in the refund `db.tx`, and that nothing else changes → `p6-f02-15` AC2 (C).

## Pre-flight

- [x] Merged with the chain (split-code-cards.md rule 3): `p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts`, the chain card that passed last, merged `card/p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts` (which holds this card's `d478953`) into ebook-app master at `02f2bff`, 2027-01-02. Closure: coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53183502255.
- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, round 2: the round 1 fixes below walked against it, 0 more items fixed.
- Full suite: GitHub Actions run 273 on `card/p6-f03-15-library-being-made` head `d478953` (origin/master `426a91a` merged in), Success: https://github.com/kindimelokids/ebook-app/actions/runs/52905118485 (tsc, `npm test`, build). Round 1's run: 260 on `36c2c7f`, Success.
- Round 1 fixes, evidence (`test/library-being-made.test.ts` at `d478953`; tests first in `b4020bf`, failing on the missing `LibraryPageView` export and, by tsc, on `endedAt`; code in `d478953`):
  - H1: `orders.listFor` answers row 6's shape with `endedAt` (null: no end time is kept yet); the test holds the keys, the type of `endedAt`, and `null` for the running order only, so `p6-f08-05` can fill ended orders' times unchanged (:164-191; `src/modules/orders/orders.ts` `OrderListing`, `listFor`).
  - H2: a visitor gets `/sign-in?returnTo=%2Flibrary` (:362; `src/app/library/page.tsx`). The stand-in sign-in page reads no query parameter at all (neither `next` nor `returnTo`), so nothing that worked changes.
  - M3: the browser test reads each being-made book's bar: the running order (chapters) at 20, the failed one (checking) at 60 (:351-353), so dropping the page's stage line (m9) fails.
  - M5: the browser test opens the made book's "Download" in local mode and gets the seeded PDF (200, `application/pdf`, the bytes: :342-349; `seedLibrary(pgPort, orders, blobDir)` keeps the file and its `library_files` row); both link assertions carry a comment naming `p6-f08-04` as the card to replace them, and f08-04's and f08-06's handoff logs say their AC1 may update them.
  - L6: `LibraryPageView` holds the page's Suspense; a test draws it with a shelf that never resolves and finds the three skeleton cards inside the frame (:273-282), so `fallback={null}` (m12) fails (checked by hand: 1 fail).
  - L7: `OrderListing` sits above `OrderView`'s doc comment again (`src/modules/orders/orders.ts`).
  - L10: the Review section's reviewer line says `xhigh`.
  - Migration: books kept before `004-book-order.sql` get `made_order` 1-3 in the order they were kept, and a book made after is listed first (:112-133).
  - M4 and L9 filed as `p6-f03-15-library-being-made.m1-library-query-count` (C); L8: the map's `orders` row has a sync line on the partial `listFor`.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-15-library-being-made at `d478953` (base `426a91a`), 2026-12-31: OK, all checks passed. Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/library/index.ts.
  The card's tests (`pre-review.sh --tests`): 39 file(s), 39 pass, 0 fail: `test/accounts.test.ts` pass, `test/agents-md-untouched.test.ts` pass, `test/conditionals.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/explore.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/languages-catalogue.test.ts` pass, `test/languages.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-form.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render-case.test.ts` pass, `test/render.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/startup-refusal.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/ui-kit.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/library-being-made.test.ts:74` AC1: library.list answers a book being made by its topic, not made and with no version; a made one by its title, made, versions newest first (pass, 6d3ef98); `test/library-being-made.test.ts:98` AC1: library.list answers only that user's books; a user with none gets an empty list (pass, 6d3ef98); `test/library-being-made.test.ts:106` AC1: library.list keeps newest first however the ids sort: the order books were made in, read with no clock (pass, 6d3ef98); `test/library-being-made.test.ts:112` AC1 (round 1): books kept before made_order existed are numbered in the order they were kept, and a book made after them is listed first (pass, b4020bf); `test/library-being-made.test.ts:164` AC1: orders.listFor answers the user's accepted orders, newest first, each with its book, topic and state; an open one and another user's are not listed (pass, 6d3ef98); `test/library-being-made.test.ts:195` AC1: the shelf lists every book in library.list's order: one being made with its order and stage, a made one with its newest version (pass, 6d3ef98); `test/library-being-made.test.ts:213` AC1: a book being made that no order of the user names is still listed, with no link; one with no stage read yet is at the start (pass, 6d3ef98); `test/library-being-made.test.ts:226` AC1, AC5 (${lang}): a book being made says so, with a link to its order's page; a made one shows its title, ready, with its file (pass, 6d3ef98); `test/library-being-made.test.ts:284` AC1: the bar of a book being made fills with the stage it is at; a book with no link draws no link (pass, 6d3ef98); `test/library-being-made.test.ts:333` AC1: signed in, My Library shows the book being made with a link to its order's page, and the made one by its title, ready (pass, 6d3ef98) | yes |
  | AC2 | `test/library-being-made.test.ts:358` AC2: signed out and in again, My Library still lists the running order as being made, and its link shows the stage reached (pass, 6d3ef98) | yes |
  | AC5 | `test/library-being-made.test.ts:226` AC1, AC5 (${lang}): a book being made says so, with a link to its order's page; a made one shows its title, ready, with its file (pass, 6d3ef98); `test/library-being-made.test.ts:249` AC5 (${lang}): the shelf's words are the catalogue's: the title, the button to a new book, and none in English on a Hindi page (pass, 6d3ef98); `test/library-being-made.test.ts:256` AC5 (${lang}): with no book, the shelf says it is empty and offers to start one (pass, 6d3ef98); `test/library-being-made.test.ts:265` AC5 (${lang}): while the list loads, the title and three cards drawn empty, and no book or file (pass, 6d3ef98); `test/library-being-made.test.ts:273` AC5 (round 1): the page draws the loading cards while the shelf is still read, inside its frame (pass, b4020bf); `test/library-being-made.test.ts:377` AC5 (${lang}): at 360 px My Library has no sideways scroll, and its words are the catalogue's (pass, 6d3ef98) | yes |

  ```
  pre-review p6-f03-15-library-being-made: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-30/p6-f03-15-library-being-made
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (6d3ef98) precedes the first commit that touches src/ (36c2c7f)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 39 test file(s) are this card's: test/accounts.test.ts test/agents-md-untouched.test.ts test/conditionals.test.ts test/content-policy-disclaimer.test.ts test/content-policy-refused-topics.test.ts test/content-policy.test.ts test/explore.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/languages-catalogue.test.ts test/languages.test.ts test/layout-case.test.ts test/layout.test.ts test/library-being-made.test.ts test/library-download-local.test.ts test/library.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/render-case.test.ts test/render.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/startup-refusal.test.ts test/tsx-modules.test.ts test/ui-kit.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
  PASS (t) test/accounts.test.ts
  PASS (t) test/agents-md-untouched.test.ts
  PASS (t) test/conditionals.test.ts
  PASS (t) test/content-policy-disclaimer.test.ts
  PASS (t) test/content-policy-refused-topics.test.ts
  PASS (t) test/content-policy.test.ts
  PASS (t) test/explore.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/languages-catalogue.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library.test.ts
  PASS (t) test/order-form-app.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-form.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-order-words.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/render-case.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/server-helper.test.ts
  PASS (t) test/start-up-database-app.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/startup-refusal.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/ui-kit.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/library/index.ts
  OK pre-review p6-f03-15-library-being-made: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (pre-review's tier: full, as `library` holds deletion; round 1 finding 10). No longer on the refund path: the drop in the refund transaction is `p6-f02-15` AC2. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: FAIL, 2026-12-31 (Opus 5.5 at `xhigh`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/library-being-made.test.ts:153 (code: src/modules/orders/orders.ts:316-330) | The `orders.listFor` test uses a strict `deepEqual` that locks in a shape with no `endedAt`. Two documents say `listFor` returns `endedAt`, `null` until the order ends: the `orders` row of module-map.md (line 58) and the f08 plan §Library interface row 6. `p6-f08-05` AC4 builds `listFor` "with row 6's shape". Its AC1, and AC1 of `p6-f08-06` and `p6-f08-04`, require the tests this card wrote to pass unchanged. | Mutant m8 adds only `endedAt: null`, which is the map's shape for a running order, and this test fails. So `p6-f08-05` cannot meet both AC1 and AC4: it must either edit this card's test (AC1 unmet) or ship a `listFor` that differs from the map. |
| 2 | High | src/app/library/page.tsx:38; test/library-being-made.test.ts:303 | A visitor to `/library` is sent to `/sign-in?next=%2Flibrary`, and the AC2 test checks for exactly `next=%2Flibrary$`. module-map-surface.md:50 says a visitor to `/library` gets `302 /sign-in?returnTo=<path>`. `p6-f08-06` AC4 requires `returnTo=/library`, and its AC1 requires this card's tests to pass unchanged. | Mutant m10 (`/sign-in?returnTo=/library`, as f08-06 AC4 and the map require) fails the AC2 test. So `p6-f08-06` cannot meet both AC1 and AC4. |
| 3 | Medium | src/app/library/page.tsx:23-28 | No test checks that the page passes each order's stage to the bar of a book being made. The browser tests read only text and links. The bar test gives `stage` to `LibraryShelf` directly. | Mutant m9 deletes the stage line (`if (stage) stages[o.orderId] = stage`) and survives. A change that leaves every bar at 0% would pass all tests. The bars are correct today: my run showed chapters at 20% and checking at 60%. |
| 4 | Medium | src/modules/orders/orders.ts:316-330; src/app/library/page.tsx:22-28 | N+1 queries with no limit. `listFor` calls `generation.status` (2 queries) for every accepted order the user has ever placed, all at once (`Promise.all`), with no paging. The page then calls `orders.order` (3 more queries) for each book being made, and never uses `listFor`'s `state`. | A user with K orders costs 2K+1 queries, plus 3 per book being made, on every view of My Library. f01 sends every sign-in to that page. No failure at milestone B's numbers. Follow-up card. |
| 5 | Medium | src/app/library/library-screen.tsx:79; test/library-being-made.test.ts:210, :294 | A made book's only control links to `/library/versions/<id>/screen.pdf`. module-map-surface.md:47 makes that route local-mode only (`404 not-found` in any other mode) and says `p6-f08-04`'s link replaces it. f08-04's handoff log says it removes the route. The tests check the link's address but never open it. | Outside local mode, or once the route is removed, "Download" returns 404 and every test still passes. A B card that changes the link (f08-06, which owns `src/app/library`) breaks :210 and :294, against its AC1. |
| 6 | Low | src/app/library/page.tsx:41 | The page's Suspense loading fallback is untested; the loading test draws `LibraryLoading` on its own. | Mutant m12 (`fallback={null}`) survives, so A11's loading state could disappear and the tests would still pass. |
| 7 | Low | src/modules/orders/orders.ts:33-42 | `OrderListing` and its comment were added between `OrderView`'s doc comment and the `OrderView` type. | Editors show `OrderView` with no documentation, and its old comment now reads as if it were about `OrderListing`. |
| 8 | Low | knowledge-repo architecture/module-map.md:58 (`orders` row) | After the merge, master has a partial `listFor` (no `endedAt`). The map row still says `p6-f08-05` builds it and it is "not built on 9156ba0" (rule 7). | A planner reading the map would think `listFor` does not exist yet. The map needs a sync line; that edit belongs to the knowledge repo, not this card. |
| 9 | Low | src/modules/library/library.ts:250-255 | `list` reads `content -> 'cover' ->> 'title'` from every version of every book, although only each book's newest title is used. | Every view loads each version's whole content JSON, and this grows with the number of versions. No failure at B's sizes. |
| 10 | Low | card §Review, "Reviewer agent" line | The card says the review runs at `high`; pre-review says full tier, xhigh. This round ran at xhigh. | A later round started from the card's line would run below the tier the script requires. |

Notes:
- Full tier at xhigh on 1bdfbe1..36c2c7f; tsc clean; pre-review --tests 39/39; library-being-made 19/19; CI 52899315673 green; pending-rule 0; not a chain card.
- Partial listFor legitimate under Risk 13; the defect is the test locking its shape (#1).
- Migration forward-only and safe on existing data (scratch DB at 001-003 with 3 books: made_order 1-3, new book 4 listed first); no card test covers this.
- Access control: no leak; m1, m6 caught.
- Design departures acceptable except next= vs returnTo= (#2).
- Book being made with no order: listed with no link, bar 0%; nothing breaks.
- Hindi correct; 360 px passes with long unbroken titles in en and hi.
- Mutants: 12 run; m9 and m12 survive (#3, #6); m8 and m10 are the map's own shapes (#1, #2).
````
- Round 2: FAIL, 2026-12-31 (Opus 5.5 at `xhigh`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/library-being-made.test.ts:180, :184-186, :202-203 (code: src/modules/orders/orders.ts:38 `OrderListing`, :328-329) | Round 1's High 1 is fixed for the missing key only. The test now pins row 6's times as epoch-ms numbers: `endedAt === null \|\| typeof endedAt === 'number'`, `acceptedAt: NOW`, and `OrderListing` literals with `acceptedAt: NOW`. The f08 plan's §Library interface, which row 6 belongs to, says "Times are ISO 8601 UTC strings. Build cards and their tests use exactly these shapes" (plan :48; f03 KI §4 f9 is marked "addressed" that way at :172). The f08-01 suite already reads `expiresAt` as an ISO string. The f11 plan says the same for `order`'s times. f08-05 loads §Library interface rows 1, 4, 6 and 7 and must build `listFor` "with row 6's shape" (its AC4). | Mutant A2: f08-05 fills an ended order's `endedAt` with an ISO string, as the plan says. The test fails at :180 with `endedAt is 2026-12-31T08:59:58.000Z`. Mutant A: `acceptedAt` as an ISO string fails the deepEqual at :184. Retyping `OrderListing` to strings also breaks `tsc` at :202-203, since test files are type-checked. f08-05 again cannot meet AC1 (this card's tests unchanged) and AC4 (row 6's shape) at once. Only a number passes: mutant B survives. |
| 2 | Medium | test/library-being-made.test.ts:362 | The parameter name is now right (`returnTo`), but the test pins the raw percent-encoding (`/returnTo=%2Flibrary$/`). f08-06 AC4 writes `302 /sign-in?returnTo=/library`. Round 1's own mutant m10, the literal unencoded form, still fails. | If f08-06 writes `redirect('/sign-in?returnTo=/library')` as its AC reads, or its own test asserts that literal Location, it collides with :362. This is not High: `%2Flibrary` decodes to the same value, follows the app's existing `next=` redirects, and gives f08-06 a way to pass both. |
| 3 | Medium | test/library-being-made.test.ts:223 (`entryOf`), used at :228-246 | `entryOf` finds a card only if it ends in exactly `</a></div></div></div>`. The f08-04 and f08-06 handoff exception allows updating only the link assertions (:243, :343-349). | f08-06 might replace the made card's "Download" `<a>` with a button that POSTs `/api/library/download` (plan row 4) and put it last in the card. Then `entryOf(html, 'b-made')` returns `''`, and :238-241 and :244 fail (data-made, title, ready line, button text). Those assertions are outside the exception. f08-06 avoids this only by keeping an `<a>` last, for example its link to `/library/books/<id>`. |

Notes:
- Full tier at xhigh; tests first (b4020bf before d478953); pre-review all checks pass; CI 52905118485 success; tsc clean; library-being-made 21/21; card's 39 files 767 pass, 0 fail.
- Round 1 High 2: name fixed; stand-in sign-in reads no query.
- f08-04 can meet AC1 with its other ACs; f08-05 is blocked only by finding 1; f08-06 can pass using the exception, the encoded returnTo and an <a> last (findings 2, 3).
- Folded Mediums and Lows are real fixes: m9 killed at :352, m12 killed at :279, download returns 200 application/pdf, migration test real.
- Mutants: 21 run, 18 killed; survivors: B (number endedAt), wrong-order link at unit level (killed by the browser test), a near-equivalent CSS rule.
- Access control: no leak; Hindi and 360 px pass.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC3: `has-version` alerts the owner and never rolls the refund back (plan Risk 3).
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC3 "the book is gone from My Library" → "My Library holds no book, version or file from it", the order may still be listed as refunded, feature-08 AC4 (known-issues-f08 §4 finding 4; `p5-06` handoff log, coordinator item; f08 plan Risk 6). No other criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-15`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/library-being-made.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f03-14` (C) → `p6-f05-07` (B's last card before it on `languages`, `src/app`, `orders`); `p6-f03-14` now follows this card. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): Why: C's cards now follow B's library (round 2); depends_on unchanged; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order`; criterion change by coordinator decision, the fix card's AC1 (b), an exception to the parent's "no criteria change"): AC3 (the drop in `p6-f02-15`'s `db.tx`) and AC4 (nothing else changed by it) moved word for word to `p6-f02-15` AC2, which reaches this card; numbers kept, AC3 and AC4 left as a pointer. `library.dropUnmade` is `p6-f03-02`'s (done), so nothing of it is left here. Goal, title, Why, Files to load (the `p6-f02-15`, provider-calls and §Generation interface rows) and Out of scope follow; reviewer `xhigh` → `high` (off the refund path). depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/library`; `catalogue/f03`. depends_on: − `p6-f05-07-lay-out-picture-book`, + `p6-f05-04-lay-out-case-book` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `36c2c7f`: OK, all checks passed; the card's tests 39 pass, 0 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer): built on app master `1bdfbe1`, branch head `36c2c7f`; tests first in `6d3ef98` (failing: `src/app/library/library-screen.tsx` missing), a test-only fix in `c642d93` (a version keeps its book's profile; a type), the code in `36c2c7f`. What it adds: `library.list(userId)` with the map's shape (newest book first by a `made_order` identity column, migration `004-book-order.sql`, so `library` reads no clock, A24; a book being made is titled by its profile's topic, a made one by its newest version's cover title); `orders.listFor(userId)` as the per-user lookup f08 plan Risk 13 allows, with row 6's fields but `endedAt`, which `p6-f08-05` adds when it completes `listFor` (no end time is kept by `orders` or answered by `generation.status` yet); `/library` (`src/app/library`: `page.tsx`, `library-screen.tsx`, `shelf.ts`, `conditionals.known.ts`) drawing A11's loading (a Suspense fallback with the title and three skeleton cards, so no `loading.tsx`), empty (the welcome and "Start a book", without the credit balance: feature 09), being made (`#s-progress`: cover, line, stage bar, "Watch it" to `/orders/<id>`) and success states (title, "Ready to download", the local screen-PDF link the order page already offers; versions, the book page and `/terms` stay `p6-f08-05`/`-06`'s); words in `catalogue/f03` (en, hi); ui-kit gains the eye, download and spark icons, `Icon`'s `large`, and A11's card, cover, bar and skeleton styles (`.btn.soft` keeps A07's danger look; A11's teal one is scoped to `.book`). Titles carry no `lang`/`dir` of their own (f12 AC7, not this card's: `list`'s shape has no language). Tests: `test/helpers/rendered.ts` gains `seedLibrary` (kept apart from `seedOrders`, whose callers count no book), and `test/rendered-words.test.ts` seeds it, so the drive reads `/library` in Hindi; the empty state is `unreached` there (the drive's user has books), its words read by `test/library-being-made.test.ts`. A visitor is sent to `/sign-in?next=%2Flibrary`, as the order page does (`p6-f08-06` AC4 writes `returnTo`: for that card). Review tier by pre-review: full (xhigh), as `library` holds deletion.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). ready for review: head 36c2c7f, CI https://github.com/kindimelokids/ebook-app/actions/runs/52899315673 Success
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to in-progress/. round 1 FAIL: fixing H1, H2; M3, M5, L6, L7, L10 folded (coordinator exception to rule 6, 2026-12-31)
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `d478953`: OK, all checks passed; the card's tests 39 pass, 0 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 2). round 2 ready: head d478953, CI https://github.com/kindimelokids/ebook-app/actions/runs/52905118485 Success

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| iso-times-and-loose-asserts | `p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts` |

See standards/review-loop.md#the-split.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: round 2 FAIL (High 1: `listFor`'s times pinned as numbers; Mediums 2, 3) split into `p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts` (split.sh). Closed **unmerged** (split-code-cards.md rule 1): `chain.sh --may-merge` exit 2, `open p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts todo`. Branch `card/p6-f03-15-library-being-made` at `d478953` on origin, held for the chain. Held scope done: HANDOFF Known gaps line; `depends_on` re-pointed from this card to the fix card in `p6-f08-04` and `.m1-library-query-count` (`p6-f08-05` and `p6-f08-06` name neither card and reach the fix through `p6-f08-04`); the fix card claimed next by this session.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 2 split into 1 fix card(s)
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: chain merged to ebook-app master `02f2bff` by the fix card (merge-card.sh exit 0). Closure: coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53183502255.
