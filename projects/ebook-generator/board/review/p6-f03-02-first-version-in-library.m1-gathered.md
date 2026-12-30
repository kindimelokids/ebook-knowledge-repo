---
id: p6-f03-02-first-version-in-library.m1-gathered
title: "library: test the saves that race dropUnmade; the swallowed cleanup error; version 1's profile against the book's"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/library, ebook-app/test/library.test.ts]
depends_on: [p6-f03-02-first-version-in-library, p6-f08-12-download-the-pdf-locally]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-30T14:34:59+0530
branch: card/p6-f03-02-first-version-in-library.m1-gathered
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f03-02-first-version-in-library.m1-gathered — library: the dropUnmade races, the swallowed cleanup error, version 1's profile

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered. Source: `p6-f03-02-first-version-in-library` round 1 (FAIL on High 1, fixed on that card), findings 2, 6 and 7, and round 2 (PASS) finding 1, verbatim below.
Medium 3 (test files in `modules:`), Medium 4 (map sync) and Medium 5 (`library.setup()`) are handled elsewhere (that card's handoff log).

## Acceptance criteria

- [x] AC1 — Finding 2 (Medium), verbatim:

| 2 | Medium | `test/library.test.ts:258-287` (code: `library.ts:98`, `:143`) | The races against `dropUnmade` are not tested. These are a save whose book is dropped while it waits for the lock, and `dropUnmade` without `for update`. The test "late save to a dropped book" only reaches the early check. | Mutant M6 deletes the locked step's `if (!book) return {sealed: true}`, and mutant M30 removes `dropUnmade`'s `for update`. Both pass the card's suite. My scratch race tests kill both (R2 and R4). Under M6, a raced save throws a foreign-key error instead of answering `sealed`. Plan Risk 3 says a job that ended has no version, so this case is rare. |

  The card adds the two race tests (a save queued on the book's lock while `dropUnmade` removes the book answers `sealed`; `dropUnmade` takes the book's row lock), each failing under its mutant.
- [x] AC2 — Finding 6 (Low), verbatim:

| 6 | Low | `library.ts:120` | `remove(...).catch(() => {})` swallows the error when the cleanup removal of a file that was not kept fails. | The result is an unreferenced file left in `library/` with no record. Nothing user-entered is lost. |

  A failed cleanup removal is no longer swallowed without a trace: the card decides, and records in this card, whether it is thrown after the answer is known, or kept in a record the owner can list; it never turns a kept version into an error.
- [x] AC3 — Finding 7 (Low), verbatim:

| 7 | Low | `library.ts:104-105` | Version 1's profile is not compared with the profile stored on the book by `createBook`. AC4 asks only for later versions to match version 1. | In my scratch test (R6), a version 1 with another `topic` was kept, so `library_books.profile` and the versions disagree. Nothing reads `library_books.profile` yet. |

  The card either compares version 1's profile with the book's and refuses naming the rule `profile`, or records on this card why `library_books.profile` is not read.
- [x] AC4 — Round 2 finding 1 (Low), verbatim:

| 1 | Low | `src/modules/library/library.ts:115-120` (test: `test/library.test.ts`) | No test checks that a file is removed when the locked step throws after the put. My mutant M4 sets `kept = true` before the two inserts instead of after them, and all 24 library tests still pass. The real code is correct. | Under M4, an insert that fails inside the locked step (for example, the database connection drops mid-transaction) rolls back the version, but the file it put stays in `library/` with no record pointing to it. The suite would not catch that regression. No user data is lost: the only cost is a stray file, the same kind as round 1's Low 6. |

  The card adds a test that a file put by a save whose locked step throws after the put (an insert that fails) is removed, failing under mutant M4 (`kept = true` set before the two inserts).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f03-02-first-version-in-library.md` | §Review: round 1 findings 2, 6, 7 |
| `ebook-app/src/modules/library/library.ts` | the code |
| `ebook-app/test/library.test.ts` | the tests |

## Out of scope

- Findings 3, 4 and 5 of that review (see its handoff log).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 1 item fixed (a test asserted the stray key through the wrapped `put`, which `failingRemove` replaces; it now asserts the key's shape and that the file is there).

Branch `card/p6-f03-02-first-version-in-library.m1-gathered`, head `1bcf41e`. `pre-review.sh`: all five checks PASS (a to e), `OK pre-review ...: all checks passed`.
Suite: `npm test` 894 tests, 790 pass, 103 skipped, 1 fail: `test/worker-entry.test.ts` "AC4: SIGTERM to the dev runner stops the web process and the worker" (the dev runner; it fails the same way on a clean `origin/master` worktree, so it is not this card's). `tsc --noEmit` clean; `npm run build` exit 0. `test/library.test.ts`: 35 pass (28 before the card, 7 new).

**Decision, AC2 (recorded here as the criterion asks).** A failed cleanup removal is neither thrown nor swallowed: `removeOrRecord` writes the key and the store's own error message into the new table `library_stray_files` (`migrations/002-stray-files.sql`; no time column, `library` reads no clock) and the save answers what it earned. It is not thrown because the repeat's and the race winner's answers are kept versions, which a cleanup error must never turn into an error, and a thrown error on a `sealed` or `refused` answer would hide it. If the record cannot be written either, the key and both errors go to `console.error`. The owner lists strays with `select * from library_stray_files`; no new export, so the map's call list is unchanged. The map's table list (`module-map-surface.md` §Table and queue shapes) does not yet name `library_stray_files`: a map-sync follow-up, outside this card's modules.

**Decision, AC3.** Compared, not recorded as unread: in the locked step, a first version whose `content.profile` is not the book's stored `profile` (jsonb equality, so key order does not matter) answers `{refused: true, rule: 'profile'}`, with the file removed.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `test/library.test.ts:411` (a save queued on the lock while `dropUnmade` drops the book answers `sealed`, file removed) and `:434` (`dropUnmade` waits for a save in flight, then answers `has-version`). Mutants, run by hand and reverted: M6 (delete `if (!book) return {sealed: true}`) fails `:411`; M30 (drop `dropUnmade`'s `for update`) fails `:434`. Both pass without the card's tests | yes |
| AC2 | `src/modules/library/library.ts:120,129-141` (`removeOrRecord`), `migrations/002-stray-files.sql`; tests `:463` (recorded key and message, answer `refused disclaimer` unchanged), `:475` (the race loser's answer is still the kept version), `:494` (a working cleanup records nothing). Decision above | yes |
| AC3 | `library.ts:97,105`; test `:501` (another `topic` refused naming `profile`, nothing kept, file removed; the same profile in another key order is kept as version 1) | yes |
| AC4 | test `:514` (a trigger makes the `library_files` insert fail after the put: the save rejects, the file is removed, no version). Mutant M4 (`kept = true` before the two inserts) fails it | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: filed from `p6-f03-02-first-version-in-library` round 1 findings 2, 6, 7 (coordinator decision, owner-delegated).
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: AC4 added from `p6-f03-02-first-version-in-library` round 2 (PASS) Low 1 (coordinator instruction).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f08-12-download-the-pdf-locally`, the A card on `library` and `test/library.test.ts`, so this hardening runs after it (collision check, `plans/milestones.md` §A); its findings (races against `dropUnmade`) do not change A's one-user path. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: done AC1-AC4 test first (3 commits on the branch, head 1bcf41e); next a fresh `reviewer-code` round 1. Follow-up for the planner: map-sync of `library_stray_files` into `module-map-surface.md`.
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). 
