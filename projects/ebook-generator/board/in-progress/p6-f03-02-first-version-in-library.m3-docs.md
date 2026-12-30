---
id: p6-f03-02-first-version-in-library.m3-docs
title: "The map, its surface and account deletion name eraseStrayFiles and the stray row's user, so erasure calls it"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: in-progress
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

- [ ] AC1 — (1) `architecture/module-map.md` row `library`: its call list lacks `eraseStrayFiles(userId) → {removed: number}`
  (outside any `db.tx`; throws, keeping the rows, when the store refuses a removal), and its `library_stray_files` text says the
  stray is "erased with the book"; it is now found by its user, also after the book is dropped.
- [ ] AC2 — (2) `architecture/module-map-surface.md` §Table and queue shapes, row `library_stray_files`: the shape gains
  `user_id` text (nullable; null only for a row recorded before migration 003 whose book was already gone) with index
  `library_stray_files_user`, and the rule "eraseUser and deleteBook remove each row whose key starts with one of the books'
  `<bookId>/` ... the row has no book or user column" is no longer the whole rule: the user's erasure removes the user's rows
  through `eraseStrayFiles(userId)`; `deleteBook`'s prefix rule still stands for one book. Its "branch head `537abb0`, in review"
  is also stale (merged to master as `b6d3cc4`).
- [ ] AC3 — (3) `architecture/account-deletion.md:49`, the library row: erasure takes "each row whose key starts with one of the
  user's ... `<bookId>/`"; as built, `library.eraseUser` (feature 08's card, not built yet) should call `eraseStrayFiles(userId)`
  so dropped books' strays go too; step 4's list of `bookIds` from `library.books` alone no longer has to find them.
- [ ] AC4 — Each edit is read against ebook-app master after the merge of the m2 card (`src/modules/library/library.ts`,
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

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: filed by the closer of `p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books`
  (coordinator decision, owner-delegated 2026-12-30: recommended option). No todo card builds `library.eraseUser`, so the AC the
  coordinator asked for on that card could not be appended; this card's AC3 carries it into the document that card will be planned from. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
