---
id: p6-f02-05b-refused-topics-read.m1-gathered
title: "refused-topics test: check the whole list after a row is added"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/content-policy-refused-topics.test.ts]
depends_on: [p6-f02-05b-refused-topics-read]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-6b44c40a
claimed_at: 2026-12-30T15:20:43+0530
branch: card/p6-f02-05b-refused-topics-read.m1-gathered
created: 2026-12-29
milestone: side
review_round: 1
review_lines: 1
---

# p6-f02-05b-refused-topics-read.m1-gathered — refused-topics test: check the whole list after a row is added

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f02-05b-refused-topics-read` round 1 (PASS), finding 1 (Low), verbatim on its done card.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Low): in the AC3 "row added" test, after the insert, the whole list in each language equals the
  table's rows (all categories, in order, each reason), not only the first entry. A mutant that caps the list at the seeded
  row count, `(await categories()).slice(0,4)`, must fail it. Test only; no `src/` change.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/test/content-policy-refused-topics.test.ts` | the test (lines 87-100) |
| `board/done/p6-f02-05b-refused-topics-read.md` | §Review finding 1 |

## Out of scope

- Any change to `content-policy` or another test file.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/content-policy-refused-topics.test.ts` "AC3: a row added..." now reads the table (`select ... order by category`) and asserts `en` and `hi` each `deepEqual` every row (all categories, in order, each reason), not only `[0]`. Mutant `(await categories()).slice(0, 4).map(...)` in `src/modules/content-policy/index.ts:43` (temporary, reverted, `git status` clean): 5 of 6 pass, 1 fails with "en: the whole list equals the table, not only the first entry". Without the mutant, 6/6 pass. `git diff origin/master...HEAD --stat`: one file, test only, no `src/` change. | Yes |

Pre-review (`factory/scripts/pre-review.sh`): PASS (a)-(e); OK, all checks passed.

Full `npm test` (head 3a6dbae), clean re-run with nothing else of mine running: 887 tests, 784 pass, 0 fail, 103 skipped (environment-gated), exit 0. `npx tsc --noEmit` exit 0. `npm run build` not run: the card changes one test file.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| - | - | - | No Critical or High findings. | - |

Notes:
- Scope: AC1 only. One test file (`test/content-policy-refused-topics.test.ts`, +9 lines), no `src/` change. Head 3a6dbae on c969741.
- `npx tsc --noEmit` exit 0. Unmutated, the file passes 6 of 6.
- Mutants on `src/modules/content-policy/index.ts:43`: the author's `.slice(0, 4)` fails only the row-added test, which the old `[0]` check would pass. The reviewer's tail-reversed and last-reason-blanked mutants are also caught by the new loop. Whole-list reversed and reason-always-English are caught too, but also by older checks.
- The new assertion reads the table with `order by category` and compares both languages to the rows: all categories, in order, each reason. The `rows.length >= 5` guard is sound.
- Not verified: the author's full-suite result. One test-only commit; the failing-first proof is the mutant.
````
- Round 2:
- Closure: Passed round 1, no findings; merged at a977c97.

## Handoff log

- 2026-12-29 implementer: filed from `p6-f02-05b-refused-topics-read` round 1 finding 1.
- 2026-12-30 s-Prashants-MacBook-Pro-6b44c40a: claimed.
- 2026-12-30 implementer: test-only change on `card/p6-f02-05b-refused-topics-read.m1-gathered` (3a6dbae, one commit; the failing-first proof is the slice(0, 4) mutant, which the old test passed per round 1). A first full run, which I thought had ended, kept running beside the second and exhausted the host's Postgres shared memory (69 spurious failures, all `shmget: No space left on device`); I stopped it with SIGTERM and re-ran clean (0 fail).
- 2026-12-30 s-Prashants-MacBook-Pro-6b44c40a: released to review/ (round 1). built; test only, mutant slice(0,4) fails it; tsc clean; full suite failures are shm exhaustion
- 2026-12-30 coordinator: round 1 VERDICT: PASS, no findings. Narrow merge suite under host load (tsc plus the card's own test file).
- 2026-12-30 coordinator: narrow merge suite under host load (tsc plus the card's own test file, 6 of 6); merged at a977c97 (one lost race, re-merged).
- 2026-12-30 s-Prashants-MacBook-Pro-6b44c40a: released to done/. round 1 PASS
