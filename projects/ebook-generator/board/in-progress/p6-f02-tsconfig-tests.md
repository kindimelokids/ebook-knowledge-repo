---
id: p6-f02-tsconfig-tests
title: "tsc checks the test-first suites under tests/: tsconfig.json include covers tests/**/*.ts"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tsconfig.json]
depends_on: []
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T16:41:29+0530
branch: card/p6-f02-tsconfig-tests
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

- [ ] AC1 — `tsconfig.json`'s `include` covers `tests/**/*.ts` (every suite under `tests/`, its `support.ts` included).
- [ ] AC2 — On master with both pending suites present (`tests/f02-quote`, and `tests/f02-pay` if its chain has merged; if not,
  its branch tip merged in a throwaway worktree, nothing committed from it), `npx tsc --noEmit` exits 0 and `npm run build`
  exits 0. Record both commands, the commit and the exit codes. Failing first: show that a deliberate type error in a
  `tests/` file is reported by `tsc` after the change and not before (reverted, not committed).
- [ ] AC3 — `npm test` stays green on master (`tests/PENDING` unchanged).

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-29 architect of `p6-f02-adr-0010-pending-runner` (s-Prashants-MacBook-Pro-94498ec3): seeded from that card's round 1 finding 3, on the coordinator's instruction. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
