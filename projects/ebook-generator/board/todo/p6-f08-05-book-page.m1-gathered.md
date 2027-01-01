---
id: p6-f08-05-book-page.m1-gathered
title: "The book page's round 1 leftovers: times drawn in the reader's zone from the first paint, the visitor's 302, a file gone as 07 means it, Hindi lists, a lighter read, a failed order's book"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/library, ebook-app/test/library-book-page.test.ts]
depends_on: [p6-f08-05-book-page]
milestone: C
repo: ebook-app
source: review of p6-f08-05-book-page round 1, 2027-01-02
created: 2027-01-02
claimed_by:
claimed_at:
branch:
---

# p6-f08-05-book-page.m1-gathered — The book page's round 1 leftovers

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

Close the Medium and the Lows of `p6-f08-05-book-page` round 1 (PASS, 2027-01-02; the verdict is on that card's `## Review`) that were not
folded there: M3 (a version's time first drawn in UTC with no zone mark), L5 (the visitor's `307` against AC4's `302`), L7 (the
"file gone" test's data against `p6-f08-07`'s meaning), L8 (the Hindi list of kinds), L9 (the page reads every version whole) and L10
(a failed order's unmade book shown as being made). M1, M2 and L6 were folded on that card; L4 is `p6-f08-05-book-page.m1-ended-at`'s
(it edits `orders.ts`).

This is a follow-up card (`.m<n>`, `review-loop.md` §Follow-up cards). It is not a member of a split-code chain: its branch starts from main.

## The findings, verbatim

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | `src/app/library/version-time.tsx:13-16` | The page the server sends shows every time in UTC with no zone mark. The reader's own zone only applies once the page's script has run. No AC names a zone. | A version made at 01:30 IST on 27 Dec first shows "26 Dec 2026, 20:00" (a different date), then changes to "27 Dec 2026, 01:30". If the script does not load, the UTC time stays. |
| 5 | Low | `src/app/library/books/[bookId]/page.tsx:22` | A visitor gets `307` (Next's `redirect`). AC4 and the surface `/library/books/<bookId>` row say `302`. The test accepts any redirect. | No browser difference for a GET. The texts disagree, as they already do for `/library` and `/link-refused`. |
| 7 | Low | `test/library-book-page.test.ts:498`; `src/app/library/conditionals.known.ts` (downloadFailed note) | "A version whose file is gone" is seeded with no `library_files` row at all. In `p6-f08-07`, "file gone" means the row is kept and the blob is missing, which answers `202 {remaking}`. | The f08-07 author reads this test as fixing "could not get the file" for the very case their AC2 turns into "being made again". The test's data would still pass. |
| 8 | Low | `src/app/library/time.ts:16` (hi) | `Intl.ListFormat('hi-IN')` writes "चिकित्सा, क़ानूनी, और वित्तीय", with a comma before और. That is the standard Unicode (CLDR) pattern. | The AI-judge sentence reads less naturally than "चिकित्सा, क़ानूनी और वित्तीय" (class 6 asks for natural grammar). |
| 9 | Low | `src/app/library/book-page.ts:41` | Each page view reads every version whole through `library.version` (content JSON plus a files query) only to show `passed` and `disclaimer`. This is the plan's row 7 call. | No cost at B's one version. A Premium book with several versions reads each whole content on every view. |
| 10 | Low | `src/app/library/book-page.ts:47` | A failed order's unmade book is shown as "Being made now · no file yet"; `listFor`'s `state: 'failed'` is ignored. In B nothing drops that book until C's `p6-f02-15`. My Library (p6-f03-15) does the same. | In local mode, after generation fails, `/library/books/<id>` keeps saying the book is being made. In B it can only be reached by typing the URL. |

## Acceptance criteria

- [ ] AC1 — Finding 3 (Medium) closed: the page as served never shows a version's time as a bare UTC time that reads as the reader's own: it
      is either marked with its zone, or drawn in the reader's zone from the first paint; the case of the finding (01:30 IST on 27 Dec) is
      tested, with the script loaded and without.
- [ ] AC2 — Finding 5 (Low): a visitor's answer for `/library/books/<bookId>` and the texts (AC4 of `p6-f08-05`, the surface row) agree,
      by the status or by the text, named in the handoff log for the coordinator if a document must change.
- [ ] AC3 — Finding 7 (Low): the "could not get the file" test and the `downloadFailed` note name a case `p6-f08-07` does not turn into
      "being made again" (a refusal that is not a missing blob), and say that the missing-blob case is `p6-f08-07`'s.
- [ ] AC4 — Finding 8 (Low): the Hindi sentence of the AI judge's kinds joins two or three kinds without a comma before और, tested.
- [ ] AC5 — Findings 9 and 10 (Low): the page reads no version's whole content to show its check (a lighter read within `src/app/library`,
      or the finding recorded as the plan's row 7 cost with a measured time); a book whose order `listFor` answers `failed` is not shown as
      being made, in English and Hindi, tested.
- [ ] AC6 — Every new test fails first on the head it starts from; the tests `p6-f08-05-book-page` and `p6-f03-15` wrote pass unchanged
      but where a finding above changes what they assert (named in the handoff log); `tsc --noEmit`, `npm test` and `npm run build` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `projects/ebook-generator/board/done/p6-f08-05-book-page.md` §Review (round 1), §Handoff log | the findings and what the page built |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 4, 6, 7) | the reads and the routes |
| `projects/ebook-generator/architecture/module-map-surface.md` §Routes (pages row) | the visitor's answer |
| `projects/ebook-generator/board/todo/p6-f08-07-remake-a-missing-file.md` §Acceptance criteria | what "file gone" means there |

## Out of scope

- `endedAt` and the `OrderListing` comment (finding 4) → `p6-f08-05-book-page.m1-ended-at`.
- The refunded mark (A12 `#s-refunded`) → `p6-f11-05`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: filed by `p6-f08-05-book-page` at its close, on the coordinator's instruction (2027-01-02). Not claimed.
