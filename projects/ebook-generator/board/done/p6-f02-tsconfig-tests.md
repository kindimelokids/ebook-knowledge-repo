---
id: p6-f02-tsconfig-tests
title: "tsc checks the test-first suites under tests/: tsconfig.json include covers tests/**/*.ts"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/tsconfig.json, ebook-app/test]
depends_on: []
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T16:41:29+0530
branch: card/p6-f02-tsconfig-tests
review_round: 1
review_lines: 1
---

# p6-f02-tsconfig-tests — `tsc` checks the suites under `tests/`

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`ebook-app/tsconfig.json`'s `include` names `test/**/*.ts` but not `tests/**`, so `tsc` (and the type check of `next build`)
never sees the test-first suites. `tests/f02-quote` is on master since `8e07e63`; `tests/f02-pay` comes with the next merge of
its chain. ADR 0010 §Consequences gave the fix to "the card that lands the first `tests/` suite", which closed without it.
Source: round 1 finding 3 of `p6-f02-adr-0010-pending-runner` (fresh `reviewer-architecture`, 2026-12-29), verbatim:
"The `tsconfig` gap is real and has no card. [...] The fix is small: `tsc --noEmit` with `include` set to `tests/**/*.ts`, on
ebook-app `8e07e63` (scratch tsconfig, no build info written), exits 0. **It needs a card now**". Concrete failure:
"`p6-f02-06-catalog-quote` is in progress against `tests/f02-quote`. A type error in that suite, or in the pay suite when it
merges, gets past `tsc` and `next build`. Nobody is assigned to catch it, because the one owner the ADR named has already closed."

## Acceptance criteria

- [x] AC1 — `tsconfig.json`'s `include` covers `tests/**/*.ts` (every suite under `tests/`, its `support.ts` included).
- [x] AC2 — On master with both pending suites present (`tests/f02-quote`, and `tests/f02-pay` if its chain has merged; if not,
  its branch tip merged in a throwaway worktree, nothing committed from it), `npx tsc --noEmit` exits 0 and `npm run build`
  exits 0. Record both commands, the commit and the exit codes. Failing first: show that a deliberate type error in a
  `tests/` file is reported by `tsc` after the change and not before (reverted, not committed).
- [x] AC3 — `npm test` stays green on master (`tests/PENDING` unchanged).
- [x] AC4 — (coordinator) a test in `test/` fails if `tsconfig.json`'s `include` stops covering `tests/**/*.ts`; new file `test/tsconfig-include.test.ts`.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/tsconfig.json` | the file to change |
| `ebook-app/tests/PENDING` | which suites are present and pending |
| `projects/ebook-generator/adr/0010-test-tooling.md` §Consequences (Constraints), §Follow-ups | the rule this closes |

## Out of scope

- Any fix inside a suite under `tests/` beyond what `tsc` requires to pass; if `tsc` reports an error in a suite, stop and
  record it in the handoff log for the coordinator (suites belong to their test-first cards).
- The `test` script and `tests/PENDING`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 0 items fixed. Kind: implementation (it also wrote its own test). Branch diff `HEAD~1..HEAD` is `tsconfig.json` (+1) and `test/tsconfig-include.test.ts` (+15) only.
  - Full suite: PASS. `npm test` gave 166 pass, 0 fail on the card's tree.
  - Test per AC: PASS. The guard test asserts AC1 by `tsc --listFilesOnly` listing both suites' `support.ts`. AC2 and AC3 are command results recorded in the handoff log.
  - Failing-first: PASS. The guard test failed with the include change stashed and passed with it. The tests/ type error gave exit 0 before and exit 2 after.
  - Regression test for a bug: N/A, no bug was fixed. The guard test covers the gap itself.
  - Only declared modules: PASS. `ebook-app/tsconfig.json` and `ebook-app/test`, the latter by the coordinator's edit, new file only.
  - Public interfaces and vendor types: N/A, no module code changed.
  - Error paths: PASS. The test asserts tsc's exit status and surfaces its stderr on failure.
  - No dead code, TODO, `.only` or skip: PASS (grep of the new test found none).
  - No new dependency: PASS. It uses node:test, node:child_process and the existing tsc.
  - Dead code removed: N/A, nothing removed.
  - Chain card: N/A. `chain.sh p6-f02-tsconfig-tests` exits 3, not in a chain.
  - Not verified: test order independence of the guard test under `--test-concurrency=1` is covered by the green full run only.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app test/tsconfig-include.test.ts:12-14 | The guard is named "tsc checks every suite under tests/" but only checks that the two `support.ts` files are listed. It does not check that any `*.test.ts` file or `helpers/*.ts` file is listed. | I edited a scratch tsconfig three ways and the guard stayed green each time, although tsc no longer checked those files: (a) adding `"tests/**/*.test.ts"` to `exclude`; (b) changing the include to `tests/*/support.ts`; (c) changing the include to `tests/f02-*/*.ts`, which drops `tests/f02-pay/helpers/boot-entry.ts` and `worker-entry.ts`. Nothing imports those two helpers, they are only spawned, so no import pulls them back in. After any of these edits, a type error in a suite's test file gets past `tsc` and `next build` while the guard passes. This needs someone to narrow the config on purpose later, and the config as committed meets AC1, so this is Medium: a follow-up card. |
