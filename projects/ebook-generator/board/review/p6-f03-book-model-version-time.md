---
id: p6-f03-book-model-version-time
title: "Stamp a version's creation time at India's offset in one place, `book-model.versionTime`"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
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
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 Medium 2, at the coordinator's
  request): seeded. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: built on `card/p6-f03-book-model-version-time` (tests commit 5804fc1 first, then code); released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). 
