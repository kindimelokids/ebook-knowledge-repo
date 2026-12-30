---
id: p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books
title: "A dropped book's stray files go with it, so no erasure leaves a user's book behind"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/library, ebook-app/test/library.test.ts]
depends_on: [p6-f03-02-first-version-in-library.m1-gathered]
milestone: C
repo: ebook-app
severity: Medium
source: review of p6-f02-07-per-book-payment.m2-gathered round 1, finding 2, 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T18:28:01+0530
branch: card/p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books
created: 2026-12-30
---

# p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books — A dropped book's stray files go with it

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`library_stray_files` records a file `addVersion` put and could not remove. The map erases those rows by the key prefix
`<bookId>/`, but only for the books `deleteBook` and `eraseUser` know of. `dropUnmade` deletes a book without its stray rows,
so a sealed save's stray file outlives the book and every later erasure. After this card the book's stray rows and files go
with it, or erasure can still find them. Then no user's book file is left behind (F1 AC23, AC28-AC30).

## Acceptance criteria

- [ ] AC1 — Finding 2 (Medium) of `p6-f02-07-per-book-payment.m2-gathered` round 1 (PASS), verbatim: `architecture/account-deletion.md:49; architecture/module-map-surface.md:66; ebook-app card/p6-f03-02… 537abb0 library.ts:96-98, 119-120, 158-167` — Erasing by key prefix `<bookId>/` is sound as a matching rule: `bookId` is `randomUUID()`, so it has no `/` and no LIKE wildcards, and the trailing `/` stops one id matching the start of another. The set of ids it is applied to is incomplete, though. It runs only on `deleteBook`, and on `eraseUser` over the ids from `library.books` (account-deletion step 4, :130). `dropUnmade` deletes the book row and its seals but leaves its stray rows. `addVersion` can also write a stray after its `db.tx` finds no book row: it answers `sealed`, then `removeOrRecord` runs in `finally`. *Concrete failure:* A job ends and seals while a late attempt is still saving. The save is sealed, and the blob removal fails, so a `library_stray_files` row `<bookId>/<uuid>.pdf` is written. The failed order's `dropUnmade` then removes the book. At account erasure `library.books` no longer lists that id, so the row and the PDF holding the user's book both survive. The table has no user column, so nothing can find them afterwards. AC5's original failure therefore still holds for dropped books (F1 AC23/AC28-30).
  Met when either (a) `dropUnmade(bookId)` removes every `library_stray_files` row whose `blob_key` starts with `<bookId>/`, and its file, in a way that also covers a stray written after the drop, or (b) each stray row keeps what erasure needs to find it (for example its user), and `library` gives erasure the call that removes such rows and their files. Shown by tests in `test/library.test.ts`, each failing first:
  - a book with a stray row is dropped: the row and its blob are gone afterwards, or erasure of its user finds and removes both;
  - the race in the finding: a job seals the book while a late attempt's save is under way, the save answers `sealed`, the blob removal fails (a fake store that refuses `remove`), so a stray row is written, and then `dropUnmade` runs. Afterwards no stray row and no blob of that book is left that erasure of its user cannot find and remove.
- [ ] AC2 — Given the change, when the map's `library` row, `module-map-surface.md` §Table and queue shapes or `account-deletion.md`'s library row no longer describe the rule as built, then the card's Handoff log names the difference for the coordinator. The card does not edit those files, which are outside its `modules:`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` | §Code gates |
| `projects/ebook-generator/architecture/module-map.md` | row `library` (`library_stray_files`, `dropUnmade`, `seal`) |
| `projects/ebook-generator/architecture/module-map-surface.md` | §Table and queue shapes, row `library_stray_files` |
| `projects/ebook-generator/architecture/account-deletion.md` | §What every owned item becomes (library row); §The steps, step 4 |
| `projects/ebook-generator/board/done/p6-f02-07-per-book-payment.m2-gathered.md` | §Review round 1, finding 2 |
| `projects/ebook-generator/architecture/known-issues-architecture-part3.md` | §p6-f02-07-per-book-payment.m2-gathered round 1 |

## Out of scope

- `library.eraseUser` and `deleteBook` themselves (feature 08's cards).
- Edits to the map, surface or account-deletion (AC2 reports them).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: seeded by the closer of `p6-f02-07-per-book-payment.m2-gathered` (round 1 PASS, finding 2 verbatim, coordinator decision 2026-12-30). The code is on `card/p6-f03-02-first-version-in-library.m1-gathered` (head `537abb0`), merged by that card's closer before this card can be claimed. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
