---
id: p6-f03-02-first-version-in-library.m3-docs
title: "The map, its surface and account deletion name eraseStrayFiles and the stray row's user, so erasure calls it"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-surface.md, projects/ebook-generator/architecture/account-deletion.md]
depends_on: [p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books]
milestone: side
repo: knowledge-repo
severity: Medium
source: AC2 of p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books (its handoff log, 2026-12-30); coordinator decision 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T19:05:17+0530
branch: 
review_round: 1
review_lines: 1
---

# p6-f03-02-first-version-in-library.m3-docs — The documents name eraseStrayFiles and the stray row's user

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books` (round 1 PASS, merged) gave each `library_stray_files`
row its book's user and added `library.eraseStrayFiles(userId)`, so a dropped book's stray file is still found at erasure. Its
AC2 named three places where the documents no longer describe the rule as built. No todo card builds `library.eraseUser`: account
deletion's build cards come with the deletion plan (`plans/feature-01-accounts.md` row AC18-AC30), and `deleteBook` with feature
08's later slice. So the documents those cards are planned from must name the call, or it is forgotten. Owner-delegated
2026-12-30: recommended option (the coordinator's decision to file this card).

## Acceptance criteria

The three gaps, verbatim from that card's handoff log (AC2):

- [x] AC1 — (1) `architecture/module-map.md` row `library`: its call list lacks `eraseStrayFiles(userId) → {removed: number}`
  (outside any `db.tx`; throws, keeping the rows, when the store refuses a removal), and its `library_stray_files` text says the
  stray is "erased with the book"; it is now found by its user, also after the book is dropped.
- [x] AC2 — (2) `architecture/module-map-surface.md` §Table and queue shapes, row `library_stray_files`: the shape gains
  `user_id` text (nullable; null only for a row recorded before migration 003 whose book was already gone) with index
  `library_stray_files_user`, and the rule "eraseUser and deleteBook remove each row whose key starts with one of the books'
  `<bookId>/` ... the row has no book or user column" is no longer the whole rule: the user's erasure removes the user's rows
  through `eraseStrayFiles(userId)`; `deleteBook`'s prefix rule still stands for one book. Its "branch head `537abb0`, in review"
  is also stale (merged to master as `b6d3cc4`).
- [x] AC3 — (3) `architecture/account-deletion.md:49`, the library row: erasure takes "each row whose key starts with one of the
  user's ... `<bookId>/`"; as built, `library.eraseUser` (feature 08's card, not built yet) should call `eraseStrayFiles(userId)`
  so dropped books' strays go too; step 4's list of `bookIds` from `library.books` alone no longer has to find them.
- [x] AC4 — Each edit is read against ebook-app master after the merge of the m2 card (`src/modules/library/library.ts`,
  `migrations/003-stray-files-user.sql`), naming the merge sha; line numbers are re-found first.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/board/done/p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books.md` | Pre-flight decision, handoff log (AC2) |
| `projects/ebook-generator/architecture/module-map.md` | row `library` |
| `projects/ebook-generator/architecture/module-map-surface.md` | §Table and queue shapes, row `library_stray_files` |
| `projects/ebook-generator/architecture/account-deletion.md` | §What every owned item becomes (library row); §The steps, step 4 |
| ebook-app `src/modules/library/library.ts`, `migrations/003-stray-files-user.sql` | the code as built |

## Out of scope

- Code: `library.eraseUser`, `deleteBook` (the deletion plan's and feature 08's cards).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map card; ADR, schema, cost model, prototype
  n/a) on 2026-12-30, 1 item fixed (step 6's rewrap had joined two lines; re-split).

Read against ebook-app master `17a0a77` (the m2 card's merge; parents `abfd60c`/`9d17511`), files
`src/modules/library/library.ts` (`eraseStrayFiles` lines 160-183, `removeOrRecord` 126-142, `addVersion`'s pre-put user read
line 87), `src/modules/library/index.ts` (exports `eraseStrayFiles`) and `src/modules/library/migrations/003-stray-files-user.sql`
(the card named `migrations/003-...`; it lives under the module). `b6d3cc4` (the m1 merge) is an ancestor of `17a0a77`
(`git merge-base --is-ancestor`). Line numbers re-found: map row `library` line 56; surface row `library_stray_files` line 66;
account-deletion library row line 49, step 6 lines 136-144. No accepted ADR touched. Lines: module-map.md 299,
module-map-surface.md 93, account-deletion.md 286.

- AC1: map row `library` gains `eraseStrayFiles(userId) → {removed: number}` (outside any `db.tx`, refused in one; keeps a refused
  row and throws after trying every row); the `library_stray_files` text now says the row keeps the book's user and is found by it
  after the book is dropped; stale `537abb0, in review` replaced by `b6d3cc4`.
- AC2: surface row gains `user_id` text nullable (null only for a pre-003 row whose book was gone), index
  `library_stray_files_user`; the erasure rule is `eraseStrayFiles(userId)` (called by `library.eraseUser`), `deleteBook` keeps
  the `<bookId>/` prefix for one book; "the row has no book or user column" removed; source names `b6d3cc4` and `17a0a77`.
- AC3: account-deletion row 49 says `library.eraseUser` calls `library.eraseStrayFiles(userId)`, so step 4's `bookIds` need not
  find dropped books' strays; step 6 names the call and that it throws, so the step re-runs.
- AC4: this note.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | projects/ebook-generator/architecture/module-map-surface.md:66 (also account-deletion.md:49) | The docs say when `user_id` is null (a row recorded before migration 003 whose book was already gone). They do not say what follows: `eraseStrayFiles` selects `where user_id = $1`, so it never finds such a row. `deleteBook` will not find it either, because the book is already dropped. The m2 card's handoff (lines 140-141) records this gap, but the three documents do not. | Someone planning `eraseUser` from account-deletion.md would read "removes each row of the user ... dropped books' included" as complete. A pre-003 orphan row would keep its key and file after erasure, which breaks AC23/AC30. Nothing is expected to hit this, because milestone C is not deployed, so it is Low. |

Notes:
- e697d5fe and e6b8a306, checked against ebook-app 17a0a77. Module-map card; ADR, schema, cost-model and prototype checks n/a.
- AC1 holds: `library.ts:160-183` matches the documented `eraseStrayFiles`.
- AC2 holds: migration 003 adds nullable `user_id`, back-fills it and creates `library_stray_files_user`; `b6d3cc4` is an ancestor of `17a0a77`.
- AC3 holds (library row at line 49, step 6 at 136-141); AC4 holds (merge sha and line numbers in Pre-flight). No accepted ADR touched; no stale text left in architecture/.
- All three files have an INDEX and stay within 300 lines (module-map.md at 299).
````

- Low 1 folded (coordinator exception to rule 6, 2026-12-30): `architecture/account-deletion.md` step 6 names the pre-003
  null-`user_id` row of a gone book as a known gap that `eraseStrayFiles` and `deleteBook` do not find, accepted as nothing was
  deployed before 003.
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Low 1 folded (coordinator exception to rule 6).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: filed by the closer of `p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books`
  (coordinator decision, owner-delegated 2026-12-30: recommended option). No todo card builds `library.eraseUser`, so the AC the
  coordinator asked for on that card could not be appended; this card's AC3 carries it into the document that card will be planned from. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb (architect): three edits made against ebook-app `17a0a77` (Pre-flight); released to review/ (round 1).
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). three doc edits against ebook-app 17a0a77
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: round 1 PASS (1 Low); Low 1 folded into account-deletion.md step 6 (coordinator exception to rule 6).
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/. round 1 PASS; Low folded
