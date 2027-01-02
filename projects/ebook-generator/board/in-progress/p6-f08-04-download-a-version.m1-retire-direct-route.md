---
id: p6-f08-04-download-a-version.m1-retire-direct-route
title: "Retire the milestone-A direct PDF route: My Library and the order page use the book page or the 15-minute link; the download named after the title"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/app/library, ebook-app/src/modules/orders/order-screen.tsx, ebook-app/src/modules/library, ebook-app/src/modules/languages/catalogue/f08, ebook-app/test/library-being-made.test.ts, ebook-app/test/orders-local-make.test.ts, ebook-app/test/library-download-local.test.ts, ebook-app/test/library.test.ts, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-surface.md]
depends_on: [p6-f08-06-my-library-list]
milestone: B
repo: ebook-app
source: review of p6-f08-04-download-a-version round 1, 2027-01-02
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2027-01-02T06:52:51+0530
branch: card/p6-f08-04-download-a-version.m1-retire-direct-route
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

- [ ] AC1 — Finding 1 (Medium) closed: no code path links to or serves `/library/versions/<versionId>/screen.pdf`; the route file and `library.screenPdf` are deleted; My Library's Download control and the order page's PDF link lead to the book page or to a 15-minute link (`library_links` row); the module-map `screenPdf` note and the surface row of the old route are removed.
- [ ] AC2 — The three pinned tests are updated only in their download-link assertions (coordinator exception, owner-delegated 2027-01-02: recommended option) and pass; `tests/f08-download` passes unchanged.
- [ ] AC3 — The file a link serves downloads under the book's title in ASCII (the old route's `fileName` rule: accents dropped, other runs one hyphen, else `book.pdf`), English and Hindi titles tested.
- [ ] AC4 — Finding 7 (Low): the `#s-fatal` words of A13 read right both for a link never given and for one whose book, version or file was removed, in English and Hindi, tested.
- [ ] AC5 — Every new test fails first on the head it starts from; `tsc --noEmit`, `npm test` and `npm run build` pass.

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: filed by `p6-f08-04-download-a-version` at its close, on the coordinator's instruction (2027-01-02). Not claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
