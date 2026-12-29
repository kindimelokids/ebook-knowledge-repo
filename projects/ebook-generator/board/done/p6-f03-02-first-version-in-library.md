---
id: p6-f03-02-first-version-in-library
title: "Keep a book being made, then its first version with its screen PDF, in the library"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/library, ebook-app/src/modules/blob-store, ebook-app/test/library.test.ts, ebook-app/test/blob-store.test.ts]
depends_on: [p6-f03-01-write-course-book]
milestone: M2
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T21:59:25+0530
branch: card/p6-f03-02-first-version-in-library
created: 2026-12-29
review_round: 2
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-29, 1 item fixed (a type error in the test's check record, found by `tsc`). Not a chain card (`chain.sh` exit 3).

Evidence, app branch `card/p6-f03-02-first-version-in-library`, tests `test/library.test.ts` (24) and `test/blob-store.test.ts` (10); tests committed failing first (4a953e8, both files failed on the missing modules), implementation after. Full `npm test` 314 pass, 0 fail, 0 skipped; `tsc --noEmit` clean; `npm run build` clean; `git status` clean.

| AC | Test (named after it) | What it proves |
|---|---|---|
| AC1 | `createBook ... commits`; `... rolls back`; `migration makes library_* tables only` | book row with no version; none after rollback; only `library_*` tables, migration recorded under module `library` |
| AC2 | `addVersion outside any tx keeps version 1 ...`; `each version's file under a key never used before`; `inside a db.tx, addVersion refuses ...`; `createdAt missing or not a date-time` | content, check record, `createdAt` as given, one `screen` file; put as `('library', key, bytes, {cacheMaxAge: 60})` with no `db.tx` open; distinct keys; inside a tx it throws before any put or write |
| AC3 | `same addVersion repeated ...`; `two runs at once`; `seal with no version ...`; `seal after the version was kept`; `seal of a book that is not there`; `a save that sat behind the seal's lock`; `a seal that sat behind a save's lock`; `reads no clock`; four `dropUnmade` tests | repeat returns the version, no put; seal ordered with save under the book lock, both interleavings (finding 2); sealed save puts nothing the first time and removes the file it put in a race; no clock in `library`; `dropped`/`gone`/`has-version` |
| AC4 | `numbered the highest plus one` (3 saves at once: 2, 3, 4); `a profile other than version 1's is refused` (key order ignored); `only the profile and the number are enforced`; `other disclaimer revision refused`; `version(id) of an id nothing has` | numbering, rule `profile`, `version(id)` |
| AC5 | the ten `blob-store` tests | `created`/`exists`, never overwrites (also two at once), `get` bytes, `null`, `remove`, names cannot leave the folder, cache age under 60 refused, `.tmp/blobs` is git-ignored, `library` imports no `fs` |

Round 1 fix (High 1): `test/library.test.ts` 'two runs of one origin that both put a file and meet at the book's lock' holds the book row from a second connection, starts both saves, waits until both have put a file and both are queued (`pg_locks`, not granted), then releases; it asserts equal answers, 1 version, 1 file on disk. Mutant M1 (delete `if (earlier) return earlier;` in the locked step) now FAILS that test (1 of 24 fails: the unique index refuses the second insert); the original passes 24 of 24. Medium 3 (the two test files) is now in `modules:`; Medium 2 and Lows 6-7 are in `p6-f03-02-first-version-in-library.m1-gathered`; Medium 4 is in `architecture/known-issues-architecture-part2.md`; Medium 5 is `p6-f03-12` AC6.

Mutants (each a one-line change, run against its test file): seal reads versions before the lock; locked step skips the seal check; no check before the put; no in-tx refusal; file not removed when not kept; profile not compared; cache age 120; addVersion's locked step without `for update`; blob put overwrites; dropUnmade ignores versions: all KILLED. Number as `count + 1` instead of `max + 1`: SURVIVED, an equivalent mutant (numbers have no gap, so count equals max).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund path: the version it keeps decides delivered or refunded with `generation`'s lock, plan Risk 3). Author: `implementer`, Sonnet 5.5 at `high` (HANDOFF §Decisions 2026-12-28).
- Round 1: FAIL, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `test/library.test.ts:176-183` (code: `src/modules/library/library.ts:99-100`) | The test "AC3: two runs of one origin at once keep one version and one file" never makes the two runs overlap, so nothing tests the second look for an already-kept version, the one made after the book's row lock is granted. The suite says nothing if that look is removed. | Mutant M1 deletes `if (earlier) return earlier;`, and all 24 library tests still pass. Over 3 runs of the original, the test made 1 put each time: the second run's early check already found the first run's version, so the two saves never met at the lock. I forced the overlap in a scratch test by holding the book row from another connection, so both runs put a file and then queue on the lock. The real code passes: both answers equal, 1 version, 1 file. M1 fails it with a unique-index error. A regression here would ship unnoticed. Then two copies of the same save running at once (a stalled job step delivered again, ADR 0002 D4) would end with one copy throwing an error instead of returning the kept version. AC3 and plan Risk 8 require that case. |
| 2 | Medium | `test/library.test.ts:258-287` (code: `library.ts:98`, `:143`) | The races against `dropUnmade` are not tested. These are a save whose book is dropped while it waits for the lock, and `dropUnmade` without `for update`. The test "late save to a dropped book" only reaches the early check. | Mutant M6 deletes the locked step's `if (!book) return {sealed: true}`, and mutant M30 removes `dropUnmade`'s `for update`. Both pass the card's suite. My scratch race tests kill both (R2 and R4). Under M6, a raced save throws a foreign-key error instead of answering `sealed`. Plan Risk 3 says a job that ended has no version, so this case is rare. |
| 3 | Medium | card `modules:` vs `test/library.test.ts`, `test/blob-store.test.ts` (your question 1) | The diff adds two test files the card does not declare. `claim-protocol.md` §Module exclusivity, and the p6-f03-15 note, count such a file as an undeclared module. | No collision happened. `p6-f02-07-per-book-payment`, in review/, holds all of `ebook-app/test`, but no `origin/card/*` branch touches either file, and no todo or in-progress card or plan names them. I graded below the Critical default because I could find no concrete failure. The coordinator should add both paths to the card's `modules:` so `claim.sh` protects them. |
| 4 | Medium | `src/modules/library/library.ts:17` vs module-map row `library` (your questions 2 and 3) | The public interface differs from the map, and rule 7 says such a change is a map change. The map does not give `originRef`'s shape, now `{jobId, attempt}`, though that does match plan §Generation interface ("job and attempt"). `checkRecord` is passed in the last options object, but the map's `addVersion` has no slot for it even though the map says the check record is stored. The new table `library_seals` and the columns `origin_job` and `origin_attempt` are missing from the map and from `account-deletion.md` (rule 8). | The design is sound. An author coding from the map would leave out `checkRecord`, and `tsc` would catch that cheaply. A future `library.eraseUser` (feature 08) written from `account-deletion.md`'s row would delete `library_books` while `library_seals` still references it. The foreign key would refuse, and the erasure step would fail. The coordinator should sync the map row and the account-deletion row. |
| 5 | Medium | `src/instrumentation.ts` on master (not in this diff; your question 6) | Wiring `blob-store` into the worker has a named card: `p6-f03-worker-adapters` AC1, which depends on this card. Web-side `blob-store` wiring has one too: `p6-f08-04` AC5. But no card adds `library.setup()` to start-up. Master's `register` runs setup only for metering, catalog, content-policy and orders. | `p6-f02-14` calls `createBook` when an order is accepted and does not hold `instrumentation.ts`. Once that card merges, a real start fails acceptance with `relation "library_books" does not exist`, and the transaction rolls back. Its own tests call `setup()` themselves, so they would not catch this. The call needs a named card. |
| 6 | Low | `library.ts:120` | `remove(...).catch(() => {})` swallows the error when the cleanup removal of a file that was not kept fails. | The result is an unreferenced file left in `library/` with no record. Nothing user-entered is lost. |
| 7 | Low | `library.ts:104-105` | Version 1's profile is not compared with the profile stored on the book by `createBook`. AC4 asks only for later versions to match version 1. | In my scratch test (R6), a version 1 with another `topic` was kept, so `library_books.profile` and the versions disagree. Nothing reads `library_books.profile` yet. |