| 2 | Low | ebook-app test/tsconfig-include.test.ts:12 | The suite names are hardcoded, so a suite added later (for example `tests/f03-*`) is never checked by the guard. | Today the glob covers a new suite. If the include is later narrowed to the existing suites only, the guard does not notice that the new suite is uncovered. Can go into the same follow-up card as #1. |
| 3 | Low | card p6-f02-tsconfig-tests.md §Acceptance criteria | The handoff log says the coordinator added "AC4 (guard test)", but the AC list stops at AC3, and the box ticked for AC4 is only in the log. | A later reader cannot tell what AC4 required from the card's own criteria. That is the doubt behind #1: does "support.ts listed" meet AC4? |

Notes: Branch fce8d75 merged onto origin/master 721b23a (both pending suites), real npm ci, worktree removed. AC1: include covers tests/**/*.ts; --listFilesOnly lists every tests/f02-{quote,pay} file, helpers included. AC2: tsc 0 and build 0 on merged tree; deliberate error caught by tsc (exit 2) and build (exit 1) only with the include. AC3: npm test 170: 169 pass, 0 fail, 1 skipped (book-schema copy test, scratch artefact); tests/PENDING unchanged. Guard fails when the entry is dropped, when exclude has tests, with tests/f02-quote/**/*.ts; TS5010 case caught by status assert, not vacuous. 2-3 s; --listFilesOnly writes no build info (tsbuildinfo from existing incremental:true, gitignored). next build type-checks tests/ and bundles none. Diff only declared files; no new dependency, .only, skip or TODO; single commit; failing-first run recorded. Not a chain card.
```

Closure: Passed. Findings 1-3 to `p6-f02-tsconfig-tests.m1-gathered`; merged at `f1715c4` (ebook-app master, `--no-ff`; merged tree: tsc 0, build 0, npm test 170 pass 0 fail)


## Handoff log

- 2026-12-29 architect of `p6-f02-adr-0010-pending-runner` (s-Prashants-MacBook-Pro-94498ec3): seeded from that card's round 1 finding 3, on the coordinator's instruction. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 coordinator: added AC4 (guard test) and `ebook-app/test` to modules. Other cards hold `ebook-app/test` but touch other files; this card adds only the new `test/tsconfig-include.test.ts`.
- 2026-12-29 implementer: done on ebook-app `fce8d75` (branch card/p6-f02-tsconfig-tests, pushed, not merged; base master `ebe800b`). AC1: `"tests/**/*.ts"` added to include. AC2: with tests/f02-quote and tests/f02-pay both present on master, `npx tsc --noEmit` exit 0 before and after (no errors in either suite); `npm run build` exit 0. Failing first: a deliberate `tests/f02-quote/zz-err.ts` type error gave exit 0 before the change, exit 2 (TS2322) after; reverted. AC3: `npm test` 166 pass, 0 fail, tests/PENDING unchanged. AC4 (coordinator): `test/tsconfig-include.test.ts` runs `tsc --listFilesOnly` and asserts both suites' support.ts are listed; written first, failed without the include change (support.ts not listed), passes with it.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). tsconfig include + guard test, pushed unmerged
- 2026-12-29 implementer: closed. Passed round 1; merged `f1715c4`, remote branch deleted. Findings 1-3 seeded as `p6-f02-tsconfig-tests.m1-gathered`. AC4 now stated in the criteria list.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 1 VERDICT: PASS
