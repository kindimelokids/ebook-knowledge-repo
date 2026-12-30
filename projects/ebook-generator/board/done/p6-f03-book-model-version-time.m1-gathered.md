---
id: p6-f03-book-model-version-time.m1-gathered
title: "versionTime leftovers, round 1: the year range, the fraction test, the sub-millisecond part"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
severity: Medium
modules: [ebook-app/src/modules/book-model, ebook-app/test/book-model.test.ts]
depends_on: [p6-f03-book-model-version-time]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-30T14:33:16+0530
branch: card/p6-f03-book-model-version-time.m1-gathered
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f03-book-model-version-time.m1-gathered — versionTime leftovers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: round 1 of `p6-f03-book-model-version-time` (PASS, merged at 7e3901b). Findings 1 to 3 (Medium and Low), each row word for word, are follow-up cards by `review-loop.md` §Follow-up cards.

Effort: implementer Sonnet at `medium`; reviewer `reviewer-code`, Opus at `medium`.

## Acceptance criteria

- [x] AC1 — Round 1 finding 1 (Medium), verbatim below. Done when `versionTime` throws `RangeError` for any finite `ms` whose local year (at +05:30) is outside 0000-9999, each of the three inputs in the failure column throws, and a mutant that removes the check fails a test.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `src/modules/book-model/version-time.ts:13-19` | A finite `ms` whose local year falls outside 0000-9999 does not throw. It returns a string that is not RFC 3339, which goes against AC1 ("returns that instant as an RFC 3339 date-time"). The guard on line 14 catches only the last ~5.5 h before 8.64e15, and no test covers it: a mutant that removes it survives. | `versionTime(1e15)` returns `33658-09-27T07:16:40+05:30`. `versionTime(Date.parse('9999-12-31T18:30:00Z'))` returns `10000-01-01T00:00:00+05:30`. `versionTime(-62198755200000)` returns `00-1-01-01T05:30:00+05:30`. All three fail `validate`'s `createdAt` date-time check, and `Date.parse` gives NaN. A caller that passes microseconds by mistake (for example `Date.now()*1000`) gets no error at the stamp. Only later does `freeChecks`/`validate` (fail-closed) report "createdAt is not a date-time". No correct clock reaches this range, so Medium. |

- [x] AC2 — Round 1 finding 2 (Medium), verbatim below. Done when a test pins a fraction under 100 ms (for example `.005` gives `.005`) and the `padStart(3)` to `padStart(2)` mutant fails it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | `test/book-model.test.ts` (test "AC1: versionTime keeps a fraction of a second, so the instant is never another") | The test checks only one fraction, `.250`. A mutant that changes `padStart(3, '0')` to `padStart(2, '0')` passes the whole suite. | With that mutant, `versionTime(Date.parse('2026-12-31T19:00:00.005Z'))` writes `...00:30:00.05+05:30`, which is 50 ms, a different instant. The test's name promises the instant is never another, and it does not check that for fractions under 100 ms. |

- [x] AC3 — Round 1 finding 3 (Low), verbatim below. Done when the behaviour for a sub-millisecond `ms` (floor, as `Date` does, or a throw) is stated in the docstring and pinned by a test, and a `Math.round(ms)` mutant fails it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | `src/modules/book-model/version-time.ts:9-10,15` | A sub-millisecond fraction of `ms` is dropped without notice (`Date` truncates it, which here means floor). The docstring says "with a fraction only when `ms` has one, so the answer is always the same instant". No test pins either behaviour: a `Math.round(ms)` mutant survives. | `versionTime(0.5)` returns `1970-01-01T05:30:00+05:30`, and `Date.parse` of that is 0, not 0.5. `versionTime(1767205800000.7)` reads back as `...000`. Every `now` in `src` is `() => number` from a Date.now-style clock and gives whole ms. Flooring also never moves an instant across a year boundary, so the copyright year cannot go wrong. Low. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `src/modules/book-model/version-time.ts` | the function |
| `test/book-model.test.ts` | the versionTime tests |
| `projects/ebook-generator/board/done/p6-f03-book-model-version-time.md` §Review | the verdict these rows come from |

