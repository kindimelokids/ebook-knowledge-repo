---
id: p6-f08-04-download-a-version.m1-retire-direct-route
title: "Retire the milestone-A direct PDF route: My Library and the order page use the book page or the 15-minute link; the download named after the title"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app/blob, ebook-app/src/app/library, ebook-app/src/modules/orders/order-screen.tsx, ebook-app/src/modules/library, ebook-app/src/modules/languages/catalogue/f08, ebook-app/test/library-being-made.test.ts, ebook-app/test/orders-local-make.test.ts, ebook-app/test/library-download-local.test.ts, ebook-app/test/library.test.ts, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-surface.md]
depends_on: [p6-f08-06-my-library-list]
milestone: B
repo: ebook-app
source: review of p6-f08-04-download-a-version round 1, 2027-01-02
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2027-01-02T06:52:51+0530
branch: card/p6-f08-04-download-a-version.m1-retire-direct-route
review_round: 1
review_lines: 1
---

# p6-f08-04-download-a-version.m1-retire-direct-route — Retire the milestone-A direct PDF route: My Library and the order page use the book page or the 15-minute link; the download named after the title

## INDEX
1. [Goal](#goal)
2. [The findings, verbatim](#the-findings-verbatim)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

The milestone-A route `GET /library/versions/<versionId>/screen.pdf` (`src/app/library/versions/[versionId]/screen.pdf/route.ts`) and `library.screenPdf` are still live after `p6-f08-04`, whose modules could not reach them (round 1 Medium 1; the reviewer's Notes: "The old route needs a Medium follow-up in milestone B after f08-06"). This card points My Library's Download link and the order page's PDF link at the book page (`/library/books/<bookId>`, `p6-f08-05`) or at the 15-minute link (`POST /api/library/download`, then `/d/<token>`), deletes the route and `screenPdf`, and updates the three tests that pin the old link (`test/library-being-made.test.ts`, `test/orders-local-make.test.ts`, `test/library-download-local.test.ts`). It is a coordinator exception to the "p6-f03-15's tests pass unchanged" AC1 of `p6-f08-06` and `p6-f08-07` (owner-delegated 2027-01-02: recommended option): only these link assertions change. The file downloads under the book's title, as the old route named it, not `<uuid>.pdf`. A13's `#s-fatal` words also cover a link whose book, version or file was removed (Low 7).

This is a follow-up card (`.m<n>`, `review-loop.md` §Follow-up cards) of `p6-f08-04-download-a-version` round 1 (PASS, 2027-01-02; the verdict is on that card's `## Review`). It is not a member of a split-code chain: its branch starts from main.

## The findings, verbatim

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `src/app/library/library-screen.tsx:90`, `src/modules/orders/order-screen.tsx:19`, `src/app/library/versions/[versionId]/screen.pdf/route.ts:21` | The milestone-A direct route is not retired, and no planned card retires it. Four documents say this card removes it: the map's `screenPdf` note, the surface row, p6-f08-12's Out of scope and the route's own comment. But this card's `modules:` do not include `src/app/library` or `orders`, so it could not. f08-05 only adds the book page's button. f08-06 AC2 only links each book to its page, and its AC1 ("p6-f03-15's tests pass unchanged") pins the old link at `test/library-being-made.test.ts:289` and `:390`. | After merge, in local mode, My Library's "Download" and the order page's PDF link serve the file from a URL with no 15-minute limit and no `library_links` row (feature-08 AC9). The new link has no screen that uses it until f08-05. Outside local mode both links answer 404. The route checks the owner, so no file leaks to another user. |
| 7 | Low | `catalogue/f08/en.ts:10-11` | The `#s-fatal` page says "This is not a download link we gave… check that you copied all of it". It is also shown for a link we did give whose version or file row is gone (plan row 2). | Today nothing deletes those rows, so the case cannot happen. Once deleteBook lands, the page will wrongly tell the user they copied the link badly. |

## Acceptance criteria

- [x] AC1 — Finding 1 (Medium) closed: no code path links to or serves `/library/versions/<versionId>/screen.pdf`; the route file and `library.screenPdf` are deleted; My Library's Download control and the order page's PDF link lead to the book page or to a 15-minute link (`library_links` row); the module-map `screenPdf` note and the surface row of the old route are removed.
- [x] AC2 — The three pinned tests are updated only in their download-link assertions (coordinator exception, owner-delegated 2027-01-02: recommended option) and pass; `tests/f08-download` passes unchanged.
- [x] AC3 — The file a link serves downloads under the book's title in ASCII (the old route's `fileName` rule: accents dropped, other runs one hyphen, else `book.pdf`), English and Hindi titles tested.
- [x] AC4 — Finding 7 (Low): the `#s-fatal` words of A13 read right both for a link never given and for one whose book, version or file was removed, in English and Hindi, tested.
- [x] AC5 — Every new test fails first on the head it starts from; `tsc --noEmit`, `npm test` and `npm run build` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `projects/ebook-generator/board/done/p6-f08-04-download-a-version.md` §Review (round 1), §Handoff log | the findings and what the link built |
| `projects/ebook-generator/architecture/module-map.md` (rows `library`, `app`), `module-map-surface.md` §Routes | the rows to change |
| `projects/ebook-generator/board/done/p6-f08-05-book-page.md`, `p6-f08-06-my-library-list.md` §Acceptance criteria | the pages the links go to |

## Out of scope

- Link retention → `p6-f08-04-download-a-version.m2-link-retention`.
- Hosted storage's signed addresses → ADR 0006's adapter card.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 1 item fixed (orders-local-make :483 and :575 also pinned the old address).

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants))
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome The two orders-local-make names "links to its version's PDF" / "links to its PDF" were kept (AC2: only link assertions change); the link now goes to the book page, the way to that PDF.
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend Read: module-map `library`, surface rows `/d`, `/api/library/download`, pages; todo `.m2-link-retention` only names this card.
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card n/a: no figure stated.
- [x] 5. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently n/a: no layout or render.
- [x] 6. Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample Hindi words read as natural Hindi; no letter-spacing (words only).
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope grep of `screenPdf`, `screen.pdf`, `/library/versions/` over src, test, tests and both maps: none left but the new tests.
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves All five ACs ticked against the rows above.
- [x] 11. A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED` n/a: no cited claim.
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a) pre-review (a) PASS.
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
- Mutant: `src/app/library/library-screen.tsx:97` `versionId={entry.bookId}`, killed by `test/library-being-made.test.ts:289` (2 of 3 fail)
- Mutant: `src/modules/orders/order-screen.tsx:19` the book page of `view.progress.versionId`, killed by `test/orders-local-make.test.ts:485`
- Mutant: `src/modules/library/index.ts` a `screenPdf` export put back, killed by `test/library.test.ts:354` and `test/library-download-local.test.ts:117`
- Mutant: `src/app/library/library-screen.tsx:97` an `<a href=/library/versions/<id>/screen.pdf>` beside the button, killed by `test/library-download-local.test.ts:117` and `test/library-being-made.test.ts:290`
- Mutant: `catalogue/f08/en.ts:12` the removal clause dropped, killed by `test/library-download-local.test.ts:266` (en)
- Mutant: `catalogue/f08/hi.ts:12` the removal clause dropped, killed by `test/library-download-local.test.ts:266` (hi)
- Mutant: `src/app/blob/[...path]/route.ts:23` the `library` prefix check dropped, killed by `test/library-download-local.test.ts:234`
- Mutant: `src/app/blob/[...path]/route.ts` `downloadName` asked before `readSigned`, killed by `test/library-download-local.test.ts:245`
- Mutant: `src/modules/library/links.ts` `.slice(0, 800)`, killed by `test/library-download-local.test.ts:220`
- Mutant: `src/modules/library/links.ts` combining marks kept (made hyphens), killed by `test/library-download-local.test.ts:182` (Résumé; Café alone did not kill it, so that case was added)
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f08-04-download-a-version.m1-retire-direct-route at `5f8e904` (base `16bd0f4`), 2027-01-02: OK, all checks passed. Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/library/index.ts.
  The card's tests (`pre-review.sh --tests`): 53 file(s), 53 pass, 0 fail: `test/accounts.test.ts` pass, `test/agents-md-untouched.test.ts` pass, `test/conditionals.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation-types.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/languages-catalogue.test.ts` pass, `test/languages.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout-how-to.test.ts` pass, `test/layout-picture.test.ts` pass, `test/layout.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-book-page.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library-link.test.ts` pass, `test/library-list.test.ts` pass, `test/library.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-form.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render-case.test.ts` pass, `test/render-how-to.test.ts` pass, `test/render-picture.test.ts` pass, `test/render.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/startup-refusal.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `tests/f05-types/how-to-bias.test.ts` pass, `tests/f05-types/how-to-fit.test.ts` pass, `tests/f05-types/pictures.test.ts` pass, `tests/f05-types/whole-page-fit.test.ts` pass, `tests/f08-download/address.test.ts` pass, `tests/f08-download/invariants.test.ts` pass, `tests/f08-download/link.test.ts` pass, `tests/f08-download/who.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/library-download-local.test.ts:117` no source under `src/` names `/library/versions/` or a `screen.pdf` address or calls `screenPdf(`, the route folder is gone, `library` exports no `screenPdf` (pass); `test/library.test.ts:354` (pass); My Library: `test/library-being-made.test.ts:289` (the made card's control is `<button data-download="v-ready">`, `DownloadButton`, no `screen.pdf`) and `:389-402` (in Chrome, the control names the newest version; `POST /api/library/download` gives a `/d/<token>` link, a `library_links` row, which serves the stored bytes); order page: `test/orders-local-make.test.ts:485`, `:579`, `:716` (the ready order's link is `/library/books/<bookId>`, no `screen.pdf`); `test/library-download-local.test.ts:127` (one download, one `library_links` row); module-map.md `library` row: `screenPdf` removed; module-map-surface.md: the `GET /library/versions/<versionId>/screen.pdf` row removed | yes |
  | AC2 | Pinned tests changed only in their download-link assertions: `test/library-being-made.test.ts` :288-290, :389-402; `test/orders-local-make.test.ts` :479-487, :578-579, :714-716 (:483 and :575 also pinned the old address, found by running the file); `test/library-download-local.test.ts` (p6-f08-12's file, which tested only the retired route) re-pointed at the link: owner bytes :127, refusals :139, :153, file gone :161, no-store :171, names :182-255 (AC3); `test/library.test.ts` :352-356: `screenPdf`'s four tests go with it (AC1). `tests/f08-download` unchanged (`git diff origin/master -- tests` empty): 24/24 in pre-review and CI. Local runs, one file at a time: library-being-made 25/25, orders-local-make 43/43, library-download-local 16/16, library 41/41, library-link 29/29, library-list 20/20, conditionals 22/22 | yes |
  | AC3 | `library.downloadName(key)` (`src/modules/library/links.ts:114`, the retired route's `fileName` rule on the cover title), asked by `src/app/blob/[...path]/route.ts:23` for the `library` prefix only, after `readSigned`. `test/library-download-local.test.ts:182` Café → `Cafe-Bees-Hives-Year-1.pdf`, Résumé → `Resume.pdf`; `:190` Hindi → `book.pdf`; `:196` injection titles only `[A-Za-z0-9-]+.pdf`, no `set-cookie`, quotes → `book.pdf`; `:220` cut at 80, trailing hyphen dropped; `:234` another prefix keeps its key's name, `downloadName` of an unknown key is `null`; `:245` a bad signature answers 403 with `library_files` renamed (no library read). Tests first `876f096` (5 fail on `98c7296`), code `dd648cc` (owner-delegated option (a), board `5bd00ace`) | yes |
  | AC4 | `test/library-download-local.test.ts:266` p6-f08-04.m1 AC4 (${lang}): #s-fatal reads right for a link never given and for one whose book, version or file was removed (pass, d7325e7) | yes |
  | AC5 | Tests first: `d7325e7` before `d4e31f5`, `876f096` before `dd648cc` (pre-review (c) PASS); each new assertion failed on the head it started from (at `d7325e7`: library-download-local 3 fail, library 1 fail; at `876f096`: library-download-local 5 fail). `npx tsc --noEmit` clean. CI run 366 on `5f8e904` (origin/master merged), https://github.com/kindimelokids/ebook-app/actions/runs/53231478591: Success (tsc, `npm test`, `npm run build`) | yes |

  ```
  pre-review p6-f08-04-download-a-version.m1-retire-direct-route: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-30/p6-f08-04-download-a-version.m1-retire-direct-route
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (d7325e7) precedes the first commit that touches src/ (d4e31f5)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 53 test file(s) are this card's: test/accounts.test.ts test/agents-md-untouched.test.ts test/conditionals.test.ts test/content-policy-disclaimer.test.ts test/content-policy-refused-topics.test.ts test/content-policy.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation-types.test.ts test/generation.test.ts test/instrumentation.test.ts test/languages-catalogue.test.ts test/languages.test.ts test/layout-case.test.ts test/layout-how-to.test.ts test/layout-picture.test.ts test/layout.test.ts test/library-being-made.test.ts test/library-book-page.test.ts test/library-download-local.test.ts test/library-link.test.ts test/library-list.test.ts test/library.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/render-case.test.ts test/render-how-to.test.ts test/render-picture.test.ts test/render.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/startup-refusal.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts tests/f05-types/how-to-bias.test.ts tests/f05-types/how-to-fit.test.ts tests/f05-types/pictures.test.ts tests/f05-types/whole-page-fit.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
  PASS (t) test/accounts.test.ts
  PASS (t) test/agents-md-untouched.test.ts
  PASS (t) test/conditionals.test.ts
  PASS (t) test/content-policy-disclaimer.test.ts
  PASS (t) test/content-policy-refused-topics.test.ts
  PASS (t) test/content-policy.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation-types.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/languages-catalogue.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/layout-how-to.test.ts
  PASS (t) test/layout-picture.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-book-page.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library-link.test.ts
  PASS (t) test/library-list.test.ts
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
  PASS (t) test/render-picture.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/server-helper.test.ts
  PASS (t) test/start-up-database-app.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/startup-refusal.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) tests/f05-types/how-to-bias.test.ts
  PASS (t) tests/f05-types/how-to-fit.test.ts
  PASS (t) tests/f05-types/pictures.test.ts
  PASS (t) tests/f05-types/whole-page-fit.test.ts
  PASS (t) tests/f08-download/address.test.ts
  PASS (t) tests/f08-download/invariants.test.ts
  PASS (t) tests/f08-download/link.test.ts
  PASS (t) tests/f08-download/who.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/library/index.ts
  OK pre-review p6-f08-04-download-a-version.m1-retire-direct-route: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 at `high`.
- Round 1: PASS, 2027-01-02 (fresh `reviewer-code`, full tier, at high). 1 Low, folded test-first as a coordinator exception to rule 6 (2027-01-02): L1 at ebook-app `a44bf1d` (`test/library-download-local.test.ts:227`: `“Bees”` → `Bees.pdf`, `🐝 bees` → `bees.pdf`; the leading-trim mutant `.replace(/-+$/g, '')` now fails it).

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | `ebook-app/src/modules/library/links.ts:102` (`fileName`), `test/library-download-local.test.ts:182-231` | No test covers the rule that drops a hyphen at the start of the name. AC3 names the old route's `fileName` rule, and dropping a leading hyphen is part of it. My mutant changed `.replace(/^-+\|-+$/g, '')` to `.replace(/-+$/g, '')` and all 16 tests still passed (class 1). | The code is correct today. If a later edit breaks that step, a title that starts with punctuation or an emoji (`"Bees"` in curly quotes, or `🐝 bees`) downloads as `-Bees.pdf` or `-bees.pdf`, and no test fails. `SAFE_DISPOSITION` accepts a leading hyphen. The header stays safe. |

Notes:
- Full tier, reviewed at high; whole app diff origin/master...5f8e904 read; tests committed before code; tests/ unchanged.
- Security: `downloadName` runs only after `readSigned` and only for the library prefix; a bad signature gets 403 with no database read (test :245); Content-Disposition is `[A-Za-z0-9-]+.pdf` or `book.pdf`; no path serves another user's file; nothing live still names the old route.
- ACs 1-5 met with real evidence; pinned tests change only their link assertions.
- tsc clean; library-download-local 16/16, library 41/41, library-being-made 25/25, orders-local-make 43/43; f08-download 5/5, 5/5, 9/9, 5/5.
- Mutants: blob_key filter dropped killed; leading-trim survived (finding 1).
````

Closure: Passed. Round 1 PASS (1 Low); L1 folded at ebook-app `a44bf1d` (branch head CI https://github.com/kindimelokids/ebook-app/actions/runs/53233294790). Merged at ebook-app master `e5237c3` (merge-card.sh, `--suite` test/library-download-local.test.ts 17/17). coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53235958649

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: filed by `p6-f08-04-download-a-version` at its close, on the coordinator's instruction (2027-01-02). Not claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `98c7296`: OK, all checks passed; the card's tests 48 pass, 0 fail; review tier full (effort xhigh).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer, Opus 5.5): branch `card/p6-f08-04-download-a-version.m1-retire-direct-route` at `98c7296` from `0698ed9`: tests first `d7325e7`, code `d4e31f5`, orders-local-make's two other pinned link assertions `98c7296`; CI run 364 Success. Built: the route folder `src/app/library/versions` and `library.screenPdf` (with `ScreenPdfAnswer`) deleted; My Library's Download is `DownloadButton` (the 15-minute link of the newest version, as the book page's); the order page's link goes to `/library/books/<bookId>` (`orders` cannot import the app's client button; its label and `orders/conditionals.known.ts` are left as they are); A13 `#s-fatal` words (en, hi) cover a link not copied whole and one whose book or version was removed; module-map `library` row and surface row updated (AC1, AC2, AC4, AC5 met).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer), **scope discovery, not done: AC3 (the download named after the title).** The name is set by `src/app/blob/[...path]/route.ts` (`content-disposition: attachment; filename="<key's last segment>"`, so `<uuid>.pdf`), which is not in `modules:`. `library` cannot carry it: `tests/f08-download/address.test.ts:26` (must pass unchanged) pins the address's query to `exp` and `sig`, and the key is signed, so a name in the path is refused (403); a title in the storage key would break `test/library.test.ts:470` (a stray key is `<bookId>/<hex>.pdf`) and leave every stored file unnamed. Not edited (implementer.md §Scope discipline). Options for the coordinator: (a) recommended: `modules:` += `ebook-app/src/app/blob` (no card in in-progress/ or review/ holds it, checked at claim time); `library` gains `downloadName(key) → string \| null` (the old route's `fileName` rule on the version's `content.cover.title`: NFKD, marks dropped, other runs one hyphen, cut at 80, a trailing hyphen dropped, else `book.pdf`), and the blob route, for the `library` prefix only and after the signature check, names the attachment with it; no `blob-store` change and no change to the address; the name tests the retired route had (Café, Hindi to `book.pdf`, the injection titles, the 80-character cut) are re-pointed at the link in `test/library-download-local.test.ts`, test-first. (b) a follow-up card holding `src/app/blob` and `library`, and this card goes to review with AC3 named as not met. The card is left in `in-progress/` with the Pre-flight filled, not released: the choice is the coordinator's.

- owner-delegated 2027-01-02: recommended option (a) for AC3: `ebook-app/src/app/blob` added to modules (no open card holds it); blob route names the download from `library.downloadName(key)` after the signature check, library prefix only; no address or store change.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `5f8e904`: OK, all checks passed; the card's tests 53 pass, 0 fail; review tier full (effort xhigh).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer): AC3 by option (a) (owner-delegated 2027-01-02: recommended option; board `5bd00ace` added `src/app/blob`): tests first `876f096`, `library.downloadName(key)` and the blob route's naming `dd648cc`, a Résumé case from a surviving mutant `62be57c`, origin/master merged `5f8e904`; CI run 366 Success https://github.com/kindimelokids/ebook-app/actions/runs/53231478591. module-map `library` row gains `downloadName`, the surface `/blob` row the naming. No `blob-store` change; the address is unchanged (`tests/f08-download` 24/24 unchanged).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-f3ccb5d7'. round 1: direct route retired, My Library and order page on the 15-minute link / book page, title-named download (AC3, option (a)), A13 words; CI run 366 Success on 5f8e904
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: round 1 PASS (1 Low); L1 folded at ebook-app `a44bf1d` (coordinator exception to rule 6): `test/library-download-local.test.ts:227`, 17/17; the reviewer's leading-trim mutant now fails it.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: merged at ebook-app master `e5237c3` (merge commit CI run https://github.com/kindimelokids/ebook-app/actions/runs/53235958649, Success).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/, claimed as 's-Prashants-MacBook-Pro-f3ccb5d7'. round 1 PASS; L1 folded
