---
id: p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books
title: "A dropped book's stray files go with it, so no erasure leaves a user's book behind"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 2 (Medium) of `p6-f02-07-per-book-payment.m2-gathered` round 1 (PASS), verbatim: `architecture/account-deletion.md:49; architecture/module-map-surface.md:66; ebook-app card/p6-f03-02… 537abb0 library.ts:96-98, 119-120, 158-167` — Erasing by key prefix `<bookId>/` is sound as a matching rule: `bookId` is `randomUUID()`, so it has no `/` and no LIKE wildcards, and the trailing `/` stops one id matching the start of another. The set of ids it is applied to is incomplete, though. It runs only on `deleteBook`, and on `eraseUser` over the ids from `library.books` (account-deletion step 4, :130). `dropUnmade` deletes the book row and its seals but leaves its stray rows. `addVersion` can also write a stray after its `db.tx` finds no book row: it answers `sealed`, then `removeOrRecord` runs in `finally`. *Concrete failure:* A job ends and seals while a late attempt is still saving. The save is sealed, and the blob removal fails, so a `library_stray_files` row `<bookId>/<uuid>.pdf` is written. The failed order's `dropUnmade` then removes the book. At account erasure `library.books` no longer lists that id, so the row and the PDF holding the user's book both survive. The table has no user column, so nothing can find them afterwards. AC5's original failure therefore still holds for dropped books (F1 AC23/AC28-30).
  Met when either (a) `dropUnmade(bookId)` removes every `library_stray_files` row whose `blob_key` starts with `<bookId>/`, and its file, in a way that also covers a stray written after the drop, or (b) each stray row keeps what erasure needs to find it (for example its user), and `library` gives erasure the call that removes such rows and their files. Shown by tests in `test/library.test.ts`, each failing first:
  - a book with a stray row is dropped: the row and its blob are gone afterwards, or erasure of its user finds and removes both;
  - the race in the finding: a job seals the book while a late attempt's save is under way, the save answers `sealed`, the blob removal fails (a fake store that refuses `remove`), so a stray row is written, and then `dropUnmade` runs. Afterwards no stray row and no blob of that book is left that erasure of its user cannot find and remove.
- [x] AC2 — Given the change, when the map's `library` row, `module-map-surface.md` §Table and queue shapes or `account-deletion.md`'s library row no longer describe the rule as built, then the card's Handoff log names the difference for the coordinator. The card does not edit those files, which are outside its `modules:`.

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 0 items fixed.