## Out of scope

- Callers of `versionTime` (`p6-f03-10`, `p6-f03-11`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.

`factory/scripts/pre-review.sh` final output: `OK pre-review p6-f03-book-model-version-time.m1-gathered: all checks passed` (a to e all PASS).
Failing first: commit 6e44c7a, the year-range test failed ("Missing expected exception (RangeError): ms 1000000000000000"). The pins for AC2 and AC3 passed on the old code, which is correct: they pin behaviour the old code already had, and the mutants below show they bite.
Full run: `npm test` 891 tests, 787 pass, 103 skipped, 1 fail on the first run. The fail was `test/orders-local-make.test.ts` (30 s page timeouts while the machine's load average was about 600). That file does not touch book-model or `versionTime`, and it passes alone (31 of 31). `tsc --noEmit` clean, `npm run build` ok.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `src/modules/book-model/version-time.ts` throws `RangeError` when the local year is under 0 or over 9999. Test `AC1: versionTime throws a RangeError for a time whose local year is outside 0000-9999` (1e15, 9999-12-31T18:30:00Z, -62198755200000, `Date.now() * 1000`, one ms before 0000-01-01 at +05:30). Test `...writes the first and last local instants of years 0000 and 9999` pins both edges. Mutant with the check line deleted: 1 test fails | Yes |
| AC2 | Test `AC2: versionTime keeps a fraction under 100 ms as three digits, the same instant` (`.005`, `.050`, `.099`, `.001`, each also read back by `Date.parse`). Mutant `padStart(2, '0')` on the fraction: 1 test fails | Yes |
| AC3 | Docstring states the flooring and the `RangeError`. Test `AC3: versionTime floors a sub-millisecond part...` (`0.5`, `1767205800000.7`, `-0.5`). Code uses `Math.floor(ms)`. Mutant `Math.round(ms)`: 1 test fails | Yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| (none) | | | No Critical, High, Medium or Low findings | |

Notes:
- Scope. The diff is `c969741..94b7df7`, two commits. It touches only `src/modules/book-model/version-time.ts` and `test/book-model.test.ts`, which are the two declared modules. Tests (6e44c7a) come before code (94b7df7).
- AC1. The code throws `RangeError` when the local year is below 0 or above 9999. The test covers all three inputs from the finding, plus `Date.now()*1000` and one ms before 0000-01-01 at +05:30. A second test pins the first and last valid instants of years 0000 and 9999.
- AC2. The test pins `.005`, `.050`, `.099` and `.001`. Each is compared to the exact string and read back with `Date.parse`.
- AC3. The docstring states the flooring and the `RangeError`. The code uses `Math.floor(ms)`. The test pins `0.5`, `1767205800000.7` and `-0.5`, and `-0.5` correctly gives `.999` on the previous second.
- Tests I ran. `test/book-model.test.ts` gives 23 of 23 pass, 0 fail.
- Mutants, re-run by me. Each made exactly one test fail: the year check removed (AC1), `padStart(3)` changed to `padStart(2)` (AC2), and `Math.floor` changed to `Math.round` (AC3).
- Could not verify (environment, not the diff). `tsc` showed only `pg-boss` errors, because the host's `node_modules` lacks it. The generation tests that use `versionTime` could not start: the shared test Postgres reported "No space left on device" (shared memory). Callers pass whole-ms values, so the risk is low.
````

- Closure: Passed. No findings; merged at 2abf4eb.
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: filed from round 1 of `p6-f03-book-model-version-time` (findings 1 to 3, verbatim), on the coordinator's instruction. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: tests first (6e44c7a), then code (94b7df7); pre-review all PASS; released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). ready for review
- 2026-12-30 coordinator: narrow merge suite under host load (`npx tsc --noEmit` then `test/book-model.test.ts` only); the full suite is not run at merge.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: released to done/. round 1 PASS
