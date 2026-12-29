---
id: p6-f03-02-first-version-in-library
title: "Keep a book being made, then its first version with its screen PDF, in the library"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/library, ebook-app/src/modules/blob-store]
depends_on: [p6-f03-01-write-course-book]
milestone: M2
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T21:59:25+0530
branch: card/p6-f03-02-first-version-in-library
created: 2026-12-29
---

# p6-f03-02-first-version-in-library — Keep a book being made, then its first version, in the library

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

`library.createBook(userId, profile)` creates a book with no version, a book being made, inside its caller's `db.tx`, as `orders` does at acceptance (`p6-f02-14` AC2), and `library.addVersion(...)` keeps its version 1: the content, the check record and the screen PDF, stored through `blob-store`. It creates `library` (this part: the list screen is `p6-f03-15`'s; downloads, the book page and file remake are feature 08's plan, `p5-06`) and `blob-store` with its local-folder adapter (ADR 0002 Decision 1). A surface split: verified at the interfaces.

## Why these dependencies

`p6-f03-01-write-course-book` creates `book-model`, whose `Profile` and `BookContent` this card stores.

## Acceptance criteria

- [ ] AC1 — Given a caller's `db.tx`, when it calls `createBook(userId, profile)` and commits, then the book exists with no version; when the transaction rolls back, no book exists (map rule 9, A12); its tables are `library_*` only, made by `library`'s own migration (rule 2).
- [ ] AC2 — Given a book with no version, when `addVersion(bookId, content, {screenPdf}, 'order', null, disclaimerRev, {originRef})` runs outside any `db.tx`, then version 1 is kept with its content, check record and file, the file put by `blob-store.put('library', key, bytes, {cacheMaxAge: 60})` under a key never used before (ADR 0006 Decisions 2, 3); called inside a `db.tx`, `addVersion` refuses (rule 9).
- [ ] AC3 — Given the same `addVersion` repeated with the same `originRef` (a job step retried after a crash, ADR 0002 Decision 4), then it returns the version already kept and makes no second version or file, checking before any put (plan Risk 8); given `seal(bookId, jobId)` inside a caller's `db.tx`, then under the book's row lock it answers `kept` with that job's version or records the seal, after which that job's `addVersion` keeps nothing and answers `sealed`, checked at every locked try (plan §Generation interface, Risk 3; its map change, Risk 12); `library` reads no clock; `dropUnmade` answers `dropped`, `gone` or `has-version`, never an error (Risk 9).
- [ ] AC4 — Given a later version of the book, when it is added, then its number is the book's highest plus one and a `profile` other than version 1's is refused naming the rule (map rule 6, these two rules only); `version(id)` returns its content, number, files and check record.
- [ ] AC5 — Given `blob-store`'s local-folder adapter on a git-ignored folder, then `put` answers `created` or `exists` and never overwrites, `get` returns the bytes, and no other module reads the folder (rule 2; ADR 0006 Decision 5).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface, §Risks rows 3, 8, 9 | the library calls generation and orders make |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `blob-store`), §Rules every module keeps (2, 6, 9) | interfaces and rules |
| `projects/ebook-generator/adr/0006-data-and-storage.md` §Decision | keys never overwritten, cache age, boundary |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (1, 4) | local files; every step safe to repeat |
| `projects/ebook-generator/architecture/book-schema.md` §Versioning | what a stored version is |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule (its header names `library`); no entry is this card's criterion, each is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `library`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | findings 2, 3: `seal` and the locked step read versions and seals after the lock is granted, and a kept version with no success; settle finding 2 here |

Known-issues lists by the rule for `library`, `blob-store` (re-run 2026-12-29): the two above; no other list or section names them.

## Out of scope

- The My Library screen and `dropUnmade` → `p6-f03-15`. Downloads, the book page, remake, `deleteBook`, the disclaimer rules across versions → `p5-06`, `p5-03`.
- Print files and EPUBs → feature 08's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund path: the version it keeps decides delivered or refunded with `generation`'s lock, plan Risk 3). Author: `implementer`, Sonnet 5.5 at `high` (HANDOFF §Decisions 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: p5-02 round 1, High 2: AC3 adds the commit fence `notAfter` (feature-03 D6 revised).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC2 splits `putFiles` (outside) from `addVersion` (inside the caller's `db.tx`); AC3 drops `notAfter`, `library` decides no deadline, `dropUnmade` answers; review at `xhigh`, author `high` (plan Risk 3).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome` round 1 fix: AC2 back to the map's own-transaction `addVersion`; AC3 adds `seal`, no second file on a repeat (plan Risk 3 (g)).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: coordinator's delegated edit (`p5-02-plan-f03-generation.f2-fence-decides-outcome` round 2): loads `known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5; Medium 2 (post-lock fresh read in `seal` and `addVersion`'s locked step) must be settled by this card's author and reviewer.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `library.addVersion` call this card makes or tests passes `{originRef, createdAt}`, stored as `Version.createdAt`, never stamped by `library` (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