Branch `card/p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books`, from origin/master `9cbfe9e`, head `abfd60c`
(tests `25ae830`, then code `abfd60c`). `pre-review.sh`:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books: all checks passed
```

Full suite (tsc, `npm test`, build) on GitHub Actions: **Success** for `abfd60c`, run https://github.com/kindimelokids/ebook-app/actions/runs/52755408675 (7m 39s).
Locally: `test/library.test.ts` 44 pass, 0 fail (36 before the card, 8 new; red first at `25ae830`: the 8 new failed, 7 on
`library.eraseStrayFiles is not a function`); `npx tsc --noEmit` exit 0.

**Decision (owner-delegated 2026-12-30: recommended option): option (b).** Option (a) cannot cover a stray written after the
drop: such a stray exists only because the store refused the removal, and once the book row is gone nothing keyed by `<bookId>/`
is reached by erasure. So each stray row now keeps the book's user: `addVersion` reads the book's `user_id` in its pre-put query
(it already read the book there), and `removeOrRecord` writes it with the key. `library` gives erasure the call
`eraseStrayFiles(userId) → {removed}` (outside any `db.tx`, rule 9, refused inside one): it removes each recorded file of that
user and then its row; a row whose file the store still refuses is kept, and the call throws after trying every row, so the
erasure step runs again. Migration `003-stray-files-user.sql` adds the nullable `user_id` column (with an index) and fills it
for rows already recorded whose book is still there (by `starts_with(blob_key, book_id || '/')`). `dropUnmade` is unchanged.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `src/modules/library/library.ts:86-91,122,132-137` (user read before the put, recorded on the stray), `:160-183` (`eraseStrayFiles`), `index.ts` export, `migrations/003-stray-files-user.sql`. Tests in `test/library.test.ts`: `:563` (a dropped book's stray row and blob are removed by the erasure of its user), `:577` (the finding's race: seal while a late save waits, the store refuses `remove`, a stray row is written, `dropUnmade` drops the book; erasure of the user leaves no row and no blob), `:608` (a stray written after the drop, by a save queued behind `dropUnmade`), `:635` (only that user's strays), `:651` (a refusal at erasure keeps the row and fails; the rerun removes it), `:665` (refused inside a `db.tx`), `:675` (migration fills the user of rows recorded before; `b-1/` does not match `b-10/`), `:693` (export). Mutant run by hand and reverted: recording `null` for the user fails `:563`, `:577`, `:608`, `:635`, `:651` | yes |
| AC2 | Handoff log entry of 2026-12-30 below names each difference; no map, surface or account-deletion file edited | yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/library.test.ts:675-690 | The migration test checks that `b-1/` does not catch `b-10/` only through `eraseStrayFiles('user-1')` returning `{removed: 1}`. It never checks that `b-10/b.pdf` got `user-2`. | Suppose 003 used `like b.book_id \|\| '%'`. Then `b-10/b.pdf` matches both `b-1` and `b-10`, and `UPDATE … FROM` keeps whichever match Postgres finds first. I ran this mutant and it failed only because Postgres happened to pick `b-1`. With the other order it would pass. This does not affect real data: real book ids are UUIDs, which all have the same length and contain no `/`. |

Notes:
- Tests (25ae830) before code (abfd60c); only declared modules; no new dependency.
- At 25ae830: `tsc` exit 2 (no `eraseStrayFiles`); library tests 36/44, the 8 new ones fail. At head: `tsc` exit 0; 44/44. CI run 52755408675: Success on abfd60c.
- Mutants (no tx guard, delete on failed removal, stop at first failure, LIKE prefix) each fail their target test.
- `addVersion` reads `user_id` in the same single statement; no new window. `eraseStrayFiles` refuses in a tx, keeps refused rows, is idempotent. Migration 003 runs once under the advisory lock and uses `starts_with` with the trailing `/`.
- Privacy: one user's call selects only that user's rows; it cannot erase another user's stray.
- `eraseStrayFiles` in the module map is a documentation follow-up, not a merge blocker. Nothing in `src/` calls it yet: the feature 08 card that builds `library.eraseUser` must call it.
````

- Low 1 folded (coordinator exception to rule 6, 2026-12-30): `test/library.test.ts` migration test now asserts each row's user (`b-1/a.pdf` user-1, `b-10/b.pdf` user-2, `b-gone/c.pdf` null), commit `9d17511`. Mutant `s.blob_key like b.book_id || '%'` in 003 run by hand and reverted: it fails that test. Library tests 44/44, tsc exit 0.
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52758529612 (Success on `9d17511`, the merged head).
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, AI keys emptied, narrow suite: `npx tsc --noEmit` and `test/library.test.ts`, 44 pass, 0 fail) as `17a0a770` on the app's master. Low 1 folded (`9d17511`, coordinator exception to rule 6); the AC2 document gaps are `todo/p6-f03-02-first-version-in-library.m3-docs`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: seeded by the closer of `p6-f02-07-per-book-payment.m2-gathered` (round 1 PASS, finding 2 verbatim, coordinator decision 2026-12-30). The code is on `card/p6-f03-02-first-version-in-library.m1-gathered` (head `537abb0`), merged by that card's closer before this card can be claimed. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb (implementer): built option (b) (Pre-flight). **AC2, for the coordinator: the
  documents no longer describe the rule as built.** (1) `architecture/module-map.md` row `library`: its call list lacks
  `eraseStrayFiles(userId) → {removed: number}` (outside any `db.tx`; throws, keeping the rows, when the store refuses a removal),
  and its `library_stray_files` text says the stray is "erased with the book"; it is now found by its user, also after the book
  is dropped. (2) `architecture/module-map-surface.md` §Table and queue shapes, row `library_stray_files`: the shape gains
  `user_id` text (nullable; null only for a row recorded before migration 003 whose book was already gone) with index
  `library_stray_files_user`, and the rule "eraseUser and deleteBook remove each row whose key starts with one of the books'
  `<bookId>/` ... the row has no book or user column" is no longer the whole rule: the user's erasure removes the user's rows
  through `eraseStrayFiles(userId)`; `deleteBook`'s prefix rule still stands for one book. Its "branch head `537abb0`, in review"
  is also stale (merged to master as `b6d3cc4`). (3) `architecture/account-deletion.md:49`, the library row: erasure takes "each
  row whose key starts with one of the user's ... `<bookId>/`"; as built, `library.eraseUser` (feature 08's card, not built yet)
  should call `eraseStrayFiles(userId)` so dropped books' strays go too; step 4's list of `bookIds` from `library.books` alone
  no longer has to find them. Residual: a stray row recorded before migration 003 whose book was already dropped keeps
  `user_id` null and no erasure finds it (none expected: milestone C is not deployed).

- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: round 1 PASS (1 Low). Low 1 folded as a coordinator exception to rule 6 (`9d17511`).
  Doc gap closed, each owner-delegated 2026-12-30 (coordinator decision): (a) no card in `todo/` builds `library.eraseUser`
  (feature 01's plan: deletion's build cards come with the deletion plan; feature 08: `deleteBook` is its later slice), so the AC
  "`library.eraseUser` calls `library.eraseStrayFiles(userId)`" could not be appended to one; (b) filed
  `todo/p6-f03-02-first-version-in-library.m3-docs` (architect, `reviewer-architecture`, milestone side) with the three AC2 gaps
  verbatim, its AC3 carrying the call into `account-deletion.md`, which that card will be planned from.

- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/. round 1 PASS
