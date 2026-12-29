---
id: p6-f02-pending-test-suites
title: "npm test skips the suites listed in tests/PENDING, so a test-first suite can merge while its implementer card is open"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/package.json, ebook-app/tests/PENDING, ebook-app/test/package-scripts.test.ts]
depends_on: []
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T15:36:30+0530
branch: card/p6-f02-pending-test-suites
---

# p6-f02-pending-test-suites — `npm test` skips the pending suites

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Coordinator decision 2026-12-29, owner-delegated: recommended option (HANDOFF §Decisions). A test-first suite merges to master
when its card or chain closes, so the chain rules and `claim.sh` work unchanged. Master stays green because `npm test` skips
each directory listed in `ebook-app/tests/PENDING` (one line per suite: the directory, then the implementer card or cards that
make it pass; the last of them removes its line). The suite still runs by hand with ADR 0010's command.

## Acceptance criteria

- [ ] AC1 — Given a directory listed in `tests/PENDING`, when `npm test` runs, then every `*.test.ts` under it is skipped and
  every other suite runs; a test in `test/package-scripts.test.ts` proves it with a throwaway pending directory (never a real suite).
- [ ] AC2 — Given a line of `tests/PENDING` that does not name an existing directory under `tests/`, or names no implementer
  card, or is not `<dir>  <card> [<card>...]`, when `npm test` runs, then it fails loudly naming the line (comments `#` and blank lines allowed).
- [ ] AC3 — `tests/PENDING` holds `tests/f02-quote  p6-f02-06-catalog-quote p6-f02-09-price-shown-and-held` and
  `tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order`.
- [ ] AC4 — After this lands on master, merge chain `p6-f02-03-quote-tests` into master per split-code-cards rule 5, from
  `chain.sh --tip p6-f02-03-quote-tests`; run the full suite on master: green. Remove the chain's line from HANDOFF Known gaps.
- [ ] AC5 — ADR 0010's command (`node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f02-quote/*.test.ts`)
  still runs the pending suite by hand, and still fails only on the missing catalog.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/package.json` | the `test` script |
| `projects/ebook-generator/adr/0010-test-tooling.md` §Decision 2, 4 | the command and what it globs |
| `factory/standards/split-code-cards.md` §Closing a chain card | AC4 |
| `projects/ebook-generator/board/HANDOFF.md` §Known gaps (the chain line) | AC4 |

## Out of scope

- The factory documents that tell test-writers and implementers about `tests/PENDING` → `p0f-63-test-first-branches-merge-with-implementer`.
- Making any pending suite pass.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: seeded on the coordinator's decision. `modules:` names `ebook-app/test/package-scripts.test.ts` and also `ebook-app/test`: `claim.sh` matches module strings exactly, so the file alone would let this card and `p6-f02-01-order-form.m2-gathered` (which holds `ebook-app/test`) be claimed together; naming `ebook-app/test` serialises it after m2. `package.json` is also held by `p6-f02-07-per-book-payment`, so the two serialise. Not claimed.
- 2026-12-29 coordinator edit: dropped `ebook-app/test` from `modules:` so this card can run while `p6-f02-02-topic-check.m1-gathered` (in review, holds `ebook-app/test`, does not touch `package-scripts.test.ts`) closes. The coordinator will not start `p6-f02-01-order-form.m2-gathered` until this card is done, since `claim.sh` would not see that overlap.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