Notes: txid_current() double read sound (pooling, Supavisor transaction mode, savepoint; 12 parallel saves no false refusals). Lock ordering sound (20 rounds of 3 saves + 2 seals, 20 rounds of dropUnmade vs save: no deadlock, gapless numbers, disk equals rows). Mutants killed: no in-tx refusal, no early repeat check, no early seal or book check, seal not inserted, temp file not unlinked, profile not compared; survived M1 (row 1), M6 and M30 (row 2), job-only key. Trial merge onto fb73e47: npm test 320 (319 pass, 1 skipped), tsc clean, next build 0. Tests failing first (4a953e8). library uses master's migrations path form; blob-store reads no file of its own; scratch page importing both builds. Cleanup done.
````

- Round 2: PASS, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | `src/modules/library/library.ts:115-120` (test: `test/library.test.ts`) | No test checks that a file is removed when the locked step throws after the put. My mutant M4 sets `kept = true` before the two inserts instead of after them, and all 24 library tests still pass. The real code is correct. | Under M4, an insert that fails inside the locked step (for example, the database connection drops mid-transaction) rolls back the version, but the file it put stays in `library/` with no record pointing to it. The suite would not catch that regression. No user data is lost: the only cost is a stray file, the same kind as round 1's Low 6. |

Notes: Round 2 scope only (fix commit ac2065c). The fix test holds the book row from a probe connection, waits until pg_locks shows 2 ungranted requests, asserts both saves put a file, commits in finally. Fix test alone 14 runs and library file 6 runs, all 24/24; bounded wait (~10 s) so it cannot hang. Mutants: M1 killed by the fix test only; also killed: no for update, no seal check in locked step, cleanup remove deleted, earlier answering sealed, wrong origin, no early repeat check, max+2; survived M4 (row 1). Trial merge onto 1ab38d1 clean: npm test 370 (369 pass, 1 skipped env), tsc 0, next build 0; aborted, cleaned up.
````

