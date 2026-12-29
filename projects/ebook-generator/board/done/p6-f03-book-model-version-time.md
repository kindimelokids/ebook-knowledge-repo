---
id: p6-f03-book-model-version-time
title: "Stamp a version's creation time at India's offset in one place, `book-model.versionTime`"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/book-model, ebook-app/test]
depends_on: [p6-f03-01-write-course-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T17:57:45+0530
branch: card/p6-f03-book-model-version-time
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f03-book-model-version-time — Stamp a version's creation time at India's offset in one place, `book-model.versionTime`

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Every maker of a book version (`generation`'s attempt, later `edits`) stamps `Version.createdAt` through one function,
so a version's copyright year is the year an Indian user sees, and a change of time zone touches `book-model` only
(module map row `book-model`, boundary row "The time zone a version's copyright year is read in"; choices A24). Seeded
by `p6-f02-map-sync-2` round 1 Medium 2: the map names `versionTime(ms)` and no other card builds it.
The name is not `p6-f03-01-write-course-book.m-version-time`: `lib.sh` `chain_followup` reads a follow-up only as
`.m<n>-<slug>`, digits required.

## Acceptance criteria

- [ ] AC1 — Given `versionTime(ms)` exported from `book-model/index.ts`, when it is called with a time in milliseconds since
  the epoch, then it returns that instant as an RFC 3339 date-time at the offset `+05:30` (for example
  `2026-12-31T19:00:00.000Z` → `2027-01-01T00:30:00+05:30`, seconds and the fraction as the card's tests fix them), the
  same instant, never another; a non-finite `ms` throws (a programming error, not a user's input).
- [ ] AC2 — Given its answer, when `book-model.validate(content, createdAt)` checks a book whose `copyrightPage.year` is that
  local year, then the year rule passes; across 18:30 UTC on 31 December the local year is the new one (A24). Tests
  written first, failing, then the code.
- [ ] AC3 — Given `book-model`, then it imports no module (rank 0) and reads no clock: the caller passes `ms` from its own
  injected `now()` (map rule 4).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Determinism over cleverness, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `book-model`), §Boundary test, §Rules every module keeps (4) | the interface |
| `projects/ebook-generator/architecture/module-map-choices.md` §A23-A27 (A24) | why, and the year rule |
| `projects/ebook-generator/architecture/book-schema.md` §Field trace, §What the schema does not check (`Version.createdAt`, `CopyrightPage.year`) | the field it fills |
| `projects/ebook-generator/architecture/known-issues-architecture-part2.md` INDEX, then §p6-f02-map-sync-2 sections | by the rule (`book-model`) |

Known-issues lists by the rule for `book-model`: also `known-issues-architecture.md`, `adr/known-issues-adr.md`,
`specs/features/known-issues-f03.md` and `known-issues-f05.md`, INDEX lines tagged `book-model` only.

## Out of scope

- Calling it: `p6-f03-10` (the attempt stamps the version) and `p6-f03-11` (passes `createdAt` to `freeChecks` and
  `addVersion`); `edits` later.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 0 items fixed. AC1: `test/book-model.test.ts` first three versionTime tests, non-finite test; AC2: the 18:29:59/18:30:00 UTC year test; AC3: source-scan test (no import, no clock). Mutants killed: offset 0/331/300 min, `+05:00` text, year off at 1 January, month off by one. Full `npm test` 247 pass, `tsc` clean, `build` ok, git status clean. Format choice: seconds, plus `.mmm` only when nonzero, so the instant is never changed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: PASS, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `src/modules/book-model/version-time.ts:13-19` | A finite `ms` whose local year falls outside 0000-9999 does not throw. It returns a string that is not RFC 3339, which goes against AC1 ("returns that instant as an RFC 3339 date-time"). The guard on line 14 catches only the last ~5.5 h before 8.64e15, and no test covers it: a mutant that removes it survives. | `versionTime(1e15)` returns `33658-09-27T07:16:40+05:30`. `versionTime(Date.parse('9999-12-31T18:30:00Z'))` returns `10000-01-01T00:00:00+05:30`. `versionTime(-62198755200000)` returns `00-1-01-01T05:30:00+05:30`. All three fail `validate`'s `createdAt` date-time check, and `Date.parse` gives NaN. A caller that passes microseconds by mistake (for example `Date.now()*1000`) gets no error at the stamp. Only later does `freeChecks`/`validate` (fail-closed) report "createdAt is not a date-time". No correct clock reaches this range, so Medium. |
| 2 | Medium | `test/book-model.test.ts` (test "AC1: versionTime keeps a fraction of a second, so the instant is never another") | The test checks only one fraction, `.250`. A mutant that changes `padStart(3, '0')` to `padStart(2, '0')` passes the whole suite. | With that mutant, `versionTime(Date.parse('2026-12-31T19:00:00.005Z'))` writes `...00:30:00.05+05:30`, which is 50 ms, a different instant. The test's name promises the instant is never another, and it does not check that for fractions under 100 ms. |
| 3 | Low | `src/modules/book-model/version-time.ts:9-10,15` | A sub-millisecond fraction of `ms` is dropped without notice (`Date` truncates it, which here means floor). The docstring says "with a fraction only when `ms` has one, so the answer is always the same instant". No test pins either behaviour: a `Math.round(ms)` mutant survives. | `versionTime(0.5)` returns `1970-01-01T05:30:00+05:30`, and `Date.parse` of that is 0, not 0.5. `versionTime(1767205800000.7)` reads back as `...000`. Every `now` in `src` is `() => number` from a Date.now-style clock and gives whole ms. Flooring also never moves an instant across a year boundary, so the copyright year cannot go wrong. Low. |

Notes: Diff 4 files, all in declared modules, against module-map book-model row, boundary row and A24; no imports, no clock read, no new dependency. Tests first: 5804fc1 fails with a missing-export SyntaxError (acceptable failing-first evidence). Swept 201,380 inputs (every IST year boundary 1971-2200 at ±1 ms, 29 Feb at ±1 ms, 200k random ms): all round-trip, pass validate's createdAt check and year rule, 0 bad. Spot checks pass for epoch, -1, -1000, -19800000/-19800001, years 0001 and 0000, 9999-12-31T23:59:59+05:30, 1e12, 2100. Mutation: 13 mutants; killed offset 329/331, Z, fraction dropped, seconds 00, local hours, lowercase t, month off by one; survived padStart(3)->2 (f2), year padStart(4) (f1), NaN guard (f1), Math.round (f3), isFinite guard (harmless). Branch already contains master 631e716. npm test 247 (246 pass, 1 skipped schema-copy check), tsc 0, next build 0. Scratch worktrees removed; no .env.local or keys read. Findings 1-3 become follow-up cards under rule 6.
````

- Closure: Passed. Findings 1-3 to `p6-f03-book-model-version-time.m1-gathered`; merged at 7e3901b.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 Medium 2, at the coordinator's
  request): seeded. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: built on `card/p6-f03-book-model-version-time` (tests commit 5804fc1 first, then code); released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to done/. Passed: round 1 VERDICT: PASS
