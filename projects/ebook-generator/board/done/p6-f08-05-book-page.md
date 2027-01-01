---
id: p6-f08-05-book-page
title: "Open a book's page: every version, what made it, its check, and a screen PDF download for each"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app/library, ebook-app/src/modules/library, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f08, ebook-app/src/modules/ui-kit, ebook-app/test/library-book-page.test.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f08-04-download-a-version, p6-languages-catalogue-per-feature]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2027-01-02T02:37:04+0530
branch: card/p6-f08-05-book-page
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f08-05-book-page — A book's page: its versions, what made each, its check, a download per version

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

`/library/books/<bookId>` (A12) lists a book's versions newest first, each with its number, when it was made and what made it (D5), "Passed our quality checks" and any disclaimer page added and why, from its record (feature-04 AC24, AC28; feature-04 plan Risk 6), and a "Download screen PDF" control that calls `p6-f08-04`'s route and opens the link. It adds `orders.listFor` (plan §Library interface row 6) with the order states B has; `p6-f08-06` and C's `p6-f02-11` read it. A book whose order the admin refunded is marked "refunded" here by E's `p6-f11-05` (D7), which adds that state.

## Why these dependencies

`p6-f08-04` is the card before this one on `src/app`, `library`, `languages`, `ui-kit` and gives the route the button calls; through it `p6-f03-15` is the last card before this one on `orders`. No C card is in its closure (`p5-reorder-milestones-b-to-e` round 2: B before C): AC3's record is stored by its own test (`library.addVersion` takes any record, `p6-f03-02`, done), and `p6-f04-07` (C) later makes `generation` write that shape.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/library`; `languages` is now `catalogue/f08`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f08-04-download-a-version` (`languages/catalogue/f08`, `library`, `ui-kit`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f08-01`'s suite, `p6-f08-04`'s tests and the tests `p6-f03-15` wrote, then each passes unchanged; the commands and results are in this card's handoff log.
- [ ] AC2 — Given a signed-in owner of a book with versions 1 to k (the test's later versions are copies of version 1's content with origins `edit`, `rewrite` and `fix` and `madeFrom` version 1, so `p6-f08-08`'s rules keep them valid), when they open its page, then every version is listed newest first with its number, its time and its origin in words, each with one "Download screen PDF" that gets a link from `POST /api/library/download` and opens it; no other format and no delete control are shown (feature-08 AC1, AC2, AC7, AC25; A12 `#s-success`).
- [ ] AC3 — Given a version's record (`library.version(id)`, feature 04's `ValidationRecord`, stored by the test with `library.addVersion` in feature-04 plan §Validator interface's shape), then the page shows "Passed our quality checks" and, when `disclaimer` is set, that a disclaimer page was added and why: the user's tick, or the AI judge with the kinds found (feature-04 AC24, AC28).
- [ ] AC4 — Given `orders.listFor(userId)`, built here with row 6's shape and the states B has (`accepted`, `delivered`, `failed`; `refunded-by-admin` comes with E's `p6-f11-05`), then it answers the user's accepted orders, newest first, and never another user's; another user's book id shows the same not-found page as an unknown one; a visitor gets `302 /sign-in?returnTo=<path>` (AC11, AC12).
- [ ] AC5 — Given English or Hindi and a 360 px window, then the words come from `languages`, times show in the user's language, and the phone view has no sideways scroll, as `p6-f02-01` AC5 (A12 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 1, 4, 6, 7), §Risks rows 8, 13 | the calls; `listFor`, built here |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC1, AC2, AC6, AC7, AC11, AC12, AC25), §Open questions (D5, D7) | the behaviour |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §Acceptance criteria (AC24, AC28) | what the version tells |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (row `ValidationRecord`) | the record read |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (row `orders.order`) | the order states |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `orders`) | interfaces |
| `projects/ebook-generator/design/app/direction-2/a12-book-page.html` (`#s-success`, `#s-phone`) | A12 (`#s-refunded` is `p6-f11-05`'s) |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13; §p5-03-plan-f04-validator round 2, findings 3-6; §p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, findings 1-2; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 1, findings 4-5; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6-§8 (tagged `validator`, `languages`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 2, findings 3-6; §p5-07-plan-f01-accounts round 1, findings 4-6; §p5-07-plan-f01-accounts.f2-link-reason-after-24h round 1, findings 1-6 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10; §p5-04-plan-f05-book-types round 2, findings 2-5; §p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth round 1, findings 1-2 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6 (tagged `orders`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (§4 tagged `orders`, `languages`); §4 finding 4 is AC4 |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `library`, `orders`, `app`, `languages`, `ui-kit` (re-run 2026-12-29): the 9 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- My Library's list → `p6-f08-06`. Being made again (A12 `#s-progress`) → `p6-f08-07`.
- A book whose order the admin refunded, marked "refunded" and still downloading (D7; A12 `#s-refunded`) → `p6-f11-05` AC2 (E), which adds `refunded-by-admin`.
- Deleting a book (A12 `#s-delete`), print files, EPUB, the wrap cover's printer → feature 08's later slice.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 3 items fixed: a surviving mutant (M2, the disclaimer
      read only for a passed record) got a test and the code now tells a disclaimer page whenever the record names one; a test pinned
      `202 {remaking}` as "no link", which `p6-f08-07` must change (the assertion is gone); a test asserted the tick names no kind, which
      its own words do ("medical, legal or financial": now it checks the tick is not told as the judge's finding, and the reverse).

Full suite: CI on `25d528e` (this head), Success: https://github.com/kindimelokids/ebook-app/actions/runs/53203285868 (tsc, `npm test`
with `test/rendered-words.test.ts` reading the new route in Hindi at both widths, the build). `f27cd1d`'s run also Success:
https://github.com/kindimelokids/ebook-app/actions/runs/53201424736.

**Deferred: `endedAt` of an ended order.** `orders.listFor` still answers `endedAt: null` for every order: the end time is `generation`'s (`generation_jobs.finished_at`), which `generation.status` does not answer, and `generation` is not in this card's modules. Under the coordinator's decision of 2027-01-02 (option (a), owner-delegated 2027-01-02: recommended option) it is deferred to the follow-up card `p6-f08-05-book-page.m1-ended-at` (todo/, milestone C, modules `generation`, `orders` and its own test file); the module map's `orders` row now names that card. AC4 is met but for that value, which the follow-up owns.

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants)) (18 mutants, below: all killed; M2 survived the first run and got a test)
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome (names re-read: the tick test over-claimed, fixed; "newest first" checks the order of the blocks, "same not-found page" compares the two pages' text)
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend (map rows `library` (`list`, `version`, `download`), `orders` (`listFor`, row 6 keys kept), surface rows `POST /api/library/download` and pages `/library/books/<bookId>` with `returnTo=<path>`; ACs of `p6-f08-06` (links each book here), `p6-f08-04.m1-retire-direct-route` (points My Library's download here), `p6-f08-07` (the `202 {remaking}` answer left unpinned), `p6-f11-05` (adds the refunded mark; `BookView` is extended, nothing pinned by strict equality but `bookOf`'s being-made case); `endedAt`: not filled, see above)
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card (no figure stated; base `ede3326`)
- [x] 5. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently (cannot apply: no layout or render; the page's 360 px width is measured in Chrome)
- [x] 6. Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample (Hindi read at 360 px in Chrome, no Latin word; no letter-spacing rule added; words reviewed for natural grammar)
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one (each version's number, time, origin in four words, passed, disclaimer by tick and by judge with kinds, one download; listFor's three states, owner-only, newest first)
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope (the map's `orders` row says `p6-f08-05` completes `listFor` with `endedAt`: it does not, handed to the coordinator)
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break (the fixes re-ran the whole test file and conditionals.test.ts)
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves (AC4's row says what is not met)
- [x] 11. A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED` (cannot apply: no external claim)
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a) (pre-review (a) PASS, after `modules:` gained `test/library-book-page.test.ts` and `test/rendered-words.test.ts`: handoff log)
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
- Mutant: src/app/library/book-page.ts:43 `record !== null && record.passed === true` → `record !== null`, killed by test/library-book-page.test.ts:166
- Mutant (M2): src/app/library/book-page.ts:44 disclaimer read only when passed, survived the first run; killed at `71be528` by test/library-book-page.test.ts:166
- Mutant: src/app/library/book-page.ts:27 the kinds' filter dropped, killed by test/library-book-page.test.ts:166
- Mutant: src/app/library/book-page.ts:47 `find((o) => o.bookId === bookId)` → `find(() => true)`, killed by test/library-book-page.test.ts:194
- Mutant: src/app/library/book-page.ts:39 `if (!book) return null` → an empty book, killed by test/library-book-page.test.ts:183, :512
- Mutant: src/app/library/download.ts:20 the `/d/` check dropped, killed by test/library-book-page.test.ts:366
- Mutant: src/app/library/download.ts:16 the 401 branch dropped, killed by test/library-book-page.test.ts:366
- Mutant: src/app/library/download.ts:14 `format: 'screen'` → `'pdf'`, killed by test/library-book-page.test.ts:355, :459
- Mutant: src/app/library/book-screen.tsx:88 `latest={i === 0}` → the oldest, killed by test/library-book-page.test.ts:266
- Mutant: src/app/library/book-screen.tsx:87 versions drawn reversed, killed by test/library-book-page.test.ts:266
- Mutant: src/app/library/book-screen.tsx:19 `=== 'tick'` → `!==`, killed by test/library-book-page.test.ts:295
- Mutant: src/app/library/book-screen.tsx:42 `version.passed &&` dropped, killed by test/library-book-page.test.ts:295
- Mutant: src/app/library/time.ts:11 `hourCycle: 'h23'` → `'h12'`, killed by test/library-book-page.test.ts:331, :314
- Mutant: src/app/library/books/[bookId]/page.tsx:25 `if (!book) notFound()` dropped, killed by test/library-book-page.test.ts:512
- Mutant: src/app/library/books/[bookId]/page.tsx:22 `returnTo` → `/library`, killed by test/library-book-page.test.ts:531
- Mutant: src/app/library/download-button.tsx:18 the link not opened, killed by test/library-book-page.test.ts:459
- Mutant: src/app/library/download-button.tsx:22 a refusal left idle (no words), killed by test/library-book-page.test.ts:498
- Mutant: src/app/library/version-time.tsx:13 never the browser's zone, killed by test/library-book-page.test.ts:541 (both languages)
- Mutant (round 1 M1): src/app/library/download-button.tsx:20 the sign-in redirect → `setState('failed')`, survived round 1; killed at `caf421e` by test/library-book-page.test.ts "AC4 (round 1 M1)"
- Mutant (round 1 M2): src/app/library/download-button.tsx:17 `setState('idle')` after a link dropped, survived round 1; killed at `caf421e` by test/library-book-page.test.ts "AC2 (round 1 M2)"
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f08-05-book-page at `25d528e` (base `bcc49a8`), 2027-01-02: OK, all checks passed. Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/library.
  The card's tests (`pre-review.sh --tests`): 46 file(s), 46 pass, 0 fail: `test/accounts.test.ts` pass, `test/agents-md-untouched.test.ts` pass, `test/conditionals.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/languages-catalogue.test.ts` pass, `test/languages.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout-how-to.test.ts` pass, `test/layout.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-book-page.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library-link.test.ts` pass, `test/library.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-form.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render-case.test.ts` pass, `test/render-how-to.test.ts` pass, `test/render.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/startup-refusal.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/ui-kit.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `tests/f08-download/address.test.ts` pass, `tests/f08-download/invariants.test.ts` pass, `tests/f08-download/link.test.ts` pass, `tests/f08-download/who.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | p6-f08-01's suite unchanged, run by hand with tests/PENDING's header command: `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f08-download/**/*.test.ts'`: 24 tests, 24 pass, 0 fail; p6-f08-04's `test/library-link.test.ts`: 29 tests, 29 pass; p6-f03-15's `test/library-being-made.test.ts`: 25 tests, 25 pass (each file run alone at `25d528e`; none of them changed: `git diff ede3326 -- tests/f08-download test/library-link.test.ts test/library-being-made.test.ts` is empty). `test/rendered-words.test.ts`, which p6-f03-15 extended, gained only the new route's sample addresses (its own rule: every dynamic route needs them) and passes (pre-review (t), CI) | yes |
  | AC2 | `test/library-book-page.test.ts:132` AC2: bookOf answers the owner's book with every version newest first, each with its number, origin and time as ISO 8601 UTC (pass, bf78b03); `test/library-book-page.test.ts:266` AC2 (${lang}): every version is listed newest first with its number, its time and its origin in words, each with one Download screen PDF (pass, bf78b03); `test/library-book-page.test.ts:288` AC2 (${lang}): no other format and no delete control is shown (pass, bf78b03); `test/library-book-page.test.ts:355` AC2: askForLink posts {versionId, format: screen} as JSON to /api/library/download and answers the link it gets (pass, bf78b03); `test/library-book-page.test.ts:366` AC2, AC4: askForLink answers sign-in on 401, and failed on 404, 400, a 200 with no link, a body that is not JSON, or a network error (pass, bf78b03); `test/library-book-page.test.ts:459` AC2: signed in, the book page lists both versions; Download screen PDF gets a link from POST /api/library/download and opens it (pass, bf78b03); `test/library-book-page.test.ts:498` AC2: a version whose file is gone gets no link: the page says the file could not be got, opens nothing, and the button asks again (pass, f16c7d2) | yes |
  | AC3 | `test/library-book-page.test.ts:155` AC3: bookOf reads each version's record: passed, and a disclaimer page with why it was added and the kinds found (pass, bf78b03); `test/library-book-page.test.ts:166` AC3: a version with no record, or a record that did not pass, is not shown as passed; a disclaimer page the record names is told, one of another shape is not (pass, 71be528); `test/library-book-page.test.ts:295` AC3 (${lang}): each version shows Passed our quality checks, and a disclaimer page added and why: the user's tick, or the AI judge with the kinds found (pass, bf78b03) | yes |
  | AC4 | `test/library-book-page.test.ts:183` AC4: bookOf answers null, alike, for another user's book and for an id no book has, and reads no version of it (pass, bf78b03); `test/library-book-page.test.ts:194` AC4: a book still being made has no version and is linked to the user's order that makes it, never to another user's (pass, bf78b03); `test/library-book-page.test.ts:206` AC4: orders.listFor answers the user's accepted orders newest first in each of B's states, never another user's or an open one (pass, bf78b03); `test/library-book-page.test.ts:320` AC4 (${lang}): a book still being made says so and links to its order's page; it offers no file (pass, bf78b03); `test/library-book-page.test.ts:366` AC2, AC4: askForLink answers sign-in on 401, and failed on 404, 400, a 200 with no link, a body that is not JSON, or a network error (pass, bf78b03); `test/library-book-page.test.ts:512` AC4: another user's book id shows the same not-found page as an unknown one, and none of the book (pass, bf78b03); `test/library-book-page.test.ts:531` AC4: a visitor opening a book's page is sent to sign in, returning to that page, and is shown nothing of it (pass, bf78b03) | yes, but for `endedAt` of an ended order (null), deferred to `p6-f08-05-book-page.m1-ended-at` (coordinator decision 2027-01-02) |
  | AC5 | `test/library-book-page.test.ts:314` AC5 (${lang}): the words are the catalogue's; a Hindi page holds no word in Latin letters (pass, bf78b03); `test/library-book-page.test.ts:331` AC5: a time is shown in the page's language, on a 24-hour clock, in the zone given (pass, bf78b03); `test/library-book-page.test.ts:541` AC5 (${lang}): at 360 px the book page has no sideways scroll; its words are the catalogue's and its times the browser's, in ${lang} (pass, bf78b03) | yes |

  ```
  pre-review p6-f08-05-book-page: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-30/p6-f08-05-book-page
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (bf78b03) precedes the first commit that touches src/ (f27cd1d)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)
  TESTS (t) 46 test file(s) are this card's: test/accounts.test.ts test/agents-md-untouched.test.ts test/conditionals.test.ts test/content-policy-disclaimer.test.ts test/content-policy-refused-topics.test.ts test/content-policy.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/languages-catalogue.test.ts test/languages.test.ts test/layout-case.test.ts test/layout-how-to.test.ts test/layout.test.ts test/library-being-made.test.ts test/library-book-page.test.ts test/library-download-local.test.ts test/library-link.test.ts test/library.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/render-case.test.ts test/render-how-to.test.ts test/render.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/startup-refusal.test.ts test/tsx-modules.test.ts test/ui-kit.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
  PASS (t) test/accounts.test.ts
  PASS (t) test/agents-md-untouched.test.ts
  PASS (t) test/conditionals.test.ts
  PASS (t) test/content-policy-disclaimer.test.ts
  PASS (t) test/content-policy-refused-topics.test.ts
  PASS (t) test/content-policy.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/languages-catalogue.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/layout-how-to.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-book-page.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library-link.test.ts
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
  PASS (t) test/render-how-to.test.ts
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
  PASS (t) tests/f08-download/address.test.ts
  PASS (t) tests/f08-download/invariants.test.ts
  PASS (t) tests/f08-download/link.test.ts
  PASS (t) tests/f08-download/who.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/library
  OK pre-review p6-f08-05-book-page: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 (the coordinator's subagent).
- Round 1: PASS, 2027-01-02 (fresh `reviewer-code`, full tier). 3 Medium, 7 Low. Folded test-first on this card as a coordinator exception to rule 6 (2027-01-02): M1 (the button's sign-in on a 401, test/library-book-page.test.ts "AC4 (round 1 M1)"), M2 (the button free again after a link, a second download, "AC2 (round 1 M2)"), L6 (the being-made book read by the AC's fields) (ebook-app `caf421e`). Follow-up card: M3 with L5, L7, L8, L9, L10 → `p6-f08-05-book-page.m1-gathered` (milestone C); L4 → `p6-f08-05-book-page.m1-ended-at`'s handoff log (it edits `orders.ts`).

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `src/app/library/download-button.tsx:19-20` | What the button does on a 401 (send the user to sign in, then back to this page) has no test. I replaced the redirect with `setState('failed')` and all 25 tests still passed. Only the helper's `{signIn}` answer is tested (`test/library-book-page.test.ts:366`). | If that line breaks, a user whose session ended while the page was open presses Download and reads "We could not get the file. Please try again." on every press. They are never sent to sign in. |
| 2 | Medium | `src/app/library/download-button.tsx:17` | I removed `setState('idle')` after a link comes back and all 25 tests still passed. The Chrome test at `:459` only checks where the page goes. | The link serves the PDF as `Content-Disposition: attachment` (checked in the running app), so the page stays open. Without that line the button stays disabled after the first download, and the user cannot get that version again without reloading (feature-08 AC8: any number of downloads). |
| 3 | Medium | `src/app/library/version-time.tsx:13-16` | The page the server sends shows every time in UTC with no zone mark. The reader's own zone only applies once the page's script has run. No AC names a zone. | A version made at 01:30 IST on 27 Dec first shows "26 Dec 2026, 20:00" (a different date), then changes to "27 Dec 2026, 01:30". If the script does not load, the UTC time stays. |
| 4 | Low | `src/modules/orders/orders.ts:34-37`; card Goal | The `OrderListing` comment still says `endedAt` is null "until `p6-f08-05` completes `listFor` with it". The Goal says the card "adds `orders.listFor`", but it already existed (p6-f03-15). The module map now names `.m1-ended-at`. | The next reader of `orders.ts` is sent to a card that is done and did not fill `endedAt`. `.m1-ended-at` edits this file and can fix the comment. |
| 5 | Low | `src/app/library/books/[bookId]/page.tsx:22` | A visitor gets `307` (Next's `redirect`). AC4 and the surface `/library/books/<bookId>` row say `302`. The test accepts any redirect. | No browser difference for a GET. The texts disagree, as they already do for `/library` and `/link-refused`. |
| 6 | Low | `test/library-book-page.test.ts:199` | The being-made case compares the whole `BookView` with `deepEqual`. | If `p6-f11-05` AC2 adds a required book-level "refunded" field to `BookView`, this test fails. That file is not in f11-05's modules. |
| 7 | Low | `test/library-book-page.test.ts:498`; `src/app/library/conditionals.known.ts` (downloadFailed note) | "A version whose file is gone" is seeded with no `library_files` row at all. In `p6-f08-07`, "file gone" means the row is kept and the blob is missing, which answers `202 {remaking}`. | The f08-07 author reads this test as fixing "could not get the file" for the very case their AC2 turns into "being made again". The test's data would still pass. |
| 8 | Low | `src/app/library/time.ts:16` (hi) | `Intl.ListFormat('hi-IN')` writes "चिकित्सा, क़ानूनी, और वित्तीय", with a comma before और. That is the standard Unicode (CLDR) pattern. | The AI-judge sentence reads less naturally than "चिकित्सा, क़ानूनी और वित्तीय" (class 6 asks for natural grammar). |
| 9 | Low | `src/app/library/book-page.ts:41` | Each page view reads every version whole through `library.version` (content JSON plus a files query) only to show `passed` and `disclaimer`. This is the plan's row 7 call. | No cost at B's one version. A Premium book with several versions reads each whole content on every view. |
| 10 | Low | `src/app/library/book-page.ts:47` | A failed order's unmade book is shown as "Being made now · no file yet"; `listFor`'s `state: 'failed'` is ignored. In B nothing drops that book until C's `p6-f02-15`. My Library (p6-f03-15) does the same. | In local mode, after generation fails, `/library/books/<id>` keeps saying the book is being made. In B it can only be reached by typing the URL. |

Notes:
- Full tier; not a split-code chain; the endedAt deferral is owner-delegated and not graded.
- library-book-page 25/25, tsc clean, conditionals 22/22, rendered-words 13/13; AC1 files 24/24, 29/29, 25/25 unchanged since ede3326; CI 53203285868 green; tests committed first.
- Access control checked on the running app: another user's book and unknown ids give identical 404s; visitors redirect to sign-in; the download POST refuses other users, visitors and unknown ids; a dropped book is 404.
- Chrome: download serves the right version's bytes; 360 px fits in English and Hindi; no Latin on the Hindi page; 24-hour times; no hydration error.
- Fits f08-06, f08-04.m1 and f08-07; only finding 6 pins a shape.
- UTC before hydration is Medium (#3); 202 {remaking} is not a finding in B.
- Own mutants: 2 survived (findings 1 and 2).
````

Closure: Passed. Round 1 PASS (3 Medium, 7 Low); M1, M2, L6 folded (ebook-app `caf421e`), M3 with L5, L7, L8, L9, L10 filed as `p6-f08-05-book-page.m1-gathered`, L4 added to `p6-f08-05-book-page.m1-ended-at`'s handoff log; `endedAt` deferred to `.m1-ended-at` (coordinator decision 2027-01-02). Merged at ebook-app master `ecf558f` (merge-card.sh, `--suite` test/library-book-page.test.ts 27/27; branch head `5dbf7de` CI https://github.com/kindimelokids/ebook-app/actions/runs/53211226867; merge commit CI https://github.com/kindimelokids/ebook-app/actions/runs/53215473210, Success). coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53215473210

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row; known-issues-f04 §6, §7, §8; known-issues-f05 §6. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2`): `orders.listFor` is now built by `p6-f02-11`, not this card (map `orders` row; f08 plan row 6, Risk 13); this card reads it. No criterion changed. (Superseded 2026-12-30 by `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order`: B runs before C, so `p6-f08-05` builds `listFor` and `p6-f02-11` reads it; the map's `orders` row is the architect's, `known-issues-plans.md` G3.)
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` AC2, the class; criterion change by coordinator decision, the fix card's AC1 (b), an exception to the parent's "no criteria change"): AC1 no longer names the tests `p6-f04-12` (C) wrote: they do not exist before this card, which does not reach it (known-issues-plans §p5-reorder-milestones-b-to-e round 2, finding 4). AC3 says its record is stored by the test in the plan's `ValidationRecord` shape, so it needs no `p6-f04-07` (C), as `p6-f08-01` AC4's own setup (parent round 2). Why rewritten: `p6-f05-11` and `p6-f04-07` are C and no longer in its closure; `orders` comes through `p6-f08-04` → `p6-f03-15`. AC4's `refunded-by-admin` order still needs E's `p6-f11-05`, which no B card reaches: outside this card's modules, handed to the coordinator (the fix card's log). depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `.f1-f03-15-waits-on-failed-order` round 1, High 1; coordinator decision, owner-delegated 2026-12-30: recommended option): AC4's `refunded-by-admin` clause (a state only E's `p6-f11-05` makes) moved to `p6-f11-05` AC2; AC4 now tests `listFor`, which this card builds with B's states only (M2: one builder, this card; `p6-f02-11` reads it). Goal, the A12 loading row and Out of scope follow. No E order state is built in B. depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/library`; `catalogue/f08`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `25d528e`: OK, all checks passed; the card's tests 46 pass, 0 fail; review tier full (effort xhigh).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer): built on app master `ede3326`, branch `card/p6-f08-05-book-page`, head `25d528e`; tests first in `bf78b03` (failing: the page's modules missing), `f16c7d2`, `71be528`; code in `f27cd1d`, `5c980de`. What it adds: `/library/books/[bookId]` (`src/app/library/books/[bookId]/page.tsx`): a visitor `redirect` to `/sign-in?returnTo=/library/books/<id>` (Next answers 307, as `/library` and `/link-refused` do; the test accepts any redirect, as p6-f03-15's), another user's book and an unknown id `notFound()` alike; `bookOf` (`src/app/library/book-page.ts`) reads only `library.list(userId)`, `library.version` of that user's versions and `orders.listFor(userId)`: no `library` or `orders` code changed. Each version: number, origin in words (D5), its time in the page's language (`time.ts`; drawn in UTC on the server, in the browser's zone once hydrated: `version-time.tsx`), "Passed our quality checks" when the record says `passed: true`, the disclaimer page and why (tick, or the AI judge with its kinds), and one "Download screen PDF" (`download-button.tsx`, `download.ts`: `POST /api/library/download`, then `location.assign('/d/<token>')`; 401 to sign in; anything else says the file could not be got). Words in `catalogue/f08` (en, hi); conditionals listed in `src/app/library/conditionals.known.ts`. `modules:` gained `test/library-book-page.test.ts` (new) and `test/rendered-words.test.ts` (the new dynamic route's sample addresses, which that test requires); neither is held by another card.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer), **scope discovery, not done: `orders.listFor`'s `endedAt` for an ended order.** The brief asked to fill it as ISO 8601 UTC. Its only true source is `generation_jobs.finished_at`, written by `generation` (`src/modules/generation/job.ts` `markSucceeded`, `end`); `generation.status` (`JobStatus`) does not answer it, and the plan's way, `JobSucceeded`/`JobEnded` with `at` (f03 plan rows, C's `p6-f03-12`), is not built. Nothing in this card's modules holds it: a version's `createdAt` is stamped when the attempt starts (`generation/attempt.ts:107`), minutes before the end, and a failed order has no version; an end time `orders` stamped when it first sees the job ended would be a wrong time. `src/modules/generation` is not in `modules:` and is held by `p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words` (review/), so it was not edited (implementer.md §Scope discipline). `endedAt` stays `null` for every order, as on master, so the tests p6-f03-15 wrote pass unchanged and no later card is pinned. Options for the coordinator: (a) recommended: a follow-up card on `generation` + `orders` after that review card merges (`status` answers `endedAt`, `finished_at` as ISO 8601 UTC; `listFor` and `order` pass it; a test for a delivered and a failed order), and this card goes to review with the gap named; (b) re-cut this card with `generation` added (it waits for the holder). The card is left in `in-progress/`, Pre-flight filled, not released: the choice is the coordinator's. The map's `orders` row ("`p6-f08-05` completes it") needs the same correction whichever is chosen.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer): coordinator decision on the `endedAt` discovery: option (a), owner-delegated 2027-01-02: recommended option. Filed `todo/p6-f08-05-book-page.m1-ended-at` (milestone C; depends on this card; `generation`'s holder has merged as ebook-app `bcc49a8`, so it can start at once); the module map's `orders` row names it instead of this card; Pre-flight and AC4's row record the deferral. Released to review.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). Pre-flight filled; CI Success on 25d528e; endedAt deferred to p6-f08-05-book-page.m1-ended-at
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS; M1 M2 L6 folded; 1 follow-up