- Closure: Passed round 2; Low to `.m1-gathered`; merged at ff73cb0.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: p5-02 round 1, High 2: AC3 adds the commit fence `notAfter` (feature-03 D6 revised).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC2 splits `putFiles` (outside) from `addVersion` (inside the caller's `db.tx`); AC3 drops `notAfter`, `library` decides no deadline, `dropUnmade` answers; review at `xhigh`, author `high` (plan Risk 3).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome` round 1 fix: AC2 back to the map's own-transaction `addVersion`; AC3 adds `seal`, no second file on a repeat (plan Risk 3 (g)).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: coordinator's delegated edit (`p5-02-plan-f03-generation.f2-fence-decides-outcome` round 2): loads `known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5; Medium 2 (post-lock fresh read in `seal` and `addVersion`'s locked step) must be settled by this card's author and reviewer.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `library.addVersion` call this card makes or tests passes `{originRef, createdAt}`, stored as `Version.createdAt`, never stamped by `library` (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: built and pushed `card/p6-f03-02-first-version-in-library` (not merged); released to review. Decisions and gaps for the reviewer and coordinator:
  1. `originRef` is `{jobId, attempt}` so `seal(bookId, jobId)` can find the job's version (columns `origin_job`, `origin_attempt`; unique per book). The map and plan say only "job and attempt".
  2. The check record is passed as `checkRecord` in the last options object, `{originRef, createdAt, checkRecord}`: the map's `addVersion` signature has no other place for it (AC2 and `p6-f03-11` AC3 both need it stored). Map text to be brought level by the coordinator.
  3. Answers are `{versionId, number}`, `{sealed: true}`, `{refused: true, rule: 'profile' | 'disclaimer'}`; `seal` `{kept: versionId} | {sealed: true}`. A book that is not there answers `sealed` (a late save to a book `dropUnmade` removed keeps nothing).
  4. Rule 9: `db` has no "in a transaction" call and is not this card's module, so `addVersion` detects one with two `txid_current()` reads (same id = inside a tx). A `db.inTx()` would be cleaner: a card for `db`, if the coordinator wants it.
  5. `disclaimerRev` is compared with the book's under the lock and a mismatch is refused as rule `disclaimer`; the map's re-render-and-retry is `p5-06`'s.
  6. Not built, not in the ACs: `eraseUser` and the `library/erasures` records (rule 8; feature 08), `list`, `download`, `open`, `deleteBook`. `library_books.disclaimer_rev` exists (default 0); the remake columns are feature 08's.
  7. `blob-store`: `connect(adapter)` / `close()` plain functions like `db`'s, `localFolder(dir)` the adapter; `put`, `get`, `remove` only (`list`, `signedUrl` and the `/blob` route are later cards). Nothing calls `blob-store.connect` at start-up yet: wiring `localFolder('.tmp/blobs')` into `src/instrumentation.ts` is for a card that owns it. `.tmp/` is already git-ignored.
  8. Known-issues-f03 finding 2 settled here: `seal` and `addVersion`'s locked step lock the row first, then read versions and seals in separate statements; both interleavings are tests. Finding 3 (a second attempt's version after a first attempt's kept one) is `generation`'s and not enforced here: a job's later attempt with a new `originRef` is kept.
  9. Test files `test/library.test.ts` and `test/blob-store.test.ts` are new; the card names no test file.

- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). built; awaiting reviewer-code at xhigh
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to in-progress/. round 1 FAIL (High 1); fixing
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9 (round 1 FAIL, High 1; coordinator decisions, owner-delegated): `ebook-app/test/library.test.ts` and `ebook-app/test/blob-store.test.ts` added to `modules:` (Medium 3). Medium 2 and Lows 6-7 gathered in `p6-f03-02-first-version-in-library.m1-gathered`. Medium 4 (map and `account-deletion.md` sync) recorded in `architecture/known-issues-architecture-part2.md`. Medium 5 (`library.setup()` at start-up) needs no change here: `p6-f03-12` AC6 now has web and worker start-up call `library.setup()`.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 2). round 1 High 1 fixed; ready for round 2
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: round 2 PASS; merged at ff73cb0 (merge-card.sh run 2 after the known start-up tmpdir flake on run 1); closing.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to done/. Passed: round 2 VERDICT: PASS
