---
id: p6-f05-03-write-how-to-book.m1-step-guards
title: "How-to step guards: a step-text-only English chapter, a colon quantity, and dash ranges in step titles"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-how-to.test.ts]
depends_on: [p6-f05-03-write-how-to-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-31T01:02:25+0530
branch: card/p6-f05-03-write-how-to-book.m1-step-guards
created: 2026-12-31
milestone: B
review_round: 1
review_lines: 1
---

# p6-f05-03-write-how-to-book.m1-step-guards — How-to step guards: a step-text-only English chapter, a colon quantity, and dash ranges in step titles

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus high.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f05-03-write-how-to-book` round 2, 2026-12-31 (PASS), Mediums 1-2 and Low 3, verbatim from the reviewer:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/writer-how-to.test.ts:259-273 (with src/modules/writer/checks.ts:190) | The round 1 High 2 guard test makes achieve, step texts, mistakes and check English all at once. It therefore catches deleting the running-text group, but not a group that judges only some of those parts. | I ran a mutant that drops `...chapter.steps.flatMap((s) => s.text)` from how-to's `'running text'` group, and all 39 tests pass. My probe was a Hindi chapter whose step texts are English and everything else Hindi. At head it is re-asked ("the running text is not in Hindi"). In the mutant build it is accepted after 1 call, so the Hindi book would print English steps. The code at head is correct; only the test's protection is incomplete. |
| 2 | Medium | test/writer-how-to.test.ts:296 | The assertion changed in e7a87f1 compares the steps against the quantities cycled over however many steps the part has. In this test the chapter has 3 steps, so `'3-way valve: open it'`, the only colon case, never reaches `numberedStep`. The test's own list of inputs says it does. | My probe printed the kept part's titles as `['10-minute soak', '24-hour cure', '1.5 litres of water']`. A mutant that adds `\p{Nd}+[^:]*:\s` to the regex passes all 39 tests. That build refuses "3-way valve: open it" and pays for a re-ask each time. |
| 3 | Low | src/modules/writer/checks.ts:198 | `numberedStep` treats a range with spaced dashes as a step number. It also accepts "1- Turn" (no space before the dash). | "5 - 10 minute rest", "1 – 2 minutes rest" and "10 – 15 cm cut" are refused as numbered, costing one paid re-ask each. "1- Turn the bike over" gets through, so the step number would print twice. |

The reviewer's scripts (mutants, probes, sweep): `/private/tmp/claude-501/s/911132847170/scratchpad/f0503-r2-scripts` (`mut.sh`, `num.mts`,
`probe-steps.test.ts`, `probe2.test.ts`, `sweep2.mts`); a scratch folder, so it may be gone, in which case each finding's mutant is described above.

## Acceptance criteria

- [ ] AC1 — A Hindi how-to chapter whose step texts alone are English, everything else Hindi, is refused naming its running text and asked
  again; the test fails on the mutant that drops `...chapter.steps.flatMap((s) => s.text)` from how-to's `'running text'` group
  (`writer/checks.ts`).
- [ ] AC2 — The quantity test makes `"3-way valve: open it"` reach `numberedStep` (a part with enough steps, or the title on a step that
  is kept), and it is accepted with no re-ask; the test fails on the mutant that adds `\p{Nd}+[^:]*:\s` to the regex.
- [ ] AC3 — Ranges such as `"5 - 10 minute rest"`, `"1 – 2 minutes rest"` and `"10 – 15 cm cut"` are accepted as step titles with no
  re-ask, and `"1- Turn the bike over"` is refused as numbered and asked again; each is tested.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/checks.ts` (`howToGroups`, `numberedStep`) | the guards |
| `ebook-app/test/writer-how-to.test.ts` | the how-to writer's tests, where this card's go |
| `board/done/p6-f05-03-write-how-to-book.md` | §Review round 2, the findings |

## Out of scope

- Any module but `writer`: a change there is a re-cut. The how-to plan (`howto-plan.ts`) and its page counts.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.
- Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52824727019 on `76c0a01`: Success (tsc, npm test, build).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-03-write-how-to-book.m1-step-guards at `76c0a01` (base `2282d2b`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 8 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 5 file(s), 5 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-how-to.test.ts:275` AC1 (m1-step-guards AC1) (pass at bf2d05c and 76c0a01). The test asserts the first answer is Hindi everywhere but the step texts, then 2 calls and "the running text is not in Hindi". Mutants (`f0503-r2-scripts/mut.sh` pattern, run in the card worktree, file restored after each): dropping `...chapter.steps.flatMap((s: Json) => s.text)` from how-to's running text: 39 pass, 1 fail (this test) | yes |
  | AC2 | `test/writer-how-to.test.ts:307` (pass, 76c0a01): each quantity, `"3-way valve: open it"` included, is put on `steps[0]`, which every chapter keeps, in its own run; 1 call each and the title kept. Mutants (`f0503-r2-scripts/mut.sh` pattern, run in the card worktree, file restored after each): adding `\p{Nd}+[^:]*:\s` to the regex: 39 pass, 1 fail (this test) | yes |
  | AC3 | `test/writer-how-to.test.ts:307` (fails at bf2d05c, passes at 76c0a01): `"5 - 10 minute rest"`, `"1 – 2 minutes rest"`, `"10 – 15 cm cut"` on `steps[0]` with 1 call each; `"1- Turn the bike over"` (and `"1 – Turn the bike over"`) refused, 2 calls, "has a number". `src/modules/writer/checks.ts` `numberedStep`: dash branch now `\p{Nd}+\s*[-–]\s+(?![\s\p{Nd}])`. Mutants (`f0503-r2-scripts/mut.sh` pattern, run in the card worktree, file restored after each): restoring the old dash branch, or dropping the lookahead: 39 pass, 1 fail each. The reviewer's `num.mts` sweep: only the three ranges and "1- Turn" changed verdict | yes |

  ```
  pre-review p6-f05-03-write-how-to-book.m1-step-guards: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-33/p6-f05-03-write-how-to-book.m1-step-guards
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (bf2d05c) precedes the first commit that touches src/ (76c0a01)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 5 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer.test.ts
  REVIEW light (effort medium): 8 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-03-write-how-to-book.m1-step-guards: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/writer/checks.ts:200 | The new dash branch `\p{Nd}+\s*[-–]\s+(?![\s\p{Nd}])` now counts a suspended-hyphen quantity as a step number, which the old regex did not. This is a new false refusal of the same kind as the one this card fixed. | "2- to 3-hour cure", "1- or 2-coat finish" and "2- and 4-stroke engines" are refused with "has a number" (they were accepted at base 2282d2b). Each costs one paid re-ask. |
| 2 | Low | test/writer-how-to.test.ts:307-320 | No test covers the `\s` in the lookahead `(?![\s\p{Nd}])`. The only titles it affects are ranges with two or more spaces after the dash. | A mutant that changes the lookahead to `(?!\p{Nd})` passes all 40 tests. In that build "5 -  10 minute rest" (two spaces) would be refused again, costing one re-ask. |

Notes:
- Light tier (8 changed source lines), reviewed at medium-or-higher effort; diff 2282d2b..76c0a01; tests first at bf2d05c; only declared modules.
- Tests at 76c0a01, AI keys emptied: writer-how-to 40/40, writer 96/96, writer-case 38/38, generation-one-attempt 36/36, generation 65 pass, 83 skipped.
- Mutants: AC1, AC2 and three AC3 mutants each fail 1 test. All three ACs met.
- Old vs new regex on 33 step titles: intended changes confirmed; new false refusals are finding 1; "1 - 2x4 board cut" and "2 - 3 drops of oil" now accepted (ambiguous, not a finding).
- Not verified: CI run 52824727019 (no `gh`); relied on the card's Pre-flight.
````

- Follow-up: Lows 1-2 filed as `p6-f05-03-write-how-to-book.m2-suspended-hyphen` (todo).
- Closure: Passed (round 1 `VERDICT: PASS`, two Lows), 2026-12-31. Both filed as one follow-up card, `todo/p6-f05-03-write-how-to-book.m2-suspended-hyphen.md`. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--tested 64044f5`) as `a58ea91` on the app's master, branch head `64044f5`. coordinator 2026-12-31: narrow merge suite (`npx tsc --noEmit` and `test/writer-how-to.test.ts`, `test/writer.test.ts`, `test/writer-case.test.ts`, 175 of 175); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52835408520 (`64044f5`, Success). Run 52827564972 on `9efb928` hung in its Test step and was cancelled; origin/master moved twice, each merged in with a normal merge.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: filed from Mediums 1-2 and Low 3 of `p6-f05-03-write-how-to-book` round 2 (coordinator instruction; rule 6 follow-up card).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: pre-review at `76c0a01`: OK, all checks passed; the card's tests 5 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: implemented on `card/p6-f05-03-write-how-to-book.m1-step-guards` at `76c0a01` (tests first at `bf2d05c`, the range/`1- ` part failing there). `numberedStep`'s dash branch is `\p{Nd}+\s*[-–]\s+(?![\s\p{Nd}])`; the quantity test now puts each title on the kept first step. CI run 52824727019: Success. Mutants for each finding fail the new tests (Pre-flight table). Not merged; released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-cf9b085a'. 
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to done/, claimed as 's-Prashants-MacBook-Pro-cf9b085a'. round 1 PASS; 1 follow-up
